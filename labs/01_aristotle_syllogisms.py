#!/usr/bin/env python3
"""
Unit 01 (Week 1): Aristotelian Categorical Syllogistic vs. Modern Empty-Domain Semantics
Primary Texts: Aristotle, Prior Analytics I.1-6; Sextus Empiricus, Outlines II.134-167

Exhaustively evaluates all 256 categorical syllogistic moods (4^3 x 4 figures)
across all subset interpretations over a three-element domain {0, 1, 2}.
Demonstrates:
  1. The 15 moods valid when empty term extensions are permitted (modern predicate logic).
  2. The 9 additional existential-import moods (Barbari, Darapti, Celaront, etc.)
     valid strictly when all term extensions (S, M, P) are presupposed non-empty.
"""

import itertools

# Medieval mnemonic names for the 24 traditionally valid moods
TRADITIONAL_NAMES = {
    ("A", "A", "A", 1): "Barbara",   ("E", "A", "E", 1): "Celarent",
    ("A", "I", "I", 1): "Darii",     ("E", "I", "O", 1): "Ferio",
    ("A", "A", "I", 1): "Barbari*",  ("E", "A", "O", 1): "Celaront*",
    ("E", "A", "E", 2): "Cesare",    ("A", "E", "E", 2): "Camestres",
    ("E", "I", "O", 2): "Festino",   ("A", "O", "O", 2): "Baroco",
    ("E", "A", "O", 2): "Cesaro*",   ("A", "E", "O", 2): "Camestrop*",
    ("A", "A", "I", 3): "Darapti*",  ("I", "A", "I", 3): "Disamis",
    ("A", "I", "I", 3): "Datisi",    ("E", "A", "O", 3): "Felapton*",
    ("O", "A", "O", 3): "Bocardo",   ("E", "I", "O", 3): "Ferison",
    ("A", "A", "I", 4): "Bramantip*",("A", "E", "E", 4): "Camenes",
    ("I", "A", "I", 4): "Dimaris",   ("E", "A", "O", 4): "Fesapo*",
    ("E", "I", "O", 4): "Fresison",  ("A", "E", "O", 4): "Camenop*",
}


def eval_categorical(kind: str, X: set[int], Y: set[int]) -> bool:
    """Evaluate A/E/I/O categorical statements on finite sets X, Y."""
    if kind == "A":  # All X are Y
        return X.issubset(Y)
    if kind == "E":  # No X are Y
        return X.isdisjoint(Y)
    if kind == "I":  # Some X are Y
        return not X.isdisjoint(Y)
    if kind == "O":  # Some X are not Y
        return not X.issubset(Y)
    raise ValueError(kind)


def figure_terms(figure: int, S: set[int], M: set[int], P: set[int]):
    """Return ((MajorSubj, MajorPred), (MinorSubj, MinorPred)) for Figures 1-4."""
    if figure == 1:
        return (M, P), (S, M)
    if figure == 2:
        return (P, M), (S, M)
    if figure == 3:
        return (M, P), (M, S)
    if figure == 4:
        return (P, M), (M, S)
    raise ValueError(figure)


def all_subsets(domain: list[int]) -> list[set[int]]:
    out = []
    for r in range(len(domain) + 1):
        for comb in itertools.combinations(domain, r):
            out.append(set(comb))
    return out


def check_mood(maj: str, min_: str, conc: str, fig: int, non_empty: bool) -> bool:
    subsets = all_subsets([0, 1, 2])
    if non_empty:
        subsets = [s for s in subsets if len(s) > 0]
    for S, M, P in itertools.product(subsets, repeat=3):
        (m1, m2), (n1, n2) = figure_terms(fig, S, M, P)
        if eval_categorical(maj, m1, m2) and eval_categorical(min_, n1, n2):
            if not eval_categorical(conc, S, P):
                return False
    return True


def main() -> None:
    forms = ["A", "E", "I", "O"]
    modern_valid = []
    aristotelian_only = []

    for fig in [1, 2, 3, 4]:
        for maj, min_, conc in itertools.product(forms, repeat=3):
            v_mod = check_mood(maj, min_, conc, fig, non_empty=False)
            v_ari = check_mood(maj, min_, conc, fig, non_empty=True)
            key = (maj, min_, conc, fig)
            if v_mod:
                modern_valid.append(key)
            elif v_ari:
                aristotelian_only.append(key)

    print("=== Unit 01: Exhaustive Evaluation of All 256 Categorical Syllogistic Moods ===\n")
    print(f"1. Valid with empty term extensions permitted: {len(modern_valid)} moods")
    for maj, min_, conc, fig in modern_valid:
        name = TRADITIONAL_NAMES.get((maj, min_, conc, fig), "")
        print(f"   {maj}{min_}{conc}-{fig}  ({name})")

    print(f"\n2. Additional valid moods under non-empty term extensions (S, M, P non-empty): {len(aristotelian_only)} moods")
    for maj, min_, conc, fig in aristotelian_only:
        name = TRADITIONAL_NAMES.get((maj, min_, conc, fig), "")
        print(f"   {maj}{min_}{conc}-{fig}  ({name})")

    print("\nTheoretical Observation:")
    print("  'Darapti' (All M are P; All M are S |- Some S are P) holds under non-empty")
    print("  term extensions, yet fails when empty extensions are permitted: in contemporary")
    print("  predicate logic, universal premises (∀x(Mx → Px)) are vacuously satisfied")
    print("  whenever M denotes the empty set.")


if __name__ == "__main__":
    main()
