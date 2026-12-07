/-!
# Core Lean Lab 03 (Week 15): Capstone — Proofs Are Programs (Curry-Howard)

Primary texts:
- Philip Wadler, "Propositions as Types" (2015)
- Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications
  of the Logical Laws" (1983 Siena Lectures)

Under the Curry-Howard correspondence:
- Implication `A → B`    is Function type `A → B`
- Conjunction `A ∧ B`    is Product type `A × B`
- Disjunction `A ∨ B`    is Sum type `A ⊕ B`
- Falsity `⊥` (`False`)  is Empty type `Empty`
- A **proof** of `A`     is a **program** (term) of type `A`!

Here we write side-by-side tactic proofs (on `Prop`) and raw lambda-calculus terms (on `Type`).
-/

namespace Unit10

section ProofTermsVsTactics

variable (A B C : Prop)

/-- Worked Example 1 (Tactic style): `A → B → A`. -/
theorem k_tactic : A → B → A := by
  intro ha _hb
  exact ha

/-- Worked Example 2 (Lambda term style): the exact same proof is the K combinator! -/
theorem k_term : A → B → A :=
  fun ha _hb => ha

/-- Worked Example 3 (Term style for `∧`): `A ∧ B → B ∧ A` is just pair swapping. -/
theorem swap_prop_term : A ∧ B → B ∧ A :=
  fun h => ⟨h.2, h.1⟩

end ProofTermsVsTactics

section TypeTheoryPrograms

variable (A B C : Type)

/-- Exercise 10.1: Write the **S combinator** as a pure lambda term (no `by` tactics!).
    Compare with Gentzen's `→`-Elimination and Hilbert's Axiom S. -/
def s_combinator : (A → B → C) → (A → B) → A → C :=
  sorry

/-- Exercise 10.2: Product swapping (`A × B → B × A`) as a pure program. -/
def swap_prod : A × B → B × A :=
  sorry

/-- Exercise 10.3: Sum elimination (`A ⊕ B → B ⊕ A`) using `match` or `Sum.elim`. -/
def swap_sum : A ⊕ B → B ⊕ A :=
  sorry

/-- Exercise 10.4: Currying (`(A × B → C) → (A → B → C)`) as a pure lambda term. -/
def curry_term : (A × B → C) → (A → B → C) :=
  sorry

/-- Exercise 10.5: *Ex falso quodlibet* (`Empty → A`) as a program. -/
def exfalso_term : Empty → A :=
  sorry

end TypeTheoryPrograms

end Unit10
