---
license: apache-2.0
pretty_name: Spinning Up in Logic
language:
  - en
tags:
  - education
  - curriculum
  - logic
  - mathematical-logic
  - philosophy-of-logic
  - history-of-logic
  - lean4
  - sat-solvers
  - smt
  - z3
  - type-theory
  - natural-deduction
  - modal-logic
  - intuitionism
  - paraconsistent-logic
---

# Spinning Up in Logic

**A 15-week primary-source curriculum in philosophical and mathematical logic — centered on the 1847–1965 foundational transformation of logic, framed by ancient deductive paradigms and subsequent developments in paraconsistent semantics and dependent type theory in Lean 4**

<p align="center">
  <img src="https://img.shields.io/badge/weeks-15-blue" alt="15 weeks"/>
  <img src="https://img.shields.io/badge/era_labs-Python_%7C_CaDiCaL_%7C_Z3-purple" alt="Python | CaDiCaL | Z3"/>
  <img src="https://img.shields.io/badge/core_Lean_4_labs-3-green" alt="3 Core Lean 4 Labs"/>
  <img src="https://img.shields.io/badge/license-Apache_2.0-orange" alt="License"/>
</p>

---

Historical surveys of philosophy frequently conclude their treatment of formal logic with Aristotle's *Organon*, whereas contemporary curricula in mathematics and computer science typically introduce first-order syntax, model theory, or interactive theorem proving independently of the foundational debates that motivated them. Between 1847 and 1965, however, logic underwent a decisive conceptual transformation—evolving from categorical term grammar into algebraic calculi, polyadic quantification theory, natural deduction, model-theoretic and possible-worlds semantics, many-valued and paraconsistent matrices, and constructive type theory.

This curriculum pairs canonical primary texts with computational formalisms aligned to each historical development. Semantic and algebraic units utilize self-contained Python implementations, conflict-driven clause learning (**CaDiCaL** SAT), and satisfiability modulo theories (**Z3** SMT) to investigate categorical validity, Boolean satisfiability, polyadic quantification, finite Tarskian countermodels, Kripke frame correspondence, and four-valued paraconsistent inference. Interactive theorem proving in **Lean 4** is introduced at the three junctures where dependent type theory directly instantiates the philosophical architecture under study: **Gentzen's Natural Deduction** (Week 6), **Brouwer and Heyting's Intuitionism** (Weeks 9–10), and **the Curry–Howard Correspondence** (Week 15).

---

## Curriculum Overview

| Unit | Weeks | Topic | Primary Texts | Computational Practicum |
| :--- | :--- | :--- | :--- | :--- |
| **Part I** | **1–7** | **Classical Symbolic Logic** | | |
| 01 | 1 | Aristotelian Syllogistic & Stoic Dialectic | Aristotle, *Prior Analytics* I.1–6; Sextus Empiricus, *Outlines* II.134–167 | **Categorical Syllogism Evaluator:** [`labs/01_aristotle_syllogisms.py`](labs/01_aristotle_syllogisms.py) |
| 02 | 2 | The Algebra of Logic | George Boole, *The Laws of Thought* (1854), Ch. II–III | **Boolean Algebra & CDCL SAT:** [`labs/02_boole_and_sat.py`](labs/02_boole_and_sat.py) |
| 03 | 3–4 | Polyadic Quantification & Sense/Reference | Gottlob Frege, *Begriffsschrift* (1879); "On Sense and Reference" (1892) | **Z3 First-Order & TPTP Practicum:** [`labs/03_frege_quantifiers_z3.py`](labs/03_frege_quantifiers_z3.py) |
| 04a | 5 | Truth-Functional Analysis & Tautology | Wittgenstein, *Tractatus* (1921), Props 4.31, 4.442, 4.46–4.466, 5.15 | **Truth-Functional Matrices & `N`-Operator:** [`labs/04a_wittgenstein_truth_tables.py`](labs/04a_wittgenstein_truth_tables.py) |
| 04b | 6 | Natural Deduction | Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §I & §II.1–5 | **Core Lean Lab 1 (Natural Deduction):** [`Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean) + [Incredible Proof Machine](https://incredible.pm/) |
| 05 | 7 | Syntax, Semantics & Model Theory | Alfred Tarski, "The Semantic Conception of Truth" (1944), §§3–4, 7–9 | **Z3 Tarskian Countermodel Synthesis:** [`labs/05_tarski_models_z3.py`](labs/05_tarski_models_z3.py) |
| **Part II** | **8–15** | **Non-Classical & Constructive Logics** | | |
| 06 | 8 | Many-Valued Logic & Future Contingents | Aristotle, *De Interpretatione* Ch. 9; Jan Łukasiewicz (1920 / 1922) | **$\mathbf{Ł}_3$ and $\mathbf{K}_3$ Matrix Evaluator:** [`labs/06_lukasiewicz_three_valued.py`](labs/06_lukasiewicz_three_valued.py) |
| 07 | 9–10 | Intuitionistic & Constructive Logic | L.E.J. Brouwer (1912); Arend Heyting, *Intuitionism* (1956) | **Core Lean Lab 2 (Constructive Kernel):** [`Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean) |
| 08 | 11–12 | Modal Logic & Relational Semantics | C.I. Lewis (1918) Ch. V §I; Marcus (1961) pp. 303–313; Kripke (1963) | **Z3 Kripke Frame Correspondence:** [`labs/08_kripke_possible_worlds.py`](labs/08_kripke_possible_worlds.py) + [Modal Logic Playground](https://rkirsling.github.io/modallogic/) |
| 09 | 13–14 | Paraconsistent Logic & Dialetheism | Nuel Belnap, "How a Computer Should Think" (1977); Priest (1979) §§I–IV | **Belnap Four-Valued Epistemic Database:** [`labs/09_belnap_paraconsistent_db.py`](labs/09_belnap_paraconsistent_db.py) |
| 10 | 15 | Capstone: Propositions as Types | Philip Wadler, "Propositions as Types" (2015); Per Martin-Löf (1983) | **Core Lean Lab 3 (Curry–Howard):** [`Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean) |

---

## Repository Guide

- **[`SYLLABUS.md`](SYLLABUS.md)** — Complete 15-week academic syllabus detailing primary source readings, historical and theoretical exposition, analytical discussion questions, formal derivations, and computational practica.
- **[`CURRICULUM_PLAN.md`](CURRICULUM_PLAN.md)** — Pedagogical design document outlining structural pacing, textual scope, and the methodological alignment between historical formalisms and automated or interactive reasoning systems.
- **[`RESOURCES.md`](RESOURCES.md)** — Open-access primary editions, scholarly translations, secondary reference monographs (van Heijenoort, Avigad's *Logic and Mechanized Reasoning*, and *Theorem Proving in Lean 4*), and web-based proof environments.
- **[`labs/`](labs/)** — Eight self-contained Python, CaDiCaL, and Z3 scripts examining Aristotelian syllogistic, Boolean satisfiability, Fregean quantification, truth-functional completeness, Tarskian model theory, Łukasiewicz matrices, Kripke semantics, and Belnap's four-valued paraconsistent logic.
- **[`LogicTutorial/`](LogicTutorial/)** — Three **Core Lean 4 Labs** (Gentzen Natural Deduction, Brouwer–Heyting Constructive Logic, and the Curry–Howard Isomorphism), implemented in Lean 4 core without external library dependencies.
- **[`OptionalLean/`](OptionalLean/)** — Seven supplementary Lean 4 shallow-embedding modules providing formalization exercises for the remaining units.
- **[`Solutions/`](Solutions/)** — Complete, axiomatically verified (`sorry`-free) reference proofs for all exercises in `LogicTutorial/` and `OptionalLean/`, validated via `leanchecker`.

---

## Quickstart

### Fedora Linux (Recommended — `mhough/scientific` COPR)

All interactive theorem-proving, SAT, SMT, and automated theorem-proving tools employed in the curriculum are packaged natively as RPMs:

```bash
sudo dnf copr enable mhough/scientific
sudo dnf install lean4 python3-z3 cadical
# Optional first-order ATP and extended Lean libraries:
sudo dnf install vampire lean4-batteries lean4-aesop
```

Clone the repository to execute the computational scripts or compile the Lean 4 modules:

```bash
git clone https://github.com/m9h/spinning-up-in-logic.git
cd spinning-up-in-logic

# Execute Python / SAT / Z3 computational practica:
python3 labs/01_aristotle_syllogisms.py
python3 labs/08_kripke_possible_worlds.py

# Compile the Core Lean 4 Labs, OptionalLean, and Solutions:
lake build
```

### macOS / Other Linux Distributions (or Browser Execution)

- **Python / Z3 practica:** Run `pip install -r requirements.txt` (`labs/02_boole_and_sat.py` incorporates a self-contained DPLL procedure when `cadical` is unavailable on `PATH`).
- **Lean 4 practica (browser or local installation):** Because the three Core Lean 4 Labs rely solely on the Lean 4 standard kernel without external packages, any module in [`LogicTutorial/`](LogicTutorial/) may be evaluated directly in the **[Lean 4 Web Playground](https://live.lean-lang.org/)** or compiled locally via `elan` (`elan default leanprover/lean4:v4.35.0`) and the VS Code `lean4` extension.

---

## License

All curriculum documentation, syllabus notes, Python implementations, and Lean 4 formalizations are distributed under the [Apache License 2.0](LICENSE).
