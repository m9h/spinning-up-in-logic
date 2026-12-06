import LogicTutorial.Unit08_ModalLogic

/-!
# Reference Solutions — Unit 08: Modal Logic & Possible Worlds — Lewis, Marcus, & Kripke
-/

namespace Solutions.Unit08

open _root_.Unit08

section NormalModalLogic

variable {F : KripkeFrame} (P Q : ModalProp F)

theorem necessitation (h : ∀ w, P w) : ∀ w, Box P w := by
  intro w v _hwv
  exact h v

theorem axiom_T_of_refl
    (hrefl : ∀ w, F.R w w) (w : F.World) :
    Box P w → P w := by
  intro hbox
  exact hbox w (hrefl w)

theorem axiom_4_of_trans
    (htrans : ∀ u v w, F.R u v → F.R v w → F.R u w) (w : F.World) :
    Box P w → Box (Box P) w := by
  intro hbox v hwv u hvu
  exact hbox u (htrans w v u hwv hvu)

theorem axiom_B_of_symm
    (hsymm : ∀ u v, F.R u v → F.R v u) (w : F.World) :
    P w → Box (Dia P) w := by
  intro hpw v hwv
  exact ⟨w, hsymm w v hwv, hpw⟩

theorem barcan_constant_domain {α : Type} (P : α → ModalProp F) (w : F.World) :
    (∀ x : α, Box (P x) w) → Box (fun v => ∀ x : α, P x v) w := by
  intro h v hwv x
  exact h x v hwv

end NormalModalLogic

end Solutions.Unit08
