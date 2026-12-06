/-!
# Unit 04 (Weeks 5–6): Truth Tables & Natural Deduction — Wittgenstein & Gentzen

Primary texts:
- Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.2–5.15
- Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §§I–II

Gentzen's Natural Deduction gives each connective an Introduction rule (how to prove it)
and an Elimination rule (how to use it). Lean 4's core tactics mirror Gentzen's `NJ`
(intuitionistic) and `NK` (classical, with `Classical.byContradiction`).
-/

namespace Unit04

variable (P Q R : Prop)

/-- Worked Example: `→`-Introduction (`intro`) and `→`-Elimination (`apply`).
    Gentzen's proof of `P → P` takes one line, unlike Frege/Russell's axioms. -/
theorem imp_self : P → P := by
  intro hp
  exact hp

/-- Worked Example: `∧`-Elimination (`cases`) and `∧`-Introduction (`constructor`). -/
theorem and_comm_nd : P ∧ Q → Q ∧ P := by
  intro h
  cases h with
  | intro hp hq =>
    constructor
    · exact hq
    · exact hp

/-- Exercise 4.1: `∨`-Elimination (`cases`) and `∨`-Introduction (`Or.inl` / `Or.inr`). -/
theorem or_comm_nd : P ∨ Q → Q ∨ P := by
  sorry

/-- Exercise 4.2: Currying (`(P ∧ Q → R) ↔ (P → Q → R)`). -/
theorem curry_nd : (P ∧ Q → R) ↔ (P → Q → R) := by
  sorry

/-- Exercise 4.3: Distributivity of `∧` over `∨`. -/
theorem and_or_distrib_nd : P ∧ (Q ∨ R) → (P ∧ Q) ∨ (P ∧ R) := by
  sorry

/-- Exercise 4.4: `⊥`-Elimination (`exfalso` — *ex falso quodlibet*). -/
theorem exfalso_nd : P → ¬ P → Q := by
  sorry

/-- Exercise 4.5: Classical Contraposition (Gentzen's `NK`, using `Classical.byContradiction`). -/
theorem contraposition_classical : (¬ Q → ¬ P) → (P → Q) := by
  sorry

/-- Exercise 4.6: Peirce's Law (only provable in `NK`, not `NJ`). -/
theorem peirce_law : ((P → Q) → P) → P := by
  sorry

end Unit04
