/-!
# Reference Solutions — Unit 13: Capstone I — Proofs as Programs (Curry–Howard)
-/

namespace Solutions.Unit13

variable (A B C : Type)

def s_combinator : (A → B → C) → (A → B) → A → C :=
  fun f g a => f a (g a)

def swap_prod : A × B → B × A :=
  fun p => (p.2, p.1)

def swap_sum : A ⊕ B → B ⊕ A :=
  fun s =>
    match s with
    | .inl a => .inr a
    | .inr b => .inl b

def curry_term : (A × B → C) → (A → B → C) :=
  fun f a b => f (a, b)

def exfalso_term : Empty → A :=
  Empty.elim

def cps_double_neg : A → ((A → Empty) → Empty) :=
  fun a k => k a

def dependent_curry {α : Type} {P : α → Type} :
    (Sigma P → C) → ((x : α) → P x → C) :=
  fun f x px => f ⟨x, px⟩

end Solutions.Unit13
