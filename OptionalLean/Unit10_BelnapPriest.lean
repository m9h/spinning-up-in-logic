/-!
# Unit 10 (Weeks 12–13): Paraconsistent Logic & Dialetheism — Belnap & Priest

Primary texts:
- Nuel Belnap, "How a Computer Should Think" / "A Useful Four-Valued Logic" (1977)
- Graham Priest, "The Logic of Paradox" (1979)

Paraconsistent logics reject **Explosion** (*ex falso quodlibet*: `P ∧ ¬P ⊢ Q`).
1. Belnap's 4-valued `FDE` models a database told `None`, `T`, `F`, or `Both`.
2. Priest's 3-valued `LP` (`T`, `B`, `F`) treats `B` ("both true and false") as designated.
-/

namespace Unit10

section BelnapFDE

/-- Belnap's four epistemic states for a computer database. -/
inductive Belnap4 : Type where
  | None : Belnap4
  | T    : Belnap4
  | F    : Belnap4
  | Both : Belnap4
  deriving DecidableEq, Repr

/-- Designated ("told true") values in Belnap's FDE: `T` and `Both`. -/
def bDesignated : Belnap4 → Bool
  | .T    => true
  | .Both => true
  | _     => false

/-- Negation in Belnap4: swaps `T` and `F`, fixes `None` and `Both`. -/
def bNeg : Belnap4 → Belnap4
  | .T    => .F
  | .F    => .T
  | .None => .None
  | .Both => .Both

/-- Conjunction in Belnap4 (truth-lattice meet). -/
def bAnd : Belnap4 → Belnap4 → Belnap4
  | .F, _     => .F
  | _, .F     => .F
  | .T, x     => x
  | x, .T     => x
  | .Both, .Both => .Both
  | .None, .None => .None
  | .Both, .None => .F
  | .None, .Both => .F

/-- Disjunction in Belnap4 (truth-lattice join). -/
def bOr : Belnap4 → Belnap4 → Belnap4
  | .T, _     => .T
  | _, .T     => .T
  | .F, x     => x
  | x, .F     => x
  | .Both, .Both => .Both
  | .None, .None => .None
  | .Both, .None => .T
  | .None, .Both => .T

/-- Worked Example: **Failure of Explosion** in Belnap4.
    Under `p = .Both` and `q = .F`, `p ∧ ¬p` is designated whereas `q` is undesignated. -/
theorem belnap_explosion_fails :
    ∃ p q : Belnap4, bDesignated (bAnd p (bNeg p)) = true ∧ bDesignated q = false := by
  exact ⟨.Both, .F, rfl, rfl⟩

/-- Exercise 10.1: Failure of Excluded Middle in Belnap4 (at `p = .None`). -/
theorem belnap_lem_fails :
    ∃ p : Belnap4, bDesignated (bOr p (bNeg p)) = false := by
  sorry

/-- Exercise 10.2: Invalidity of Disjunctive Syllogism (`p ∨ q, ¬p ⊢ q`) in Belnap4. -/
theorem belnap_disjunctive_syllogism_fails :
    ∃ p q : Belnap4,
      bDesignated (bOr p q) = true ∧
      bDesignated (bNeg p) = true ∧
      bDesignated q = false := by
  sorry

end BelnapFDE

section PriestLP

/-- Priest's Logic of Paradox (LP): `T` (only true), `B` (both true & false), `F` (only false). -/
inductive LP : Type where
  | T : LP
  | B : LP
  | F : LP
  deriving DecidableEq, Repr

def lpDesignated : LP → Bool
  | .T => true
  | .B => true
  | .F => false

def lpNeg : LP → LP
  | .T => .F
  | .B => .B
  | .F => .T

def lpOr : LP → LP → LP
  | .T, _ => .T
  | _, .T => .T
  | .B, _ => .B
  | _, .B => .B
  | .F, .F => .F

def lpAnd : LP → LP → LP
  | .F, _ => .F
  | _, .F => .F
  | .B, _ => .B
  | _, .B => .B
  | .T, .T => .T

/-- Exercise 10.3: In contrast to Belnap4, Excluded Middle (`p ∨ ¬p`) holds universally in Priest's LP. -/
theorem lp_lem_valid (p : LP) : lpDesignated (lpOr p (lpNeg p)) = true := by
  sorry

/-- Exercise 10.4: Explosion still fails in Priest's LP (a dialetheia `p = .B` does not
    make an arbitrary `q = .F` designated). -/
theorem lp_explosion_fails :
    ∃ p q : LP, lpDesignated (lpAnd p (lpNeg p)) = true ∧ lpDesignated q = false := by
  sorry

end PriestLP

end Unit10
