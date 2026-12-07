import Std.Tactic.BVDecide

/-!
# Unit 02 (Week 2): Algebraizing Thought — George Boole

Primary text:
- George Boole, *An Investigation of the Laws of Thought* (1854), Ch. I–III.

Boole discovered that the algebra of classes obeys `x * x = x` (idempotence),
forcing all truth/class-selection values onto `{0, 1}` (`false` and `true`).
In Lean 4, `Bool` is the exact computational realization of Boole's algebra,
`decide +revert` checks finite Boolean equations over free variables by evaluation,
and `bv_decide` discharges Boolean / bitvector goals via the external CaDiCaL SAT solver
(packaged alongside `lean4` in Fedora's `mhough/scientific` COPR).
-/

namespace Unit02

/-- Worked Example: Boole's Fundamental Law of Thought (`x * x = x`, idempotence).
    "White things that are white are white." -/
theorem boole_idempotence (x : Bool) : (x && x) = x := by
  cases x <;> rfl

/-- Worked Example: Boole's Law of Non-Contradiction (`x * (1 - x) = 0`). -/
theorem boole_non_contradiction (x : Bool) : (x && !x) = false := by
  decide +revert

/-- Worked Example (SAT solver): Bitwise Boolean commutativity via CaDiCaL (`bv_decide`). -/
theorem bv_and_comm (x y : BitVec 8) : x &&& y = y &&& x := by
  bv_decide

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

/-- Exercise 2.5: Boole's original addition was *exclusive* disjunction (`bne` / `!=`).
    Show that `bne x x = false` (unlike inclusive `||`). -/
theorem boole_xor_self (x : Bool) : bne x x = false := by
  sorry

end Unit02
