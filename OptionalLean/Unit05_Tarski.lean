/-!
# Unit 05 (Week 7): Syntax vs. Semantics — Alfred Tarski

Primary text:
- Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944)

Tarski draws the sharp line between:
- **Syntax / Provability** (`⊢ φ`): manipulating formulas by formal rules.
- **Semantics / Truth** (`v ⊨ φ`): evaluating formulas in a model/valuation.

Below we build a tiny propositional object language (`Form`), a Tarskian valuation (`eval`),
a tiny axiomatic proof system (`Prov`), and prove **Soundness**: every provable formula is
true in every valuation.
-/

namespace Unit05

/-- Object-language formulas: variables, negation, and implication. -/
inductive Form : Type where
  | var : Nat → Form
  | neg : Form → Form
  | imp : Form → Form → Form
  deriving Repr

/-- Tarskian semantic valuation relative to an assignment `v : Nat → Bool`. -/
def eval (v : Nat → Bool) : Form → Bool
  | .var n   => v n
  | .neg φ   => !(eval v φ)
  | .imp φ ψ => !(eval v φ) || (eval v ψ)

/-- Semantic validity: `φ` is true under every valuation `v`. -/
def Valid (φ : Form) : Prop :=
  ∀ v : Nat → Bool, eval v φ = true

/-- Syntactic provability (`⊢ φ`): Hilbert-style K, S, and Modus Ponens. -/
inductive Prov : Form → Prop where
  | axK (φ ψ : Form) : Prov (.imp φ (.imp ψ φ))
  | axS (φ ψ χ : Form) :
      Prov (.imp (.imp φ (.imp ψ χ)) (.imp (.imp φ ψ) (.imp φ χ)))
  | axDN (φ : Form) : Prov (.imp (.neg (.neg φ)) φ)
  | mp {φ ψ : Form} : Prov (.imp φ ψ) → Prov φ → Prov ψ

/-- Worked Example: `eval` respects Modus Ponens semantically. -/
theorem eval_mp (v : Nat → Bool) (φ ψ : Form)
    (h1 : eval v (.imp φ ψ) = true) (h2 : eval v φ = true) :
    eval v ψ = true := by
  simp [eval] at h1
  cases hφ : eval v φ <;> simp_all

/-- Exercise 5.1: Prove that Axiom K is semantically valid. -/
theorem valid_axK (φ ψ : Form) : Valid (.imp φ (.imp ψ φ)) := by
  sorry

/-- Exercise 5.2: Prove that Axiom S is semantically valid. -/
theorem valid_axS (φ ψ χ : Form) :
    Valid (.imp (.imp φ (.imp ψ χ)) (.imp (.imp φ ψ) (.imp φ χ))) := by
  sorry

/-- Exercise 5.3: Prove that Double Negation Elimination (`axDN`) is semantically valid. -/
theorem valid_axDN (φ : Form) : Valid (.imp (.neg (.neg φ)) φ) := by
  sorry

/-- Exercise 5.4: **Soundness Theorem** (`⊢ φ → ⊨ φ`).
    If `Prov φ`, then `Valid φ`. -/
theorem soundness {φ : Form} (h : Prov φ) : Valid φ := by
  sorry

end Unit05
