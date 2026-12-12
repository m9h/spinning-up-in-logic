/-!
# Unit 09 (Week 11): Many-Valued Logic & Future Contingents — Aristotle & Łukasiewicz

Primary texts:
- Aristotle, *De Interpretatione*, Ch. 9 ("Tomorrow's Sea-Battle")
- Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" (1922/1946)

To rescue future contingents from fatalism, Łukasiewicz introduces a third truth
value `U` (1/2, indeterminate/possible) alongside `T` (1) and `F` (0).
We implement `L3` in Lean 4 and verify which classical laws survive and which fail.
-/

namespace Unit09

/-- Łukasiewicz's three truth values: True (1), Undetermined (1/2), False (0). -/
inductive L3 : Type where
  | T : L3
  | U : L3
  | F : L3
  deriving DecidableEq, Repr

/-- Łukasiewicz negation: ¬T = F, ¬U = U, ¬F = T. -/
def lneg : L3 → L3
  | .T => .F
  | .U => .U
  | .F => .T

/-- Łukasiewicz conjunction (min): T ∧ x = x, F ∧ x = F, U ∧ U = U. -/
def land : L3 → L3 → L3
  | .F, _  => .F
  | _, .F  => .F
  | .U, _  => .U
  | _, .U  => .U
  | .T, .T => .T

/-- Łukasiewicz disjunction (max). -/
def lor : L3 → L3 → L3
  | .T, _  => .T
  | _, .T  => .T
  | .U, _  => .U
  | _, .U  => .U
  | .F, .F => .F

/-- Łukasiewicz implication: `min(1, 1 - a + b)`.
    Crucially, `U → U = T` (unlike Kleene's strong three-valued logic). -/
def limp : L3 → L3 → L3
  | .F, _  => .T
  | _, .T  => .T
  | .U, .U => .T
  | .U, .F => .U
  | .T, .U => .U
  | .T, .F => .F

/-- Worked Example: Excluded Middle (`P ∨ ¬P`) fails in `L3` when `P = U` ("sea-battle"). -/
theorem lem_fails_at_U : lor .U (lneg .U) ≠ .T := by
  decide

/-- Worked Example: Reflexive implication (`P → P`) remains valid across all `P : L3`. -/
theorem self_imp_valid (p : L3) : limp p p = .T := by
  cases p <;> rfl

/-- Exercise 9.1: Non-Contradiction (`¬(P ∧ ¬P)`) also fails to be `T` at `P = U`. -/
theorem non_contradiction_fails_at_U : lneg (land .U (lneg .U)) ≠ .T := by
  sorry

/-- Exercise 9.2: Double Negation (`¬¬P = P`) still holds in `L3`. -/
theorem l3_double_neg (p : L3) : lneg (lneg p) = p := by
  sorry

/-- Exercise 9.3: Modus Ponens is valid in `L3`:
    if `p = .T` and `limp p q = .T`, then `q = .T`. -/
theorem l3_modus_ponens (p q : L3) (hp : p = .T) (hpq : limp p q = .T) : q = .T := by
  sorry

/-- Exercise 9.4: Show that Łukasiewicz's implication is *not* definable as `¬p ∨ q`
    (find a counterexample `p, q : L3`). -/
theorem limp_not_material : ∃ p q : L3, limp p q ≠ lor (lneg p) q := by
  sorry

end Unit09
