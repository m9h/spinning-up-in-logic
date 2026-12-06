/-!
# Reference Solutions — Unit 01: Aristotle & The Stoics
-/

namespace Solutions.Unit01

section Syllogisms

variable {α : Type} (A B C : α → Prop)

theorem celarent
    (hBC : ∀ x, B x → ¬ C x)
    (hAB : ∀ x, A x → B x) :
    ∀ x, A x → ¬ C x := by
  intro x hAx
  exact hBC x (hAB x hAx)

theorem darii
    (hBC : ∀ x, B x → C x)
    (hAB : ∃ x, A x ∧ B x) :
    ∃ x, A x ∧ C x := by
  cases hAB with
  | intro x hx =>
    exact ⟨x, hx.1, hBC x hx.2⟩

theorem ferio
    (hBC : ∀ x, B x → ¬ C x)
    (hAB : ∃ x, A x ∧ B x) :
    ∃ x, A x ∧ ¬ C x := by
  cases hAB with
  | intro x hx =>
    exact ⟨x, hx.1, hBC x hx.2⟩

end Syllogisms

section StoicIndemonstrables

variable (P Q : Prop)

theorem stoic_2_modus_tollens (h1 : P → Q) (h2 : ¬ Q) : ¬ P := by
  intro hp
  exact h2 (h1 hp)

theorem stoic_3_negated_conj (h1 : ¬ (P ∧ Q)) (h2 : P) : ¬ Q := by
  intro hq
  exact h1 ⟨h2, hq⟩

theorem stoic_5_disjunctive_syllogism_left (h1 : P ∨ Q) (h2 : ¬ P) : Q := by
  cases h1 with
  | inl hp => exact False.elim (h2 hp)
  | inr hq => exact hq

theorem stoic_5_disjunctive_syllogism_right (h1 : P ∨ Q) (h2 : ¬ Q) : P := by
  cases h1 with
  | inl hp => exact hp
  | inr hq => exact False.elim (h2 hq)

end StoicIndemonstrables

end Solutions.Unit01
