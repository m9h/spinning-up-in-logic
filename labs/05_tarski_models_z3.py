#!/usr/bin/env python3
"""
Unit 05 (Week 7): Alfred Tarski — Models, Satisfaction, and Countermodels in Z3
Primary Text: Alfred Tarski, "The Semantic Conception of Truth" (1944)

Tarski separates syntactic provability (Gamma |- phi) from semantic entailment
(Gamma |= phi: every model M of Gamma is a model of phi).
By Gödel's Completeness Theorem for First-Order Logic, if Gamma does NOT prove phi,
there is a countermodel M where Gamma holds and phi fails!

Here Z3 acts as a Tarskian model synthesizer on finite universes.
"""

import z3


def demo_non_abelian_countermodel() -> None:
    print("=== 1. Synthesizing a Countermodel: Does Associativity + Identity Entail Commutativity? ===")
    print("  Object-language axioms (Monoid): associative op(x,y) with neutral element e.")
    print("  Conjecture: forall x y, op(x, y) = op(y, x)")

    # Ask Z3 for a 3-element universe {0, 1, 2} where the monoid axioms hold,
    # yet op(a, b) != op(b, a) for some a, b.
    elems = [0, 1, 2]
    U = z3.IntSort()
    op = z3.Function("op", U, U, U)
    e = z3.IntVal(0)

    s = z3.Solver()
    # Closure on {0, 1, 2}
    for x in elems:
        for y in elems:
            xv, yv = z3.IntVal(x), z3.IntVal(y)
            s.add(z3.Or([op(xv, yv) == z3.IntVal(z) for z in elems]))

    # Identity element 0
    for x in elems:
        xv = z3.IntVal(x)
        s.add(op(e, xv) == xv, op(xv, e) == xv)

    # Associativity
    for x in elems:
        for y in elems:
            for z in elems:
                xv, yv, zv = z3.IntVal(x), z3.IntVal(y), z3.IntVal(z)
                s.add(op(op(xv, yv), zv) == op(xv, op(yv, zv)))

    # Negation of commutativity: some pair doesn't commute!
    a, b = z3.Ints("a b")
    s.add(z3.Or([a == z3.IntVal(x) for x in elems]))
    s.add(z3.Or([b == z3.IntVal(x) for x in elems]))
    s.add(op(a, b) != op(b, a))

    if s.check() == z3.sat:
        m = s.model()
        print("  -> Z3 synthesized a 3-element Tarskian countermodel M:")
        print("     op | 0  1  2")
        print("     ---+--------")
        for x in elems:
            row = [str(m.evaluate(op(z3.IntVal(x), z3.IntVal(y)))) for y in elems]
            print(f"      {x} | " + "  ".join(row))
        print(f"     Witness: a = {m[a]}, b = {m[b]} -> op(a,b)={m.evaluate(op(m[a], m[b]))} != op(b,a)={m.evaluate(op(m[b], m[a]))}")
        print("  Conclusion: Monoid |=\\= Commutativity, so NO Gentzen proof can ever exist!")


def demo_object_vs_metalanguage() -> None:
    print("\n=== 2. Tarski's Convention T & Why Metalanguage != Object Language ===")
    print('  Convention T:  "Snow is white" is true  <->  snow is white.')
    print("  Notice how Python/Z3 mirrors Tarski's hierarchy:")
    print("    - Object language: Z3 AST expressions (`op(a, b) == op(b, a)`)")
    print("    - Metalanguage:    Python + `m.evaluate(...)` assigning True/False in model M")
    print("  Because `m.evaluate` lives in Python (metalanguage), the object language")
    print("  cannot refer to its own truth predicate—blocking the Liar Paradox!")


if __name__ == "__main__":
    demo_non_abelian_countermodel()
    demo_object_vs_metalanguage()
