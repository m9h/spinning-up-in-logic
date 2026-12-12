/-!
# Core Lean Lab 03 (Unit 13, Week 17): Capstone I — Proofs as Programs (Curry–Howard)

Primary texts:
- Philip Wadler, "Propositions as Types" (2015)
- William A. Howard, "The Formulae-as-Types Notion of Construction" (1969 / pub. 1980)
- Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications
  of the Logical Laws" (1983 Siena Lectures)

Under the Curry–Howard isomorphism (the first two legs of Curry–Howard–Lambek):
- Implication `A → B`               corresponds to Function type `A → B`
- Conjunction `A ∧ B`               corresponds to Cartesian product type `A × B`
- Disjunction `A ∨ B`               corresponds to Disjoint sum type `A ⊕ B`
- Truth `⊤` (`True`)                corresponds to Singleton unit type `Unit`
- Falsity `⊥` (`False`)             corresponds to Uninhabited empty type `Empty`
- Universal `∀ x : α, P x`          corresponds to Dependent Π-type `(x : α) → P x`
- Existential `∃ x : α, P x`        corresponds to Dependent Σ-type `Sigma P` (`Σ x : α, P x`)
- A **proof** of `A`                corresponds to a **typed term (program)** inhabiting `A`
- **Proof normalization** (Gentzen) corresponds to **β/η program evaluation**.

This module contrasts tactic derivations over `Prop` with explicit typed λ-calculus terms over `Type`.
-/

namespace Unit13

section ProofTermsVsTactics

variable (A B C : Prop)

/-- Worked Example 1 (Tactic derivation): `A → B → A`. -/
theorem k_tactic : A → B → A := by
  intro ha _hb
  exact ha

/-- Worked Example 2 (Explicit λ-term): the identical proof term is the K combinator. -/
theorem k_term : A → B → A :=
  fun ha _hb => ha

/-- Worked Example 3 (Explicit proof term for `∧`): `A ∧ B → B ∧ A` as projection permutation. -/
theorem swap_prop_term : A ∧ B → B ∧ A :=
  fun h => ⟨h.2, h.1⟩

end ProofTermsVsTactics

section TypeTheoryPrograms

variable (A B C : Type)

/-- Exercise 13.1: Define the **S combinator** directly as a typed λ-term (without tactic mode).
    Compare its structure with Gentzen's `→`-Elimination and Hilbert's Axiom S. -/
def s_combinator : (A → B → C) → (A → B) → A → C :=
  sorry

/-- Exercise 13.2: Product swapping (`A × B → B × A`) as a pure program. -/
def swap_prod : A × B → B × A :=
  sorry

/-- Exercise 13.3: Sum elimination (`A ⊕ B → B ⊕ A`) using `match` or `Sum.elim`. -/
def swap_sum : A ⊕ B → B ⊕ A :=
  sorry

/-- Exercise 13.4: Currying (`(A × B → C) → (A → B → C)`) as a pure lambda term. -/
def curry_term : (A × B → C) → (A → B → C) :=
  sorry

/-- Exercise 13.5: *Ex falso quodlibet* (`Empty → A`) as a program. -/
def exfalso_term : Empty → A :=
  sorry

/-- Exercise 13.6: Continuation-Passing Style (CPS) return (`A → ((A → Empty) → Empty)`),
    the computational realization of Constructive Double Negation Introduction (`P → ¬¬P`). -/
def cps_double_neg : A → ((A → Empty) → Empty) :=
  sorry

/-- Exercise 13.7: Dependent Currying over Σ- and Π-types:
    `(Sigma P → C) → ((x : α) → P x → C)`,
    generalizing `(∃ x, P x) → C  ↔  ∀ x, P x → C` to dependent type theory (`Sigma P` is `Σ x : α, P x`). -/
def dependent_curry {α : Type} {P : α → Type} :
    (Sigma P → C) → ((x : α) → P x → C) :=
  sorry

end TypeTheoryPrograms

end Unit13
