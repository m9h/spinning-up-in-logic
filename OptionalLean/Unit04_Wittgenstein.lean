/-!
# Unit 04 (Week 5): Truth-Functional Analysis & Tautology — Ludwig Wittgenstein

Primary text:
- Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.2–5.15 & 5.502

In the *Tractatus*, every molecular proposition is a truth-function of elementary propositions,
and every truth-function is generated uniformly by repeated application of Wittgenstein's
**joint-denial (`N` / NOR) operator** (Prop. 5.502). Below we verify truth-functional completeness
of `nor` over `Bool` and contrast tautologies against contradictions.
-/

namespace Unit04

/-- Wittgenstein's binary joint-denial operator `N(p, q)` (NOR): true iff both arguments are false. -/
def wNor (p q : Bool) : Bool :=
  !(p || q)

def nNot (p : Bool) : Bool :=
  wNor p p

def nOr (p q : Bool) : Bool :=
  nNot (wNor p q)

def nAnd (p q : Bool) : Bool :=
  wNor (nNot p) (nNot q)

def nImp (p q : Bool) : Bool :=
  nOr (nNot p) q

/-- Worked Example: Negation is definable from `wNor`. -/
theorem nNot_correct (p : Bool) : nNot p = !p := by
  cases p <;> rfl

/-- Exercise 4.1: Inclusive disjunction is definable from `wNor` alone. -/
theorem nOr_correct (p q : Bool) : nOr p q = (p || q) := by
  sorry

/-- Exercise 4.2: Conjunction is definable from `wNor` alone. -/
theorem nAnd_correct (p q : Bool) : nAnd p q = (p && q) := by
  sorry

/-- Exercise 4.3: Material implication is definable from `wNor` alone. -/
theorem nImp_correct (p q : Bool) : nImp p q = (!p || q) := by
  sorry

/-- Exercise 4.4: Modus Ponens is a truth-functional tautology (`Tractatus` 6.1221):
    `((p → q) ∧ p) → q` evaluates to `true` across all truth-possibilities. -/
theorem modus_ponens_tautology (p q : Bool) :
    nImp (nAnd (nImp p q) p) q = true := by
  sorry

end Unit04
