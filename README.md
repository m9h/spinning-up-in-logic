---
license: apache-2.0
pretty_name: Spinning Up in Logic
language:
  - en
tags:
  - education
  - curriculum
  - logic
  - philosophy-of-logic
  - lean4
  - sat-solvers
  - smt
  - z3
  - type-theory
  - natural-deduction
  - modal-logic
  - intuitionism
  - paraconsistent-logic
  - great-books
---

# Spinning Up in Logic

**A 15-week "Fifth-Year Johnnie Logic Tutorial" — centered on the 1847–1965 transformation of logic, with ancient foundations and later developments in paraconsistency and proof assistants**

<p align="center">
  <img src="https://img.shields.io/badge/weeks-15-blue" alt="15 weeks"/>
  <img src="https://img.shields.io/badge/era_labs-Python_%7C_CaDiCaL_%7C_Z3-purple" alt="Python | CaDiCaL | Z3"/>
  <img src="https://img.shields.io/badge/core_Lean_4_labs-3-green" alt="3 Core Lean 4 Labs"/>
  <img src="https://img.shields.io/badge/license-Apache_2.0-orange" alt="License"/>
</p>

---

In the St. John's College Program, logic appears only intermittently: Freshman Language and Seminar touch Aristotle's *Categories* and *Prior Analytics*, and Senior Mathematics brushes up against Lobachevsky, Dedekind, Cantor, and Gödel's 1931 incompleteness theorem. What the Program mostly skips is the explosive 1847–1965 revolution that transformed logic from syllogistic grammar into symbolic calculus, natural deduction, possible-worlds semantics, and computational type theory.

This repository pairs canonical primary texts with **"the right computational machine for each era"**—using lightweight Python scripts, **CaDiCaL** (SAT), and **Z3** (SMT / finite model synthesis) where truth-tables, quantifiers, Kripke frames, and 4-valued databases shine, and introducing **Lean 4** specifically at the three moments where Lean *is* the philosophy: **Gentzen's Natural Deduction** (Week 6), **Brouwer & Heyting's Intuitionism** (Weeks 9–10), and **Curry-Howard / Proofs as Programs** (Week 15).

---

## Curriculum Overview

| Unit | Weeks | Topic | Primary Texts | Computational Practicum |
| :--- | :--- | :--- | :--- | :--- |
| **Part I** | **1–7** | **Classical Symbolic Logic** | | |
| 01 | 1 | Aristotle & The Stoics | Aristotle, *Prior Analytics* I.1–6; Sextus Empiricus, *Outlines* II.134–167 | **Python Syllogism Explorer:** [`labs/01_aristotle_syllogisms.py`](labs/01_aristotle_syllogisms.py) |
| 02 | 2 | Algebraizing Thought | George Boole, *The Laws of Thought* (1854), Ch. II–III | **Boole $\to$ CaDiCaL SAT:** [`labs/02_boole_and_sat.py`](labs/02_boole_and_sat.py) |
| 03 | 3–4 | Quantifiers & Function-Argument | Gottlob Frege, *Begriffsschrift* (1879); "On Sense and Reference" (1892) | **Z3 Quantifiers (+ Vampire TPTP):** [`labs/03_frege_quantifiers_z3.py`](labs/03_frege_quantifiers_z3.py) |
| 04a | 5 | Truth Tables & Tautology | Wittgenstein, *Tractatus* (1921), Props 4.31, 4.442, 4.46–4.466, 5.15 | **Truth Tables & `N`-Operator:** [`labs/04a_wittgenstein_truth_tables.py`](labs/04a_wittgenstein_truth_tables.py) |
| 04b | 6 | Natural Deduction | Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §I & §II.1–5 | **Core Lean Lab 1 (Intro to Lean 4):** [`Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean) + [Incredible Proof Machine](https://incredible.pm/) |
| 05 | 7 | Syntax vs. Semantics | Alfred Tarski, "The Semantic Conception of Truth" (1944), §§3–4, 7–9 | **Z3 Tarskian Countermodel Finder:** [`labs/05_tarski_models_z3.py`](labs/05_tarski_models_z3.py) |
| **Part II** | **8–15** | **Breaking the Classical Rules** | | |
| 06 | 8 | Many-Valued Logic & Sea-Battle | Aristotle, *De Interpretatione* Ch. 9; Jan Łukasiewicz (1920 / 1922) | **$\mathbf{Ł}_3$ vs. $\mathbf{K}_3$ Matrix Evaluator:** [`labs/06_lukasiewicz_three_valued.py`](labs/06_lukasiewicz_three_valued.py) |
| 07 | 9–10 | Intuitionistic / Constructive Logic | L.E.J. Brouwer (1912); Arend Heyting, *Intuitionism* (1956) | **Core Lean Lab 2 (Constructive Kernel):** [`Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean) |
| 08 | 11–12 | Modal Logic & Possible Worlds | C.I. Lewis (1918) Ch. V §I; Marcus (1961) pp. 303–313; Kripke (1963) | **Z3 Kripke Frame Explorer:** [`labs/08_kripke_possible_worlds.py`](labs/08_kripke_possible_worlds.py) + [Modal Logic Playground](https://rkirsling.github.io/modallogic/) |
| 09 | 13–14 | Paraconsistent Logic & Dialetheism | Nuel Belnap, "How a Computer Should Think" (1977); Priest (1979) §§I–IV | **Belnap 4-Valued Contradictory DB:** [`labs/09_belnap_paraconsistent_db.py`](labs/09_belnap_paraconsistent_db.py) |
| 10 | 15 | Capstone: Proofs Are Programs | Philip Wadler, "Propositions as Types" (2015); Per Martin-Löf (1983) | **Core Lean Lab 3 (Curry-Howard):** [`Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean) |

---

## Repository Guide

- **[`SYLLABUS.md`](SYLLABUS.md)** — Full 15-week seminar guide: exact reading assignments, historical/philosophical notes, SJC-style opening questions, chalkboard exercises, and weekly computational labs.
- **[`CURRICULUM_PLAN.md`](CURRICULUM_PLAN.md)** — Critique of the 15-week arc, pacing refinements, and why we match each era to its most natural computational tool rather than forcing Lean onto every week.
- **[`RESOURCES.md`](RESOURCES.md)** — Verified open-access links, companion grammar manuals (van Heijenoort, Avigad's *LAMR* and *Theorem Proving in Lean 4*), and browser playgrounds.
- **[`labs/`](labs/)** — Eight self-contained Python / CaDiCaL / Z3 scripts covering Aristotle, Boole/SAT, Frege, Wittgenstein, Tarski, Łukasiewicz, Kripke frames, and Belnap's 4-valued database.
- **[`LogicTutorial/`](LogicTutorial/)** — The **3 Core Lean 4 Labs** (Gentzen Natural Deduction, Brouwer/Heyting Intuitionism, and Curry-Howard), using pure Lean 4 core with **zero external dependencies**.
- **[`OptionalLean/`](OptionalLean/)** — Seven bonus Lean 4 shallow-embedding modules for readers who want extra Lean proof practice on the remaining weeks.
- **[`Solutions/`](Solutions/)** — Complete, `sorry`-free reference proofs for every Lean exercise (`LogicTutorial/` and `OptionalLean/`), verified with `leanchecker`.

---

## Quickstart

### Fedora Linux (Recommended — `mhough/scientific` COPR)

All theorem-proving, SAT, SMT, and ATP tools used across the 15 weeks are packaged natively as RPMs:

```bash
sudo dnf copr enable mhough/scientific
sudo dnf install lean4 python3-z3 cadical
# Optional first-order ATP & extended Lean libraries:
sudo dnf install vampire lean4-batteries lean4-aesop
```

Run any era lab or build the Lean 4 modules immediately:

```bash
git clone https://github.com/m9h/spinning-up-in-logic.git
cd spinning-up-in-logic

# Run a Python / SAT / Z3 era lab:
python3 labs/01_aristotle_syllogisms.py
python3 labs/08_kripke_possible_worlds.py

# Build the 3 Core Lean 4 Labs (+ OptionalLean & Solutions):
lake build
```

### macOS / Other Linux (or Zero-Install Browser Mode)

- **Python / Z3 labs:** `pip install -r requirements.txt` (`labs/02_boole_and_sat.py` includes a pure-Python DPLL fallback if `cadical` is not installed).
- **Lean 4 labs (zero-install option):** Because our 3 Core Lean 4 Labs use zero external libraries, you can paste any file from [`LogicTutorial/`](LogicTutorial/) straight into the **[Lean 4 Web Playground](https://live.lean-lang.org/)** in your browser—or install `elan` (`elan default leanprover/lean4:v4.35.0`) + the VS Code `lean4` extension locally.

---

## License

All curriculum materials, syllabus notes, Python scripts, and Lean 4 exercises are released under the [Apache License 2.0](LICENSE).
