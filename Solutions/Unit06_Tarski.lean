import OptionalLean.Unit06_Tarski

/-!
# Reference Solutions — Unit 06: Syntax, Semantics & Metatheory — Alfred Tarski
-/

namespace Solutions.Unit06

open _root_.Unit06

theorem valid_axK (φ ψ : Form) : Valid (.imp φ (.imp ψ φ)) := by
  intro v
  dsimp [eval]
  cases eval v φ <;> cases eval v ψ <;> rfl

theorem valid_axS (φ ψ χ : Form) :
    Valid (.imp (.imp φ (.imp ψ χ)) (.imp (.imp φ ψ) (.imp φ χ))) := by
  intro v
  dsimp [eval]
  cases eval v φ <;> cases eval v ψ <;> cases eval v χ <;> rfl

theorem valid_axDN (φ : Form) : Valid (.imp (.neg (.neg φ)) φ) := by
  intro v
  dsimp [eval]
  cases eval v φ <;> rfl

theorem soundness {φ : Form} (h : Prov φ) : Valid φ := by
  induction h with
  | axK a b => exact valid_axK a b
  | axS a b c => exact valid_axS a b c
  | axDN a => exact valid_axDN a
  | mp _ _ ih1 ih2 =>
    intro v
    exact eval_mp v _ _ (ih1 v) (ih2 v)

end Solutions.Unit06
