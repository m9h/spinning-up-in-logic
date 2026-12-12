import OptionalLean.Unit12_LinearLogic

/-!
# Reference Solutions — Unit 12: Substructural & Linear Logic — Girard
-/

namespace Solutions.Unit12

open _root_.Unit12

theorem ill_tensor_comm (A B : LinForm) :
    ILL [.tensor A B] (.tensor B A) := by
  apply ILL.tensorL
  exact @ILL.exchange [] [] A B (.tensor B A)
    (@ILL.tensorR [B] [A] B A (.ax B) (.ax A))

theorem ill_curry (A B C : LinForm) :
    ILL [.lolli (.tensor A B) C] (.lolli A (.lolli B C)) := by
  apply ILL.lolliR
  apply ILL.lolliR
  apply @ILL.exchange [] [.lolli (.tensor A B) C] B A C
  apply @ILL.exchange [A] [] B (.lolli (.tensor A B) C) C
  apply @ILL.exchange [] [B] A (.lolli (.tensor A B) C) C
  exact @ILL.lolliL ([A] ++ [B]) [] (.tensor A B) C C
    (@ILL.tensorR [A] [B] A B (.ax A) (.ax B))
    (.ax C)

theorem ill_with_proj1 (A B : LinForm) :
    ILL [.with_ A B] A :=
  ILL.withL1 (ILL.ax A)

theorem ill_bang_clone (A : LinForm) :
    ILL [.bang A] (.tensor (.bang A) (.bang A)) :=
  ILL.bangContract
    (@ILL.tensorR [.bang A] [.bang A] (.bang A) (.bang A)
      (.ax (.bang A)) (.ax (.bang A)))

theorem mill_no_cloning :
    ¬ MILL [.atom 0] (.tensor (.atom 0) (.atom 0)) := by
  intro h
  have hc := mill_conserves_atoms 0 h
  exact absurd hc (by decide)

theorem mill_no_discarding :
    ¬ MILL [.atom 0, .atom 1] (.atom 0) := by
  intro h
  have hc := mill_conserves_atoms 1 h
  exact absurd hc (by decide)

end Solutions.Unit12
