import QOU.Transcendental.MathlibExt.KhesinClosed.ApartPaths
import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops

/-!
# The mean error for orbits that are closed by shortest geodesics: `lintegral_four`

One step towards `geodesic_error`; see `GeodesicMean.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

/-- Two pairs, sorted in another way. -/
lemma lintegral_four {X W : Type*} [MeasurableSpace X] [MeasurableSpace W] {ν : Measure X}
    {π : Measure W} [SFinite ν] [SFinite π] {R : (X × W) × (X × W) → ℝ≥0∞} (hR : Measurable R) :
    (Measurable fun w : W × W => ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν)) ∧
      ∫⁻ w, ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν) ∂(π.prod π) =
        ∫⁻ z, R z ∂((ν.prod π).prod (ν.prod π)) := by
  have m0 : Measurable fun v : (W × W) × (X × X) => R ((v.2.1, v.1.1), (v.2.2, v.1.2)) :=
    hR.comp ((measurable_snd.fst.prodMk measurable_fst.fst).prodMk
      (measurable_snd.snd.prodMk measurable_fst.snd))
  have m1 := m0.lintegral_prod_right' (ν := ν.prod ν)
  refine ⟨m1, ?_⟩
  have e1 : ∀ w : W × W, ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν) =
      ∫⁻ x, ∫⁻ y, R ((x, w.1), (y, w.2)) ∂ν ∂ν := fun w =>
    lintegral_prod _ (m0.comp (measurable_const.prodMk measurable_id)).aemeasurable
  have e2 : ∀ z : X × W, ∫⁻ z', R (z, z') ∂(ν.prod π) = ∫⁻ y, ∫⁻ w, R (z, (y, w)) ∂π ∂ν :=
    fun z => lintegral_prod _ (hR.comp (measurable_const.prodMk measurable_id)).aemeasurable
  have m2 : Measurable fun z : X × W => ∫⁻ z', R (z, z') ∂(ν.prod π) := hR.lintegral_prod_right'
  have e3 : ∫⁻ w, ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν) ∂(π.prod π) =
      ∫⁻ w₁, ∫⁻ w₂, ∫⁻ x, ∫⁻ y, R ((x, w₁), (y, w₂)) ∂ν ∂ν ∂π ∂π := by
    rw [lintegral_prod _ m1.aemeasurable]
    exact lintegral_congr fun w₁ => lintegral_congr fun w₂ => e1 (w₁, w₂)
  have e4 : ∫⁻ z, R z ∂((ν.prod π).prod (ν.prod π)) =
      ∫⁻ x, ∫⁻ w₁, ∫⁻ y, ∫⁻ w₂, R ((x, w₁), (y, w₂)) ∂π ∂ν ∂π ∂ν := by
    rw [lintegral_prod _ hR.aemeasurable, lintegral_prod _ m2.aemeasurable]
    exact lintegral_congr fun x => lintegral_congr fun w => e2 (x, w)
  rw [e3, e4]
  have m3 : ∀ w₁ : W, Measurable fun v : (W × X) × X => R ((v.1.2, w₁), (v.2, v.1.1)) := fun w₁ =>
    hR.comp ((measurable_fst.snd.prodMk measurable_const).prodMk
      (measurable_snd.prodMk measurable_fst.fst))
  have s1 : ∀ w₁ : W, ∫⁻ w₂, ∫⁻ x, ∫⁻ y, R ((x, w₁), (y, w₂)) ∂ν ∂ν ∂π =
      ∫⁻ x, ∫⁻ y, ∫⁻ w₂, R ((x, w₁), (y, w₂)) ∂π ∂ν ∂ν := fun w₁ => by
    rw [lintegral_lintegral_swap (f := fun w₂ x => ∫⁻ y, R ((x, w₁), (y, w₂)) ∂ν)
      (m3 w₁).lintegral_prod_right'.aemeasurable]
    refine lintegral_congr fun x => ?_
    exact lintegral_lintegral_swap (f := fun w₂ y => R ((x, w₁), (y, w₂)))
      (hR.comp ((measurable_const (a := (x, w₁))).prodMk
        (measurable_snd.prodMk measurable_fst))).aemeasurable
  simp_rw [s1]
  have m4 : Measurable fun v : (W × X) × X => ∫⁻ w₂, R ((v.1.2, v.1.1), (v.2, w₂)) ∂π :=
    Measurable.lintegral_prod_right' (f := fun q : ((W × X) × X) × W =>
      R ((q.1.1.2, q.1.1.1), (q.1.2, q.2))) (hR.comp
        ((measurable_fst.fst.snd.prodMk measurable_fst.fst.fst).prodMk
          (measurable_fst.snd.prodMk measurable_snd)))
  exact lintegral_lintegral_swap (f := fun w₁ x => ∫⁻ y, ∫⁻ w₂, R ((x, w₁), (y, w₂)) ∂π ∂ν)
    m4.lintegral_prod_right'.aemeasurable

end

end MathlibExt.KhesinClosed
