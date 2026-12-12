/-!
# Reference Solutions — Unit 10: Capstone — Propositions as Types (Curry–Howard)
-/

namespace Solutions.Unit10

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

end Solutions.Unit10
