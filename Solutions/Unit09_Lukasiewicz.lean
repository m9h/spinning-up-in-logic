import OptionalLean.Unit09_Lukasiewicz

/-!
# Reference Solutions — Unit 09: Many-Valued Logic & Future Contingents — Łukasiewicz
-/

namespace Solutions.Unit09

open _root_.Unit09

theorem non_contradiction_fails_at_U : lneg (land .U (lneg .U)) ≠ .T := by
  decide

theorem l3_double_neg (p : L3) : lneg (lneg p) = p := by
  cases p <;> rfl

theorem l3_modus_ponens (p q : L3) (hp : p = .T) (hpq : limp p q = .T) : q = .T := by
  subst hp
  cases q <;> simp [limp] at hpq ⊢

theorem limp_not_material : ∃ p q : L3, limp p q ≠ lor (lneg p) q := by
  exact ⟨.U, .U, by decide⟩

end Solutions.Unit09
