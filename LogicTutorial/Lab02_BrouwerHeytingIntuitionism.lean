/-!
# Core Lean Lab 02 (Weeks 9–10): Intuitionistic / Constructive Logic — Brouwer & Heyting

Primary texts:
- L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913)
- Arend Heyting, *Intuitionism: An Introduction* (1956), Ch. I ("Disputation") & Ch. VII

Lean 4's core logic IS intuitionistic (constructive) logic!
In this file we do **not** use `Classical.em` or `Classical.byContradiction`.
Every theorem below must be proved constructively.
-/

namespace Unit07

variable (P Q : Prop)

/-- Worked Example: Triple-negation collapse (`¬¬¬P → ¬P`) IS constructively valid! -/
theorem triple_neg_collapse : ¬¬¬ P → ¬ P := by
  intro hnnnp hp
  apply hnnnp
  intro hnp
  exact hnp hp

/-- Worked Example: Even though we cannot prove `P ∨ ¬P` constructively,
    we CAN prove its double negation `¬¬(P ∨ ¬P)`! (Glivenko's Theorem in action.) -/
theorem not_not_em : ¬¬ (P ∨ ¬ P) := by
  intro h
  apply h
  right
  intro hp
  apply h
  left
  exact hp

/-- Exercise 7.1: Contraposition works constructively in one direction. -/
theorem constructive_contrapositive : (P → Q) → (¬ Q → ¬ P) := by
  sorry

/-- Exercise 7.2: Constructive De Morgan (3 of the 4 classical directions hold):
    `¬(P ∨ Q) ↔ (¬P ∧ ¬Q)`. -/
theorem demorgan_or_constructive : ¬ (P ∨ Q) ↔ (¬ P ∧ ¬ Q) := by
  sorry

/-- Exercise 7.3: Constructive half of De Morgan for `∧`:
    `(¬P ∨ ¬Q) → ¬(P ∧ Q)`. -/
theorem demorgan_and_to_not_constructive : (¬ P ∨ ¬ Q) → ¬ (P ∧ Q) := by
  sorry

/-- Exercise 7.4: Double Negation Introduction (`P → ¬¬P`). -/
theorem dni : P → ¬¬ P := by
  sorry

/-- Exercise 7.5: Constructive Equivalence of `LEM` and `DNE`.
    Without assuming either, prove that if Excluded Middle holds for all `P`,
    then Double Negation Elimination holds for all `P`, and vice versa. -/
theorem lem_iff_dne :
    (∀ A : Prop, A ∨ ¬ A) ↔ (∀ A : Prop, ¬¬ A → A) := by
  sorry

end Unit07
