#!/usr/bin/env python3
"""
Unit 03 (Weeks 3-4): Fregean Polyadic Quantification & Sense/Reference in Z3 (+ TPTP/Vampire)
Primary Texts: Gottlob Frege, Begriffsschrift (1879); "On Sense and Reference" (1892)

Examines three foundational contributions of Frege's quantification theory and semantics
using SMT decision procedures:
  1. Multiple generality: (exists y. forall x. R(x,y)) |= (forall x. exists y. R(x,y)),
     together with finite countermodel construction demonstrating failure of the converse.
  2. Russell's Barber antinomy (illustrating the diagonal inconsistency underlying Russell's
     1902 refutation of Basic Law V).
  3. Identity and referential opacity ("On Sense and Reference"): extensional validity of
     substitutivity of identicals (Leibniz's Law) versus intensional contexts.
"""

import shutil
import subprocess
import tempfile
import z3


def demo_multiple_generality() -> None:
    print("=== 1. Polyadic Quantification: Scope and Quantifier Alternation ===")
    Person = z3.DeclareSort("Person")
    Rel = z3.Function("R", Person, Person, z3.BoolSort())
    x, y = z3.Consts("x y", Person)

    exists_forall = z3.Exists([y], z3.ForAll([x], Rel(x, y)))
    forall_exists = z3.ForAll([x], z3.Exists([y], Rel(x, y)))

    # Direction 1: (∃y ∀x R(x,y)) -> (∀x ∃y R(x,y))
    s1 = z3.Solver()
    s1.add(exists_forall)
    s1.add(z3.Not(forall_exists))
    print(f"  Satisfiability of (∃y ∀x R(x,y)) ∧ ¬(∀x ∃y R(x,y)): {s1.check()}")
    print("    -> unsat confirms universal validity of the implication.")

    # Direction 2: Converse over a two-element domain {a, b}
    s2 = z3.Solver()
    a_elem, b_elem = z3.Consts("a b", Person)
    s2.add(a_elem != b_elem)
    s2.add(z3.ForAll([x], z3.Or(x == a_elem, x == b_elem)))
    s2.add(forall_exists)
    s2.add(z3.Not(exists_forall))
    print(f"  Satisfiability of (∀x ∃y R(x,y)) ∧ ¬(∃y ∀x R(x,y)): {s2.check()}")
    if s2.check() == z3.sat:
        m = s2.model()
        print("    -> sat: Z3 synthesized a countermodel refuting the converse:")
        for a, name_a in [(a_elem, "a"), (b_elem, "b")]:
            for b, name_b in [(a_elem, "a"), (b_elem, "b")]:
                print(f"       R({name_a}, {name_b}) = {m.evaluate(Rel(a, b))}")


def demo_barber_paradox() -> None:
    print("\n=== 2. Diagonal Inconsistency: The Barber Antinomy & Basic Law V ===")
    Villager = z3.DeclareSort("Villager")
    Shaves = z3.Function("Shaves", Villager, Villager, z3.BoolSort())
    barber, x = z3.Consts("barber x", Villager)

    s = z3.Solver()
    s.add(z3.ForAll([x], Shaves(barber, x) == z3.Not(Shaves(x, x))))
    print(f"  Satisfiability of ∃b ∀x (Shaves(b, x) ↔ ¬Shaves(x, x)): {s.check()}")
    print("    -> unsat: first-order diagonalization precludes existence of such a witness,")
    print("       paralleling Russell's 1902 contradiction in Frege's unrestricted comprehension.")


def demo_sense_and_reference() -> None:
    print("\n=== 3. Frege's 'On Sense and Reference' (1892): Extensionality vs. Intensionality ===")
    Body = z3.DeclareSort("HeavenlyBody")
    hesperus, phosphorus = z3.Consts("hesperus phosphorus", Body)
    IlluminatedBySun = z3.Function("IlluminatedBySun", Body, z3.BoolSort())

    s = z3.Solver()
    s.add(hesperus == phosphorus)
    s.add(IlluminatedBySun(hesperus))
    s.add(z3.Not(IlluminatedBySun(phosphorus)))
    print(f"  Extensional context (Hesperus = Phosphorus ∧ P(Hesperus) ∧ ¬P(Phosphorus)): {s.check()}")
    print("    -> unsat: substitutivity of coreferential terms (Leibniz's Law) holds extensionally.")
    print("    -> Semantic analysis: Within propositional attitude reports ('S believes that")
    print("       Hesperus = Phosphorus'), expressions shift from their customary Bedeutung")
    print("       (Venus) to their indirect referent—namely, their customary Sinn (mode of presentation).")


def demo_tptp_vampire() -> None:
    tptp = """% First-order instantiation inference in TPTP FOF syntax (for Vampire)
fof(all_men_mortal, axiom, ![X]: (man(X) => mortal(X))).
fof(socrates_man, axiom, man(socrates)).
fof(socrates_mortal, conjecture, mortal(socrates)).
"""
    vampire = shutil.which("vampire")
    if vampire:
        print("\n=== Supplementary: First-Order Superposition Refutation via Vampire (TPTP) ===")
        with tempfile.NamedTemporaryFile("w", suffix=".p", delete=True) as f:
            f.write(tptp)
            f.flush()
            proc = subprocess.run([vampire, f.name], capture_output=True, text=True)
        for line in proc.stdout.splitlines():
            if "Termination reason" in line or "Refutation" in line:
                print(f"  Vampire: {line}")


if __name__ == "__main__":
    demo_multiple_generality()
    demo_barber_paradox()
    demo_sense_and_reference()
    demo_tptp_vampire()
