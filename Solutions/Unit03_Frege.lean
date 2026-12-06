/-!
# Reference Solutions — Unit 03: Quantifiers & Function-Argument Structure — Gottlob Frege
-/

namespace Solutions.Unit03

section MultipleGenerality

variable {α : Type}

theorem quantifier_swap_counterexample :
    (∀ x : Bool, ∃ y : Bool, x = y) ∧ ¬ (∃ y : Bool, ∀ x : Bool, x = y) := by
  constructor
  · intro x
    exact ⟨x, rfl⟩
  · intro h
    cases h with
    | intro y hy =>
      have ht := hy true
      have hf := hy false
      rw [← ht] at hf
      contradiction

theorem forall_and_distrib (P Q : α → Prop) :
    (∀ x, P x ∧ Q x) ↔ (∀ x, P x) ∧ (∀ x, Q x) := by
  constructor
  · intro h
    exact ⟨fun x => (h x).1, fun x => (h x).2⟩
  · intro h x
    exact ⟨h.1 x, h.2 x⟩

theorem not_exists_iff_forall_not (P : α → Prop) :
    (¬ ∃ x, P x) ↔ (∀ x, ¬ P x) := by
  constructor
  · intro h x hx
    exact h ⟨x, hx⟩
  · intro h hex
    cases hex with
    | intro x hx => exact h x hx

theorem not_forall_implies_exists_not (P : α → Prop)
    (h : ¬ ∀ x, P x) : ∃ x, ¬ P x := by
  apply Classical.byContradiction
  intro hne
  apply h
  intro x
  apply Classical.byContradiction
  intro hnpx
  exact hne ⟨x, hnpx⟩

end MultipleGenerality

section IdentityAndSense

theorem eq_symm_trans {α : Type} {a b c : α}
    (hab : a = b) (hcb : c = b) : a = c := by
  rw [hab, hcb]

end IdentityAndSense

end Solutions.Unit03
