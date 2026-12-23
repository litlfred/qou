import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.DeTurckGluck
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.PointsNull
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Hyperbolic 3-space as a group

The upper half-space is the group of the maps `w ↦ z + t w`. The volume is invariant under left translations. The flows are left
translations by `exp(s eₐ)`.

Archimedean step: T2 the invariant volume of the upper half-space

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

@[ext] lemma ext' {x y : H3} (h : x.z = y.z) (h' : x.t = y.t) : x = y := by
  cases x; cases y; simp only at h h'; subst h; subst h'; rfl

noncomputable instance : Group H3 where
  mul x y := ⟨x.z + x.t * y.z, x.t * y.t, mul_pos x.pos y.pos⟩
  one := ⟨0, 1, one_pos⟩
  inv x := ⟨-(x.t⁻¹ : ℝ) * x.z, x.t⁻¹, inv_pos.2 x.pos⟩
  mul_assoc x y z := ext' (by change (x.z + x.t * y.z) + ((x.t * y.t : ℝ) : ℂ) * z.z = x.z + x.t * (y.z + y.t * z.z); push_cast; ring)
    (mul_assoc _ _ _)
  one_mul x := ext' (by change (0 : ℂ) + ((1 : ℝ) : ℂ) * x.z = x.z; simp) (one_mul _)
  mul_one x := ext' (by change x.z + x.t * (0 : ℂ) = x.z; simp) (mul_one _)
  inv_mul_cancel x := ext' (by
    change -((x.t⁻¹ : ℝ) : ℂ) * x.z + ((x.t⁻¹ : ℝ) : ℂ) * x.z = 0; ring) (inv_mul_cancel₀ x.pos.ne')

lemma mul_z (x y : H3) : (x * y).z = x.z + x.t * y.z := rfl
lemma mul_t (x y : H3) : (x * y).t = x.t * y.t := rfl
lemma one_z : (1 : H3).z = 0 := rfl
lemma one_t : (1 : H3).t = 1 := rfl
lemma inv_z (x : H3) : (x⁻¹).z = -(x.t⁻¹ : ℝ) * x.z := rfl
lemma inv_t (x : H3) : (x⁻¹).t = x.t⁻¹ := rfl

lemma continuous_z : Continuous H3.z := continuous_fst.comp isOpenEmbedding_coords.continuous

lemma continuous_t : Continuous H3.t := continuous_snd.comp isOpenEmbedding_coords.continuous

instance : IsTopologicalGroup H3 where
  continuous_mul := isOpenEmbedding_coords.isEmbedding.continuous_iff.2 (by
    have h1 := continuous_z.comp (continuous_fst (X := H3) (Y := H3))
    have h2 := continuous_z.comp (continuous_snd (X := H3) (Y := H3))
    have h3 := continuous_t.comp (continuous_fst (X := H3) (Y := H3))
    have h4 := continuous_t.comp (continuous_snd (X := H3) (Y := H3))
    exact (h1.add ((Complex.continuous_ofReal.comp h3).mul h2)).prodMk (h3.mul h4))
  continuous_inv := isOpenEmbedding_coords.isEmbedding.continuous_iff.2 (by
    have h := continuous_t.inv₀ fun x => x.pos.ne'
    exact ((Complex.continuous_ofReal.comp h).neg.mul continuous_z).prodMk h)

instance : SecondCountableTopology H3 := isOpenEmbedding_coords.isEmbedding.secondCountableTopology

instance : LocallyCompactSpace H3 := isOpenEmbedding_coords.locallyCompactSpace

lemma vol_apply {s : Set H3} (hs : MeasurableSet s) :
    vol s = ∫⁻ p : ℂ × ℝ, (coords '' s).indicator (fun p => ENNReal.ofReal ((p.2 ^ 3)⁻¹)) p := by
  have he := isOpenEmbedding_coords.measurableEmbedding
  have hm := he.measurableSet_image.2 hs
  rw [vol, he.comap_apply, coordVol, withDensity_apply _ hm, lintegral_indicator hm]; rfl

lemma lintegral_affine (a : ℂ) {b : ℝ} (hb : 0 < b) {f : ℂ × ℝ → ENNReal} (hf : Measurable f) :
    ∫⁻ p : ℂ × ℝ, f (a + b * p.1, b * p.2) = ENNReal.ofReal ((b ^ 3)⁻¹) * ∫⁻ p, f p := by
  have h1 : ∀ p : ℂ × ℝ, (a + b * p.1, b * p.2) = (a, (0 : ℝ)) + b • p := fun p => by
    ext <;> simp
  haveI : (volume : Measure (ℂ × ℝ)).IsAddHaarMeasure := by rw [Measure.volume_eq_prod]; infer_instance
  simp only [h1]
  have h2 := lintegral_map (μ := volume) (f := fun p : ℂ × ℝ => f ((a, (0 : ℝ)) + p)) (g := fun p => b • p)
    (hf.comp (measurable_const_add _)) (measurable_const_smul b)
  rw [← h2, Measure.map_addHaar_smul _ hb.ne', lintegral_smul_measure, lintegral_add_left_eq_self f, smul_eq_mul]
  congr 2
  rw [show Module.finrank ℝ (ℂ × ℝ) = 3 by simp [Module.finrank_prod, Complex.finrank_real_complex], abs_of_pos (by positivity)]

instance : vol.IsMulLeftInvariant where
  map_mul_left_eq_self h := by
    refine Measure.ext fun s hs => ?_
    have hc : Continuous fun x : H3 => h * x := continuous_const.mul continuous_id
    have hm := isOpenEmbedding_coords.measurableEmbedding.measurableSet_image.2 hs
    rw [Measure.map_apply hc.measurable hs, vol_apply (hc.measurable hs), vol_apply hs]
    have hd : Measurable fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹) := by fun_prop
    have hb := h.pos
    have e : ∀ p : ℂ × ℝ, (coords '' ((fun x => h * x) ⁻¹' s)).indicator (fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹)) p =
        ENNReal.ofReal (h.t ^ 3) * (coords '' s).indicator (fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹))
          (h.z + h.t * p.1, h.t * p.2) := fun p => by
      have iff : p ∈ coords '' ((fun x => h * x) ⁻¹' s) ↔ (h.z + h.t * p.1, h.t * p.2) ∈ coords '' s := by
        constructor
        · rintro ⟨x, hx, rfl⟩; exact ⟨h * x, hx, rfl⟩
        · rintro ⟨x, hx, e⟩
          have e1 : x.z = h.z + h.t * p.1 := congrArg Prod.fst e
          have e2 : x.t = h.t * p.2 := congrArg Prod.snd e
          have hp : 0 < p.2 := (mul_pos_iff_of_pos_left hb).1 (e2 ▸ x.pos)
          refine ⟨⟨p.1, p.2, hp⟩, ?_, rfl⟩
          have : h * ⟨p.1, p.2, hp⟩ = x := ext' e1.symm e2.symm
          change h * ⟨p.1, p.2, hp⟩ ∈ s
          rwa [this]
      by_cases hp : p ∈ coords '' ((fun x => h * x) ⁻¹' s)
      · rw [indicator_of_mem hp, indicator_of_mem (iff.1 hp), ← ENNReal.ofReal_mul (by positivity)]
        congr 1
        rw [mul_pow, mul_inv, ← mul_assoc, mul_inv_cancel₀ (by positivity), one_mul]
      · rw [indicator_of_notMem hp, indicator_of_notMem (fun h => hp (iff.2 h)), mul_zero]
    simp only [e]
    have hmeas : Measurable fun p : ℂ × ℝ =>
        (coords '' s).indicator (fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹)) (h.z + h.t * p.1, h.t * p.2) :=
      (hd.indicator hm).comp (f := fun p : ℂ × ℝ => (h.z + h.t * p.1, h.t * p.2)) (by fun_prop)
    rw [lintegral_const_mul _ hmeas, lintegral_affine h.z hb (hd.indicator hm), ← mul_assoc,
      ← ENNReal.ofReal_mul (by positivity), mul_inv_cancel₀ (by positivity), ENNReal.ofReal_one, one_mul]

/-- The flows. -/
noncomputable def flow (a : Fin 3) (s : ℝ) : H3 :=
  ⟨⟨if a = 0 then s else 0, if a = 1 then s else 0⟩, if a = 2 then exp s else 1, by split_ifs <;> positivity⟩

lemma flows : Flows flow where
  add a s t := by
    fin_cases a <;> refine ext' ?_ ?_ <;> simp [flow, mul_z, mul_t, exp_add] <;> apply Complex.ext <;> simp
  cont a := isOpenEmbedding_coords.isEmbedding.continuous_iff.2 (by
    have : (coords ∘ flow a) = fun s => (((if a = 0 then s else 0 : ℝ) : ℂ) + ((if a = 1 then s else 0 : ℝ) : ℂ) * Complex.I,
        if a = 2 then exp s else 1) := funext fun s => by
      refine Prod.ext (Complex.ext ?_ ?_) rfl <;> simp [coords, flow]
    rw [this]
    refine Continuous.prodMk ?_ ?_ <;> fin_cases a <;> simp <;> fun_prop)

end QOU.FluidDynamics.H3
