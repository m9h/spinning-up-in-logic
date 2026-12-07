# Curriculum Plan: Critique, Pacing & Pedagogical Refinements

The 15-week "Fifth-Year Johnnie Logic Tutorial" arc is unusually cohesive because it treats logic neither as dry symbol-pushing nor as disembodied philosophy, but as a **2,300-year conversation** in which each formal system is invented to solve a specific philosophical problem—and each non-classical logic is a targeted rebellion against a specific classical rule.

This document records a structural critique of the original outline, concrete pacing refinements, and the design principles behind the Lean 4 companion modules.

---

## 1. What Already Works Exceptionally Well

1. **The Week 1 Juxtaposition (Aristotle + Chrysippus):** Almost every modern logic textbook starts with truth tables and never mentions why *propositional* logic (Stoics) and *predicate/term* logic (Aristotle) had to be fused. Pairing *Prior Analytics* with Sextus Empiricus's account of the Stoic five indemonstrables makes Frege's 1879 achievement immediately intelligible.
2. **Gentzen (1934) as the Bridge to Lean 4:** Skipping Russell & Whitehead's *Principia Mathematica* axiomatics in favor of Gentzen's Natural Deduction is the single best pedagogical decision in the syllabus. Gentzen's introduction/elimination rules map 1-to-1 onto Lean 4's `intro`, `exact`, `apply`, `constructor`, `cases`, and `exfalso`.
3. **Tarski (Week 7) as the Hinge:** Placing Tarski's $\vdash$ (syntactic provability) vs. $\models$ (semantic truth) right at the midpoint gives the group the exact conceptual vocabulary needed to understand Part II: you can break a logic either by changing its *semantics* (Łukasiewicz, Kripke, Priest) or by restricting its *proof rules* (Brouwer/Heyting).
4. **The Capstone (Wadler / Martin-Löf):** Ending with Curry-Howard turns Lean 4 from "a nice homework checker" into the philosophical culmination of the entire 15 weeks.

---

## 2. Critique & Recommended Refinements

### A. Week 1 — Trim *Prior Analytics* to Assertoric Syllogisms
- **Friction point:** *Prior Analytics* Book I, Ch. 1–7 includes Ch. 3 (modal syllogisms: "necessarily belongs to"), which is notoriously thorny even for specialists and distracts from the core Aristotle-vs.-Stoics contrast.
- **Refinement:** Assign **I.1–2 and I.4–6** (definitions of premise, term, syllogism, conversion, and the three figures of assertoric syllogisms). Save Ch. 3 as an optional callback during **Weeks 11–12 (Modal Logic)**.

### B. Weeks 3–4 — Separate Frege's *Begriffsschrift* from *Sinn und Bedeutung*
- **Friction point:** *Begriffsschrift* Part I is dense technical notation; *Über Sinn und Bedeutung* (1892) is philosophy of language rather than formal syntax. Mixing both without a clear split can leave beginners unsure what the Lean practicum is testing.
- **Refinement:**
  - **Week 3:** *Begriffsschrift* Preface + Part I (§§1–12). Spend the chalkboard session decoding Frege's 2D judgment stroke (`⊢`), content stroke, conditional, negation, and concavity quantifier, then translate them into modern $\forall x \exists y$ notation and Lean `∀` / `∃`.
  - **Week 4:** "On Sense and Reference" (focusing on $a = a$ vs. $a = b$, why sentences have truth-values as their *Bedeutung*, and oblique contexts) + *Begriffsschrift* Part I (§§13–22) or Part III on the ancestral relation.

### C. Weeks 5–6 — Give Gentzen More Room Than Wittgenstein
- **Friction point:** Wittgenstein's *Tractatus* 4.2–5.15 is rich philosophically, but mechanically truth tables take one session to master. Gentzen's Natural Deduction, by contrast, is the engine for the remaining 9 weeks.
- **Refinement:** Use a **0.5 / 1.5 split**: half a week (1 seminar) on *Tractatus* 4.2–5.15 (truth-functions, tautologies as saying nothing, the `N`-operator), and **1.5 weeks (3 sessions)** on Gentzen §§I–II (`NJ` vs. `NK`, every intro/elim rule, and `ex falso quodlibet`).

### D. Week 7 — Use Tarski (1944) as Primary, (1933) as Optional Reference
- **Friction point:** Tarski's 1933 monograph (*The Concept of Truth in Formalized Languages*, Intro & §1) is rewarding but heavy on 1930s Polish-school metalanguage machinery. In a 1-week slot, beginners spend all their energy parsing notation instead of grasping Convention T and $\vdash$ vs. $\models$.
- **Refinement:** Make Tarski's 1944 *"The Semantic Conception of Truth"* the **required** primary text, and list the 1933 Intro & §1 as optional deeper reading for anyone who wants the full formal construction.

### E. Weeks 11–12 — Flag the Jump from Propositional to Quantified Modal Logic
- **Friction point:** Kripke (1963) *"Semantical Considerations on Modal Logic"* introduces propositional Kripke frames ($W, R, V$) in §§1–3 and only turns to quantifiers and domains in §4. Meanwhile, Ruth Barcan Marcus (1961) *"Modalities and Intensional Languages"* is all about quantified modal logic, the Barcan Formula ($\forall x \Box Fx \to \Box \forall x Fx$), and substitution of identicals.
- **Refinement:**
  - **Week 11:** C.I. Lewis (1918, Ch. V on strict vs. material implication) + Kripke (1963, §§1–3: normal modal logics $\mathbf{K}, \mathbf{T}, \mathbf{S4}, \mathbf{S5}$ and frame conditions).
  - **Week 12:** Ruth Barcan Marcus (1961) + Kripke (1963, §4 on variable domains and the Barcan Formula).

### F. Weeks 13–14 — Pair Belnap's *"How a Computer Should Think"* with Priest (1979)
- **Bibliographic note:** In 1977, Nuel Belnap published two closely related papers on the same four-valued logic ($\{\text{True}, \text{False}, \text{Both}, \text{Neither}\}$):
  1. *"How a Computer Should Think"* (in Ryle, ed., *Contemporary Aspects of Philosophy*) — written in lively, accessible prose specifically about database reasoning under contradiction.
  2. *"A Useful Four-Valued Logic"* (in Dunn & Epstein, eds., *Modern Uses of Multiple-Valued Logic*) — more algebraic and technical.
- **Refinement:** Assign *"How a Computer Should Think"* as the primary seminar reading (keeping *"A Useful Four-Valued Logic"* as a technical companion) alongside Graham Priest's *"The Logic of Paradox"* (1979).

### G. Week 15 — Wadler (2015) Required, Martin-Löf (1983) Optional Bonus
- **Refinement:** Wadler's *"Propositions as Types"* (2015) is 10 pages, crystal clear, and explicitly traces Gentzen $\to$ Curry $\to$ Howard $\to$ Martin-Löf. Pair it with a live walkthrough of Lean 4 proof terms (`fun x => ...`, `And.intro`, `Or.inl`) vs. tactics. Keep Martin-Löf's 1983 Siena Lectures (*On the Meanings of the Logical Constants and the Justifications of the Logical Laws*) as an optional "Week 16" deep dive.

---

## 3. Design Principles for the Computational Practicum ("Right Machine for the Era")

Forcing Lean 4 onto *every* week creates unnecessary friction: in Weeks 1–5, Natural Deduction has not even been invented yet, and in Weeks 8, 11–12, and 13–14, encoding non-classical semantics inside Lean's meta-logic forces beginners to wrestle with inductive embeddings when they should be exploring truth matrices, Kripke graphs, and contradictory databases directly.

Instead, we match each historical breakthrough to the computational tool that makes its core idea most visceral:

1. **Finite-Domain Enumeration, SAT (`cadical`), and SMT (`z3`) for Semantic & Pre-Gentzen Weeks:**
   - **Week 1 (`01_aristotle_syllogisms.py`):** Exhaustively checking all 256 categorical moods immediately reveals why Aristotle got 24 valid moods (*existential import*: *Barbari*, *Darapti*) while modern empty-set semantics gets 15.
   - **Week 2 (`02_boole_and_sat.py`) & Week 5 (`04a_wittgenstein_truth_tables.py`):** Connects Boole's 1854 equations and Wittgenstein's $2^n$ truth tables directly to modern **CDCL SAT solving** (`cadical`), following Jeremy Avigad's *Logic and Mechanized Reasoning*.
   - **Weeks 3–4 (`03_frege_quantifiers_z3.py`) & Week 7 (`05_tarski_models_z3.py`):** Uses **Z3** (and optional **Vampire** TPTP) to test multiple generality and synthesize concrete finite Tarskian countermodels $\mathcal{M}$ before students ever write a tactic proof.
   - **Week 8 (`06_lukasiewicz_three_valued.py`), Weeks 11–12 (`08_kripke_possible_worlds.py` + Ross Kirsling's *Modal Logic Playground*), & Weeks 13–14 (`09_belnap_paraconsistent_db.py`):** Interactive truth matrices, Z3 Kripke frame countermodel synthesis, and a live simulation of Belnap's 1977 4-valued contradictory sensor database.
2. **A Focused 3-Lab Core Lean 4 Arc (`LogicTutorial/`):**
   - **Core Lab 1 (Week 6 — Gentzen):** Visual warmup in *The Incredible Proof Machine*, followed by [`Lab01_GentzenNaturalDeduction.lean`](LogicTutorial/Lab01_GentzenNaturalDeduction.lean)—introducing Lean 4 right when Gentzen's Intro/Elim rules explain every tactic (`intro`, `apply`, `constructor`, `cases`, `exfalso`).
   - **Core Lab 2 (Weeks 9–10 — Brouwer & Heyting):** [`Lab02_BrouwerHeytingIntuitionism.lean`](LogicTutorial/Lab02_BrouwerHeytingIntuitionism.lean)—experiencing first-hand why Lean's constructive kernel proves `¬¬(P ∨ ¬P)` without `Classical` while blocking `P ∨ ¬P`.
   - **Core Lab 3 (Week 15 — Curry-Howard):** [`Lab03_CurryHowardProofsAsPrograms.lean`](LogicTutorial/Lab03_CurryHowardProofsAsPrograms.lean)—stripping away `by` tactics to reveal that proofs *are* $\lambda$-calculus programs.
3. **Optional Deep-Dive Lean Embeddings (`OptionalLean/` & `Solutions/`):** The 7 non-core Lean modules (Aristotle, Boole/`bv_decide`, Frege, Tarski soundness, Łukasiewicz, Kripke frames, and Belnap/Priest) remain available in [`OptionalLean/`](OptionalLean/)—with complete kernel-checked solutions in [`Solutions/`](Solutions/)—for participants who want extra Lean practice.
