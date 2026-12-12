import LogicTutorial.Lab04_LambekCategoricalLogic

/-!
# Reference Solutions — Unit 14: Capstone II — Proofs as Morphisms (Lambek & Categorical Logic)
-/

namespace Solutions.Unit14

open _root_.Unit14

section AbstractCategoricalLogic

variable (C : DeductiveCategory.{u, v}) (CC : CartesianClosed C)

def cat_diagonal (A : C.Obj) : C.Hom A (CC.ProdObj A A) :=
  CC.pair (C.id A) (C.id A)

theorem cat_fst_diagonal (A : C.Obj) :
    C.comp (@CC.fst A A) (cat_diagonal C CC A) = C.id A :=
  CC.fst_pair (C.id A) (C.id A)

def cat_prod_swap (A B : C.Obj) : C.Hom (CC.ProdObj A B) (CC.ProdObj B A) :=
  CC.pair (@CC.snd A B) (@CC.fst A B)

theorem cat_fst_swap (A B : C.Obj) :
    C.comp (@CC.fst B A) (cat_prod_swap C CC A B) = @CC.snd A B :=
  CC.fst_pair (@CC.snd A B) (@CC.fst A B)

def cat_modus_ponens {A B : C.Obj}
    (f : C.Hom CC.TopObj (CC.ExpObj A B))
    (a : C.Hom CC.TopObj A) :
    C.Hom CC.TopObj B :=
  C.comp (@CC.eval A B) (CC.pair f a)

def cat_internal_id (A : C.Obj) : C.Hom CC.TopObj (CC.ExpObj A A) :=
  CC.curry (@CC.snd CC.TopObj A)

end AbstractCategoricalLogic

def PropsCCC : CartesianClosed PropsCat where
  TopObj := True
  term _A := fun _ => True.intro
  term_uniq _ := rfl
  ProdObj P Q := P ∧ Q
  fst := fun h => h.1
  snd := fun h => h.2
  pair f g := fun x => ⟨f x, g x⟩
  fst_pair _ _ := rfl
  snd_pair _ _ := rfl
  pair_eta _ := rfl
  ExpObj P Q := P → Q
  eval := fun h => h.1 h.2
  curry f := fun x p => f ⟨x, p⟩
  uncurry g := fun h => g h.1 h.2
  eval_curry _ := rfl
  uncurry_curry _ := rfl
  curry_uncurry _ := rfl

def prod_sum_distrib {A B C : Type} : A × (B ⊕ C) → (A × B) ⊕ (A × C) :=
  fun p =>
    match p.2 with
    | .inl b => .inl (p.1, b)
    | .inr c => .inr (p.1, c)

def sum_prod_factor {A B C : Type} : (A × B) ⊕ (A × C) → A × (B ⊕ C) :=
  fun s =>
    match s with
    | .inl pb => (pb.1, .inl pb.2)
    | .inr pc => (pc.1, .inr pc.2)

end Solutions.Unit14
