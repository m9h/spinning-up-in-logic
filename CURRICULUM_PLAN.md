# Curriculum Architecture: Scope, Pacing & Methodological Design

This 15-week primary-source curriculum approaches formal logic neither purely as an uninterpreted syntactic calculus nor solely as informal philosophical history, but as a continuous foundational inquiry in which formal systems are constructed to resolve specific conceptual problems—and subsequent non-classical frameworks emerge through systematic revision of classical proof rules or semantic assumptions.

This document specifies the structural design of the syllabus, textual scope refinements across the fifteen weeks, and the pedagogical rationale governing the computational practica and Lean 4 formalizations.

---

## 1. Structural Foundations of the Syllabus

1. **Week 1 Juxtaposition (Aristotle and Chrysippus):** Standard introductory texts frequently commence with truth-functional connectives without addressing why ancient *propositional* logic (Stoic dialectic) and *categorical term* logic (Aristotelian syllogistic) constituted distinct formal paradigms requiring eventual unification. Pairing *Prior Analytics* with Sextus Empiricus's exposition of the five Stoic indemonstrables renders the significance of Frege's 1879 polyadic predicate calculus immediately apparent.
2. **Gentzen (1934) as the Proof-Theoretic Entryway to Lean 4:** Omitting Hilbert-style axiomatic derivations (such as *Principia Mathematica*) in favor of Gentzen's Natural Deduction establishes a direct correspondence with interactive theorem proving. Gentzen's introduction and elimination rules correspond directly to Lean 4's core tactics (`intro`, `exact`, `apply`, `constructor`, `cases`, and `exfalso`).
3. **Tarski (Week 7) as the Metatheoretic Pivot:** Situating Tarski's distinction between syntactic derivability ($\vdash$) and semantic consequence ($\models$) at the midpoint of the course furnishes the precise metatheoretic vocabulary required for Part II: classical logic may be modified either by generalizing its *semantic valuations and model structures* (Łukasiewicz, Kripke, Belnap, Priest) or by constraining its *rules of inference* to constructive justification (Brouwer, Heyting).
4. **The Type-Theoretic Capstone (Wadler and Martin-Löf):** Concluding with the Curry–Howard correspondence situates Lean 4 not merely as an automated verification tool, but as the mathematical synthesis of proof theory and computation.

---

## 2. Textual Scope & Pacing Refinements

### A. Week 1 — Restricting *Prior Analytics* to the Assertoric Syllogistic
- **Scope consideration:** *Prior Analytics* Book I, Chapters 1–7 includes Chapter 3 on modal syllogisms (apodeictic and problematic premises), an intricate interpretive domain that obscures the structural comparison between categorical term logic and Stoic propositional inference.
- **Assignment structure:** Assign **Book I, Chapters 1–2 and 4–6** (definitions of premise, term, syllogism, conversion rules, and the three assertoric figures). Reserve Chapter 3 as an optional historical point of comparison during **Weeks 11–12 (Modal Logic)**.

### B. Weeks 3–4 — Differentiating *Begriffsschrift* from *Über Sinn und Bedeutung*
- **Scope consideration:** Frege's *Begriffsschrift* (1879) develops a two-dimensional formal ideography for quantification, whereas *Über Sinn und Bedeutung* (1892) addresses philosophical semantics, identity statements, and intensional contexts. Treating both simultaneously can conflate syntactic quantification with theories of meaning.
- **Assignment structure:**
  - **Week 3:** *Begriffsschrift* Preface and Part I (§§1–12). Analyze Frege's judgment stroke (`⊢`), content stroke, material conditional, negation, and concavity quantifier, translating his two-dimensional derivations into contemporary first-order notation ($\forall x \exists y$) and Lean quantifier syntax (`∀`, `∃`).
  - **Week 4:** "On Sense and Reference" (analyzing cognitive significance in $a = a$ versus $a = b$, truth-values as the *Bedeutung* of declarative sentences, and referential opacity in oblique contexts), retaining *Begriffsschrift* §§13–22 and §§23–31 (on the ancestral of a relation) as optional extensions.

### C. Weeks 5–6 — Allocating Extended Instructional Weight to Natural Deduction
- **Scope consideration:** While Wittgenstein's *Tractatus* raises substantial philosophical questions regarding logical truth, mechanical evaluation of truth-functional matrices can be mastered within a single session. Gentzen's Natural Deduction, by contrast, provides the proof-theoretic foundation for the remainder of the curriculum.
- **Assignment structure:** Allocate **Week 5 (first half)** to *Tractatus* Props 4.31, 4.442, 4.46–4.466, and 5.15 (truth-functions and tautology as devoid of empirical content, with Prop. 5.502 on the joint-denial operator `N` optional), and dedicate **1.5 weeks** to Gentzen's "Investigations into Logical Deduction" §I and §II.1–5 (comparing intuitionistic `NJ` and classical `NK`, introduction/elimination symmetries, and *ex falso quodlibet*).

### D. Week 7 — Prioritizing Tarski (1944) Alongside Tarski (1933)
- **Scope consideration:** Tarski's 1933 monograph (*The Concept of Truth in Formalized Languages*, Introduction and §1) employs specialized Polish-school metamathematical notation that can impede an initial one-week study of semantic truth definitions.
- **Assignment structure:** Designate Tarski's 1944 exposition *"The Semantic Conception of Truth and the Foundations of Semantics"* (§§3–4 and 7–9) as the primary required text—focusing on the object-language/metalanguage hierarchy, Convention T, and $\vdash$ versus $\models$—while retaining the 1933 monograph (Introduction and §1) as supplementary technical reading.

### E. Weeks 11–12 — Distinguishing Propositional from Quantified Modal Logic
- **Scope consideration:** Kripke's (1963) *"Semantical Considerations on Modal Logic"* develops propositional relational frames $(W, R, V)$ in §§1–3 before introducing world-relative quantification domains in §4. Conversely, Ruth Barcan Marcus's (1961) *"Modalities and Intensional Languages"* focuses directly on quantified modal logic, the Barcan Formula ($\forall x \Box Fx \to \Box \forall x Fx$), and substitutivity of identicals across modal contexts.
- **Assignment structure:**
  - **Week 11:** C.I. Lewis (1918, Chapter V, §I on strict versus material implication) paired with Kripke (1963, §§1–3: normal modal systems $\mathbf{K}, \mathbf{T}, \mathbf{S4}, \mathbf{S5}$ and frame correspondence).
  - **Week 12:** Ruth Barcan Marcus (1961, pp. 303–313) paired with Kripke (1963, §4 on varying versus constant domains and countermodels to the Barcan Formula).

### F. Weeks 13–14 — Pairing Belnap (1977) with Priest (1979)
- **Bibliographic note:** In 1977, Nuel Belnap published two complementary essays presenting his four-valued logic ($\{\mathbf{T}, \mathbf{F}, \mathbf{Both}, \mathbf{None}\}$):
  1. *"How a Computer Should Think"* (in Ryle, ed., *Contemporary Aspects of Philosophy*) — a clear conceptual exposition motivating paraconsistent inference for automated databases subject to inconsistent inputs.
  2. *"A Useful Four-Valued Logic"* (in Dunn & Epstein, eds., *Modern Uses of Multiple-Valued Logic*) — a formal algebraic presentation based on bilattices of truth and information.
- **Assignment structure:** Assign *"How a Computer Should Think"* as the primary reading (with *"A Useful Four-Valued Logic"* as a formal reference) alongside Graham Priest's *"The Logic of Paradox"* (1979, §§I–IV) to contrast epistemic paraconsistency with ontological dialetheism.

### G. Week 15 — Wadler (2015) as Primary Synthesis, Martin-Löf (1983) as Advanced Extension
- **Assignment structure:** Philip Wadler's *"Propositions as Types"* (2015) offers a concise historical and technical synthesis connecting Gentzen, Curry, Howard, and Martin-Löf. Pair this reading with explicit comparisons between Lean 4 tactic scripts and underlying $\lambda$-calculus proof terms (`fun x => ...`, `Prod.mk`, `Sum.inl`). Retain Per Martin-Löf's 1983 Siena Lectures (*On the Meanings of the Logical Constants and the Justifications of the Logical Laws*) as an advanced supplementary monograph.

---

## 3. Methodological Principles for the Computational Practica

Requiring full formalization in Lean 4 during every week introduces artificial metatheoretic overhead: in Weeks 1–5, natural deduction has not yet been formulated historically, while in Weeks 8, 11–12, and 13–14, shallowly embedding non-classical semantics within Lean's intuitionistic meta-logic diverts focus toward inductive data representations rather than direct analysis of truth matrices, relational frames, and paraconsistent consequence.

Accordingly, each unit employs the computational paradigm most directly aligned with its formal apparatus:

1. **Finite-Domain Enumeration, CDCL SAT (`cadical`), and SMT (`z3`) for Algebraic and Model-Theoretic Units:**
   - **Week 1 (`01_aristotle_syllogisms.py`):** Exhaustive evaluation of all 256 four-figure categorical moods over finite power-set models demonstrates why non-empty term extensions validate 24 moods (including *Barbari* and *Darapti*), whereas modern empty-domain semantics validates 15.
   - **Week 2 (`02_boole_and_sat.py`) and Week 5 (`04a_wittgenstein_truth_tables.py`):** Connects Boole's idempotent class algebra and Wittgenstein's $2^n$ truth-functional valuations to contemporary **CDCL SAT solving** (`cadical`), following the approach of Avigad, Heule, and Nawrocki's *Logic and Mechanized Reasoning*.
   - **Weeks 3–4 (`03_frege_quantifiers_z3.py`) and Week 7 (`05_tarski_models_z3.py`):** Employs **Z3** (and optional first-order refutation via **Vampire** TPTP) to examine quantifier-alternation asymmetries and synthesize finite Tarskian countermodels $\mathcal{M}$.
   - **Week 8 (`06_lukasiewicz_three_valued.py`), Weeks 11–12 (`08_kripke_possible_worlds.py` and Kirsling's *Modal Logic Playground*), and Weeks 13–14 (`09_belnap_paraconsistent_db.py`):** Evaluates three-valued truth matrices, searches bounded Kripke counterframes via Z3, and models Belnap's four-valued First-Degree Entailment ($\mathbf{FDE}$) database under contradictory assertions.
2. **A Cohesive Three-Part Core Lean 4 Sequence (`LogicTutorial/`):**
   - **Core Lab 1 (Week 6 — Gentzen):** Preliminary visual derivation in *The Incredible Proof Machine*, followed by [`Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean), introducing Lean 4 precisely where Gentzen's introduction and elimination rules govern tactic reasoning (`intro`, `apply`, `constructor`, `cases`, `exfalso`).
   - **Core Lab 2 (Weeks 9–10 — Brouwer and Heyting):** [`Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean), demonstrating constructively within Lean's kernel why $\neg\neg(P \lor \neg P)$ is derivable without `Classical` axioms whereas $P \lor \neg P$ is not.
   - **Core Lab 3 (Week 15 — Curry–Howard):** [`Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean), replacing tactic abstractions with explicit $\lambda$-calculus terms to exhibit the Curry–Howard isomorphism between proofs and typed functional programs.
3. **Supplementary Lean 4 Formalizations (`OptionalLean/` and `Solutions/`):** Seven additional Lean 4 modules formalizing Aristotelian syllogisms, Boolean algebra (`bv_decide`), Fregean quantifiers, Tarskian soundness, Łukasiewicz $\mathbf{Ł}_3$, Kripke correspondence, and Belnap/Priest paraconsistent matrices are provided in [`OptionalLean/`](OptionalLean/), accompanied by kernel-verified proofs in [`Solutions/`](Solutions/).
