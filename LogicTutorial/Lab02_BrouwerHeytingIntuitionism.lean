/-!
# Core Lean Lab 02 (Unit 11, Weeks 14–15): Intuitionistic & Constructive Logic — Brouwer & Heyting

Primary texts:
- L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913)
- Arend Heyting, *Intuitionism: An Introduction* (1956), Ch. I ("Disputation", pp. 1–12)

Lean 4's foundational type theory implements intuitionistic (constructive) logic.
Accordingly, this module excludes classical axioms (`Classical.em` and `Classical.byContradiction`);
all theorems below are established strictly within the constructive kernel, preparing directly for
resource-sensitive substructural proofs (**Unit 12**) and the Curry–Howard–Lambek correspondence
(**Units 13–14**).
-/

namespace Unit11

variable (P Q : Prop)

/-- Worked Example: Triple-negation reduction (`¬¬¬P → ¬P`) is constructively derivable. -/
theorem triple_neg_collapse : ¬¬¬ P → ¬ P := by
  intro hnnnp hp
  apply hnnnp
  intro hnp
  exact hnp hp

/-- Worked Example: Although `P ∨ ¬P` is not constructively valid, its double negation
    `¬¬(P ∨ ¬P)` is intuitionistically provable (an instance of Glivenko's Theorem). -/
theorem not_not_em : ¬¬ (P ∨ ¬ P) := by
  intro h
  apply h
  right
  intro hp
  apply h
  left
  exact hp

/-- Exercise 11.1: Contraposition works constructively in one direction. -/
theorem constructive_contrapositive : (P → Q) → (¬ Q → ¬ P) := by
  sorry

/-- Exercise 11.2: Constructive De Morgan (3 of the 4 classical directions hold):
    `¬(P ∨ Q) ↔ (¬P ∧ ¬Q)`. -/
theorem demorgan_or_constructive : ¬ (P ∨ Q) ↔ (¬ P ∧ ¬ Q) := by
  sorry

/-- Exercise 11.3: Constructive half of De Morgan for `∧`:
    `(¬P ∨ ¬Q) → ¬(P ∧ Q)`. -/
theorem demorgan_and_to_not_constructive : (¬ P ∨ ¬ Q) → ¬ (P ∧ Q) := by
  sorry

/-- Exercise 11.4: Double Negation Introduction (`P → ¬¬P`). -/
theorem dni : P → ¬¬ P := by
  sorry

/-- Exercise 11.5: Constructive Equivalence of `LEM` and `DNE`.
    Without assuming either, prove that if Excluded Middle holds for all `P`,
    then Double Negation Elimination holds for all `P`, and vice versa. -/
theorem lem_iff_dne :
    (∀ A : Prop, A ∨ ¬ A) ↔ (∀ A : Prop, ¬¬ A → A) := by
  sorry

end Unit11
