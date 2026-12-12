# Curriculum Architecture: Four-Part Arc, Scaffolding & Methodological Design

This 18-week, 14-unit primary-source curriculum approaches formal logic neither purely as an uninterpreted syntactic calculus nor solely as informal philosophical history, but as a cumulative conceptual arc: **from classical logic (Part I), through formalization and metatheory (Part II), across non-classical, intensional, and substructural logics (Part III), building systematically to a capstone study of the Curry–Howard–Lambek correspondence (Part IV)**.

This document specifies the structural design of the four parts, the progressive scaffolding preparing the categorical capstone, close-reading textual scope across the eighteen weeks, and the methodological rationale governing the Python/SAT/Z3 practica and Lean 4 formalizations.

---

## 1. The Four-Stage Conceptual Arc

1. **Part I — Classical Logic (Weeks 1–5, Units 01–04):**
   - Establishes why ancient *categorical term* logic (Aristotle) and *propositional connective* logic (Chrysippus/Stoics) constituted distinct paradigms, how Boole algebraized class selection via idempotence ($x^2 = x$), how Frege unified propositional and relational inference via function–argument syntax and variable-binding quantifiers, and how Wittgenstein's *Tractatus* characterized classical propositional validity through $2^n$ truth-functional matrices.
2. **Part II — Formalization & Metatheory (Weeks 6–7, Units 05–06):**
   - Makes **formalization itself** an explicit object of philosophical and mathematical analysis rather than merely a background notation.
   - **Unit 05 (Gentzen & Hilbert)** examines the transition from informal proof to finitary formal derivation systems—contrasting Hilbert-style axiomatics against Gentzen's Natural Deduction (`NJ`/`NK`) and Sequent Calculus (`LJ`/`LK`), and introducing mechanized proof checking in **Lean 4** (`Lab01_GentzenNaturalDeduction.lean`).
   - **Unit 06 (Tarski & Gödel)** stratifies object language and metalanguage, distinguishing syntactic derivability ($\Gamma \vdash \varphi$) from model-theoretic consequence ($\Gamma \models \varphi$). Soundness and Completeness bridge proof formalization and semantic interpretation, furnishing the exact coordinates required for Part III: non-classical logics arise either by transforming *semantic structures and valuations* ($\models$) or by revising *inference and structural rules* ($\vdash$).
3. **Part III — Non-Classical, Intensional & Substructural Logics (Weeks 8–16, Units 07–12):**
   - **Intensional & Relational Generalizations (Weeks 8–10):** **Modal Logic** (Unit 07: Lewis, Barcan Marcus, Kripke frames $(W, R, V)$) generalizes truth from a single static universe to relational worlds; **Temporal Logic** (Unit 08: Prior's bidirectional tense logic $\mathbf{G}, \mathbf{H}, \mathbf{F}, \mathbf{P}$ and Pnueli's LTL $\mathbf{X}, \mathbf{F}, \mathbf{G}, \mathbf{U}$) specializes relational semantics to flows of time $(T, <)$ and infinite computation traces for concurrent program verification.
   - **Many-Valued & Paraconsistent Valuations (Weeks 11–13):** **Łukasiewicz** (Unit 09) revisits Aristotle's future-contingents sea-battle—immediately following Prior's temporal analysis—by relaxing bivalence to $\{1, \frac{1}{2}, 0\}$, while **Belnap and Priest** (Unit 10) relax consistency to four-valued bilattices ($\mathbf{FDE}$) and dialetheist matrices ($\mathbf{LP}$) to block *ex falso quodlibet*.
   - **Constructive & Substructural Proof Theory (Weeks 14–16):** Positioning **Intuitionistic Logic** (Unit 11: Brouwer & Heyting, `Lab02_BrouwerHeytingIntuitionism.lean`) and **Linear Logic** (Unit 12: Girard) at the culmination of Part III creates a direct proof-theoretic runway into the capstone. Under the BHK interpretation, proofs become structured mathematical constructions rather than mere truth-values; under Girard's substructural analysis, restricting Gentzen's implicit **Weakening** and **Contraction** rules reveals propositions as consumable resources ($A \otimes B$, $A \multimap B$, $A \mathbin{\&} B$, $!A$).
4. **Part IV — Capstone: The Curry–Howard–Lambek Correspondence (Weeks 17–18, Units 13–14):**
   - **Unit 13 (Curry–Howard):** Synthesizes Gentzen's intuitionistic natural deduction with Church and Martin-Löf's typed $\lambda$-calculi (`Lab03_CurryHowardProofsAsPrograms.lean`), identifying propositions with types, proofs with functional programs, and cut/detour elimination with $\beta\eta$-evaluation.
   - **Unit 14 (Lambek & the Rosetta Stone):** Introduces Joachim Lambek's third pillar—**Cartesian Closed Categories (CCCs)**—in `Lab04_LambekCategoricalLogic.lean`. Proofs become morphisms, Gentzen's hypothesis and cut rules become categorical identity and composition, conjunction and implication become categorical products and exponential adjunctions ($\mathrm{Hom}(X \times A, B) \cong \mathrm{Hom}(X, B^A)$), and Baez & Stay's *Rosetta Stone* explains why relaxing Cartesian diagonals ($\Delta_A : A \to A \times A$) to **Symmetric Monoidal Closed Categories** recovers Girard's Linear Logic from Unit 12.

---

## 2. Progressive Scaffolding Toward Curry–Howard–Lambek

To ensure that the Weeks 17–18 capstone reads as an inevitable synthesis rather than an abrupt disciplinary shift, categorical and type-theoretic motifs are seeded explicitly at four earlier milestones:

- **Unit 02 (Boole) & Unit 11 (Heyting) — *Thin (Posetal) Categories vs. Proof Relevance*:** Boolean and Heyting algebras organize propositions under an entailment preorder $A \le B$, where *at most one* witness connects $A$ to $B$ (formalized as `props_cat_is_thin` in `Lab04`). Contrasting posetal provability with *proof-relevant* systems—where distinct derivations constitute distinct morphisms $f \neq g : A \to B$ (`types_cat_is_proof_relevant`)—motivates lifting Heyting lattices to full categories.
- **Unit 03 (Frege) — *Function–Argument Typing & Judgment Strokes*:** Frege's replacement of subject–predicate grammar by typed predicates (`P : α → Prop`) and his separation of judgeable content (`— A`) from asserted judgment (`⊢ A`) prepare Martin-Löf's type-theoretic judgment forms (`a : A`).
- **Unit 05 (Gentzen) — *Structural Rules, Cut & Currying*:** Introducing Gentzen's Sequent Calculus alongside Natural Deduction highlights identity ($A \vdash A$), associative composition/cut ($A \vdash B, B \vdash C \implies A \vdash C$), currying (`(P ∧ Q → R) ↔ (P → Q → R)`, Exercise 1.2 in `Lab01`), and the structural rules of Weakening, Contraction, and Exchange.
- **Unit 12 (Girard) — *Cartesian Products vs. Monoidal Tensors*:** Proving No-Cloning (`¬ MILL [A] (A ⊗ A)`) and No-Discarding (`¬ MILL [A, B] A`) in Multiplicative Linear Logic makes transparent why Cartesian categorical products (`A × B`, possessing projections $\pi_1, \pi_2$ and diagonal $\Delta_A$) enforce intuitionistic contraction and weakening, whereas monoidal tensors (`A ⊗ B`) do not.

---

## 3. Close-Reading Textual Scope & Pacing Refinements

- **Week 1 (Aristotle):** Restrict *Prior Analytics* Book I to **Chapters 1–2 and 4–6** (assertoric figures), reserving Chapter 3 on modal syllogisms as an optional historical point of comparison during Unit 07 (Modal Logic).
- **Week 2 (Boole):** Focus close reading on *The Laws of Thought* **Chapters II–III** (elective symbols and idempotence $x^2 = x$), leaving Chapter I optional.
- **Weeks 3–4 (Frege):** Separate *Begriffsschrift* Preface and Part I (**§§1–12**, formal ideography and nested quantification) in Week 3 from *"On Sense and Reference"* (1892, identity and intensional opacity) in Week 4, retaining *Begriffsschrift* §§13–22 and §§23–31 (on the ancestral) as optional extensions.
- **Weeks 5–6 (Wittgenstein vs. Gentzen & Hilbert):** Assign *Tractatus* **Props 4.31, 4.442, 4.46–4.466, and 5.15** (with Prop. 5.502 on `N` optional) in Week 5 to close Part I on extensional truth-tables, then dedicate Week 6 to Gentzen's *"Investigations into Logical Deduction"* **§I and §II.1–5** (supplemented by selections from Hilbert's 1925 *"On the Infinite"* and Gentzen §III on sequent structural rules) to open Part II on proof formalization.
- **Week 7 (Tarski):** Designate Tarski's 1944 *"The Semantic Conception of Truth"* (**§§3–4 and 7–9**) as the required close-reading text, retaining Tarski (1933, Intro & §1) and Gödel (1930/1931 completeness vs. incompleteness context) as supplementary technical readings.
- **Weeks 8–10 (Modal $\rightarrow$ Temporal):** Pair C.I. Lewis (1918, **Ch. V, §I**) and Kripke (1963, **§§1–3**) in Week 8 with Ruth Barcan Marcus (1961, **pp. 303–313**) and Kripke (**§4**) in Week 9, followed directly in Week 10 by Arthur Prior (*Time and Modality*, 1957, **Ch. I–II**) and Amir Pnueli (*"The Temporal Logic of Programs"*, 1977, **§§1–3**).
- **Week 11 (Łukasiewicz after Prior):** Studying *De Interpretatione* Ch. 9 and Łukasiewicz (1920/1922) immediately after Prior enables direct comparison between temporal/branching-time treatments of future contingents and truth-functional three-valued matrices ($\mathbf{Ł}_3$ vs. $\mathbf{K}_3$).
- **Weeks 12–13 (Belnap & Priest):** Pair Belnap's *"How a Computer Should Think"* (1977) in Week 12 with Priest's *"The Logic of Paradox"* (1979, **§§I–IV**) in Week 13.
- **Weeks 14–16 (Constructive $\rightarrow$ Linear):** Pair Brouwer (1912) in Week 14 and Heyting (1956, **Ch. I "Disputation", pp. 1–12**, with Ch. VII as optional formal reference) in Week 15 with Girard's *"Linear Logic"* (1987, **Introduction & §1.1–1.2**) and Wadler's *"A Taste of Linear Logic"* (1993, **§§1–3**) in Week 16.
- **Weeks 17–18 (Two-Week CHL Capstone):** Dedicate Week 17 to Wadler (*"Propositions as Types"*, 2015) and Howard (1969/1980, **§§1–2**, with Martin-Löf 1983 as supplementary monograph), and Week 18 to Lambek & Scott (*Introduction to Higher-Order Categorical Logic*, 1986, **Part I, §§0–6**; foundational papers: Lambek 1968/1969) paired with Baez & Stay (*"A Rosetta Stone"*, 2010, **§§1–2 & §4**).

---

## 4. Methodological Design of the Computational Practica

1. **Automated Decision Procedures & Model Synthesis (`labs/` — Python, `cadical`, `z3`):**
   - **Classical Logic (Units 01–04):** Finite power-set enumeration of all 256 four-figure syllogistic moods (`01`), DIMACS CNF encoding and CaDiCaL CDCL SAT solving (`02`), Z3 first-order quantifier alternation and optional Vampire TPTP superposition (`03`), and Wittgenstein `N`-operator functional completeness (`04`).
   - **Formalization Metatheory (Unit 06):** Z3 finite countermodel synthesis constructing a three-element non-abelian monoid (`06_tarski_models_z3.py`) to demonstrate semantic independence ($\text{Monoid} \not\models \text{Commutativity}$).
   - **Non-Classical & Substructural Logics (Units 07–10, 12):** Bounded Z3 Kripke counterframe search (`07`), Prior temporal density/transitivity frame checks paired with Z3 Bounded Model Checking of mutual-exclusion protocols in Pnueli's LTL (`08`), $\mathbf{Ł}_3$/$\mathbf{K}_3$ matrices (`09`), Belnap four-valued database querying (`10`), and a focused dyadic sequent prover for Girard's Intuitionistic Linear Logic `{1, ⊗, &, ⊸, !}` (`12`).
2. **A Four-Part Zero-Dependency Core Lean 4 Sequence (`LogicTutorial/`):**
   - **Core Lab 01 (Unit 05 — Gentzen):** [`Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean).
   - **Core Lab 02 (Unit 11 — Brouwer & Heyting):** [`Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean).
   - **Core Lab 03 (Unit 13 — Curry–Howard):** [`Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean), including $\lambda$-combinators, products, coproducts, CPS double negation, and dependent $\Sigma/\Pi$ currying.
   - **Core Lab 04 (Unit 14 — Lambek & CCCs):** [`Lab04_LambekCategoricalLogic.lean`](LogicTutorial/Lab04_LambekCategoricalLogic.lean), formalizing `DeductiveCategory` and `CartesianClosed` from scratch in pure Lean 4 core, contrasting posetal `PropsCat`/`PropsCCC` against proof-relevant `TypesCat`/`TypesCCC`, and deriving abstract categorical diagonals, swaps, and global Modus Ponens.
3. **Complete Supplementary Formalizations & Kernel-Verified Solutions (`OptionalLean/` & `Solutions/`):**
   - Ten supplementary Lean 4 modules in [`OptionalLean/`](OptionalLean/) cover every remaining unit (Units 01–04, 06–10, and 12—including Pnueli LTL invariance induction in `Unit08_TemporalLogic.lean` and a proved No-Cloning resource-conservation metatheorem in `Unit12_LinearLogic.lean`), paired 1-to-1 with fourteen `sorry`-free solution modules in [`Solutions/`](Solutions/).
