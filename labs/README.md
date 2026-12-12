# Computational Practica: Automated, Model-Theoretic & Substructural Implementations

Rather than projecting dependent type theory retroactively onto historical periods preceding Gentzen's formulation of natural deduction, each unit pairs its primary text with the computational formalism directly suited to its logical structure—utilizing finite-domain enumeration, CDCL SAT solving, SMT countermodel synthesis, bounded model checking, and substructural sequent search for algebraic and semantic units, while deploying a **four-part Core Lean 4 sequence** for **Gentzen's Natural Deduction**, **Brouwer–Heyting Constructive Logic**, **Curry–Howard Proofs as Programs**, and **Lambek's Categorical Logic**.

## Executing the Computational Scripts (`labs/`)

On Fedora Linux (`sudo dnf install python3-z3 cadical`, plus optional `vampire` from `mhough/scientific`), on macOS via Homebrew (`brew install elan-init cadical z3`), or within a Python virtual environment (`pip install -r requirements.txt`), execute any practicum module directly:

```bash
# Part I: Classical Logic
python3 labs/01_aristotle_syllogisms.py
python3 labs/02_boole_and_sat.py
python3 labs/03_frege_quantifiers_z3.py
python3 labs/04_wittgenstein_truth_tables.py

# Part II: Formalization & Metatheory
python3 labs/06_tarski_models_z3.py

# Part III: Non-Classical, Intensional & Substructural Logics
python3 labs/07_kripke_possible_worlds.py
python3 labs/08_prior_pnueli_temporal_z3.py
python3 labs/09_lukasiewicz_three_valued.py
python3 labs/10_belnap_paraconsistent_db.py
python3 labs/12_girard_linear_resources.py
```

## Browser-Based Formal Environments

- **Week 6 (Unit 05 — Natural Deduction Derivation):** [The Incredible Proof Machine](https://incredible.pm/) — visual graph construction for Gentzen introduction and elimination rules prior to tactic formalization in [`LogicTutorial/Lab01_GentzenNaturalDeduction.lean`](../LogicTutorial/Lab01_GentzenNaturalDeduction.lean).
- **Weeks 6, 14–15, 17–18 (Units 05, 11, 13–14 — Interactive Lean 4 Kernel):** [Lean 4 Web Playground](https://live.lean-lang.org/) and [Lean Game Server (*Logic Game* / *Natural Number Game*)](https://adam.math.hhu.de/).
- **Weeks 8–9 (Unit 07 — Relational Modal Semantics):** [Ross Kirsling's Modal Logic Playground](https://rkirsling.github.io/modallogic/) — interactive evaluation of directed Kripke frames corresponding to the countermodels synthesized by `labs/07_kripke_possible_worlds.py`.
