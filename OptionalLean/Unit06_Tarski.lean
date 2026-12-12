/-!
# Unit 06 (Week 7): Syntax, Semantics & Metatheory — Alfred Tarski

Primary text:
- Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944)

Tarski establishes a rigorous metatheoretic distinction between:
- **Syntactic Derivability** (`⊢ φ`): formal deduction via rules of inference.
- **Semantic Consequence** (`v ⊨ φ`): truth preservation across interpretations/valuations.

Below we define an inductive propositional object language (`Form`), a Tarskian valuation (`eval`),
a Hilbert-style axiomatic calculus (`Prov`), and establish **Soundness**: every syntactically
derivable formula is semantically valid under all valuations.
-/

namespace Unit06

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

/-- Exercise 6.1: Prove that Axiom K is semantically valid. -/
theorem valid_axK (φ ψ : Form) : Valid (.imp φ (.imp ψ φ)) := by
  sorry

/-- Exercise 6.2: Prove that Axiom S is semantically valid. -/
theorem valid_axS (φ ψ χ : Form) :
    Valid (.imp (.imp φ (.imp ψ χ)) (.imp (.imp φ ψ) (.imp φ χ))) := by
  sorry

/-- Exercise 6.3: Prove that Double Negation Elimination (`axDN`) is semantically valid. -/
theorem valid_axDN (φ : Form) : Valid (.imp (.neg (.neg φ)) φ) := by
  sorry

/-- Exercise 6.4: **Soundness Theorem** (`⊢ φ → ⊨ φ`).
    If `Prov φ`, then `Valid φ`. -/
theorem soundness {φ : Form} (h : Prov φ) : Valid φ := by
  sorry

end Unit06
