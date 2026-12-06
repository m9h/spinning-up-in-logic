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
  - type-theory
  - natural-deduction
  - modal-logic
  - intuitionism
  - paraconsistent-logic
  - great-books
---

# Spinning Up in Logic

**A 15-week "Fifth-Year Johnnie Logic Tutorial" — tracing the 1847–1965 revolution from Aristotelian syllogisms and Stoic indemonstrables to natural deduction, non-classical rebellions, and Lean 4**

<p align="center">
  <img src="https://img.shields.io/badge/weeks-15-blue" alt="15 weeks"/>
  <img src="https://img.shields.io/badge/units-10-blue" alt="10 units"/>
  <img src="https://img.shields.io/badge/Lean_4-pure_core-green" alt="Lean 4 pure core"/>
  <img src="https://img.shields.io/badge/license-Apache_2.0-orange" alt="License"/>
</p>

---

In the St. John's College Program, logic appears only intermittently: Freshman Language and Seminar touch Aristotle's *Categories* and *Prior Analytics*, and Senior Mathematics brushes up against Lobachevsky, Dedekind, Cantor, and Gödel's 1931 incompleteness theorem. What the Program mostly skips is the explosive 1847–1965 revolution that transformed logic from syllogistic grammar into symbolic calculus, natural deduction, possible-worlds semantics, and computational type theory.

This repository is a complete 15-week reading-group curriculum and zero-dependency **Lean 4** practicum designed for seminar-style learners—readers comfortable with primary philosophical texts who want to write actual machine-checked proofs without drowning in archaic 19th-century notation.

The intellectual arc moves in two halves:

1. **Part I — The Birth of Classical Symbolic Logic (Weeks 1–7):** From Aristotle's term logic and Chrysippus's propositional indemonstrables, through Boole's algebra ($x^2 = x$), Frege's quantifier-and-function revolution, Wittgenstein's truth tables, and Gentzen's natural deduction, to Tarski's separation of syntactic proof ($\vdash$) from semantic truth ($\models$).
2. **Part II — Breaking the Classical Rules (Weeks 8–15):** Once classical natural deduction and Tarskian semantics are on the chalkboard, non-classical logic stops looking like an arbitrary zoo of symbols and becomes a series of targeted philosophical rebellions—each dropping or extending one specific classical assumption—culminating in the Curry-Howard isomorphism where proofs *are* programs.

---

## Curriculum Overview

| Unit | Weeks | Topic | Primary Texts | Lean 4 Module |
| :--- | :--- | :--- | :--- | :--- |
| **Part I** | **1–7** | **Classical Symbolic Logic** | | |
| 01 | 1 | Aristotle & The Stoics | Aristotle, *Prior Analytics* I.1–7; Sextus Empiricus, *Outlines of Pyrrhonism* II.134–167 | [`Unit01_AristotleStoics.lean`](LogicTutorial/Unit01_AristotleStoics.lean) |
| 02 | 2 | Algebraizing Thought | George Boole, *The Laws of Thought* (1854), Ch. I–III | [`Unit02_Boole.lean`](LogicTutorial/Unit02_Boole.lean) |
| 03 | 3–4 | Quantifiers & Function-Argument | Gottlob Frege, *Begriffsschrift* (1879), Preface & Part I; "On Sense and Reference" (1892) | [`Unit03_Frege.lean`](LogicTutorial/Unit03_Frege.lean) |
| 04 | 5–6 | Truth Tables & Natural Deduction | Wittgenstein, *Tractatus* (1921), 4.2–5.15; Gentzen, "Investigations into Logical Deduction" (1934), §§I–II | [`Unit04_WittgensteinGentzen.lean`](LogicTutorial/Unit04_WittgensteinGentzen.lean) |
| 05 | 7 | Syntax vs. Semantics | Alfred Tarski, "The Semantic Conception of Truth" (1944) | [`Unit05_Tarski.lean`](LogicTutorial/Unit05_Tarski.lean) |
| **Part II** | **8–15** | **Breaking the Classical Rules** | | |
| 06 | 8 | Many-Valued Logic & Future Contingents | Aristotle, *De Interpretatione* Ch. 9; Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" | [`Unit06_Lukasiewicz.lean`](LogicTutorial/Unit06_Lukasiewicz.lean) |
| 07 | 9–10 | Intuitionistic / Constructive Logic | L.E.J. Brouwer, "Intuitionism and Formalism" (1912); Arend Heyting, *Intuitionism: An Introduction* (1956) | [`Unit07_BrouwerHeyting.lean`](LogicTutorial/Unit07_BrouwerHeyting.lean) |
| 08 | 11–12 | Modal Logic & Possible Worlds | C.I. Lewis, *Survey* (1918) Ch. V; Ruth Barcan Marcus (1961); Saul Kripke, "Semantical Considerations" (1963) | [`Unit08_ModalLogic.lean`](LogicTutorial/Unit08_ModalLogic.lean) |
| 09 | 13–14 | Paraconsistent Logic & Dialetheism | Nuel Belnap, "How a Computer Should Think" / "A Useful Four-Valued Logic" (1977); Graham Priest, "The Logic of Paradox" (1979) | [`Unit09_BelnapPriest.lean`](LogicTutorial/Unit09_BelnapPriest.lean) |
| 10 | 15 | Capstone: Proofs Are Programs | Philip Wadler, "Propositions as Types" (2015); Per Martin-Löf, Siena Lectures (1983) | [`Unit10_PropositionsAsTypes.lean`](LogicTutorial/Unit10_PropositionsAsTypes.lean) |

---

## Repository Guide

- **[`SYLLABUS.md`](SYLLABUS.md)** — Full 15-week seminar guide: exact reading assignments, historical/philosophical notes, SJC-style opening questions, chalkboard exercises, and Lean 4 mappings.
- **[`CURRICULUM_PLAN.md`](CURRICULUM_PLAN.md)** — Pedagogical design, critique of the original 15-week arc, pacing adjustments, and rationale for primary-text pairings.
- **[`RESOURCES.md`](RESOURCES.md)** — Verified open-access links, public-domain translations, companion grammar manuals (van Heijenoort, Avigad's *LAMR* and *Theorem Proving in Lean 4*), and reference texts.
- **[`LogicTutorial/`](LogicTutorial/)** — Ten self-contained Lean 4 modules (pure Lean 4 core + `Std`, **no Mathlib required**) with worked examples and `sorry` exercises mapped to each unit.
- **[`Solutions/`](Solutions/)** — Complete, `sorry`-free reference proofs for every exercise across all 10 units, verified with `leanchecker` on Lean 4.35.0.

---

## How Each Week Works (Seminar + Practicum)

At St. John's, you don't learn Greek from Plato alone—you keep a grammar manual beside the primary text. Each week pairs:

1. **Seminar (90 min):** Read the primary text closely. Open with a genuine philosophical question from [`SYLLABUS.md`](SYLLABUS.md) (no lecturing—work through the text and the chalkboard together).
2. **Practicum (60 min):** Translate the week's core logical move into modern notation and prove it in the corresponding `LogicTutorial/UnitXX_*.lean` file, using Jeremy Avigad's [*Theorem Proving in Lean 4*](https://lean-lang.org/theorem_proving_in_lean4/) or [*Logic and Mechanized Reasoning*](https://avigad.github.io/lamr/) as your grammar manual.

---

## Quickstart: Running the Lean 4 Practicum

This repository uses **pure Lean 4 core + `Std`** (targeting **Lean 4.35.0**, with **zero external Lake dependencies**) and deliberately omits a `lean-toolchain` pin so it builds directly against the native Fedora system toolchain without `elan` downloading a separate compiler.

### Fedora Linux (Recommended — `mhough/scientific` COPR)

The complete Lean 4.35.0 stack, pre-built Lake libraries, and automated theorem provers are packaged natively as RPMs in the [`mhough/scientific`](https://copr.fedorainfracloud.org/coprs/mhough/scientific/) COPR repository:

```bash
sudo dnf copr enable mhough/scientific
sudo dnf install lean4
```

*(Note: `lean4` automatically pulls in `cadical` for SAT-backed `bv_decide` proofs and `leangz`, and ships `lean`, `lake`, and `leanchecker`. Optional companion packages for Jeremy Avigad's *Logic and Mechanized Reasoning* and extended Lean exploration: `sudo dnf install lean4-batteries lean4-aesop lean4-mathlib lean-repl python3-leanclient vampire python3-z3`.)*

Then clone, build, and kernel-check:

```bash
git clone https://github.com/m9h/spinning-up-in-logic.git
cd spinning-up-in-logic
lake build
lake check
```

### macOS / Other Linux (`elan`)

1. Install `elan` following the [Lean 4 Quickstart](https://lean-lang.org/lean4/doc/quickstart.html), set `elan default leanprover/lean4:v4.35.0`, and install the **lean4** extension in VS Code.
2. Clone and run `lake build`.
3. Open any file in `LogicTutorial/` in VS Code, place your cursor on a `sorry` exercise, and watch the Lean Infoview show the exact goal state and hypotheses.

---

## License

All curriculum materials, syllabus notes, and Lean 4 exercises are released under the [Apache License 2.0](LICENSE). Primary historical texts are linked to external public-domain or open-access repositories where available.
