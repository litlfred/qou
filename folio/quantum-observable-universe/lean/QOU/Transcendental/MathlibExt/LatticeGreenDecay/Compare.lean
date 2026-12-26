import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.GaussSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.GaussTransform
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.LatticeHeatCube
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.NormChi
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.NormTilt
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Pointwise
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# The heat kernel of the walk against the Gaussian, at large times

For `t ≥ 1` and a shift with `t |η|² ≤ 1` the difference is at most `C t^{-d/2-1} e^{-2π v·η}`.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 compare
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The heat kernel of the walk is the Gaussian up to a relative error `1/t`.** -/
theorem compare {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e)
    (hgen : AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} = ⊤) {m : ℝ} (hm : 0 < m)
    (hM : ∀ k, m * sq k ≤ ∑ e ∈ S, w e * dot e k ^ 2)
    {T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)} (hdet : LinearMap.det T ≠ 0)
    (hT : ∀ k l, ∑ e ∈ S, w e * (dot e k * dot e l) = 2 * ∑ j, T k j * T l j)
    (hU : ∀ v k, ∑ j, U v j * T k j = ∑ j, v j * k j) :
    ∃ C, 0 < C ∧ ∀ t : ℝ, 1 ≤ t → ∀ η : ι → ℝ, t * sq η ≤ 1 → ∀ v : ι → ℤ,
      ‖latticeHeat S w t v - gaussHeat T U t v‖
        ≤ C * t ^ (-(Fintype.card ι / 2 : ℝ) - 1) * exp (-(2 * π * dot v η)) := by
  have hcube : MeasurableSet (cube ι) := MeasurableSet.univ_pi fun _ => measurableSet_Ioc
  obtain ⟨c, C, hc, hC, h⟩ := pointwise hw hS hgen hm hM
  refine ⟨C * (π / c) ^ (Fintype.card ι / 2 : ℝ), by positivity, fun t ht η hη v => ?_⟩
  have ht0 : 0 < t := by linarith
  obtain ⟨h1, h2⟩ := h t ht η hη
  obtain ⟨hgi, hge⟩ := gauss_transform hdet hT hU ht0 v η
  obtain ⟨hi, he⟩ := gauss_sq (ι := ι) (mul_pos hc ht0)
  set P : (ι → ℝ) → ℂ := fun k => tilt η v * (chi v k * Complex.exp (-(t * latticeSym S w k η)))
  set G : (ι → ℝ) → ℂ := fun k => tilt η v * (chi v k * Complex.exp (-(t * gaussSym S w k η)))
  have hPc : Continuous P := by simp only [P, chi, latticeSym, freq]; fun_prop
  have hPi : Integrable ((cube ι).indicator P) := by
    rw [integrable_indicator_iff hcube]
    refine (hPc.continuousOn.integrableOn_compact
      (isCompact_univ_pi fun _ : ι => isCompact_Icc (a := (-(1 / 2) : ℝ)) (b := -(1 / 2) + 1))).mono_set ?_
    exact Set.pi_mono fun _ _ => Ioc_subset_Icc_self
  have hbound : ∀ k, ‖(cube ι).indicator P k - G k‖
      ≤ exp (-(2 * π * dot v η)) * (C * t⁻¹ * exp (-(c * t * sq k))) := by
    intro k
    by_cases hk : k ∈ cube ι
    · rw [indicator_of_mem hk]
      have : P k - G k = tilt η v * (chi v k * (Complex.exp (-(t * latticeSym S w k η))
          - Complex.exp (-(t * gaussSym S w k η)))) := by simp only [P, G]; ring
      rw [this, norm_mul, norm_mul, norm_tilt, norm_chi, one_mul]
      gcongr
      refine h1 k fun i => abs_le.2 ⟨(hk i trivial).1.le, ?_⟩
      have := (hk i trivial).2; linarith
    · rw [indicator_of_notMem hk, zero_sub, norm_neg, norm_mul, norm_mul, norm_tilt, norm_chi,
        one_mul]
      gcongr
      refine h2 k ?_
      simp only [cube, Set.mem_pi, mem_univ, true_implies, not_forall, mem_Ioc, not_and_or, not_lt,
        not_le] at hk
      obtain ⟨i, hi⟩ := hk
      calc (1 / 4 : ℝ) ≤ k i ^ 2 := by rcases hi with hi | hi <;> nlinarith
        _ ≤ sq k := Finset.single_le_sum (f := fun i => k i ^ 2) (fun _ _ => sq_nonneg _)
            (Finset.mem_univ i)
  rw [latticeHeat_cube hS t v η, ← hge, ← integral_indicator hcube,
    ← integral_sub hPi hgi]
  refine (norm_integral_le_of_norm_le ((hi.const_mul _).const_mul _)
    (Filter.Eventually.of_forall hbound)).trans_eq ?_
  rw [integral_const_mul, integral_const_mul, he, ← div_div, div_rpow (by positivity) ht0.le,
    rpow_sub_one ht0.ne', rpow_neg ht0.le]
  field_simp

end LatticeGreenDecay
