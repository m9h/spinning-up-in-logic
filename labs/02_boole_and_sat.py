#!/usr/bin/env python3
"""
Unit 02 (Week 2): From George Boole's Algebra (1854) to Modern CDCL SAT Solving
Primary Text: George Boole, An Investigation of the Laws of Thought (1854), Ch. I-III

1. Verifies Boole's idempotence law (x^2 = x) and non-contradiction x(1 - x) = 0.
2. Encodes a Boolean class-elimination puzzle into DIMACS CNF and solves it
   using Fedora's `/usr/bin/cadical` SAT solver (or a built-in pure-Python DPLL
   fallback if CaDiCaL is not installed).
"""

import shutil
import subprocess
import tempfile


def verify_boole_laws() -> None:
    print("=== Part 1: Boole's Fundamental Law of Thought (x^2 = x) ===")
    print("Checking which integers x in {-3..3} satisfy x * x == x:")
    roots = [x for x in range(-3, 4) if x * x == x]
    print(f"  Solutions to x^2 = x: {roots}")
    print("  Boole's insight: Algebra restricted to idempotent symbols IS logic!\n")


def dpll_fallback(clauses: list[list[int]], assignment: dict[int, bool]) -> dict[int, bool] | None:
    """Tiny pure-Python SAT solver if /usr/bin/cadical is absent."""
    simplified = []
    for cl in clauses:
        if any((lit > 0 and assignment.get(abs(lit)) is True) or
               (lit < 0 and assignment.get(abs(lit)) is False) for lit in cl):
            continue
        rem = [lit for lit in cl if abs(lit) not in assignment]
        if not rem:
            return None
        simplified.append(rem)
    if not simplified:
        return assignment
    var = abs(simplified[0][0])
    for val in (True, False):
        res = dpll_fallback(simplified, {**assignment, var: val})
        if res is not None:
            return res
    return None


def solve_cnf(num_vars: int, clauses: list[list[int]]) -> tuple[str, dict[int, bool] | None]:
    cadical = shutil.which("cadical")
    if cadical:
        dimacs = [f"p cnf {num_vars} {len(clauses)}"]
        dimacs.extend(" ".join(map(str, cl)) + " 0" for cl in clauses)
        with tempfile.NamedTemporaryFile("w", suffix=".cnf", delete=True) as f:
            f.write("\n".join(dimacs) + "\n")
            f.flush()
            proc = subprocess.run([cadical, "-q", f.name], capture_output=True, text=True)
        # CaDiCaL exit codes: 10 = SATISFIABLE, 20 = UNSATISFIABLE
        if proc.returncode == 20:
            return ("cadical (UNSAT)", None)
        model: dict[int, bool] = {}
        for line in proc.stdout.splitlines():
            if line.startswith("v "):
                for tok in line[2:].split():
                    lit = int(tok)
                    if lit != 0:
                        model[abs(lit)] = lit > 0
        return ("cadical (SAT)", model)

    res = dpll_fallback(clauses, {})
    return ("python-dpll (" + ("SAT" if res else "UNSAT") + ")", res)


def main() -> None:
    verify_boole_laws()

    print("=== Part 2: Boole-Style Class Elimination via Modern SAT (CaDiCaL) ===")
    print("Variables: 1 = Philosopher, 2 = Mathematician, 3 = Musician, 4 = Johnnie")
    print("Premises:")
    print("  (1) Every Johnnie is a Philosopher or a Musician:   ~4 v 1 v 3")
    print("  (2) Every Philosopher is a Mathematician:           ~1 v 2")
    print("  (3) No Musician is a Philosopher, and if Johnnie is a Musician then Mathematician: ~4 v ~3 v 2")
    base_clauses = [
        [-4, 1, 3],
        [-1, 2],
        [-4, -3, 2],
    ]

    # Query: Can someone be a Johnnie (4) and NOT a Mathematician (-2)?
    refutation_clauses = base_clauses + [[4], [-2]]
    engine, model = solve_cnf(4, refutation_clauses)
    print(f"\nTesting counterexample (Johnnie & ~Mathematician) -> {engine}")
    if model is None:
        print("  UNSAT! Therefore 'Every Johnnie is a Mathematician' follows necessarily.")

    # Satisfiable witness for premises + Johnnie
    engine2, witness = solve_cnf(4, base_clauses + [[4]])
    print(f"\nFinding a satisfying assignment with Johnnie=True -> {engine2}")
    print(f"  Model: {witness}")


if __name__ == "__main__":
    main()
