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
  - category-theory
  - natural-deduction
  - modal-logic
  - temporal-logic
  - intuitionism
  - paraconsistent-logic
  - linear-logic
  - curry-howard-lambek
---

# Spinning Up in Logic

**An 18-week primary-source curriculum in philosophical, mathematical, and categorical logic — tracing the arc from classical logic through formalization and metatheory, across non-classical, temporal, and substructural logics, to a capstone study of the Curry–Howard–Lambek correspondence in Lean 4**

<p align="center">
  <img src="https://img.shields.io/badge/weeks-18-blue" alt="18 weeks"/>
  <img src="https://img.shields.io/badge/era_labs-Python_%7C_CaDiCaL_%7C_Z3-purple" alt="Python | CaDiCaL | Z3"/>
  <img src="https://img.shields.io/badge/core_Lean_4_labs-4-green" alt="4 Core Lean 4 Labs"/>
  <img src="https://img.shields.io/badge/license-Apache_2.0-orange" alt="License"/>
</p>

---

Historical surveys of philosophy frequently conclude their treatment of formal logic with Aristotle's *Organon*, whereas contemporary curricula in mathematics and computer science typically introduce first-order syntax, model checking, or dependent type theory independently of the foundational debates that motivated them. Across four cumulative stages, this curriculum traces how classical reasoning was algebraized and quantified (**Part I**), translated into formal proof calculi, metatheory, and mechanized verification (**Part II**), systematically generalized into modal, temporal, many-valued, paraconsistent, intuitionistic, and linear logics (**Part III**), and ultimately unified with typed functional computation and category theory through the **Curry–Howard–Lambek correspondence** (**Part IV**).

Each unit pairs canonical primary-source excerpts with the computational formalism aligned to its conceptual structure. Algebraic, model-theoretic, and state-transition units utilize self-contained Python implementations, conflict-driven clause learning (**CaDiCaL** SAT), and satisfiability modulo theories (**Z3** SMT) to investigate categorical validity, Boolean satisfiability, polyadic quantification, finite Tarskian countermodels, Kripke frame correspondence, Prior/Pnueli temporal model checking, Belnap paraconsistent databases, and Girard linear resource conservation. Interactive theorem proving in **Lean 4** anchors a four-part sequence where type-theoretic proof objects directly instantiate the architecture under study: **Gentzen's Natural Deduction** (Week 6), **Brouwer and Heyting's Constructive Logic** (Weeks 14–15), **Curry–Howard Proofs as Programs** (Week 17), and **Lambek's Categorical Logic** (Week 18).

---

## Curriculum Overview

| Unit | Weeks | Topic | Primary Texts | Computational Practicum |
| :--- | :--- | :--- | :--- | :--- |
| **Part I** | **1–5** | **Classical Logic** | | |
| 01 | 1 | Aristotelian Syllogistic & Stoic Dialectic | Aristotle, *Prior Analytics* I.1–2, 4–6; Sextus Empiricus, *Outlines* II.134–167 | **Categorical Syllogism Evaluator:** [`labs/01_aristotle_syllogisms.py`](labs/01_aristotle_syllogisms.py) |
| 02 | 2 | The Algebra of Logic | George Boole, *The Laws of Thought* (1854), Ch. II–III | **Boolean Algebra & CDCL SAT:** [`labs/02_boole_and_sat.py`](labs/02_boole_and_sat.py) |
| 03 | 3–4 | Polyadic Quantification & Sense/Reference | Gottlob Frege, *Begriffsschrift* (1879) §§1–12; "On Sense and Reference" (1892) | **Z3 First-Order & TPTP Practicum:** [`labs/03_frege_quantifiers_z3.py`](labs/03_frege_quantifiers_z3.py) |
| 04 | 5 | Truth-Functional Analysis & Tautology | Wittgenstein, *Tractatus* (1921), Props 4.31, 4.442, 4.46–4.466, 5.15 | **Truth-Functional Matrices & `N`-Operator:** [`labs/04_wittgenstein_truth_tables.py`](labs/04_wittgenstein_truth_tables.py) |
| **Part II** | **6–7** | **Formalization & Metatheory** | | |
| 05 | 6 | Formal Proof Calculi & Mechanized Deduction | Gentzen, "Investigations into Logical Deduction" (1934), §I & §II.1–5; Hilbert (1925 sel.) | **Core Lean Lab 1 (Natural Deduction):** [`Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean) + [Incredible Proof Machine](https://incredible.pm/) |
| 06 | 7 | Syntax, Semantics & Metatheory of Formal Systems | Alfred Tarski, "The Semantic Conception of Truth" (1944), §§3–4, 7–9 | **Z3 Tarskian Countermodel Synthesis:** [`labs/06_tarski_models_z3.py`](labs/06_tarski_models_z3.py) |
| **Part III** | **8–16** | **Non-Classical, Intensional & Substructural Logics** | | |
| 07 | 8–9 | Modal Logic & Relational Semantics | C.I. Lewis (1918) Ch. V §I; Marcus (1961) pp. 303–313; Kripke (1963) | **Z3 Kripke Frame Correspondence:** [`labs/07_kripke_possible_worlds.py`](labs/07_kripke_possible_worlds.py) + [Modal Logic Playground](https://rkirsling.github.io/modallogic/) |
| 08 | 10 | Temporal Logic: Tense & Program Verification | Arthur N. Prior, *Time and Modality* (1957) Ch. I–II; Amir Pnueli (1977) §§1–3 | **Prior Tense Frames & Z3 LTL Model Checker:** [`labs/08_prior_pnueli_temporal_z3.py`](labs/08_prior_pnueli_temporal_z3.py) |
| 09 | 11 | Many-Valued Logic & Future Contingents | Aristotle, *De Interpretatione* Ch. 9; Jan Łukasiewicz (1920 / 1922) | **$\mathbf{Ł}_3$ and $\mathbf{K}_3$ Matrix Evaluator:** [`labs/09_lukasiewicz_three_valued.py`](labs/09_lukasiewicz_three_valued.py) |
| 10 | 12–13 | Paraconsistent Logic & Dialetheism | Nuel Belnap, "How a Computer Should Think" (1977); Priest (1979) §§I–IV | **Belnap Four-Valued Epistemic Database:** [`labs/10_belnap_paraconsistent_db.py`](labs/10_belnap_paraconsistent_db.py) |
| 11 | 14–15 | Intuitionistic & Constructive Logic | L.E.J. Brouwer (1912); Arend Heyting, *Intuitionism* (1956), Ch. I pp. 1–12 | **Core Lean Lab 2 (Constructive Kernel):** [`Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean) |
| 12 | 16 | Substructural & Linear Logic | Jean-Yves Girard, "Linear Logic" (1987) §1.1–1.2; Philip Wadler (1993) §§1–3 | **Resource-Sensitive ILL Sequent Search:** [`labs/12_girard_linear_resources.py`](labs/12_girard_linear_resources.py) |
| **Part IV** | **17–18** | **Capstone: The Curry–Howard–Lambek Correspondence** | | |
| 13 | 17 | Capstone I: Proofs as Programs (Curry–Howard) | Philip Wadler, "Propositions as Types" (2015); Howard (1969/1980) §§1–2 | **Core Lean Lab 3 (Proofs as Programs):** [`Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean) |
| 14 | 18 | Capstone II: Proofs as Morphisms (Lambek & Rosetta Stone) | Lambek & Scott (1986) Part I §§0–6; Baez & Stay (2010) §§1–2, 4 | **Core Lean Lab 4 (Cartesian Closed Categories):** [`Lab04_LambekCategoricalLogic.lean`](LogicTutorial/Lab04_LambekCategoricalLogic.lean) |

---

## Repository Guide

- **[`SYLLABUS.md`](SYLLABUS.md)** — Complete 18-week, 14-unit academic syllabus detailing close-reading primary-source excerpts, historical and theoretical exposition, analytical discussion questions, formal derivations, and computational practica.
- **[`CURRICULUM_PLAN.md`](CURRICULUM_PLAN.md)** — Pedagogical design document outlining the four-part conceptual arc, progressive scaffolding toward Curry–Howard–Lambek, textual scope refinements, and methodological alignment between formal systems and mechanized reasoning tools.
- **[`RESOURCES.md`](RESOURCES.md)** — Open-access primary editions where available, scholarly translations, secondary reference monographs (van Heijenoort, Priest, Lambek & Scott, Avigad's *Logic and Mechanized Reasoning*, and *Theorem Proving in Lean 4*), and web-based proof environments.
- **[`labs/`](labs/)** — Ten self-contained Python, CaDiCaL, and Z3 scripts examining Aristotelian syllogistic, Boolean satisfiability, Fregean quantification, truth-functional completeness, Tarskian model theory, Kripke modal correspondence, Prior/Pnueli temporal model checking, Łukasiewicz matrices, Belnap paraconsistent databases, and Girard's Intuitionistic Linear Logic.
- **[`LogicTutorial/`](LogicTutorial/)** — Four **Core Lean 4 Labs** (Gentzen Natural Deduction, Brouwer–Heyting Constructive Logic, Curry–Howard Proofs as Programs, and Lambek's Categorical Logic & Cartesian Closed Categories), implemented strictly in Lean 4 core without external library dependencies.
- **[`OptionalLean/`](OptionalLean/)** — Ten supplementary Lean 4 formalization modules covering the remaining units (including Prior/Pnueli LTL invariance and a proved No-Cloning / Resource-Conservation metatheorem for Multiplicative Linear Logic).
- **[`Solutions/`](Solutions/)** — Complete, axiomatically verified (`sorry`-free) reference proofs across all 14 units (`Unit01`–`Unit14`), validated via `lake build` and `leanchecker`.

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
python3 labs/08_prior_pnueli_temporal_z3.py
python3 labs/12_girard_linear_resources.py

# Compile the 4 Core Lean 4 Labs, 10 OptionalLean modules, and 14 Solutions:
lake build
```

### macOS (Homebrew)

Install the Lean 4 toolchain manager (`elan-init`), CaDiCaL, and Z3 (which includes the Python `z3` bindings for Homebrew's `python3`):

```bash
brew install elan-init cadical z3
elan default leanprover/lean4:v4.35.0
```

### Other Linux Distributions (or Browser Execution)

- **Python / Z3 practica:** Run `pip install -r requirements.txt` (`labs/02_boole_and_sat.py`, `labs/08_prior_pnueli_temporal_z3.py`, and `labs/12_girard_linear_resources.py` also incorporate self-contained pure-Python verification engines when `cadical` or `z3` is absent).
- **Lean 4 practica (browser or local installation):** Because all four Core Lean 4 Labs rely solely on the Lean 4 standard kernel without external packages, every module in [`LogicTutorial/`](LogicTutorial/)—including the categorical logic capstone [`Lab04_LambekCategoricalLogic.lean`](LogicTutorial/Lab04_LambekCategoricalLogic.lean)—may be evaluated directly in the **[Lean 4 Web Playground](https://live.lean-lang.org/)** or compiled locally via `elan` and the VS Code `lean4` extension.

---

## License

All curriculum documentation, syllabus notes, Python implementations, and Lean 4 formalizations are distributed under the [Apache License 2.0](LICENSE).
