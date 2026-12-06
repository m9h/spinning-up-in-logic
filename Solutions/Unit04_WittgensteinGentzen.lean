/-!
# Reference Solutions — Unit 04: Truth Tables & Natural Deduction — Wittgenstein & Gentzen
-/

namespace Solutions.Unit04

variable (P Q R : Prop)

theorem or_comm_nd : P ∨ Q → Q ∨ P := by
  intro h
  cases h with
  | inl hp => exact Or.inr hp
  | inr hq => exact Or.inl hq

theorem curry_nd : (P ∧ Q → R) ↔ (P → Q → R) := by
  constructor
  · intro h hp hq
    exact h ⟨hp, hq⟩
  · intro h hpq
    exact h hpq.1 hpq.2

theorem and_or_distrib_nd : P ∧ (Q ∨ R) → (P ∧ Q) ∨ (P ∧ R) := by
  intro h
  cases h with
  | intro hp hqr =>
    cases hqr with
    | inl hq => exact Or.inl ⟨hp, hq⟩
    | inr hr => exact Or.inr ⟨hp, hr⟩

theorem exfalso_nd : P → ¬ P → Q := by
  intro hp hnp
  exfalso
  exact hnp hp

theorem contraposition_classical : (¬ Q → ¬ P) → (P → Q) := by
  intro h hp
  apply Classical.byContradiction
  intro hnq
  exact h hnq hp

theorem peirce_law : ((P → Q) → P) → P := by
  intro h
  apply Classical.byContradiction
  intro hnp
  apply hnp
  apply h
  intro hp
  exfalso
  exact hnp hp

end Solutions.Unit04
