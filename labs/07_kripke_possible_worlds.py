#!/usr/bin/env python3
"""
Unit 07 (Weeks 8-9): Modal Logic & Kripke Frame Correspondence (with Z3)
Primary Texts: C.I. Lewis (1918) Ch. V §I; Ruth Barcan Marcus (1961) pp. 303-313; Saul Kripke (1963)

Interactive relational-graph environment: https://rkirsling.github.io/modallogic/

Utilizes Z3 to search bounded finite relational frames for Kripke countermodels (W, R, V),
illustrating classical modal correspondence results:
  1. Distribution Axiom K:  [](P -> Q) -> ([]P -> []Q) holds on all Kripke frames.
  2. Axiom T:               []P -> P fails on non-reflexive frames and holds under reflexivity.
  3. Axiom 4:               []P -> [][]P fails on non-transitive frames and holds under transitivity.
  4. Axiom B:               P -> []<>P fails on asymmetric frames and holds under symmetry.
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
        print(f"  UNSATISFIABLE at frame cardinality {num_worlds} (no countermodel of size {num_worlds}).")
    elif result == z3.unknown:
        print(f"  Solver returned unknown: {s.reason_unknown()}")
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
        print(f"  COUNTERMODEL SYNTHESIZED (frame cardinality {num_worlds}, evaluated at w0):")
        print(f"    Accessibility relation R : {edges if edges else '∅ (empty relation)'}")
        print(f"    Valuation V(P)           : {p_true if p_true else '∅ (empty extension)'}")


def main() -> None:
    print("=== Unit 07: Kripke Relational Semantics & Modal Frame Correspondence ===")
    print("Reference tool: Inspect synthesized relational frames at https://rkirsling.github.io/modallogic/")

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
