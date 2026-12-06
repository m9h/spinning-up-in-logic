/-!
# Unit 02 (Week 2): Algebraizing Thought — George Boole

Primary text:
- George Boole, *An Investigation of the Laws of Thought* (1854), Ch. I–III.

Boole discovered that the algebra of classes obeys `x * x = x` (idempotence),
forcing all truth/class-selection values onto `{0, 1}` (`false` and `true`).
In Lean 4, `Bool` is the exact computational realization of Boole's algebra,
and `decide` automatically checks finite Boolean equations.
-/

namespace Unit02

/-- Worked Example: Boole's Fundamental Law of Thought (`x * x = x`, idempotence).
    "White things that are white are white." -/
theorem boole_idempotence (x : Bool) : (x && x) = x := by
  cases x <;> rfl

/-- Worked Example: Boole's Law of Non-Contradiction (`x * (1 - x) = 0`). -/
theorem boole_non_contradiction (x : Bool) : (x && !x) = false := by
  decide

/-- Exercise 2.1: Idempotence of inclusive disjunction (`x || x = x`). -/
theorem boole_or_idempotence (x : Bool) : (x || x) = x := by
  sorry

/-- Exercise 2.2: Excluded Middle in Boolean algebra (`x || !x = true`). -/
theorem boole_excluded_middle (x : Bool) : (x || !x) = true := by
  sorry

/-- Exercise 2.3: Absorption law (`x && (x || y) = x`). -/
theorem boole_absorption (x y : Bool) : (x && (x || y)) = x := by
  sorry

/-- Exercise 2.4: De Morgan's Law for negation and conjunction. -/
theorem boole_demorgan_and (x y : Bool) : !(x && y) = (!x || !y) := by
  sorry

/-- Exercise 2.5: Boole's original addition was *exclusive* disjunction (`xor`).
    Show that `xor x x = false` (unlike inclusive `or`). -/
theorem boole_xor_self (x : Bool) : xor x x = false := by
  sorry

end Unit02
