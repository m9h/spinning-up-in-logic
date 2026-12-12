/-!
# Unit 03 (Weeks 3–4): Quantifiers & Function-Argument Structure — Gottlob Frege

Primary texts:
- Gottlob Frege, *Begriffsschrift* (1879), Preface & Part I (§§1–12)
- Gottlob Frege, "On Sense and Reference" (*Über Sinn und Bedeutung*, 1892)

Frege replaced Aristotle's subject-predicate grammar with functions `P : α → Prop`
and nested quantifiers `∀` and `∃`, solving the problem of multiple generality.
-/

namespace Unit03

section MultipleGenerality

variable {α : Type} (R : α → α → Prop)

/-- Worked Example: Quantifier swap (strong → weak).
    If there is someone whom everyone loves (`∃ y, ∀ x, R x y`),
    then everyone loves someone (`∀ x, ∃ y, R x y`). -/
theorem exists_forall_implies_forall_exists
    (h : ∃ y, ∀ x, R x y) : ∀ x, ∃ y, R x y := by
  cases h with
  | intro y hy =>
    intro x
    exact ⟨y, hy x⟩

/-- Exercise 3.1: Failure of the converse quantifier alternation.
    Establish a finite counterexample over `Bool`:
    `∀ x, ∃ y, x = y` holds, whereas `∃ y, ∀ x, x = y` is refutable. -/
theorem quantifier_swap_counterexample :
    (∀ x : Bool, ∃ y : Bool, x = y) ∧ ¬ (∃ y : Bool, ∀ x : Bool, x = y) := by
  sorry

/-- Exercise 3.2: Distributivity of `∀` over `∧`. -/
theorem forall_and_distrib (P Q : α → Prop) :
    (∀ x, P x ∧ Q x) ↔ (∀ x, P x) ∧ (∀ x, Q x) := by
  sorry

/-- Exercise 3.3: Constructive De Morgan for `∃`. -/
theorem not_exists_iff_forall_not (P : α → Prop) :
    (¬ ∃ x, P x) ↔ (∀ x, ¬ P x) := by
  sorry

/-- Exercise 3.4: Classical De Morgan for `∀` (requires `Classical.byContradiction`). -/
theorem not_forall_implies_exists_not (P : α → Prop)
    (h : ¬ ∀ x, P x) : ∃ x, ¬ P x := by
  sorry

end MultipleGenerality

section IdentityAndSense

/-- Worked Example: Leibniz's Law / Substitutivity of Identicals.
    If `a = b` and `P a`, then `P b`.
    (In "On Sense and Reference", Frege analyzes why substitutivity fails in intensional contexts.) -/
theorem leibniz_subst {α : Type} (P : α → Prop) {a b : α}
    (hab : a = b) (ha : P a) : P b := by
  rw [← hab]
  exact ha

/-- Exercise 3.5: Symmetry and transitivity of identity. -/
theorem eq_symm_trans {α : Type} {a b c : α}
    (hab : a = b) (hcb : c = b) : a = c := by
  sorry

end IdentityAndSense

end Unit03
