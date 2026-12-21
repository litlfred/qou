import QOU.Transcendental.MathlibExt.HadamardZeroFree.ExistsPolynomialOfNormLe
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Algebra.Polynomial.BigOperators
import QOU.Transcendental.MathlibExt.BorelCaratheodory
import QOU.Transcendental.MathlibExt.BorelCaratheodory.NormLeOfReLe
import QOU.Transcendental.MathlibExt.HadamardFactorization
import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorization

/-!
# `HadamardZeroFree`, step 3 of 5: `exists_entire_log`

Split from `QOU.Transcendental.MathlibExt.HadamardZeroFree` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_entire_log
-/


open Complex Metric Set Filter Topology
open scoped NNReal ENNReal Real

namespace HadamardZeroFree


/-! ## Entire logarithm of a zero-free entire function -/

/-- A zero-free entire function has an entire logarithm. -/
theorem exists_entire_log {f : ℂ → ℂ} (hf : Differentiable ℂ f) (hz : ∀ z, f z ≠ 0) :
    ∃ h : ℂ → ℂ, Differentiable ℂ h ∧ ∀ z, f z = Complex.exp (h z) := by
  set φ : ℂ → ℂ := fun z => deriv f z / f z with hφ
  have hdf : Differentiable ℂ (deriv f) := fun z =>
    ((hf.differentiableOn.deriv isOpen_univ) z (mem_univ z)).differentiableAt
      (isOpen_univ.mem_nhds (mem_univ z))
  have hφd : Differentiable ℂ φ := hdf.div hf hz
  set G : ℂ → ℂ := fun z => Complex.wedgeIntegral 0 z φ with hGdef
  have hG : ∀ z, HasDerivAt G (φ z) z := by
    intro z
    have hmem : z ∈ ball (0 : ℂ) (‖z‖ + 1) := by simp
    exact (hφd.differentiableOn (s := ball (0 : ℂ) (‖z‖ + 1))).isConservativeOn
      |>.hasDerivAt_wedgeIntegral hφd.continuous.continuousOn hmem
  set c0 : ℂ := Complex.log (f 0) with hc0
  set h : ℂ → ℂ := fun z => G z - G 0 + c0 with hhdef
  have hhd : ∀ z, HasDerivAt h (φ z) z := fun z => ((hG z).sub_const _).add_const _
  set ψ : ℂ → ℂ := fun z => f z * Complex.exp (-h z) with hψdef
  have hψ : ∀ z, HasDerivAt ψ 0 z := by
    intro z
    have := (hf z).hasDerivAt.mul (hhd z).neg.cexp
    convert this using 1
    simp only [hφ]
    field_simp [hz z]
    ring
  have hconst : ∀ z, ψ z = ψ 0 := fun z =>
    is_const_of_deriv_eq_zero (fun w => (hψ w).differentiableAt) (fun w => (hψ w).deriv) z 0
  have hψ0 : ψ 0 = 1 := by
    simp only [hψdef, hhdef, sub_self, zero_add, hc0, Complex.exp_neg, Complex.exp_log (hz 0)]
    exact mul_inv_cancel₀ (hz 0)
  refine ⟨h, fun z => (hhd z).differentiableAt, fun z => ?_⟩
  have h1 := hconst z
  rw [hψ0] at h1
  simp only [hψdef, Complex.exp_neg] at h1
  exact (mul_inv_eq_one₀ (Complex.exp_ne_zero _)).mp h1


end HadamardZeroFree
