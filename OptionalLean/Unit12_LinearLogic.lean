/-!
# Unit 12 (Week 16): Substructural & Linear Logic — Resource-Sensitive Proofs — Girard

Primary texts:
- Jean-Yves Girard, "Linear Logic" (*Theoretical Computer Science* 50, 1987)
- Philip Wadler, "A Taste of Linear Logic" (1993)

Classical and intuitionistic sequent calculi (**Unit 05**) silently permit two structural rules:
- **Weakening** (discarding unused assumptions): `Γ ⊢ C  ⇒  A :: Γ ⊢ C`
- **Contraction** (duplicating assumptions):     `A :: A :: Γ ⊢ C  ⇒  A :: Γ ⊢ C`

Girard's **Intuitionistic Linear Logic (ILL)** drops unrestricted Weakening and Contraction,
retaining only **Exchange** (permutation of resources):
1. In Section 1 (`ILL`), we formalize the substructural sequent calculus for `{1, ⊗, &, ⊸, !}`,
   observing how `&` provides external choice (`A & B ⊢ A`) and `!A` restores controlled duplication.
2. In Section 2 (`MILL`), we prove an exact **Resource-Conservation Metatheorem** for the
   multiplicative `{atom, 1, ⊗}` fragment, establishing formally inside Lean 4 that neither
   **cloning** (`A ⊢ A ⊗ A`) nor **discarding** (`A, B ⊢ A`) is derivable without `!`.
-/

namespace Unit12

/-- Formulas of Intuitionistic Linear Logic. -/
inductive LinForm : Type where
  | atom   : Nat → LinForm
  | one    : LinForm
  | tensor : LinForm → LinForm → LinForm
  | with_  : LinForm → LinForm → LinForm
  | lolli  : LinForm → LinForm → LinForm
  | bang   : LinForm → LinForm
  deriving DecidableEq, Repr

section FullILL

/-- Substructural sequent calculus `ILL Γ C` (`Γ ⊢ C`).
    Notice: `exchange` is permitted on arbitrary resources, whereas `weakening` and `contraction`
    are restricted exclusively to `!`-marked formulas (`bangWeak`, `bangContract`). -/
inductive ILL : List LinForm → LinForm → Prop where
  | ax (A : LinForm) :
      ILL [A] A
  | exchange {Γ₁ Γ₂ : List LinForm} {A B C : LinForm} :
      ILL (Γ₁ ++ B :: A :: Γ₂) C → ILL (Γ₁ ++ A :: B :: Γ₂) C
  | oneR :
      ILL [] .one
  | oneL {Γ : List LinForm} {C : LinForm} :
      ILL Γ C → ILL (.one :: Γ) C
  | tensorR {Γ₁ Γ₂ : List LinForm} {A B : LinForm} :
      ILL Γ₁ A → ILL Γ₂ B → ILL (Γ₁ ++ Γ₂) (.tensor A B)
  | tensorL {Γ : List LinForm} {A B C : LinForm} :
      ILL (A :: B :: Γ) C → ILL (.tensor A B :: Γ) C
  | withR {Γ : List LinForm} {A B : LinForm} :
      ILL Γ A → ILL Γ B → ILL Γ (.with_ A B)
  | withL1 {Γ : List LinForm} {A B C : LinForm} :
      ILL (A :: Γ) C → ILL (.with_ A B :: Γ) C
  | withL2 {Γ : List LinForm} {A B C : LinForm} :
      ILL (B :: Γ) C → ILL (.with_ A B :: Γ) C
  | lolliR {Γ : List LinForm} {A B : LinForm} :
      ILL (A :: Γ) B → ILL Γ (.lolli A B)
  | lolliL {Γ₁ Γ₂ : List LinForm} {A B C : LinForm} :
      ILL Γ₁ A → ILL (B :: Γ₂) C → ILL (.lolli A B :: (Γ₁ ++ Γ₂)) C
  | bangDerelict {Γ : List LinForm} {A C : LinForm} :
      ILL (A :: Γ) C → ILL (.bang A :: Γ) C
  | bangWeak {Γ : List LinForm} {A C : LinForm} :
      ILL Γ C → ILL (.bang A :: Γ) C
  | bangContract {Γ : List LinForm} {A C : LinForm} :
      ILL (.bang A :: .bang A :: Γ) C → ILL (.bang A :: Γ) C

/-- Worked Example: Linear Identity (`⊢ A ⊸ A`) consumes `A` once to produce `A`. -/
theorem ill_id (A : LinForm) : ILL [] (.lolli A A) :=
  .lolliR (.ax A)

/-- Exercise 12.1: Symmetric Monoidal Swap (`A ⊗ B ⊢ B ⊗ A`) using `tensorL`, `exchange`, `tensorR`. -/
theorem ill_tensor_comm (A B : LinForm) :
    ILL [.tensor A B] (.tensor B A) := by
  sorry

/-- Exercise 12.2: Linear Currying (`(A ⊗ B) ⊸ C ⊢ A ⊸ (B ⊸ C)`),
    foreshadowing the Symmetric Monoidal Closed adjunction in **Unit 14**. -/
theorem ill_curry (A B C : LinForm) :
    ILL [.lolli (.tensor A B) C] (.lolli A (.lolli B C)) := by
  sorry

/-- Exercise 12.3: Additive Choice (`A & B ⊢ A`) IS derivable (choosing the first option),
    even though multiplicative projection `A ⊗ B ⊢ A` is not! -/
theorem ill_with_proj1 (A B : LinForm) :
    ILL [.with_ A B] A := by
  sorry

/-- Exercise 12.4: Girard's `!` modality restores controlled duplication (`!A ⊢ !A ⊗ !A`). -/
theorem ill_bang_clone (A : LinForm) :
    ILL [.bang A] (.tensor (.bang A) (.bang A)) := by
  sorry

end FullILL

section MultiplicativeResourceConservation

/-- Pure multiplicative `{atom, 1, ⊗}` sequent fragment (without `!` or `&`). -/
inductive MILL : List LinForm → LinForm → Prop where
  | ax (A : LinForm) :
      MILL [A] A
  | exchange {Γ₁ Γ₂ : List LinForm} {A B C : LinForm} :
      MILL (Γ₁ ++ B :: A :: Γ₂) C → MILL (Γ₁ ++ A :: B :: Γ₂) C
  | oneR :
      MILL [] .one
  | oneL {Γ : List LinForm} {C : LinForm} :
      MILL Γ C → MILL (.one :: Γ) C
  | tensorR {Γ₁ Γ₂ : List LinForm} {A B : LinForm} :
      MILL Γ₁ A → MILL Γ₂ B → MILL (Γ₁ ++ Γ₂) (.tensor A B)
  | tensorL {Γ : List LinForm} {A B C : LinForm} :
      MILL (A :: B :: Γ) C → MILL (.tensor A B :: Γ) C

/-- Count occurrences of atomic resource `k` inside a multiplicative formula. -/
def atomCount (k : Nat) : LinForm → Nat
  | .atom n     => if n == k then 1 else 0
  | .one        => 0
  | .tensor A B => atomCount k A + atomCount k B
  | _           => 0

/-- Total count of atomic resource `k` across a linear context `Γ`. -/
def ctxCount (k : Nat) : List LinForm → Nat
  | []      => 0
  | A :: Γ  => atomCount k A + ctxCount k Γ

theorem ctxCount_append (k : Nat) (Γ₁ Γ₂ : List LinForm) :
    ctxCount k (Γ₁ ++ Γ₂) = ctxCount k Γ₁ + ctxCount k Γ₂ := by
  induction Γ₁ with
  | nil => simp [ctxCount]
  | cons A Γ ih =>
    simp [ctxCount, ih, Nat.add_assoc]

/-- Worked Metatheorem: Every derivation in `MILL` strictly conserves atomic resource counts! -/
theorem mill_conserves_atoms {Γ : List LinForm} {C : LinForm}
    (k : Nat) (h : MILL Γ C) :
    ctxCount k Γ = atomCount k C := by
  induction h with
  | ax A =>
    simp [ctxCount]
  | exchange _ ih =>
    simp [ctxCount_append, ctxCount] at ih ⊢
    omega
  | oneR =>
    rfl
  | oneL _ ih =>
    dsimp [ctxCount, atomCount]
    omega
  | tensorR _ _ ih1 ih2 =>
    simp [ctxCount_append, atomCount, ih1, ih2]
  | tensorL _ ih =>
    dsimp [ctxCount, atomCount] at ih ⊢
    omega

/-- Exercise 12.5 (**No-Cloning Theorem in Multiplicative Linear Logic**):
    Use `mill_conserves_atoms` to prove that `atom 0 ⊢ atom 0 ⊗ atom 0` is unprovable! -/
theorem mill_no_cloning :
    ¬ MILL [.atom 0] (.tensor (.atom 0) (.atom 0)) := by
  sorry

/-- Exercise 12.6 (**No-Discarding Theorem in Multiplicative Linear Logic**):
    Use `mill_conserves_atoms` to prove that `atom 0, atom 1 ⊢ atom 0` is unprovable! -/
theorem mill_no_discarding :
    ¬ MILL [.atom 0, .atom 1] (.atom 0) := by
  sorry

end MultiplicativeResourceConservation

end Unit12
