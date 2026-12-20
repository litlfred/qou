import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.IotaLocallyConst
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`: `iota_eq_of_isPreconnected`. Statement and proof unchanged. -/

namespace QOU.MathlibExt.PL
open Filter Topology MvPolynomial
section LocalConstancy

theorem iota_eq_of_isPreconnected {X : Type*} [TopologicalSpace X]
    {p q a b c : X → Fin 3 → ℝ} (hp : Continuous p) (hq : Continuous q) (ha : Continuous a)
    (hb : Continuous b) (hc : Continuous c) {S : Set X} (hS : IsPreconnected S)
    (h1 : ∀ t ∈ S, det4 (a t) (b t) (c t) (p t) ≠ 0) (h2 : ∀ t ∈ S, det4 (a t) (b t) (c t) (q t) ≠ 0)
    (h3 : ∀ t ∈ S, det4 (p t) (q t) (a t) (b t) ≠ 0) (h4 : ∀ t ∈ S, det4 (p t) (q t) (b t) (c t) ≠ 0)
    (h5 : ∀ t ∈ S, det4 (p t) (q t) (c t) (a t) ≠ 0) {s t : X} (hs : s ∈ S) (ht : t ∈ S) :
    iota (p s) (q s) (a s) (b s) (c s) = iota (p t) (q t) (a t) (b t) (c t) := by
  haveI : PreconnectedSpace S := Subtype.preconnectedSpace hS
  let f : S → ℤ := fun u => iota (p u) (q u) (a u) (b u) (c u)
  have hf : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro u
    exact iota_eventually_eq_of_continuousAt (X := S) (t₀ := u)
      (p := fun v => p v) (q := fun v => q v) (a := fun v => a v) (b := fun v => b v)
      (c := fun v => c v)
      (hp.comp continuous_subtype_val).continuousAt (hq.comp continuous_subtype_val).continuousAt
      (ha.comp continuous_subtype_val).continuousAt (hb.comp continuous_subtype_val).continuousAt
      (hc.comp continuous_subtype_val).continuousAt
      (h1 u u.2) (h2 u u.2) (h3 u u.2) (h4 u u.2) (h5 u u.2)
  exact hf.apply_eq_of_preconnectedSpace ⟨s, hs⟩ ⟨t, ht⟩

end LocalConstancy
end QOU.MathlibExt.PL
