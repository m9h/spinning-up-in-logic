#!/usr/bin/env python3
"""
Unit 08 (Week 10): Temporal Logic — Prior's Tense Logic & Pnueli's LTL Model Checking (with Z3)
Primary Texts: Arthur N. Prior, Time and Modality (1957) / Past, Present and Future (1967);
               Amir Pnueli, "The Temporal Logic of Programs" (1977)

Examines two foundational stages of temporal logic:
  1. Prior's bidirectional Tense Logic (G, H, F, P) over temporal frames (T, <):
     - Temporal interaction axiom P -> G(P_past P) ("what is, will always have been") holds on
       every temporal frame because past (<^-1) is the converse of future (<).
     - Transitivity of `<` validates FF(p) -> F(p) (and G(p) -> GG(p)).
     - Density of `<` (forall t < u, exists v, t < v < u) validates F(p) -> FF(p) (and GG(p) -> G(p)),
       synthesizing a discrete-time countermodel when `<` lacks an intermediate instant.
  2. Pnueli's Linear Temporal Logic (LTL: X, F, G, U) via Bounded Model Checking (BMC):
     - Encodes a two-process concurrent flag protocol as a symbolic transition system.
     - Synthesizes an explicit execution trace refuting Mutual Exclusion Safety
       G(~(crit_0 & crit_1)) under unsynchronized flag setting, then verifies safety when
       guarded by Peterson-style turn arbitration.
"""

from collections import deque
import itertools

try:
    import z3
    HAS_Z3 = True
except ImportError:
    HAS_Z3 = False


# =============================================================================
# Part 1: Prior's Tense Logic (G, H, F, P) & Temporal Frame Correspondence
# =============================================================================

def check_prior_tense_z3(name: str, num_times: int, build_negated, frame_cond=None) -> None:
    times = list(range(num_times))
    T = z3.IntSort()
    lt = z3.Function("lt", T, T, z3.BoolSort())
    p = z3.Function("p", T, z3.BoolSort())

    # Future modalities along `<`
    def G(fn, t: int):
        tv = z3.IntVal(t)
        return z3.And([z3.Implies(lt(tv, z3.IntVal(u)), fn(u)) for u in times])

    def F(fn, t: int):
        tv = z3.IntVal(t)
        return z3.Or([z3.And(lt(tv, z3.IntVal(u)), fn(u)) for u in times])

    # Past modalities along converse `>` (`lt(u, t)`)
    def H(fn, t: int):
        tv = z3.IntVal(t)
        return z3.And([z3.Implies(lt(z3.IntVal(u), tv), fn(u)) for u in times])

    def P(fn, t: int):
        tv = z3.IntVal(t)
        return z3.Or([z3.And(lt(z3.IntVal(u), tv), fn(u)) for u in times])

    s = z3.Solver()
    if frame_cond is not None:
        frame_cond(s, lt, times)
    s.add(build_negated(0, p, G, H, F, P))

    print(f"\n--- {name} [Z3 SMT] ---")
    res = s.check()
    if res == z3.unsat:
        print(f"  UNSATISFIABLE at frame cardinality {num_times} (no counterframe of size {num_times}).")
    elif res == z3.unknown:
        print(f"  Solver returned unknown: {s.reason_unknown()}")
    else:
        m = s.model()
        edges = [
            f"t{u}<t{v}"
            for u in times for v in times
            if z3.is_true(m.evaluate(lt(z3.IntVal(u), z3.IntVal(v)), model_completion=True))
        ]
        p_times = [
            f"t{u}"
            for u in times
            if z3.is_true(m.evaluate(p(z3.IntVal(u)), model_completion=True))
        ]
        print(f"  COUNTERFRAME SYNTHESIZED over {num_times} instants (evaluated at t0):")
        print(f"    Precedence relation (<) : {edges if edges else '∅'}")
        print(f"    Valuation V(p)          : {p_times if p_times else '∅'}")


def check_prior_tense_python(name: str, num_times: int, kind: str, cond: str | None) -> None:
    times = list(range(num_times))
    pairs = [(u, v) for u in times for v in times]
    print(f"\n--- {name} [finite-frame search] ---")
    for mask in range(1 << len(pairs)):
        lt = {pairs[i] for i in range(len(pairs)) if (mask >> i) & 1}
        if cond == "trans" and any(
            (u, v) in lt and (v, w) in lt and (u, w) not in lt
            for u in times for v in times for w in times
        ):
            continue
        if cond == "dense" and any(
            (u, w) in lt and not any((u, v) in lt and (v, w) in lt for v in times)
            for u in times for w in times
        ):
            continue
        for p_vals in itertools.product([False, True], repeat=num_times):
            P_fn = lambda fn, t: any((u, t) in lt and fn(u) for u in times)
            F_fn = lambda fn, t: any((t, u) in lt and fn(u) for u in times)
            G_fn = lambda fn, t: all(fn(u) for u in times if (t, u) in lt)
            atom = lambda u: p_vals[u]
            if kind == "bridge":
                violated = atom(0) and not G_fn(lambda u: P_fn(atom, u), 0)
            elif kind == "trans":
                violated = F_fn(lambda u: F_fn(atom, u), 0) and not F_fn(atom, 0)
            else:
                violated = F_fn(atom, 0) and not F_fn(lambda u: F_fn(atom, u), 0)
            if violated:
                edges = [f"t{u}<t{v}" for (u, v) in sorted(lt)]
                p_true = [f"t{u}" for u in times if p_vals[u]]
                print(f"  COUNTERFRAME SYNTHESIZED over {num_times} instants (evaluated at t0):")
                print(f"    Precedence relation (<) : {edges if edges else '∅'}")
                print(f"    Valuation V(p)          : {p_true if p_true else '∅'}")
                return
    print("  VALID: Exhaustive search verified absence of counterframes.")


def demo_prior_tense_logic() -> None:
    print("=== Part 1: Arthur Prior's Tense Logic (G, H, F, P) & Structure of Time ===")
    if HAS_Z3:
        # 1. Bidirectional interaction: p -> G(P p) ("What is, will always have been")
        check_prior_tense_z3(
            "Tense Interaction Axiom: p → G(P p) on arbitrary frames (T, <)",
            num_times=3,
            build_negated=lambda t0, p, G, H, F, P: z3.And(
                p(z3.IntVal(t0)),
                z3.Not(G(lambda u: P(lambda w: p(z3.IntVal(w)), u), t0)),
            ),
        )

        # 2. Transitivity of time: FF p -> F p
        neg_trans = lambda t0, p, G, H, F, P: z3.And(
            F(lambda u: F(lambda w: p(z3.IntVal(w)), u), t0),
            z3.Not(F(lambda u: p(z3.IntVal(u)), t0)),
        )
        check_prior_tense_z3("Transitivity Principle: FF p → F p (NO frame condition)", 3, neg_trans)
        check_prior_tense_z3(
            "Transitivity Principle: FF p → F p (WITH Transitivity of <)",
            3,
            neg_trans,
            frame_cond=lambda s, lt, ts: [
                s.add(z3.Implies(
                    z3.And(lt(z3.IntVal(u), z3.IntVal(v)), lt(z3.IntVal(v), z3.IntVal(w))),
                    lt(z3.IntVal(u), z3.IntVal(w)),
                ))
                for u in ts for v in ts for w in ts
            ],
        )

        # 3. Density of time: F p -> FF p (fails in discrete time t0 < t1 with no intermediate instant!)
        neg_dense = lambda t0, p, G, H, F, P: z3.And(
            F(lambda u: p(z3.IntVal(u)), t0),
            z3.Not(F(lambda u: F(lambda w: p(z3.IntVal(w)), u), t0)),
        )
        check_prior_tense_z3("Density Principle: F p → FF p (Discrete time: NO density)", 2, neg_dense)
        check_prior_tense_z3(
            "Density Principle: F p → FF p (WITH Density: t < w → ∃v, t < v < w)",
            3,
            neg_dense,
            frame_cond=lambda s, lt, ts: [
                s.add(z3.Implies(
                    lt(z3.IntVal(u), z3.IntVal(w)),
                    z3.Or([
                        z3.And(lt(z3.IntVal(u), z3.IntVal(v)), lt(z3.IntVal(v), z3.IntVal(w)))
                        for v in ts
                    ]),
                ))
                for u in ts for w in ts
            ],
        )
    else:
        check_prior_tense_python("Tense Interaction Axiom: p → G(P p) on arbitrary frames (T, <)", 2, "bridge", None)
        check_prior_tense_python("Transitivity Principle: FF p → F p (NO frame condition)", 3, "trans", None)
        check_prior_tense_python("Transitivity Principle: FF p → F p (WITH Transitivity of <)", 3, "trans", "trans")
        check_prior_tense_python("Density Principle: F p → FF p (Discrete time: NO density)", 2, "dense", None)
        check_prior_tense_python("Density Principle: F p → FF p (WITH Density: t < w → ∃v, t < v < w)", 2, "dense", "dense")


# =============================================================================
# Part 2: Amir Pnueli's LTL (1977) — Bounded Model Checking of Mutual Exclusion
# =============================================================================
# State per process i in {0, 1}: pc_i in {0: Idle, 1: Trying, 2: Critical}, flag_i in Bool
# Plus shared `turn` in {0, 1} for Peterson arbitration.

PC_NAMES = {0: "Idle", 1: "Trying", 2: "Critical"}


def bmc_mutex_z3(use_peterson_turn: bool, horizon: int = 5) -> None:
    label = "Peterson Turn-Arbitrated Protocol" if use_peterson_turn else "Naive Flag Protocol (check-then-set)"
    print(f"\n--- LTL Safety Check G ¬(crit_0 ∧ crit_1) on {label} (horizon k={horizon}) [Z3 BMC] ---")

    pc0 = [z3.Int(f"pc0_{k}") for k in range(horizon + 1)]
    pc1 = [z3.Int(f"pc1_{k}") for k in range(horizon + 1)]
    f0 = [z3.Bool(f"f0_{k}") for k in range(horizon + 1)]
    f1 = [z3.Bool(f"f1_{k}") for k in range(horizon + 1)]
    turn = [z3.Int(f"turn_{k}") for k in range(horizon + 1)]

    s = z3.Solver()
    # Initial state: both Idle, flags False, turn = 0
    s.add(pc0[0] == 0, pc1[0] == 0, f0[0] == False, f1[0] == False, turn[0] == 0)

    for k in range(horizon):
        # Process 0 step (interleaved asynchronous scheduler)
        step_p0 = z3.Or(
            # Idle -> Trying: set flag0 := True (and turn := 1 in Peterson)
            z3.And(
                pc0[k] == 0, pc0[k + 1] == 1, f0[k + 1] == True,
                turn[k + 1] == (1 if use_peterson_turn else turn[k]),
                pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
            ),
            # Trying -> Critical: allowed if ~flag1 (or turn == 0 in Peterson)
            # In naive protocol, process checks ~flag1 BEFORE setting or sets flag concurrently:
            # Specifically, naive lock checks ~f1 at Idle->Critical without turn arbitration:
            z3.And(
                pc0[k] == 1,
                z3.Or(z3.Not(f1[k]), turn[k] == 0) if use_peterson_turn else z3.BoolVal(True),
                pc0[k + 1] == 2, f0[k + 1] == f0[k], turn[k + 1] == turn[k],
                pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
            ),
            # Critical -> Idle: release flag0 := False
            z3.And(
                pc0[k] == 2, pc0[k + 1] == 0, f0[k + 1] == False,
                turn[k + 1] == turn[k],
                pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
            ),
        )
        # In the naive check-then-set protocol, Idle checks ~f1 and enters Trying (having passed the check),
        # then proceeds to Critical; refine naive Idle->Trying to require ~f1[k] at check time!
        if not use_peterson_turn:
            step_p0 = z3.Or(
                z3.And(
                    pc0[k] == 0, z3.Not(f1[k]),
                    pc0[k + 1] == 1, f0[k + 1] == True, turn[k + 1] == turn[k],
                    pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
                ),
                z3.And(
                    pc0[k] == 1, pc0[k + 1] == 2, f0[k + 1] == f0[k], turn[k + 1] == turn[k],
                    pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
                ),
                z3.And(
                    pc0[k] == 2, pc0[k + 1] == 0, f0[k + 1] == False, turn[k + 1] == turn[k],
                    pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
                ),
            )

        if use_peterson_turn:
            step_p1 = z3.Or(
                z3.And(
                    pc1[k] == 0, pc1[k + 1] == 1, f1[k + 1] == True, turn[k + 1] == 0,
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
                z3.And(
                    pc1[k] == 1, z3.Or(z3.Not(f0[k]), turn[k] == 1),
                    pc1[k + 1] == 2, f1[k + 1] == f1[k], turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
                z3.And(
                    pc1[k] == 2, pc1[k + 1] == 0, f1[k + 1] == False, turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
            )
        else:
            step_p1 = z3.Or(
                z3.And(
                    pc1[k] == 0, z3.Not(f0[k]),
                    pc1[k + 1] == 1, f1[k + 1] == True, turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
                z3.And(
                    pc1[k] == 1, pc1[k + 1] == 2, f1[k + 1] == f1[k], turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
                z3.And(
                    pc1[k] == 2, pc1[k + 1] == 0, f1[k + 1] == False, turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
            )
        # Note: in naive check-then-set, checking ~other_flag happens BEFORE setting own flag:
        # Step 0->1: check ~other_flag (flag still False); Step 1->2: set own flag := True & enter Critical!
        if not use_peterson_turn:
            step_p0 = z3.Or(
                z3.And(
                    pc0[k] == 0, z3.Not(f1[k]),
                    pc0[k + 1] == 1, f0[k + 1] == False, turn[k + 1] == turn[k],
                    pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
                ),
                z3.And(
                    pc0[k] == 1, pc0[k + 1] == 2, f0[k + 1] == True, turn[k + 1] == turn[k],
                    pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
                ),
                z3.And(
                    pc0[k] == 2, pc0[k + 1] == 0, f0[k + 1] == False, turn[k + 1] == turn[k],
                    pc1[k + 1] == pc1[k], f1[k + 1] == f1[k],
                ),
            )
            step_p1 = z3.Or(
                z3.And(
                    pc1[k] == 0, z3.Not(f0[k]),
                    pc1[k + 1] == 1, f1[k + 1] == False, turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
                z3.And(
                    pc1[k] == 1, pc1[k + 1] == 2, f1[k + 1] == True, turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
                z3.And(
                    pc1[k] == 2, pc1[k + 1] == 0, f1[k + 1] == False, turn[k + 1] == turn[k],
                    pc0[k + 1] == pc0[k], f0[k + 1] == f0[k],
                ),
            )

        s.add(z3.Or(step_p0, step_p1))

    # Negation of LTL safety G ~(crit_0 & crit_1)  <=>  F (crit_0 & crit_1)
    s.add(z3.Or([z3.And(pc0[k] == 2, pc1[k] == 2) for k in range(horizon + 1)]))

    if s.check() == z3.unsat:
        print(f"  SAFE (UNSAT): No execution trace of length <= {horizon} violates G ¬(crit_0 ∧ crit_1).")
    else:
        m = s.model()
        print("  SAFETY VIOLATION (F(crit_0 ∧ crit_1) SATISFIABLE) — Counterexample trace:")
        for k in range(horizon + 1):
            p0v = m.evaluate(pc0[k]).as_long()
            p1v = m.evaluate(pc1[k]).as_long()
            f0v = z3.is_true(m.evaluate(f0[k]))
            f1v = z3.is_true(m.evaluate(f1[k]))
            print(f"    step {k}: P0={PC_NAMES[p0v]:8s} (flag0={str(f0v):5s}) | P1={PC_NAMES[p1v]:8s} (flag1={str(f1v):5s})")
            if p0v == 2 and p1v == 2:
                break


def bmc_mutex_python(use_peterson_turn: bool, horizon: int = 5) -> None:
    label = "Peterson Turn-Arbitrated Protocol" if use_peterson_turn else "Naive Flag Protocol (check-then-set)"
    print(f"\n--- LTL Safety Check G ¬(crit_0 ∧ crit_1) on {label} (horizon k={horizon}) [BFS Model Checker] ---")
    init = (0, 0, False, False, 0)
    q = deque([(init, [init])])
    seen = {init}
    while q:
        state, trace = q.popleft()
        p0, p1, f0, f1, turn = state
        if p0 == 2 and p1 == 2:
            print("  SAFETY VIOLATION (F(crit_0 ∧ crit_1) SATISFIABLE) — Counterexample trace:")
            for k, (s0, s1, sf0, sf1, _) in enumerate(trace):
                print(f"    step {k}: P0={PC_NAMES[s0]:8s} (flag0={str(sf0):5s}) | P1={PC_NAMES[s1]:8s} (flag1={str(sf1):5s})")
            return
        if len(trace) - 1 >= horizon:
            continue
        nexts = []
        if use_peterson_turn:
            if p0 == 0: nexts.append((1, p1, True, f1, 1))
            if p0 == 1 and (not f1 or turn == 0): nexts.append((2, p1, f0, f1, turn))
            if p0 == 2: nexts.append((0, p1, False, f1, turn))
            if p1 == 0: nexts.append((p0, 1, f0, True, 0))
            if p1 == 1 and (not f0 or turn == 1): nexts.append((p0, 2, f0, f1, turn))
            if p1 == 2: nexts.append((p0, 0, f0, False, turn))
        else:
            if p0 == 0 and not f1: nexts.append((1, p1, False, f1, turn))
            if p0 == 1: nexts.append((2, p1, True, f1, turn))
            if p0 == 2: nexts.append((0, p1, False, f1, turn))
            if p1 == 0 and not f0: nexts.append((p0, 1, f0, False, turn))
            if p1 == 1: nexts.append((p0, 2, f0, True, turn))
            if p1 == 2: nexts.append((p0, 0, f0, False, turn))
        for ns in nexts:
            if ns not in seen:
                seen.add(ns)
                q.append((ns, trace + [ns]))
    print(f"  SAFE (UNSAT): Reachable state space satisfies G ¬(crit_0 ∧ crit_1).")


def demo_pnueli_ltl_bmc() -> None:
    print("\n=== Part 2: Amir Pnueli's LTL (1977) — Bounded Model Checking of Concurrent Programs ===")
    if HAS_Z3:
        bmc_mutex_z3(use_peterson_turn=False, horizon=5)
        bmc_mutex_z3(use_peterson_turn=True, horizon=6)
    else:
        bmc_mutex_python(use_peterson_turn=False, horizon=5)
        bmc_mutex_python(use_peterson_turn=True, horizon=6)


if __name__ == "__main__":
    demo_prior_tense_logic()
    demo_pnueli_ltl_bmc()
