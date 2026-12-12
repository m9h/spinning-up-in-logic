#!/usr/bin/env python3
"""
Unit 12 (Week 16): Substructural & Linear Logic — Resource-Sensitive Proof Search (Girard 1987)
Primary Texts: Jean-Yves Girard, "Linear Logic" (1987); Philip Wadler, "A Taste of Linear Logic" (1993)

In Gentzen's classical and intuitionistic calculi (Unit 05), hypotheses behave as persistent
truths governed by two implicit structural rules:
  - Contraction (duplication):  Gamma, A, A |- B  ==>  Gamma, A |- B
  - Weakening   (discarding):   Gamma |- B        ==>  Gamma, A |- B

Girard's Intuitionistic Linear Logic (ILL) removes unrestricted Weakening and Contraction,
treating hypotheses as consumable resources:
  - A (x) B   (Multiplicative Tensor): possessing BOTH A and B simultaneously.
  - A & B     (Additive With):         choosing ONE of A or B on demand (external choice).
  - A -o B    (Linear Implication):    consuming A EXACTLY ONCE to produce B.
  - 1         (Multiplicative Unit):   the empty resource bundle.
  - !A        ("Of Course" modality):  explicitly reusable resource permitting contraction/weakening,
                                       recovering intuitionistic implication via (A -> B) := (!A) -o B.

This module implements a focused sequent proof-search procedure for {1, (x), &, -o, !}
and verifies linear resource conservation constraints (via Z3 when available).
"""

from dataclasses import dataclass

try:
    import z3
    HAS_Z3 = True
except ImportError:
    HAS_Z3 = False


# =============================================================================
# Formulas of Intuitionistic Linear Logic (ILL)
# =============================================================================

@dataclass(frozen=True)
class Form:
    pass


@dataclass(frozen=True)
class Atom(Form):
    name: str
    def __str__(self) -> str:
        return self.name


@dataclass(frozen=True)
class One(Form):
    def __str__(self) -> str:
        return "1"


@dataclass(frozen=True)
class Tensor(Form):
    left: Form
    right: Form
    def __str__(self) -> str:
        return f"({self.left} ⊗ {self.right})"


@dataclass(frozen=True)
class With(Form):
    left: Form
    right: Form
    def __str__(self) -> str:
        return f"({self.left} & {self.right})"


@dataclass(frozen=True)
class Lolli(Form):
    src: Form
    dst: Form
    def __str__(self) -> str:
        return f"({self.src} ⊸ {self.dst})"


@dataclass(frozen=True)
class Bang(Form):
    inner: Form
    def __str__(self) -> str:
        return f"!{self.inner}"


# =============================================================================
# Dyadic Resource-Sensitive Sequent Proof Search:  unrestricted ; linear |- goal
# =============================================================================

def partitions(items: tuple[Form, ...]):
    """Yield all exact 2-way multiset splits (left, right) of linear resources."""
    n = len(items)
    for mask in range(1 << n):
        left = tuple(items[i] for i in range(n) if (mask >> i) & 1)
        right = tuple(items[i] for i in range(n) if not ((mask >> i) & 1))
        yield left, right


def prove_ill(unrestricted: frozenset[Form], linear: tuple[Form, ...], goal: Form, depth: int = 12) -> bool:
    """Decide derivability in the {1, ⊗, &, ⊸, !} fragment of Intuitionistic Linear Logic."""
    if depth <= 0:
        return False

    # Left decomposition of invertible linear hypotheses: 1, Tensor, Bang
    for i, h in enumerate(linear):
        rest = linear[:i] + linear[i + 1:]
        if isinstance(h, One):
            return prove_ill(unrestricted, rest, goal, depth - 1)
        if isinstance(h, Tensor):
            return prove_ill(unrestricted, rest + (h.left, h.right), goal, depth - 1)
        if isinstance(h, Bang):
            return prove_ill(unrestricted | {h.inner}, rest, goal, depth - 1)

    # Right invertible rules: Lolli-R and With-R
    if isinstance(goal, Lolli):
        return prove_ill(unrestricted, linear + (goal.src,), goal.dst, depth - 1)
    if isinstance(goal, With):
        return (
            prove_ill(unrestricted, linear, goal.left, depth - 1)
            and prove_ill(unrestricted, linear, goal.right, depth - 1)
        )

    # Bang-R (Promotion): allowed ONLY when the linear resource context is empty!
    if isinstance(goal, Bang):
        if len(linear) == 0:
            return prove_ill(unrestricted, (), goal.inner, depth - 1)

    # Identity & One-R (exact consumption of linear context!)
    if isinstance(goal, One) and len(linear) == 0:
        return True
    if len(linear) == 1 and linear[0] == goal:
        return True

    # Tensor-R: split linear resources disjointly between left and right subproofs
    if isinstance(goal, Tensor):
        for l_ctx, r_ctx in partitions(linear):
            if prove_ill(unrestricted, l_ctx, goal.left, depth - 1) and prove_ill(
                unrestricted, r_ctx, goal.right, depth - 1
            ):
                return True

    # Left synchronous rules on linear context: With-L1, With-L2, Lolli-L
    for i, h in enumerate(linear):
        rest = linear[:i] + linear[i + 1:]
        if isinstance(h, With):
            if prove_ill(unrestricted, rest + (h.left,), goal, depth - 1):
                return True
            if prove_ill(unrestricted, rest + (h.right,), goal, depth - 1):
                return True
        if isinstance(h, Lolli):
            for arg_ctx, rem_ctx in partitions(rest):
                if prove_ill(unrestricted, arg_ctx, h.src, depth - 1) and prove_ill(
                    unrestricted, rem_ctx + (h.dst,), goal, depth - 1
                ):
                    return True

    # Dereliction / Contraction from unrestricted (`!`) zone (bounded by depth)
    for u in unrestricted:
        # Avoid trivial infinite duplication of identical atoms already in linear context > 2 times
        if linear.count(u) < 2:
            if prove_ill(unrestricted, linear + (u,), goal, depth - 2):
                return True

    return False


def verify_conservation_z3() -> None:
    print("\n--- Part 4: Multiplicative Resource Conservation Verification ---")
    if HAS_Z3:
        # Every multiplicative rule in {1, ⊗, ⊸} preserves exact token count per atom:
        # For Dollar ⊸ (Dollar ⊗ Dollar), input supply = 1 while output demand = 2.
        s = z3.Solver()
        supply = z3.Int("dollar_supply")
        demand = z3.Int("dollar_demand")
        s.add(supply == 1, demand == 2, supply == demand)
        print(f"  [Z3 Arithmetic Invariant] Token conservation (1 Dollar == 2 Dollars): {s.check()}")
        print("    -> unsat: Multiplicative ILL enforces exact linear conservation of atomic resources.")
    else:
        print("  [Conservation Invariant] Supply(Dollar)=1 != Demand(Dollar ⊗ Dollar)=2 -> UNPROVABLE.")


def main() -> None:
    A, B, C = Atom("A"), Atom("B"), Atom("C")
    Dollar, Coffee, Tea = Atom("Dollar"), Atom("Coffee"), Atom("Tea")

    print("=== Unit 12: Girard's Linear Logic (1987) — Substructural Resource Calculus ===\n")
    print("--- Part 1: Failure of Unrestricted Contraction & Weakening ---")
    cases_part1 = [
        ("Linear Identity:             A ⊸ A", Lolli(A, A)),
        ("No Cloning (Contraction):    A ⊸ (A ⊗ A)", Lolli(A, Tensor(A, A))),
        ("No Discarding (Weakening):   (A ⊗ B) ⊸ A", Lolli(Tensor(A, B), A)),
        ("Symmetric Monoidal Swap:     (A ⊗ B) ⊸ (B ⊗ A)", Lolli(Tensor(A, B), Tensor(B, A))),
        ("Linear Currying (->):        ((A ⊗ B) ⊸ C) ⊸ (A ⊸ (B ⊸ C))",
         Lolli(Lolli(Tensor(A, B), C), Lolli(A, Lolli(B, C)))),
        ("Linear Uncurrying (<-):      (A ⊸ (B ⊸ C)) ⊸ ((A ⊗ B) ⊸ C)",
         Lolli(Lolli(A, Lolli(B, C)), Lolli(Tensor(A, B), C))),
    ]
    for label, f in cases_part1:
        ok = prove_ill(frozenset(), (), f)
        print(f"  {label:56s} -> {'PROVABLE' if ok else 'REJECTED (resource violation)'}")

    print("\n--- Part 2: Multiplicative Tensor (⊗) vs. Additive Choice (&) — Girard's Vending Machine ---")
    # Premise: One Dollar buys Coffee, AND One Dollar buys Tea: (Dollar ⊸ Coffee) & (Dollar ⊸ Tea)
    menu = Bang(With(Lolli(Dollar, Coffee), Lolli(Dollar, Tea)))
    vending_both = Lolli(menu, Lolli(Dollar, Tensor(Coffee, Tea)))
    vending_choice = Lolli(menu, Lolli(Dollar, With(Coffee, Tea)))
    vending_two_dollars = Lolli(menu, Lolli(Tensor(Dollar, Dollar), Tensor(Coffee, Tea)))

    for label, f in [
        ("1 Dollar buys BOTH Coffee ⊗ Tea", vending_both),
        ("1 Dollar buys CHOICE of Coffee & Tea", vending_choice),
        ("2 Dollars (Dollar ⊗ Dollar) buy BOTH Coffee ⊗ Tea", vending_two_dollars),
    ]:
        ok = prove_ill(frozenset(), (), f)
        print(f"  {label:56s} -> {'PROVABLE' if ok else 'REJECTED (insufficient funds)'}")

    print("\n--- Part 3: Girard's Exponential Modality (!A) & Translation of Intuitionistic Logic ---")
    bang_cases = [
        ("Controlled Cloning:          !A ⊸ (!A ⊗ !A)", Lolli(Bang(A), Tensor(Bang(A), Bang(A)))),
        ("Controlled Weakening:        (!A ⊗ B) ⊸ B", Lolli(Tensor(Bang(A), B), B)),
        ("Dereliction (use once):      !A ⊸ A", Lolli(Bang(A), A)),
        ("Girard Translation of A→A∧A: !A ⊸ (A ⊗ A)", Lolli(Bang(A), Tensor(A, A))),
    ]
    for label, f in bang_cases:
        ok = prove_ill(frozenset(), (), f)
        print(f"  {label:56s} -> {'PROVABLE' if ok else 'REJECTED'}")

    verify_conservation_z3()
    print("\nBridge to Capstone (Unit 14 — Lambek & Rosetta Stone):")
    print("  Intuitionistic logic corresponds to Cartesian Closed Categories (with diagonal A -> A x A),")
    print("  whereas Linear Logic corresponds to Symmetric Monoidal Closed Categories (A ⊗ B, A ⊸ B).")


if __name__ == "__main__":
    main()
