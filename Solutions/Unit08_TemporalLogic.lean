import OptionalLean.Unit08_TemporalLogic

/-!
# Reference Solutions — Unit 08: Temporal Logic — Prior's Tense Logic & Pnueli's LTL
-/

namespace Solutions.Unit08

open _root_.Unit08

section PriorTenseLogic

theorem prior_hf_interaction {TF : TenseFrame} (φ : TenseProp TF) (t : TF.Time) :
    φ t → AlwaysPast (SomedayFuture φ) t := by
  intro hφ u hut
  exact ⟨t, hut, hφ⟩

theorem prior_density_correspondence {TF : TenseFrame}
    (hdense : ∀ t w, TF.lt t w → ∃ v, TF.lt t v ∧ TF.lt v w)
    (φ : TenseProp TF) (t : TF.Time) :
    SomedayFuture φ t → SomedayFuture (SomedayFuture φ) t := by
  intro hF
  cases hF with
  | intro w hw =>
    cases hdense t w hw.1 with
    | intro v hv =>
      exact ⟨v, hv.1, ⟨w, hv.2, hw.2⟩⟩

end PriorTenseLogic

section PnueliLTL

theorem ltl_globally_mp (φ ψ : TraceProp) (t : Nat) :
    Globally (fun s => φ s → ψ s) t → Globally φ t → Globally ψ t := by
  intro himp hφ k
  exact himp k (hφ k)

theorem ltl_globally_unfold (φ : TraceProp) (t : Nat) :
    Globally φ t ↔ (φ t ∧ Next (Globally φ) t) := by
  constructor
  · intro hG
    constructor
    · exact hG 0
    · intro k
      have hk := hG (1 + k)
      have eq : t + (1 + k) = (t + 1) + k := by omega
      rw [eq] at hk
      exact hk
  · intro h k
    cases k with
    | zero => exact h.1
    | succ m =>
      have hm := h.2 m
      have eq : t + (m + 1) = (t + 1) + m := by omega
      rw [eq]
      exact hm

theorem ltl_invariance_induction (φ : TraceProp)
    (hinit : φ 0)
    (hstep : Globally (fun t => φ t → Next φ t) 0) :
    Globally φ 0 := by
  intro k
  induction k with
  | zero =>
    have eq0 : 0 + 0 = 0 := rfl
    rw [eq0]
    exact hinit
  | succ m ih =>
    have hstep_m := hstep m ih
    dsimp [Next] at hstep_m
    have eq : 0 + (m + 1) = (0 + m) + 1 := by omega
    rw [eq]
    exact hstep_m

theorem ltl_globally_not_iff_not_finally (φ : TraceProp) (t : Nat) :
    Globally (fun s => ¬ φ s) t ↔ ¬ Finally φ t := by
  constructor
  · intro hG hF
    cases hF with
    | intro k hk => exact hG k hk
  · intro hnF k hφk
    exact hnF ⟨k, hφk⟩

end PnueliLTL

end Solutions.Unit08
