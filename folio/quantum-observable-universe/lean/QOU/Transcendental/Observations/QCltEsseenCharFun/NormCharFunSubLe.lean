import QOU.Transcendental.Observations.QCltEsseenCharFun.VarianceLe
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 14 of 14: `norm_charFun_sub_le`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_charFun_sub_le
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Identity

open Complex
variable {N D A : ℝ}


/-- **Characteristic-function bound from uniform cumulant bounds.** With `σ = √Var > 0`
and `C₀ = (N/D)(2eDA/σ)³`, for `|t| ≤ 1/(4C₀)`:
`|φ_{X/σ}(t) − e^{−t²/2}| ≤ C₀ |t|³ e^{−t²/4}`. -/
theorem norm_charFun_sub_le [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hvar : 0 < variance id μ)
    (hN : 0 < N) (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {t : ℝ}
    (ht : |t| ≤ 1 / (4 * C0 μ N D A)) :
    ‖charFun μ (t / √(variance id μ)) - (Real.exp (-t ^ 2 / 2) : ℂ)‖
      ≤ C0 μ N D A * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := by
  set V := variance id μ with hV
  set σ := √V with hσ
  have hσpos : 0 < σ := Real.sqrt_pos.2 hvar
  have hσsq : σ ^ 2 = V := Real.sq_sqrt hvar.le
  set k := 2 * Real.exp 1 * D * A with hk
  have hkpos : 0 < k := by positivity
  have hC : C0 μ N D A = N / D * (k / σ) ^ 3 := rfl
  have hCpos : 0 < C0 μ N D A := by rw [hC]; positivity
  set z : ℂ := ((t / σ : ℝ) : ℂ) * Complex.I with hz
  have hnz : ‖z‖ = |t| / σ := by
    rw [hz, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_div,
      abs_of_pos hσpos]
  -- `|t|/σ ≤ 1/(4eDA) = rad/2`
  have hVle := variance_le hexp hcent hcum
  have he : 1 ≤ Real.exp 1 := by
    have := Real.add_one_le_exp 1; linarith
  have hk2 : 2 * D * A ≤ k := by
    rw [hk]; nlinarith [mul_pos hD hA]
  have htC : |t| * C0 μ N D A ≤ 1 / 4 := by
    rw [le_div_iff₀ (by positivity)] at ht; linarith
  have hzrad : ‖z‖ ≤ rad D A / 2 := by
    rw [hnz]
    have hrad : rad D A / 2 = 1 / (2 * k) := by unfold rad; rw [hk]; field_simp
    rw [hrad, div_le_div_iff₀ hσpos (by positivity)]
    -- `|t|·2k ≤ σ`, from `|t| ≤ Dσ³/(4Nk³)` and `σ² ≤ 2NDA² ≤ N k²/(2D)`
    have h1 : |t| * (N / D * (k / σ) ^ 3) ≤ 1 / 4 := by rw [← hC]; exact htC
    have h2 : σ ^ 2 ≤ N * k ^ 2 / (2 * D) := by
      rw [hσsq, le_div_iff₀ (by positivity)]
      have : 4 * D ^ 2 * A ^ 2 ≤ k ^ 2 := by nlinarith [mul_pos hD hA]
      nlinarith [mul_pos hN hD]
    have h3 : |t| * N * k ^ 3 ≤ D * σ ^ 3 / 4 := by
      have e : |t| * (N / D * (k / σ) ^ 3) = (|t| * N * k ^ 3) / (D * σ ^ 3) := by
        field_simp
      rw [e, div_le_iff₀ (by positivity)] at h1
      linarith
    have h4 : |t| * N * k ^ 3 * (2 * k) ≤ D * σ ^ 3 / 4 * (2 * k) :=
      mul_le_mul_of_nonneg_right h3 (by positivity)
    have h5 : D * σ ^ 3 / 4 * (2 * k) ≤ N * k ^ 3 * σ / 4 := by
      have : D * σ ^ 2 * (2 * k) ≤ N * k ^ 3 := by
        rw [le_div_iff₀ (by positivity)] at h2; nlinarith
      nlinarith
    have hp : 0 ≤ N * k ^ 3 * σ := by positivity
    have e2 : |t| * (2 * k) * (N * k ^ 3) = |t| * N * k ^ 3 * (2 * k) := by ring
    have e3 : σ * (N * k ^ 3) = N * k ^ 3 * σ := by ring
    have : |t| * (2 * k) * (N * k ^ 3) ≤ σ * (N * k ^ 3) := by
      rw [e2, e3]; linarith
    exact le_of_mul_le_mul_right (by linarith) (by positivity : 0 < N * k ^ 3)
  obtain ⟨R, hR, hRle⟩ := complexMGF_eq_exp_quad hexp hcent hN hD hA hcum hzrad
  rw [hnz] at hRle
  have hRC : ‖R‖ ≤ C0 μ N D A * |t| ^ 3 := by
    rw [hC]; convert hRle using 1; rw [← hk]; field_simp
  have hquad : (V / 2 : ℂ) * z ^ 2 = ((-t ^ 2 / 2 : ℝ) : ℂ) := by
    rw [hz, mul_pow, Complex.I_sq]
    push_cast
    have : (σ : ℂ) ^ 2 = V := by exact_mod_cast hσsq
    have hV0 : (V : ℂ) ≠ 0 := by exact_mod_cast hvar.ne'
    field_simp
    rw [this]; field_simp
  rw [← complexMGF_id_mul_I, ← hz, hR, hquad, Complex.exp_add, ← Complex.ofReal_exp]
  rw [show (Real.exp (-t ^ 2 / 2) : ℂ) * cexp R - (Real.exp (-t ^ 2 / 2) : ℂ)
      = (Real.exp (-t ^ 2 / 2) : ℂ) * (cexp R - 1) by ring]
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
  have hexpR : ‖cexp R - 1‖ ≤ ‖R‖ * Real.exp ‖R‖ := by
    simpa using Complex.norm_exp_sub_sum_le_norm_mul_exp R 1
  have hR4 : ‖R‖ ≤ t ^ 2 / 4 := by
    calc ‖R‖ ≤ C0 μ N D A * |t| ^ 3 := hRC
      _ = (|t| * C0 μ N D A) * |t| ^ 2 := by ring
      _ ≤ 1 / 4 * |t| ^ 2 := mul_le_mul_of_nonneg_right htC (by positivity)
      _ = t ^ 2 / 4 := by rw [sq_abs]; ring
  calc Real.exp (-t ^ 2 / 2) * ‖cexp R - 1‖
      ≤ Real.exp (-t ^ 2 / 2) * (‖R‖ * Real.exp ‖R‖) :=
        mul_le_mul_of_nonneg_left hexpR (Real.exp_pos _).le
    _ ≤ Real.exp (-t ^ 2 / 2) * (C0 μ N D A * |t| ^ 3 * Real.exp (t ^ 2 / 4)) := by
        gcongr
    _ = C0 μ N D A * |t| ^ 3 * (Real.exp (-t ^ 2 / 2) * Real.exp (t ^ 2 / 4)) := by ring
    _ = C0 μ N D A * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := by
        rw [← Real.exp_add]; ring_nf


end Identity
end QOU.Observations.QCltEsseenCharFun
