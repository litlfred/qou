import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Sondow's bound on the forward differences of `n^{−s}`

Archimedean step: T3 QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le

For real `x > 0`, complex `s` and `k` with `Re s + k ≥ 0`,
`‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ (∏_{l < k} ‖s + l‖) · x^{−(Re s + k)}`,
with `Δ_k g = Σ_{l ≤ k} (−1)^l C(k,l) g(l)` (`QOU.Core.NewtonDifference.fwdDiff`). The product
is `‖s (s+1) ⋯ (s+k−1)‖`, the norm of the rising factorial `(s)_k`: a finite product, with no Γ.

This is Sondow's estimate (Proc. AMS 120 (1994) 421–424, §3, eq. (6)): `Δ^k n^{−s}` is
`(s)_k ∫_{[0,1]^k} (n + x_1 + ⋯ + x_k)^{−s−k} dx` up to sign. The proof here does the `k`
integrals one at a time: `Δ_{k+1} g = Δ_k g − Δ_k (g ∘ succ)` (`fwdDiff_succ`) and, as a
function of the base point `y`, `Δ_k (y + ·)^{−s}` has derivative `−s Δ_k (y + ·)^{−s−1}`. So
one step is the fundamental theorem of calculus on `[x, x+1]`, and `(x + t)^{−e} ≤ x^{−e}` for
`e ≥ 0`. No Γ-function and no Mellin transform enter.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.SondowBound

open QOU.Core.NewtonDifference Finset

/-- **Sondow's bound.** For `x > 0` and `Re s + k ≥ 0`,
`‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ (∏_{l<k} ‖s + l‖) · x^{−(Re s + k)}`. -/
theorem norm_fwdDiff_cpow_le (k : ℕ) {s : ℂ} {x : ℝ} (hx : 0 < x) (hk : 0 ≤ s.re + k) :
    ‖fwdDiff k (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))‖
      ≤ (∏ l ∈ range k, ‖s + l‖) * Real.rpow x (-(s.re + k)) := by
  show _ ≤ _ * x ^ (-(s.re + k))
  induction k generalizing s x with
  | zero =>
    simp only [fwdDiff_zero, CharP.cast_eq_zero, add_zero, prod_range_zero, one_mul]
    rw [Complex.norm_cpow_eq_rpow_re_of_pos hx, Complex.neg_re]
  | succ k ih =>
    -- `D y = Δ_k (l ↦ (y + l)^{−s})` and its derivative in `y`
    set D : ℂ → ℝ → ℂ := fun c y => fwdDiff k (fun l : ℕ => (((y + l : ℝ)) : ℂ) ^ c) with hD
    have hderiv : ∀ c : ℂ, ∀ y : ℝ, 0 < y →
        HasDerivAt (D c) (c * D (c - 1) y) y := fun c y hy => by
      simp only [hD, fwdDiff, Finset.mul_sum]
      refine HasDerivAt.fun_sum fun l _ => ?_
      have hpos : 0 < y + l := by positivity
      have h1 : HasDerivAt (fun z : ℂ => z ^ c) (c * (((y + l : ℝ)) : ℂ) ^ (c - 1))
          (((y + l : ℝ)) : ℂ) :=
        (Complex.hasStrictDerivAt_cpow_const (Complex.ofReal_mem_slitPlane.2 hpos)).hasDerivAt
      have h2 := (h1.comp_ofReal).comp_add_const y (l : ℝ)
      have h3 := h2.const_mul ((-1 : ℂ) ^ l * (k.choose l : ℂ))
      convert h3 using 1
      ring
    have hcont : ∀ c : ℂ, ContinuousOn (D c) (Set.Ici x) := fun c y hy =>
      (hderiv c y (lt_of_lt_of_le hx hy)).continuousAt.continuousWithinAt
    -- the Pascal step and the fundamental theorem of calculus on `[x, x + 1]`
    have hstep : fwdDiff (k + 1) (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))
        = D (-s) x - D (-s) (x + 1) := by
      rw [fwdDiff_succ]
      congr 1
      simp only [hD]
      congr 1
      funext l
      push_cast
      ring_nf
    have hftc : ∫ t in x..x + 1, (-s) * D (-s - 1) t = D (-s) (x + 1) - D (-s) x := by
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => ?_) ?_
      · have : x ≤ t := by
          rw [Set.uIcc_of_le (by linarith)] at ht; exact ht.1
        exact hderiv (-s) t (by linarith)
      · refine (ContinuousOn.intervalIntegrable ?_)
        rw [Set.uIcc_of_le (by linarith)]
        exact (continuousOn_const.mul (hcont _)).mono Set.Icc_subset_Ici_self
    have hval : fwdDiff (k + 1) (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))
        = ∫ t in x..x + 1, s * D (-(s + 1)) t := by
      rw [hstep, show -(s + 1) = -s - 1 by ring, ← neg_sub, ← hftc, ← intervalIntegral.integral_neg]
      congr 1
      funext t
      ring
    -- the bound on `[x, x + 1]` from the induction hypothesis at `s + 1`
    have hk' : 0 ≤ (s + 1).re + k := by
      simp only [Complex.add_re, Complex.one_re]; push_cast at hk; linarith
    have hb : ∀ t ∈ Set.uIoc x (x + 1), ‖s * D (-(s + 1)) t‖
        ≤ ‖s‖ * ((∏ l ∈ range k, ‖s + 1 + l‖) * x ^ (-((s + 1).re + k))) := fun t ht => by
      have hxt : x ≤ t := by
        rw [Set.uIoc_of_le (by linarith)] at ht; exact ht.1.le
      rw [norm_mul]
      refine mul_le_mul_of_nonneg_left ((ih (lt_of_lt_of_le hx hxt) hk').trans ?_) (norm_nonneg _)
      refine mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_nonpos hx hxt (by linarith)) (by positivity)
    rw [hval]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const hb).trans (le_of_eq ?_)
    rw [show x + 1 - x = 1 by ring, abs_one, mul_one, prod_range_succ', Nat.cast_zero, add_zero]
    have hp : ∏ l ∈ range k, ‖s + 1 + (l : ℂ)‖ = ∏ l ∈ range k, ‖s + ((l + 1 : ℕ) : ℂ)‖ :=
      prod_congr rfl fun l _ => by push_cast; ring_nf
    rw [hp]
    simp only [Complex.add_re, Complex.one_re]
    push_cast
    ring_nf

end QOU.Transcendental.Zeta.SondowBound
