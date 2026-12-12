#!/usr/bin/env python3
"""
Unit 10 (Weeks 12-13): Belnap's Four-Valued Epistemic Logic (FDE) & Priest's Logic of Paradox
Primary Texts: Nuel Belnap, "How a Computer Should Think" (1977);
               Graham Priest, "The Logic of Paradox" (1979), §§I-IV

Models Belnap's (1977) epistemic information system receiving asynchronous reports
from independent sources:
  - Source 1 asserts:  reactor_cooling_nominal   = True
  - Source 2 asserts:  reactor_cooling_nominal   = False
  - Source 1 asserts:  grid_interconnect_active  = True
  - (No assertions recorded regarding `auxiliary_turbine_engaged`)

Under classical consequence, `reactor_cooling_nominal ∧ ¬reactor_cooling_nominal` entails
arbitrary propositions via Explosion (ex falso quodlibet), trivially validating
`auxiliary_turbine_engaged`. Under Belnap's four-valued First-Degree Entailment (FDE)
over {None, T, F, Both}, inconsistency remains localized to the overdetermined atom.
"""

from enum import Enum


class B4(Enum):
    NONE = "None (underdetermined: neither T nor F asserted)"
    T = "T    (consistently asserted True)"
    F = "F    (consistently asserted False)"
    BOTH = "Both (overdetermined: both T and F asserted)"


# Information order (merging new reports): NONE -> {T, F} -> BOTH
def merge_report(cur: B4, told_true: bool) -> B4:
    if cur == B4.NONE:
        return B4.T if told_true else B4.F
    if (cur == B4.T and not told_true) or (cur == B4.F and told_true):
        return B4.BOTH
    return cur


def b_neg(x: B4) -> B4:
    return {B4.T: B4.F, B4.F: B4.T, B4.NONE: B4.NONE, B4.BOTH: B4.BOTH}[x]


# Truth lattice meet (&) and join (|)
def b_and(x: B4, y: B4) -> B4:
    if B4.F in (x, y):
        return B4.F
    if x == B4.T:
        return y
    if y == B4.T:
        return x
    if x == y:
        return x
    return B4.F  # BOTH & NONE = F on the truth bilattice meet


def b_or(x: B4, y: B4) -> B4:
    if B4.T in (x, y):
        return B4.T
    if x == B4.F:
        return y
    if y == B4.F:
        return x
    if x == y:
        return x
    return B4.T  # BOTH | NONE = T on the truth bilattice join


def is_designated(x: B4) -> bool:
    return x in (B4.T, B4.BOTH)


def main() -> None:
    print("=== Unit 10: Belnap's Four-Valued First-Degree Entailment (FDE) Model ===\n")
    db: dict[str, B4] = {
        "reactor_cooling_nominal": B4.NONE,
        "grid_interconnect_active": B4.NONE,
        "backup_valve_closed": B4.NONE,
        "auxiliary_turbine_engaged": B4.NONE,
    }

    reports = [
        ("Sensor_1", "reactor_cooling_nominal", True),
        ("Sensor_2", "reactor_cooling_nominal", False),  # Conflicting assertion
        ("Sensor_1", "grid_interconnect_active", True),
        ("Sensor_2", "backup_valve_closed", False),
    ]

    print("Processing incoming epistemic assertions:")
    for src, key, val in reports:
        db[key] = merge_report(db[key], val)
        print(f"  [{src}] asserts {key} = {val}  -> State[{key}] = {db[key].name}")

    print("\nResulting Four-Valued Epistemic Valuation:")
    for k, v in db.items():
        print(f"  {k:26s} : {v.value}")

    print("\n--- Deductive Consequence: Classical Logic vs. Belnap FDE ---")
    contradiction_present = any(v == B4.BOTH for v in db.values())
    print("1. Atomic query: `auxiliary_turbine_engaged`")
    print(f"   - Classical consequence (P, ¬P ⊢ Q) : {'DERIVABLE (trivialization via Explosion)' if contradiction_present else 'UNDERIVED'}")
    print(f"   - Belnap FDE valuation              : {db['auxiliary_turbine_engaged'].name} (Designated={is_designated(db['auxiliary_turbine_engaged'])})")

    q_and = b_and(db["grid_interconnect_active"], b_neg(db["backup_valve_closed"]))
    print("\n2. Compound query: `grid_interconnect_active ∧ ¬backup_valve_closed`")
    print(f"   - Belnap FDE valuation              : {q_and.name} (Designated={is_designated(q_and)})")

    print("\n3. Invalidity of Disjunctive Syllogism (P ∨ Q, ¬P ⊢ Q) Under Paraconsistency:")
    p = db["reactor_cooling_nominal"]  # BOTH
    q = db["auxiliary_turbine_engaged"]  # NONE
    print(f"   Assign P = reactor_cooling_nominal ({p.name}), Q = auxiliary_turbine_engaged ({q.name}):")
    print(f"     P ∨ Q  = {b_or(p, q).name} (Designated={is_designated(b_or(p, q))})")
    print(f"     ¬P     = {b_neg(p).name} (Designated={is_designated(b_neg(p))})")
    print(f"     Q      = {q.name} (Designated={is_designated(q)})")
    print("   Observation: As demonstrated by C.I. Lewis's derivation of Explosion, rejecting")
    print("   ex falso quodlibet while retaining Disjunction Introduction requires rejecting")
    print("   Disjunctive Syllogism when P is overdetermined (Both).")


if __name__ == "__main__":
    main()
