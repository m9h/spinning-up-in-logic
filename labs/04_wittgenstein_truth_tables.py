#!/usr/bin/env python3
"""
Unit 04 (Week 5): Truth-Functional Valuations & Wittgenstein's Joint-Denial Operator
Primary Text: Ludwig Wittgenstein, Tractatus Logico-Philosophicus (1921), Props 4.31, 4.442, 4.46-4.466, 5.15 & 5.502

1. Constructs truth-functional matrices and classifies molecular formulas into:
     - Tautology (devoid of empirical content; true across all truth-possibilities, Prop. 4.46)
     - Contingency (determinate empirical sense; true in a proper subset of possibilities)
     - Contradiction (false across all truth-possibilities, Prop. 4.46)
2. Verifies functional completeness of Wittgenstein's joint-denial operator N(...) (Prop. 5.502).
"""

import itertools
from typing import Callable


def N(*args: bool) -> bool:
    """Wittgenstein's joint negation N(ξ): True iff ALL arguments are False."""
    return not any(args)


def classify_table(name: str, vars_: list[str], fn: Callable[..., bool]) -> None:
    print(f"\nFormula: {name}")
    header = " | ".join(vars_) + " || Value"
    print("  " + header)
    print("  " + "-" * len(header))
    results = []
    for row in itertools.product([True, False], repeat=len(vars_)):
        val = fn(*row)
        results.append(val)
        row_str = " | ".join("T" if b else "F" for b in row)
        print(f"  {row_str} ||   {'T' if val else 'F'}")

    if all(results):
        verdict = "TAUTOLOGY (Tractatus 4.461: unconditionally true; 'says nothing')"
    elif not any(results):
        verdict = "CONTRADICTION (Tractatus 4.461: unconditionally false; 'says nothing')"
    else:
        prob = sum(results) / len(results)
        verdict = f"CONTINGENCY (Tractatus 5.15: logical probability = {prob:.2f})"
    print(f"  -> {verdict}")


def main() -> None:
    print("=== Unit 04: Wittgenstein's Truth-Function Calculus (Tractatus 4.31-5.502) ===")

    # 1. Law of Excluded Middle: p v ~p
    classify_table("p ∨ ¬p", ["p"], lambda p: p or (not p))

    # 2. Modus Ponens as a conditional: ((p -> q) & p) -> q
    classify_table("((p → q) ∧ p) → q", ["p", "q"],
                   lambda p, q: (not ((not p or q) and p)) or q)

    # 3. Affirming the Consequent (Contingency rather than tautology)
    classify_table("((p → q) ∧ q) → p  [Affirming the Consequent]", ["p", "q"],
                   lambda p, q: (not ((not p or q) and q)) or p)

    # 4. Contradiction: p & ~p
    classify_table("p ∧ ¬p", ["p"], lambda p: p and (not p))

    print("\n=== Functional Completeness of Wittgenstein's Operator N(...) (Tractatus 5.502) ===")
    # Express ~p, p v q, p & q, p -> q solely in terms of N:
    n_not = lambda p: N(p)
    n_or = lambda p, q: N(N(p, q))
    n_and = lambda p, q: N(N(p), N(q))
    n_imp = lambda p, q: n_or(n_not(p), q)

    for p, q in itertools.product([True, False], repeat=2):
        assert n_not(p) == (not p)
        assert n_or(p, q) == (p or q)
        assert n_and(p, q) == (p and q)
        assert n_imp(p, q) == ((not p) or q)
    print("  Verified: ¬, ∨, ∧, and → are truth-functionally definable from N(...) alone.")

    print("\n=== Computational Complexity of Truth-Table Enumeration (2^n Valuations) ===")
    for n in [2, 10, 30, 100]:
        print(f"  {n:3d} atomic propositions -> 2^{n:<3d} = {2**n:,} valuation rows")
    print("  Exponential growth motivates formal proof calculi such as Gentzen's Natural Deduction (Unit 05, Week 6).")


if __name__ == "__main__":
    main()
