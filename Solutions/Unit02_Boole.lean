import Std.Tactic.BVDecide

/-!
# Reference Solutions — Unit 02: Algebraizing Thought — George Boole
-/

namespace Solutions.Unit02

theorem boole_or_idempotence (x : Bool) : (x || x) = x := by
  decide +revert

theorem boole_excluded_middle (x : Bool) : (x || !x) = true := by
  decide +revert

theorem boole_absorption (x y : Bool) : (x && (x || y)) = x := by
  decide +revert

theorem boole_demorgan_and (x y : Bool) : !(x && y) = (!x || !y) := by
  decide +revert

theorem boole_xor_self (x : Bool) : bne x x = false := by
  decide +revert

end Solutions.Unit02
