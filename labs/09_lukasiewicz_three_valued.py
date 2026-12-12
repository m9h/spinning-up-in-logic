#!/usr/bin/env python3
"""
Unit 09 (Week 11): Future Contingents & Łukasiewicz's Three-Valued Matrix Logic (Ł3)
Primary Texts: Aristotle, De Interpretatione Ch. 9; Jan Łukasiewicz (1920 / 1922)

Compares three-valued semantic valuations {1 (True), 1/2 (Indeterminate), 0 (False)} across:
  - Łukasiewicz's Ł3 (where 1/2 -> 1/2 = 1)
  - Kleene's strong three-valued matrix K3 (where 1/2 -> 1/2 = 1/2, defined as ~p v q)

Evaluates the behavior of Excluded Middle, Non-Contradiction, Self-Implication, and
Double Negation under indeterminate assignments (p = 1/2).
"""

from fractions import Fraction

VALS = [Fraction(1, 1), Fraction(1, 2), Fraction(0, 1)]
LABELS = {Fraction(1, 1): " 1 ", Fraction(1, 2): "1/2", Fraction(0, 1): " 0 "}


def l_neg(p: Fraction) -> Fraction:
    return 1 - p


def l_and(p: Fraction, q: Fraction) -> Fraction:
    return min(p, q)


def l_or(p: Fraction, q: Fraction) -> Fraction:
    return max(p, q)


def l_imp(p: Fraction, q: Fraction) -> Fraction:
    """Łukasiewicz implication: min(1, 1 - p + q)."""
    return min(Fraction(1, 1), 1 - p + q)


def k3_imp(p: Fraction, q: Fraction) -> Fraction:
    """Kleene strong K3 material implication: ~p v q."""
    return l_or(l_neg(p), q)


def print_matrix(title: str, fn) -> None:
    print(f"\n{title}")
    print("  p \\ q |  1   1/2   0 ")
    print("  ------+--------------")
    for p in VALS:
        row = "  ".join(LABELS[fn(p, q)] for q in VALS)
        print(f"   {LABELS[p]}  | {row}")


def main() -> None:
    print("=== Unit 09: Łukasiewicz's Three-Valued Logic (Ł3) vs. Kleene (K3) ===")
    print_matrix("Łukasiewicz Implication (p →_Ł q = min(1, 1 - p + q)):", l_imp)
    print_matrix("Kleene Material Implication (¬p ∨ q):", k3_imp)

    print("\n=== Evaluating Classical Principles Under Indeterminacy (p = 1/2) ===")
    laws = [
        ("Excluded Middle:       p ∨ ¬p",       lambda p: l_or(p, l_neg(p))),
        ("Non-Contradiction:    ¬(p ∧ ¬p)",     lambda p: l_neg(l_and(p, l_neg(p)))),
        ("Ł3 Self-Implication:   p →_Ł p",      lambda p: l_imp(p, p)),
        ("K3 Self-Implication:   ¬p ∨ p",       lambda p: k3_imp(p, p)),
        ("Double Negation:       ¬¬p ↔_Ł p",    lambda p: min(l_imp(l_neg(l_neg(p)), p),
                                                              l_imp(p, l_neg(l_neg(p))))),
    ]
    for name, fn in laws:
        vals_str = ", ".join(f"{LABELS[v].strip()}->{LABELS[fn(v)].strip()}" for v in VALS)
        valid = all(fn(v) == 1 for v in VALS)
        status = "DESIGNATED (=1 universally)" if valid else "UNDESIGNATED at p = 1/2"
        print(f"  {name:35s} [{vals_str}]  -> {status}")

    print("\nTheoretical Observation:")
    print("  In Ł3, Excluded Middle (p ∨ ¬p) takes value 1/2 for indeterminate future")
    print("  contingents—addressing Łukasiewicz's critique of logical fatalism—whereas")
    print("  reflexive implication (p →_Ł p) remains universally designated (1).")


if __name__ == "__main__":
    main()
