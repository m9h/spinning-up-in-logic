#!/usr/bin/env python3
"""
Unit 06 (Week 7): Tarskian Semantics — Model Theory, Satisfaction & Countermodels in Z3
Primary Text: Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944), §§3-4, 7-9

Tarski distinguishes syntactic derivability (Gamma |- phi) from semantic consequence
(Gamma |= phi: every structure M satisfying Gamma also satisfies phi).
By Soundness and Completeness of First-Order Logic, demonstrating semantic independence
(Gamma |=/= phi) suffices to establish syntactic unprovability (Gamma |-/ phi) via
construction of a countermodel M in which Gamma holds and phi fails.

This module utilizes Z3 to synthesize finite Tarskian countermodels.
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

    # Negation of commutativity: existence of non-commuting elements
    a, b = z3.Ints("a b")
    s.add(z3.Or([a == z3.IntVal(x) for x in elems]))
    s.add(z3.Or([b == z3.IntVal(x) for x in elems]))
    s.add(op(a, b) != op(b, a))

    if s.check() == z3.sat:
        m = s.model()
        print("  -> Z3 synthesized a three-element Tarskian countermodel M:")
        print("     op | 0  1  2")
        print("     ---+--------")
        for x in elems:
            row = [str(m.evaluate(op(z3.IntVal(x), z3.IntVal(y)))) for y in elems]
            print(f"      {x} | " + "  ".join(row))
        print(f"     Non-commuting witness: a = {m[a]}, b = {m[b]} -> op(a,b)={m.evaluate(op(m[a], m[b]))} != op(b,a)={m.evaluate(op(m[b], m[a]))}")
        print("  Metatheoretic conclusion: Monoid |=/= Commutativity; by Soundness, commutativity is unprovable from the monoid axioms.")


def demo_object_vs_metalanguage() -> None:
    print("\n=== 2. Tarski's Convention T & the Object-Language / Metalanguage Hierarchy ===")
    print('  Convention T:  "Snow is white" is true  <->  snow is white.')
    print("  Structural correspondence in Python/Z3:")
    print("    - Object language: Uninterpreted Z3 AST formulas (`op(a, b) == op(b, a)`)")
    print("    - Metalanguage:    Python semantic evaluation (`m.evaluate(...)`) over structure M")
    print("  Stratifying `m.evaluate` within the metalanguage prevents semantic closure in the")
    print("  object language, thereby precluding self-referential antinomies such as the Liar.")


if __name__ == "__main__":
    demo_non_abelian_countermodel()
    demo_object_vs_metalanguage()
