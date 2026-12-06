/-!
# Reference Solutions — Unit 07: Intuitionistic / Constructive Logic — Brouwer & Heyting
-/

namespace Solutions.Unit07

variable (P Q : Prop)

theorem constructive_contrapositive : (P → Q) → (¬ Q → ¬ P) := by
  intro hpq hnq hp
  exact hnq (hpq hp)

theorem demorgan_or_constructive : ¬ (P ∨ Q) ↔ (¬ P ∧ ¬ Q) := by
  constructor
  · intro h
    exact ⟨fun hp => h (Or.inl hp), fun hq => h (Or.inr hq)⟩
  · intro h hpq
    cases hpq with
    | inl hp => exact h.1 hp
    | inr hq => exact h.2 hq

theorem demorgan_and_to_not_constructive : (¬ P ∨ ¬ Q) → ¬ (P ∧ Q) := by
  intro h hpq
  cases h with
  | inl hnp => exact hnp hpq.1
  | inr hnq => exact hnq hpq.2

theorem dni : P → ¬¬ P := by
  intro hp hnp
  exact hnp hp

theorem lem_iff_dne :
    (∀ A : Prop, A ∨ ¬ A) ↔ (∀ A : Prop, ¬¬ A → A) := by
  constructor
  · intro hlem A hnnA
    cases hlem A with
    | inl hA  => exact hA
    | inr hnA => exact False.elim (hnnA hnA)
  · intro hdne A
    apply hdne (A ∨ ¬ A)
    intro h
    apply h
    right
    intro hA
    apply h
    left
    exact hA

end Solutions.Unit07
