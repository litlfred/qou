import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.ContDiffCurlECutoff

/-!
# Liouville's theorem near a point: `pres_of_weight`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 pres_of_weight
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- What `exists_local_flow` gives: a flow `G` on `ℝ³` that follows `X` near `u₀`, and a density
`w` that is `|q|` near `u₀` and that `G` preserves. -/
structure IsLocalFlow (X : V3 → V3) (q : V3 → ℝ) (u₀ : V3) (r : ℝ) (Y : V3 → V3) (K : ℝ≥0) (Ξ : ℝ)
    (G : ℝ → V3 → V3) (w : V3 → ℝ) : Prop where
  lipschitz : LipschitzWith K Y
  bound : ∀ x, ‖Y x‖ ≤ Ξ
  eqOn : EqOn Y X (Metric.ball u₀ r)
  zero : ∀ x, G 0 x = x
  deriv : ∀ x t, HasDerivAt (fun s => G s x) (Y (G t x)) t
  continuous : Continuous w
  density : EqOn w (fun x => |q x|) (Metric.ball u₀ r)
  pres : ∀ t, MeasurePreserving (G t) (volume.withDensity fun x => ENNReal.ofReal (w x))
    (volume.withDensity fun x => ENNReal.ofReal (w x))

/-- Liouville's theorem for a flow on `ℝ³` and a density `w`, as a statement on the measure. -/
lemma pres_of_weight {Y : V3 → V3} {K : ℝ≥0} {w : V3 → ℝ} {G : ℝ → V3 → V3}
    (hK : LipschitzWith K Y) (hYs : HasCompactSupport Y) (hwc : Continuous w) (hw0 : ∀ x, 0 ≤ w x)
    (hV : ContDiff ℝ 1 fun x => w x • Y x) (hdiv : ∀ x, divE (fun x => w x • Y x) x = 0)
    (h0 : ∀ x, G 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => G s x) (Y (G t x)) t) (t : ℝ) :
    MeasurePreserving (G t) (volume.withDensity fun x => ENNReal.ofReal (w x))
      (volume.withDensity fun x => ENNReal.ofReal (w x)) := by
  have hgc : ∀ t, Continuous (G t) := fun t => (lipschitz_space h0 hd hK t).continuous
  have hinv : ∀ s x, G (-s) (G s x) = x := fun s x => by
    rw [← flow_add h0 hd hK, neg_add_cancel, h0]
  let e : V3 ≃ₜ V3 :=
    { toFun := G t
      invFun := G (-t)
      left_inv := hinv t
      right_inv := fun x => by simpa using hinv (-t) x
      continuous_toFun := hgc t
      continuous_invFun := hgc (-t) }
  have hwm : Measurable fun x => ENNReal.ofReal (w x) := hwc.measurable.ennreal_ofReal
  haveI : IsLocallyFiniteMeasure (volume.withDensity fun x => ENNReal.ofReal (w x)) :=
    IsLocallyFiniteMeasure.withDensity_ofReal hwc
  have hcv : ∀ f : V3 → ℝ, ∫ x, f x ∂(volume.withDensity fun x => ENNReal.ofReal (w x)) =
      ∫ x, f x * w x := fun f => by
    rw [integral_withDensity_eq_integral_toReal_smul hwm
      (Eventually.of_forall fun x => ENNReal.ofReal_lt_top)]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    simp only [ENNReal.toReal_ofReal (hw0 x), smul_eq_mul, mul_comm]
  have key : ∀ (s : ℝ) (φ : V3 → ℝ) (L : ℝ≥0), LipschitzWith L φ → HasCompactSupport φ →
      ∫ x, φ (G s x) ∂(volume.withDensity fun x => ENNReal.ofReal (w x)) =
        ∫ x, φ x ∂(volume.withDensity fun x => ENNReal.ofReal (w x)) := by
    intro s φ L hφ hφs
    rw [hcv, hcv]
    exact integral_comp_flow_weight hK hYs hwc hV hdiv h0 hd hφ hφs s
  exact measurePreserving_of_integral (h := e) (fun φ L => key t φ L) fun φ L => key (-t) φ L

end MathlibExt.KhesinClosed
