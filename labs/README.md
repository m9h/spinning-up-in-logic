# Computational Practica: Automated & Model-Theoretic Implementations

Rather than projecting dependent type theory retroactively onto historical periods preceding Gentzen's formulation of natural deduction, each unit pairs its primary text with the computational formalism directly suited to its logical structure—utilizing finite-domain enumeration, CDCL SAT solving, and SMT model synthesis for algebraic and semantic units, while reserving **Lean 4** for **Gentzen's Natural Deduction**, **Brouwer–Heyting Constructive Logic**, and **the Curry–Howard Correspondence**.

## Executing the Computational Scripts (`labs/`)

On Fedora Linux (`sudo dnf install python3-z3 cadical`, plus optional `vampire` from `mhough/scientific`), or within a Python virtual environment (`pip install -r requirements.txt`), execute any practicum module directly:

```bash
python3 labs/01_aristotle_syllogisms.py
python3 labs/02_boole_and_sat.py
python3 labs/03_frege_quantifiers_z3.py
python3 labs/04a_wittgenstein_truth_tables.py
python3 labs/05_tarski_models_z3.py
python3 labs/06_lukasiewicz_three_valued.py
python3 labs/08_kripke_possible_worlds.py
python3 labs/09_belnap_paraconsistent_db.py
```

## Browser-Based Formal Environments

- **Week 6 (Natural Deduction Derivation):** [The Incredible Proof Machine](https://incredible.pm/) — visual graph construction for Gentzen introduction and elimination rules prior to tactic formalization in [`LogicTutorial/Lab01_GentzenNaturalDeduction.lean`](../LogicTutorial/Lab01_GentzenNaturalDeduction.lean).
- **Weeks 6, 9–10, 15 (Interactive Lean 4 Kernel):** [Lean 4 Web Playground](https://live.lean-lang.org/) and [Lean Game Server (*Logic Game* / *Natural Number Game*)](https://adam.math.hhu.de/).
- **Weeks 11–12 (Relational Modal Semantics):** [Ross Kirsling's Modal Logic Playground](https://rkirsling.github.io/modallogic/) — interactive evaluation of directed Kripke frames corresponding to the countermodels synthesized by `labs/08_kripke_possible_worlds.py`.
