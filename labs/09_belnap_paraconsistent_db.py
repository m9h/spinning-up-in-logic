#!/usr/bin/env python3
"""
Unit 09 (Weeks 13-14): Belnap's Four-Valued Database & Priest's Logic of Paradox
Primary Texts: Nuel Belnap, "How a Computer Should Think" (1977);
               Graham Priest, "The Logic of Paradox" (1979)

Simulates the exact scenario from Belnap (1977):
An automated database receives reports from multiple sensors/witnesses.
  - Sensor A reports:  reactor_cooling_ok = True
  - Sensor B reports:  reactor_cooling_ok = False
  - Sensor A reports:  grid_power_on      = True
  - (Nothing reported yet about `moon_made_of_cheese`!)

In Classical Logic, `reactor_cooling_ok & ~reactor_cooling_ok` triggers
EXPLOSION (ex falso quodlibet), making `moon_made_of_cheese` evaluate to TRUE!
In Belnap's 4-valued FDE {None, T, F, Both}, the contradiction stays quarantined!
"""

from enum import Enum


class B4(Enum):
    NONE = "None (neither told T nor F)"
    T = "T    (told True only)"
    F = "F    (told False only)"
    BOTH = "Both (contradiction: told T & F!)"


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
    return B4.F  # BOTH & NONE = F on the truth lattice!


def b_or(x: B4, y: B4) -> B4:
    if B4.T in (x, y):
        return B4.T
    if x == B4.F:
        return y
    if y == B4.F:
        return x
    if x == y:
        return x
    return B4.T  # BOTH | NONE = T on the truth lattice!


def is_designated(x: B4) -> bool:
    return x in (B4.T, B4.BOTH)


def main() -> None:
    print("=== Unit 09: Belnap's 'How a Computer Should Think' (1977) Simulator ===\n")
    db: dict[str, B4] = {
        "reactor_cooling_ok": B4.NONE,
        "grid_power_on": B4.NONE,
        "backup_valve_closed": B4.NONE,
        "moon_made_of_cheese": B4.NONE,
    }

    reports = [
        ("Sensor_1", "reactor_cooling_ok", True),
        ("Sensor_2", "reactor_cooling_ok", False),  # Contradicts Sensor_1!
        ("Sensor_1", "grid_power_on", True),
        ("Sensor_2", "backup_valve_closed", False),
    ]

    print("Ingesting sensor stream:")
    for src, key, val in reports:
        db[key] = merge_report(db[key], val)
        print(f"  [{src}] asserts {key} = {val}  -> DB[{key}] = {db[key].name}")

    print("\nCurrent 4-Valued Epistemic State of Database:")
    for k, v in db.items():
        print(f"  {k:22s} : {v.value}")

    print("\n--- Comparing Classical Engine vs. Belnap FDE Engine ---")
    contradiction_present = any(v == B4.BOTH for v in db.values())
    print(f"1. Query: `moon_made_of_cheese`")
    print(f"   - Classical DB (P & ~P |- Q) : {'TRUE (EXPLOSION!)' if contradiction_present else 'UNKNOWN'}")
    print(f"   - Belnap FDE DB              : {db['moon_made_of_cheese'].name} (Designated={is_designated(db['moon_made_of_cheese'])})")

    q_and = b_and(db["grid_power_on"], b_neg(db["backup_valve_closed"]))
    print(f"\n2. Query: `grid_power_on ∧ ¬backup_valve_closed`")
    print(f"   - Belnap FDE evaluates to    : {q_and.name} (Designated={is_designated(q_and)})")

    print("\n3. Why Disjunctive Syllogism (P ∨ Q, ¬P ⊢ Q) Must Also Be Dropped:")
    p = db["reactor_cooling_ok"]  # BOTH
    q = db["moon_made_of_cheese"]  # NONE
    print(f"   Let P = reactor_cooling_ok ({p.name}), Q = moon_made_of_cheese ({q.name}):")
    print(f"     P ∨ Q  = {b_or(p, q).name} (Designated={is_designated(b_or(p, q))})")
    print(f"     ¬P     = {b_neg(p).name} (Designated={is_designated(b_neg(p))})")
    print(f"     Yet Q  = {q.name} (Designated={is_designated(q)})!")
    print("   That is C.I. Lewis's exact proof of Explosion—blocking Explosion blocks DS on `Both`!")


if __name__ == "__main__":
    main()
