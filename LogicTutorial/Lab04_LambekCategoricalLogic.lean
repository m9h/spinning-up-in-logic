/-!
# Core Lean Lab 04 (Unit 14, Week 18): Capstone II — Proofs as Morphisms (Lambek & Categorical Logic)

Primary texts:
- Joachim Lambek, "Deductive Systems and Categories I & II" (1968 / 1969)
- Joachim Lambek & P. J. Scott, *Introduction to Higher-Order Categorical Logic* (1986), Part I
- John C. Baez & Mike Stay, "Physics, Topology, Logic and Computation: A Rosetta Stone" (2010)

Joachim Lambek supplied the third pillar completing the **Curry–Howard–Lambek (CHL) correspondence**:
intuitionistic deductive systems, simply typed λ-calculi, and **Cartesian Closed Categories (CCCs)**
are three presentations of the same mathematical structure:

| Proof Theory (Gentzen) | Type Theory (Church / Howard) | Category Theory (Lambek) |
| :--- | :--- | :--- |
| Proposition `A` | Type `A` | Object `A` |
| Proof of `A ⊢ B` | Program `f : A → B` | Morphism `f : Hom A B` |
| Hypothesis `A ⊢ A` | Identity `fun x => x` | Identity `id A : Hom A A` |
| Cut (`A ⊢ B`, `B ⊢ C` ⇒ `A ⊢ C`) | Composition `fun x => g (f x)` | Composition `comp g f` |
| `⊤` (`True`) | `PUnit` | Terminal object `1` |
| `A ∧ B` | `A × B` | Categorical Product `A × B` |
| `A → B` | `A → B` | Exponential `B^A` (`Hom(X×A, B) ≅ Hom(X, B^A)`) |
| Proof normalization | β/η-equivalence | Commutative diagram equations |

Crucial insight from the 18-week arc:
1. **Posetal collapse vs. Proof relevance:** Boolean/Heyting algebras (**Units 02 & 11**) and Lean's
   `Prop` form *thin* CCCs (`∀ f g : Hom A B, f = g`—tracking mere *provability*), whereas `Type`
   forms a *proof-relevant* CCC where distinct proofs/programs are distinct morphisms!
2. **Cartesian vs. Monoidal (Unit 12):** Any Cartesian product equips every object `A` with a
   diagonal morphism `Δ_A : A → A × A` (Contraction) and terminal morphism `!_A : A → 1` (Weakening).
   Dropping Cartesian projections in favor of a **Symmetric Monoidal Closed Category** `(A ⊗ B, I, A ⊸ B)`
   yields Girard's **Linear Logic** (**Unit 12**).

This module requires **zero external libraries** and runs directly in Lean 4 core or `live.lean-lang.org`.
-/

namespace Unit14

/-- A category (Lambek's deductive system with proof equality): objects, morphisms,
    identity derivations, associative cut/composition, and unit laws. -/
structure DeductiveCategory.{u, v} where
  Obj : Type u
  Hom : Obj → Obj → Sort v
  id : (A : Obj) → Hom A A
  comp : {A B C : Obj} → Hom B C → Hom A B → Hom A C
  id_comp : ∀ {A B : Obj} (f : Hom A B), comp (id B) f = f
  comp_id : ∀ {A B : Obj} (f : Hom A B), comp f (id A) = f
  assoc : ∀ {A B C D : Obj} (h : Hom C D) (g : Hom B C) (f : Hom A B),
    comp h (comp g f) = comp (comp h g) f

/-- Worked Example 1: `TypesCat` — Types as objects, functional programs as morphisms. -/
def TypesCat : DeductiveCategory.{1, 1} where
  Obj := Type
  Hom A B := A → B
  id _A := fun x => x
  comp g f := fun x => g (f x)
  id_comp _ := rfl
  comp_id _ := rfl
  assoc _ _ _ := rfl

/-- Worked Example 2: `PropsCat` — Propositions as objects, entailments as morphisms. -/
def PropsCat : DeductiveCategory.{0, 0} where
  Obj := Prop
  Hom P Q := P → Q
  id _P := fun hp => hp
  comp g f := fun hp => g (f hp)
  id_comp _ := rfl
  comp_id _ := rfl
  assoc _ _ _ := rfl

/-- In `PropsCat`, proof irrelevance collapses parallel morphisms (`PropsCat` is a *thin* / posetal
    category, i.e., a Heyting preorder tracking *whether* `P ⊢ Q` holds). -/
theorem props_cat_is_thin {P Q : Prop} (f g : PropsCat.Hom P Q) : f = g :=
  rfl

/-- By contrast, `TypesCat` is **proof-relevant**: `Bool → Bool` has distinct morphisms
    (`id` ≠ `not`), distinguishing different computational proofs/programs of the same type! -/
theorem types_cat_is_proof_relevant :
    TypesCat.id Bool ≠ (Bool.not : TypesCat.Hom Bool Bool) := by
  intro h
  have htrue : TypesCat.id Bool true = Bool.not true := congrFun h true
  contradiction

/-- A **Cartesian Closed Category (CCC)** equips a `DeductiveCategory` with:
    1. A terminal object `TopObj` (`⊤` / `Unit`)
    2. Binary products `ProdObj` (`A ∧ B` / `A × B`) with universal pairing (`∧`-Intro/Elim + β/η)
    3. Exponentials `ExpObj A B` (`A → B` / `B^A`) with `eval` (`→`-Elim) and natural bijection
       `curry` / `uncurry` (`Hom(X × A, B) ≅ Hom(X, B^A)`). -/
structure CartesianClosed (C : DeductiveCategory.{u, v}) where
  TopObj : C.Obj
  term : (A : C.Obj) → C.Hom A TopObj
  term_uniq : ∀ {A : C.Obj} (f : C.Hom A TopObj), f = term A

  ProdObj : C.Obj → C.Obj → C.Obj
  fst : {A B : C.Obj} → C.Hom (ProdObj A B) A
  snd : {A B : C.Obj} → C.Hom (ProdObj A B) B
  pair : {X A B : C.Obj} → C.Hom X A → C.Hom X B → C.Hom X (ProdObj A B)
  fst_pair : ∀ {X A B : C.Obj} (f : C.Hom X A) (g : C.Hom X B),
    C.comp (@fst A B) (pair f g) = f
  snd_pair : ∀ {X A B : C.Obj} (f : C.Hom X A) (g : C.Hom X B),
    C.comp (@snd A B) (pair f g) = g
  pair_eta : ∀ {X A B : C.Obj} (h : C.Hom X (ProdObj A B)),
    pair (C.comp (@fst A B) h) (C.comp (@snd A B) h) = h

  ExpObj : C.Obj → C.Obj → C.Obj
  eval : {A B : C.Obj} → C.Hom (ProdObj (ExpObj A B) A) B
  curry : {X A B : C.Obj} → C.Hom (ProdObj X A) B → C.Hom X (ExpObj A B)
  uncurry : {X A B : C.Obj} → C.Hom X (ExpObj A B) → C.Hom (ProdObj X A) B
  eval_curry : ∀ {X A B : C.Obj} (f : C.Hom (ProdObj X A) B),
    C.comp (@eval A B) (pair (C.comp (curry f) (@fst X A)) (@snd X A)) = f
  uncurry_curry : ∀ {X A B : C.Obj} (f : C.Hom (ProdObj X A) B),
    uncurry (curry f) = f
  curry_uncurry : ∀ {X A B : C.Obj} (g : C.Hom X (ExpObj A B)),
    curry (uncurry g) = g

/-- Worked Example 3: Simply typed programs (`TypesCat`) form a Cartesian Closed Category.
    Notice how `eval_curry`, `uncurry_curry`, and `curry_uncurry` hold definitionally / by `funext`
    (β- and η-equivalence of the typed λ-calculus!). -/
def TypesCCC : CartesianClosed TypesCat where
  TopObj := PUnit
  term _A := fun _ => PUnit.unit
  term_uniq f := by
    funext x
    cases f x with
    | unit => rfl
  ProdObj A B := A × B
  fst := fun p => p.1
  snd := fun p => p.2
  pair f g := fun x => (f x, g x)
  fst_pair _ _ := rfl
  snd_pair _ _ := rfl
  pair_eta _ := rfl
  ExpObj A B := A → B
  eval := fun p => p.1 p.2
  curry f := fun x a => f (x, a)
  uncurry g := fun p => g p.1 p.2
  eval_curry _ := rfl
  uncurry_curry _ := rfl
  curry_uncurry _ := rfl

section AbstractCategoricalLogic

variable (C : DeductiveCategory.{u, v}) (CC : CartesianClosed C)

/-- Exercise 14.1 (Contraction as Categorical Diagonal):
    In ANY Cartesian Closed Category, construct the diagonal morphism `Δ_A : A → A × A`
    duplicating `A`, and prove its first projection law `fst ∘ Δ_A = id_A`.
    (Contrast with Unit 12: Symmetric Monoidal Closed Categories omit `Δ_A`, preventing cloning!) -/
def cat_diagonal (A : C.Obj) : C.Hom A (CC.ProdObj A A) :=
  sorry

theorem cat_fst_diagonal (A : C.Obj) :
    C.comp (@CC.fst A A) (cat_diagonal C CC A) = C.id A := by
  sorry

/-- Exercise 14.2 (Symmetric Product Permutation in an Arbitrary CCC):
    Construct `swap : A × B → B × A` purely from `CC.pair`, `CC.snd`, and `CC.fst`,
    and prove `fst ∘ swap = snd` using the categorical product β-law (`fst_pair`). -/
def cat_prod_swap (A B : C.Obj) : C.Hom (CC.ProdObj A B) (CC.ProdObj B A) :=
  sorry

theorem cat_fst_swap (A B : C.Obj) :
    C.comp (@CC.fst B A) (cat_prod_swap C CC A B) = @CC.snd A B := by
  sorry

/-- Exercise 14.3 (Categorical Modus Ponens on Global Proofs):
    A global proof (element) of `X` is a morphism `1 → X` from the terminal object `CC.TopObj`.
    Given global proofs `f : 1 → B^A` and `a : 1 → A`, construct a global proof `1 → B`
    in ANY `CartesianClosed` category using `CC.pair` and `CC.eval`. -/
def cat_modus_ponens {A B : C.Obj}
    (f : C.Hom CC.TopObj (CC.ExpObj A B))
    (a : C.Hom CC.TopObj A) :
    C.Hom CC.TopObj B :=
  sorry

/-- Exercise 14.4 (Internalized Identity Proof `⊤ ⊢ A → A`):
    Construct a global element `1 → A^A` in ANY `CartesianClosed` category by currying `CC.snd`. -/
def cat_internal_id (A : C.Obj) : C.Hom CC.TopObj (CC.ExpObj A A) :=
  sorry

end AbstractCategoricalLogic

/-- Exercise 14.5 (Heyting Algebra as a Thin CCC):
    Instantiate `CartesianClosed PropsCat` (`TopObj := True`, `ProdObj P Q := P ∧ Q`,
    `ExpObj P Q := P → Q`), completing the Curry–Howard–Lambek bridge between
    propositional intuitionistic logic (`Prop`) and functional programming (`Type`). -/
def PropsCCC : CartesianClosed PropsCat :=
  sorry

/-- Exercise 14.6 (Distributivity of Products over Coproducts in `Type`):
    Because `(- × A)` is left adjoint to the exponential `(- ^ A)` in a CCC, it preserves
    coproducts (`⊕` / `∨`). Exhibit both directions of `(A × (B ⊕ C)) ≃ ((A × B) ⊕ (A × C))`. -/
def prod_sum_distrib {A B C : Type} : A × (B ⊕ C) → (A × B) ⊕ (A × C) :=
  sorry

def sum_prod_factor {A B C : Type} : (A × B) ⊕ (A × C) → A × (B ⊕ C) :=
  sorry

end Unit14
