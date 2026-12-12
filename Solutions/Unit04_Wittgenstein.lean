import OptionalLean.Unit04_Wittgenstein

/-!
# Reference Solutions — Unit 04: Truth-Functional Analysis & Tautology — Wittgenstein
-/

namespace Solutions.Unit04

open _root_.Unit04

theorem nOr_correct (p q : Bool) : nOr p q = (p || q) := by
  cases p <;> cases q <;> rfl

theorem nAnd_correct (p q : Bool) : nAnd p q = (p && q) := by
  cases p <;> cases q <;> rfl

theorem nImp_correct (p q : Bool) : nImp p q = (!p || q) := by
  cases p <;> cases q <;> rfl

theorem modus_ponens_tautology (p q : Bool) :
    nImp (nAnd (nImp p q) p) q = true := by
  cases p <;> cases q <;> rfl

end Solutions.Unit04
