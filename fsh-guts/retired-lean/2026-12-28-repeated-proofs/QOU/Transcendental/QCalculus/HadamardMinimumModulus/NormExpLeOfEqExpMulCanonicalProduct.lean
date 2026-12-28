import QOU.Transcendental.QCalculus.HadamardMinimumModulus.AddRpowLeTwoRpowMul

/-!
# `HadamardMinimumModulus`, step 13 of 15: `norm_exp_le_of_eq_exp_mul_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_exp_le_of_eq_exp_mul_canonicalProduct
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-! ## (E) Growth of `exp g`, and the Hadamard degree bound -/

/-- **Growth transfer through the canonical product.** If `f = exp(g) · P` with `P` the
genus-`p` canonical product over `a` (`∑ ‖aₙ‖^{-σ} < ∞`, `0 < σ`, `p ≤ σ ≤ p + 1`), `g`
entire, and `‖f z‖ ≤ A exp (C ‖z‖^ρ)`, then for every `τ > σ` with `τ ≥ ρ`, `exp ∘ g` obeys
`‖exp (g z)‖ ≤ A' exp (C' ‖z‖^τ)`. No lower bound on `P` or `Re g` is assumed: it is
produced by `exp_neg_le_norm_canonicalProduct` on the separated circles of
`exists_separated_radius`, and propagated inside by the maximum modulus principle. -/
theorem norm_exp_le_of_eq_exp_mul_canonicalProduct {f g : ℂ → ℂ} {a : ℕ → ℂ} (p : ℕ)
    {ρ σ τ A C : ℝ} (hg : Differentiable ℂ g) (ha : ∀ n, a n ≠ 0) (hσ0 : 0 < σ)
    (hpσ : (p : ℝ) ≤ σ) (hσp : σ ≤ (p : ℝ) + 1) (hs : Summable (fun n => ‖a n‖ ^ (-σ)))
    (hρτ : ρ ≤ τ) (hστ : σ < τ) (hC : 0 < C)
    (hbound : ∀ z, ‖f z‖ ≤ A * Real.exp (C * ‖z‖ ^ ρ))
    (hfac : ∀ z, f z = Complex.exp (g z) * ∏' n, weierstrassFactor p (z / a n)) :
    ∃ A' C' : ℝ, 0 < A' ∧ 0 < C' ∧
      ∀ z, ‖Complex.exp (g z)‖ ≤ A' * Real.exp (C' * ‖z‖ ^ τ) := by
  set S := ∑' n, ‖a n‖ ^ (-σ) with hSdef
  have hS : 0 ≤ S := tsum_nonneg fun n => Real.rpow_nonneg (norm_nonneg _) _
  set M : ℝ := 2 * S + 2 with hM
  have hM0 : 0 ≤ M := by linarith
  set A1 := max A 1 with hA1
  have hA1pos : 0 < A1 := lt_of_lt_of_le one_pos (le_max_right _ _)
  set D := growthD p σ τ C S with hDdef
  have hD : 0 ≤ D := growthD_nonneg p hσ0.le hστ hC.le hS
  have hτ0 : 0 ≤ τ := by linarith
  have h2τ : (0 : ℝ) ≤ 2 ^ τ := Real.rpow_nonneg (by norm_num) τ
  refine ⟨A1 * Real.exp (D * 2 ^ τ * M ^ τ), D * 2 ^ τ + 1,
    mul_pos hA1pos (Real.exp_pos _), by positivity, fun z => ?_⟩
  obtain ⟨r, ⟨hr1, hr2⟩, hsep⟩ := exists_separated_radius hs (max ‖z‖ 1)
  have hrge : 1 ≤ r := le_trans (le_max_right _ _) hr1
  have hzr : ‖z‖ ≤ r := le_trans (le_max_left _ _) hr1
  have hrM : r ≤ ‖z‖ + M := by
    have : max ‖z‖ 1 ≤ ‖z‖ + 1 := max_le (by linarith) (by linarith [norm_nonneg z])
    rw [hM]; linarith
  have hr0 : 0 < r := by linarith
  -- the bound on the separated circle
  set B := C * r ^ ρ + minModConst p σ r * S * r ^ σ with hB
  have hcircle : ∀ w ∈ frontier (Metric.ball (0 : ℂ) r),
      ‖Complex.exp (g w)‖ ≤ A1 * Real.exp B := by
    intro w hw
    rw [frontier_ball _ hr0.ne', mem_sphere_zero_iff_norm] at hw
    have hP := exp_neg_le_norm_canonicalProduct p ha hσ0 hpσ hσp hs
      (by rw [hw]; norm_num; linarith) (separated_of_norm_eq hsep hw)
    rw [hw] at hP
    set P := ∏' n, weierstrassFactor p (w / a n)
    set e := ‖Complex.exp (g w)‖
    have he : 0 ≤ e := norm_nonneg _
    have hfw : e * ‖P‖ ≤ A1 * Real.exp (C * r ^ ρ) := by
      have h1 := hbound w
      rw [hfac w, norm_mul, hw] at h1
      exact h1.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.exp_pos _).le)
    set E := minModConst p σ r * S * r ^ σ
    have hmul : e * Real.exp (-E) ≤ A1 * Real.exp (C * r ^ ρ) :=
      le_trans (mul_le_mul_of_nonneg_left hP he) hfw
    have hEE : Real.exp (-E) * Real.exp E = 1 := by rw [← Real.exp_add]; simp
    calc e = e * Real.exp (-E) * Real.exp E := by rw [mul_assoc, hEE, mul_one]
      _ ≤ A1 * Real.exp (C * r ^ ρ) * Real.exp E :=
          mul_le_mul_of_nonneg_right hmul (Real.exp_pos _).le
      _ = A1 * Real.exp B := by rw [mul_assoc, ← Real.exp_add]
  have hzmem : z ∈ closure (Metric.ball (0 : ℂ) r) := by
    rw [closure_ball _ hr0.ne']; simpa using hzr
  have hmax := Complex.norm_le_of_forall_mem_frontier_norm_le Metric.isBounded_ball
    (hg.cexp.diffContOnCl) hcircle hzmem
  refine hmax.trans ?_
  -- real bookkeeping
  have hBD : B ≤ D * r ^ τ := exponent_le_growthD p hrge hσ0.le hστ hρτ hC.le hS
  have hrτ : r ^ τ ≤ (‖z‖ + M) ^ τ := Real.rpow_le_rpow hr0.le hrM hτ0
  have hsum := add_rpow_le_two_rpow_mul (norm_nonneg z) hM0 hτ0
  have hzτ : 0 ≤ ‖z‖ ^ τ := Real.rpow_nonneg (norm_nonneg _) τ
  have hfin : B ≤ D * 2 ^ τ * M ^ τ + (D * 2 ^ τ + 1) * ‖z‖ ^ τ := by
    have e1 := mul_le_mul_of_nonneg_left hrτ hD
    have e2 := mul_le_mul_of_nonneg_left hsum hD
    nlinarith
  calc A1 * Real.exp B ≤ A1 * Real.exp (D * 2 ^ τ * M ^ τ + (D * 2 ^ τ + 1) * ‖z‖ ^ τ) :=
        mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hfin) hA1pos.le
    _ = A1 * Real.exp (D * 2 ^ τ * M ^ τ) * Real.exp ((D * 2 ^ τ + 1) * ‖z‖ ^ τ) := by
        rw [Real.exp_add]; ring

end QOU.Mathlib.HadamardMinimumModulus
