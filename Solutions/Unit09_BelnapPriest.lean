import LogicTutorial.Unit09_BelnapPriest

/-!
# Reference Solutions — Unit 09: Paraconsistent Logic & Dialetheism — Belnap & Priest
-/

namespace Solutions.Unit09

open _root_.Unit09

theorem belnap_lem_fails :
    ∃ p : Belnap4, bDesignated (bOr p (bNeg p)) = false := by
  exact ⟨.None, rfl⟩

theorem belnap_disjunctive_syllogism_fails :
    ∃ p q : Belnap4,
      bDesignated (bOr p q) = true ∧
      bDesignated (bNeg p) = true ∧
      bDesignated q = false := by
  exact ⟨.Both, .F, rfl, rfl, rfl⟩

theorem lp_lem_valid (p : LP) : lpDesignated (lpOr p (lpNeg p)) = true := by
  cases p <;> rfl

theorem lp_explosion_fails :
    ∃ p q : LP, lpDesignated (lpAnd p (lpNeg p)) = true ∧ lpDesignated q = false := by
  exact ⟨.B, .F, rfl, rfl⟩

end Solutions.Unit09
