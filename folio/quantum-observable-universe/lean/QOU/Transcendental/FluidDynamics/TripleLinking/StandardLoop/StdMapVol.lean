import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.HasFDerivAtSphPt
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.IsUISphPt
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdWConjLeft
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.StdWConjRight

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdMap_vol`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdMap_vol`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The pulled back area form. -/
lemma stdMap_vol {j : Fin 3} (hj : j ≠ 2) {x : E3} (h0 : 0 < x 2) (h1 : x 2 < 1) :
    vol3 (stdMap j x) (pDer (stdMap j) j x) (pDer (stdMap j) 2 x) = 2 * π * deriv (fun u => cos (π * riseA u)) (x 2) ∧
      vol3 (stdMap j x) (pDer (stdMap j) 2 x) (pDer (stdMap j) j x) = -(2 * π * deriv (fun u => cos (π * riseA u)) (x 2)) := by
  have fr : ∀ᶠ y : E3 in 𝓝 x, Int.fract (y 2) = y 2 := by
    filter_upwards [(continuous_apply (2 : Fin 3)).continuousAt (Ioo_mem_nhds h0 h1)] with y hy
    exact Int.fract_eq_self.2 ⟨hy.1.le, hy.2⟩
  have dA : HasDerivAt riseA (deriv riseA (x 2)) (x 2) := (isSmoothStep_riseA.smooth.differentiable one_ne_zero _).hasDerivAt
  have dc : HasDerivAt (fun u => cos (π * riseA u)) (-sin (π * riseA (x 2)) * (π * deriv riseA (x 2))) (x 2) := (dA.const_mul π).cos
  rw [dc.deriv]
  rcases lt_or_ge (x 2) (1 / 2) with h | h
  · have e : stdMap j =ᶠ[𝓝 x] fun y => sphPt (π * riseA (y 2)) (2 * π * y j) := by
      filter_upwards [fr, (continuous_apply (2 : Fin 3)).continuousAt (Iio_mem_nhds h)] with y hy hy'
      rw [stdMap, hy, stdW_conj_left _ ((le_of_lt hy').trans (by norm_num))]
    have d1 : HasFDerivAt (fun y : E3 => π * riseA (y 2)) (π • deriv riseA (x 2) • (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ)) x :=
      (HasDerivAt.comp_hasFDerivAt (h₂ := riseA) (f := fun y : E3 => y 2) x dA (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ).hasFDerivAt).const_mul π
    have d2 : HasFDerivAt (fun y : E3 => 2 * π * y j) ((2 * π) • (ContinuousLinearMap.proj j : E3 →L[ℝ] ℝ)) x :=
      (ContinuousLinearMap.proj j : E3 →L[ℝ] ℝ).hasFDerivAt.const_mul _
    have p := fun i => (congrArg (fun L : E3 →L[ℝ] ℍ[ℝ] => L (Pi.single i 1)) e.fderiv_eq).trans (hasFDerivAt_sphPt d1 d2 (Pi.single i 1))
    rw [pDer, pDer, p, p, e.eq_of_nhds]
    have i1 : ∀ a b c : ℝ, IsIm (⟨0, a, b, c⟩ : ℍ[ℝ]) := fun _ _ _ => rfl
    rw [vol3_eq_det (isUI_sphPt _ _).im (i1 _ _ _) (i1 _ _ _), vol3_eq_det (isUI_sphPt _ _).im (i1 _ _ _) (i1 _ _ _)]
    simp [sphPt, hj, hj.symm]
    generalize deriv riseA (x 2) = a
    have c1 := cos_sq_add_sin_sq (π * riseA (x 2))
    have c2 := cos_sq_add_sin_sq (2 * π * x j)
    set S := sin (π * riseA (x 2))
    set c := cos (2 * π * x j)
    set s := sin (2 * π * x j)
    constructor
    · linear_combination (-2 * π ^ 2 * a * S) * (c ^ 2 + s ^ 2) * c1 + (-2 * π ^ 2 * a * S) * c2
    · linear_combination (2 * π ^ 2 * a * S) * (c ^ 2 + s ^ 2) * c1 + (2 * π ^ 2 * a * S) * c2
  · have e : stdMap j =ᶠ[𝓝 x] fun y => sphPt (π * (1 - riseB (y 2))) 0 := by
      filter_upwards [fr, (continuous_apply (2 : Fin 3)).continuousAt (Ioi_mem_nhds ((by norm_num : (1 : ℝ) / 3 < 1 / 2).trans_le h))] with y hy hy'
      rw [stdMap, hy, stdW_conj_right _ (le_of_lt hy')]
    have z : pDer (stdMap j) j x = 0 := by
      have dB : HasDerivAt riseB (deriv riseB (x 2)) (x 2) := (isSmoothStep_riseB.smooth.differentiable one_ne_zero _).hasDerivAt
      have d1 : HasFDerivAt (fun y : E3 => π * (1 - riseB (y 2))) (π • -(deriv riseB (x 2) • (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ))) x :=
        ((HasDerivAt.comp_hasFDerivAt (h₂ := riseB) (f := fun y : E3 => y 2) x dB (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ).hasFDerivAt).const_sub 1).const_mul π
      rw [pDer, e.fderiv_eq, hasFDerivAt_sphPt d1 (hasFDerivAt_const (0 : ℝ) x)]
      ext <;> simp [hj.symm]
    have z' : deriv riseA (x 2) = 0 := by
      have : riseA =ᶠ[𝓝 (x 2)] fun _ => 1 := by
        filter_upwards [Ioi_mem_nhds ((by norm_num : (1 : ℝ) / 3 < 1 / 2).trans_le h)] with u hu using isSmoothStep_riseA.one (le_of_lt hu)
      rw [this.deriv_eq, deriv_const]
    rw [z, z']; constructor <;> simp [vol3]

end QOU.TripleLinking
