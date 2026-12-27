import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 2 of 17: `div_curl`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 div_curl
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


/-- `div curl B = 0` for `B` of class `C²`. -/
lemma div_curl {B : E3 → E3} (hB : ContDiff ℝ 2 B) (y : E3) : div (curl B) y = 0 := by
  have hBd : Differentiable ℝ B := hB.differentiable (by norm_num)
  have hD : ContDiff ℝ 1 (fderiv ℝ B) := hB.fderiv_right (by norm_num)
  have hDd : Differentiable ℝ (fderiv ℝ B) := hD.differentiable le_rfl
  have hc : curl B = fun z => ![fderiv ℝ B z (e 1) 2 - fderiv ℝ B z (e 2) 1,
      fderiv ℝ B z (e 2) 0 - fderiv ℝ B z (e 0) 2,
      fderiv ℝ B z (e 0) 1 - fderiv ℝ B z (e 1) 0] := funext fun z => curl_eq_classical (hBd z)
  have hda : ∀ i : Fin 3, Differentiable ℝ fun z => fderiv ℝ B z (e i) := fun i =>
    hDd.clm_apply (differentiable_const _)
  have hdk : ∀ i k : Fin 3, Differentiable ℝ fun z => fderiv ℝ B z (e i) k := fun i k =>
    differentiable_pi.1 (hda i) k
  have hv : ∀ (i k : Fin 3) (v : E3), fderiv ℝ (fun z => fderiv ℝ B z (e i) k) y v =
      fderiv ℝ (fderiv ℝ B) y v (e i) k := by
    intro i k v
    rw [fderiv_comp_apply (hda i y), fderiv_clm_apply (hDd y) (differentiableAt_const _)]
    simp
  have hcd : DifferentiableAt ℝ (curl B) y := by
    rw [hc]
    refine differentiableAt_pi.2 fun k => ?_
    fin_cases k
    · exact ((hdk 1 2).sub (hdk 2 1)) y
    · exact ((hdk 2 0).sub (hdk 0 2)) y
    · exact ((hdk 0 1).sub (hdk 1 0)) y
  have hs : ∀ u v : E3, fderiv ℝ (fderiv ℝ B) y u v = fderiv ℝ (fderiv ℝ B) y v u :=
    (hB.contDiffAt.isSymmSndFDerivAt (by simp)).eq
  have h : ∀ k v, fderiv ℝ (curl B) y v k = fderiv ℝ (fun z => curl B z k) y v := fun k v =>
    (fderiv_comp_apply hcd v k).symm
  have k0 : (fun z => curl B z 0) = fun z => fderiv ℝ B z (e 1) 2 - fderiv ℝ B z (e 2) 1 := by
    rw [hc]; rfl
  have k1 : (fun z => curl B z 1) = fun z => fderiv ℝ B z (e 2) 0 - fderiv ℝ B z (e 0) 2 := by
    rw [hc]; rfl
  have k2 : (fun z => curl B z 2) = fun z => fderiv ℝ B z (e 0) 1 - fderiv ℝ B z (e 1) 0 := by
    rw [hc]; rfl
  rw [div, Fin.sum_univ_three, h, h, h, k0, k1, k2, fderiv_fun_sub (hdk 1 2 y) (hdk 2 1 y),
    fderiv_fun_sub (hdk 2 0 y) (hdk 0 2 y), fderiv_fun_sub (hdk 0 1 y) (hdk 1 0 y)]
  simp only [ContinuousLinearMap.sub_apply, hv]
  rw [hs (e 0) (e 1), hs (e 0) (e 2), hs (e 1) (e 2)]
  ring


end MathlibExt.ArnoldSphere
