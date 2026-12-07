#!/usr/bin/env python3
"""
Unit 08 (Weeks 11-12): Modal Logic & Kripke Possible Worlds Explorer (with Z3)
Primary Texts: C.I. Lewis (1918) Ch. V; Ruth Barcan Marcus (1961); Saul Kripke (1963)

Visual companion: Ross Kirsling's Modal Logic Playground -> https://rkirsling.github.io/modallogic/

Here we use Z3 to search for Kripke countermodels (W, R, V) of specified sizes.
The examples illustrate these general results:
  1. Axiom K:  [](P -> Q) -> ([]P -> []Q) holds on ALL Kripke frames.
  2. Axiom T:  []P -> P fails without Reflexivity (and holds with it!).
  3. Axiom 4:  []P -> [][]P fails without Transitivity (and holds with it!).
  4. Axiom B:  P -> []<>P fails without Symmetry (and holds with it!).
"""

import z3


def find_kripke_countermodel(
    name: str,
    num_worlds: int,
    build_negated_formula,
    frame_condition=None,
) -> None:
    worlds = list(range(num_worlds))
    W = z3.IntSort()
    R = z3.Function("R", W, W, z3.BoolSort())
    P = z3.Function("P", W, z3.BoolSort())
    Q = z3.Function("Q", W, z3.BoolSort())

    def Box(prop_fn, w: int):
        wv = z3.IntVal(w)
        return z3.And([z3.Implies(R(wv, z3.IntVal(v)), prop_fn(v)) for v in worlds])

    def Dia(prop_fn, w: int):
        wv = z3.IntVal(w)
        return z3.Or([z3.And(R(wv, z3.IntVal(v)), prop_fn(v)) for v in worlds])

    s = z3.Solver()
    if frame_condition is not None:
        frame_condition(s, R, worlds)

    # Test at actual world w0 = 0
    s.add(build_negated_formula(0, P, Q, Box, Dia))

    print(f"\n--- {name} ---")
    result = s.check()
    if result == z3.unsat:
        print(f"  No countermodel at frame size {num_worlds}.")
    elif result == z3.unknown:
        print(f"  Search inconclusive: {s.reason_unknown()}")
    else:
        m = s.model()
        edges = [
            f"w{u}->w{v}"
            for u in worlds
            for v in worlds
            if z3.is_true(m.evaluate(R(z3.IntVal(u), z3.IntVal(v)), model_completion=True))
        ]
        p_true = [
            f"w{u}"
            for u in worlds
            if z3.is_true(m.evaluate(P(z3.IntVal(u)), model_completion=True))
        ]
        print(f"  COUNTERMODEL FOUND (frame size {num_worlds}, at w0):")
        print(f"    Accessibility R : {edges if edges else '(no arrows!)'}")
        print(f"    Worlds where P  : {p_true if p_true else '(nowhere!)'}")


def main() -> None:
    print("=== Unit 08: Kripke Possible-Worlds Semantics & Frame Correspondence ===")
    print("Tip: Draw each countermodel below at https://rkirsling.github.io/modallogic/")

    # 1. Axiom K: [](P -> Q) -> ([]P -> []Q)
    find_kripke_countermodel(
        "Axiom K: □(P → Q) → (□P → □Q) on arbitrary frames",
        num_worlds=2,
        build_negated_formula=lambda w0, P, Q, Box, Dia: z3.And(
            Box(lambda v: z3.Implies(P(z3.IntVal(v)), Q(z3.IntVal(v))), w0),
            Box(lambda v: P(z3.IntVal(v)), w0),
            z3.Not(Box(lambda v: Q(z3.IntVal(v)), w0)),
        ),
    )

    # 2. Axiom T: []P -> P (without vs. with reflexivity)
    neg_T = lambda w0, P, Q, Box, Dia: z3.And(
        Box(lambda v: P(z3.IntVal(v)), w0),
        z3.Not(P(z3.IntVal(w0))),
    )
    find_kripke_countermodel("Axiom T: □P → P (NO frame condition)", 1, neg_T)
    find_kripke_countermodel(
        "Axiom T: □P → P (WITH Reflexivity: ∀w, R(w,w))",
        2,
        neg_T,
        frame_condition=lambda s, R, ws: [s.add(R(z3.IntVal(w), z3.IntVal(w))) for w in ws],
    )

    # 3. Axiom 4: []P -> [][]P (without vs. with transitivity)
    neg_4 = lambda w0, P, Q, Box, Dia: z3.And(
        Box(lambda v: P(z3.IntVal(v)), w0),
        z3.Not(Box(lambda v: Box(lambda u: P(z3.IntVal(u)), v), w0)),
    )
    find_kripke_countermodel("Axiom 4: □P → □□P (NO frame condition)", 3, neg_4)
    find_kripke_countermodel(
        "Axiom 4: □P → □□P (WITH Transitivity)",
        3,
        neg_4,
        frame_condition=lambda s, R, ws: [
            s.add(z3.Implies(
                z3.And(R(z3.IntVal(u), z3.IntVal(v)), R(z3.IntVal(v), z3.IntVal(w))),
                R(z3.IntVal(u), z3.IntVal(w)),
            ))
            for u in ws for v in ws for w in ws
        ],
    )

    # 4. Axiom B: P -> []<>P (without vs. with symmetry)
    neg_B = lambda w0, P, Q, Box, Dia: z3.And(
        P(z3.IntVal(w0)),
        z3.Not(Box(lambda v: Dia(lambda u: P(z3.IntVal(u)), v), w0)),
    )
    find_kripke_countermodel("Axiom B: P → □◇P (NO frame condition)", 2, neg_B)
    find_kripke_countermodel(
        "Axiom B: P → □◇P (WITH Symmetry)",
        2,
        neg_B,
        frame_condition=lambda s, R, ws: [
            s.add(z3.Implies(R(z3.IntVal(u), z3.IntVal(v)), R(z3.IntVal(v), z3.IntVal(u))))
            for u in ws for v in ws
        ],
    )


if __name__ == "__main__":
    main()
