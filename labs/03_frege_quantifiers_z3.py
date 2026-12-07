#!/usr/bin/env python3
"""
Unit 03 (Weeks 3-4): Frege's Quantifiers & Sense/Reference in Z3 (+ TPTP/Vampire)
Primary Texts: Frege, Begriffsschrift (1879); "On Sense and Reference" (1892)

Before learning Gentzen/Lean proof syntax, Z3 lets us explore Frege's breakthroughs
directly:
  1. Multiple generality: (exists y. forall x. R(x,y)) |= (forall x. exists y. R(x,y)),
     and why the converse fails.
  2. Russell's Barber puzzle (foreshadowing Russell's 1902 letter to Frege!).
  3. Identity & oblique contexts ("On Sense and Reference"): why Leibniz's Law works
     extensionally (Hesperus = Phosphorus) and what happens intensionally.
"""

import shutil
import subprocess
import tempfile
import z3


def demo_multiple_generality() -> None:
    print("=== 1. Frege's Multiple Generality: Quantifier Order Matters ===")
    Person = z3.DeclareSort("Person")
    Loves = z3.Function("Loves", Person, Person, z3.BoolSort())
    x, y = z3.Consts("x y", Person)

    exists_forall = z3.Exists([y], z3.ForAll([x], Loves(x, y)))
    forall_exists = z3.ForAll([x], z3.Exists([y], Loves(x, y)))

    # Direction 1: (∃y ∀x Loves(x,y)) -> (∀x ∃y Loves(x,y))
    s1 = z3.Solver()
    s1.add(exists_forall)
    s1.add(z3.Not(forall_exists))
    print(f"  Can (∃y ∀x Loves(x,y)) be true while (∀x ∃y Loves(x,y)) is false? {s1.check()}")
    print("    -> unsat means the implication is VALID!")

    # Direction 2: Converse on a concrete 2-person universe {Alice, Bob}
    s2 = z3.Solver()
    Alice, Bob = z3.Consts("Alice Bob", Person)
    s2.add(Alice != Bob)
    s2.add(z3.ForAll([x], z3.Or(x == Alice, x == Bob)))
    s2.add(forall_exists)
    s2.add(z3.Not(exists_forall))
    print(f"  Can everyone love someone without there being ONE person loved by all? {s2.check()}")
    if s2.check() == z3.sat:
        m = s2.model()
        print("    -> sat! Z3 found a countermodel where Alice & Bob love different people:")
        for a, name_a in [(Alice, "Alice"), (Bob, "Bob")]:
            for b, name_b in [(Alice, "Alice"), (Bob, "Bob")]:
                print(f"       Loves({name_a}, {name_b}) = {m.evaluate(Loves(a, b))}")


def demo_barber_paradox() -> None:
    print("\n=== 2. The Barber Paradox (Foreshadowing Frege's Basic Law V Crisis) ===")
    Villager = z3.DeclareSort("Villager")
    Shaves = z3.Function("Shaves", Villager, Villager, z3.BoolSort())
    barber, x = z3.Consts("barber x", Villager)

    s = z3.Solver()
    s.add(z3.ForAll([x], Shaves(barber, x) == z3.Not(Shaves(x, x))))
    print(f"  Does such a barber exist in First-Order Logic? {s.check()}")
    print("    -> unsat! In 1902 Russell applied this exact diagonal pattern to Frege's classes.")


def demo_sense_and_reference() -> None:
    print("\n=== 3. Frege's 'On Sense and Reference' (1892): Extensional vs. Oblique ===")
    Body = z3.DeclareSort("HeavenlyBody")
    hesperus, phosphorus = z3.Consts("hesperus phosphorus", Body)
    IlluminatedBySun = z3.Function("IlluminatedBySun", Body, z3.BoolSort())

    s = z3.Solver()
    s.add(hesperus == phosphorus)
    s.add(IlluminatedBySun(hesperus))
    s.add(z3.Not(IlluminatedBySun(phosphorus)))
    print(f"  Extensional context (Hesperus = Phosphorus & Illuminated(H) & ~Illuminated(P)): {s.check()}")
    print("    -> unsat (Leibniz's Law holds for Reference / Bedeutung!).")
    print("    -> Seminar question: Why does 'Ancients believed Hesperus = Hesperus' stay true")
    print("       while 'Ancients believed Hesperus = Phosphorus' fails? Because belief shifts")
    print("       the referent from the planet Venus to the *Sense* (Sinn)!")


def demo_tptp_vampire() -> None:
    tptp = """% Socrates syllogism in TPTP FOF syntax (for Vampire)
fof(all_men_mortal, axiom, ![X]: (man(X) => mortal(X))).
fof(socrates_man, axiom, man(socrates)).
fof(socrates_mortal, conjecture, mortal(socrates)).
"""
    vampire = shutil.which("vampire")
    if vampire:
        print("\n=== Bonus: Running Vampire First-Order ATP on TPTP ===")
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
