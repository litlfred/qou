import QOU.Transcendental.Observations.QCltEsseenKolmogorov.IsProbabilityMeasureAtomic
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# `QCltEsseenKolmogorov`, step 5 of 8: `kolmogorov_atomic`

Split from `QOU.Transcendental.Observations.QCltEsseenKolmogorov` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kolmogorov_atomic
-/

namespace QOU.Observations.QCltEsseenKolmogorov
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing
variable {Λ : Finset ℝ} {w : ℝ → ℝ}

/-- **Berry–Esseen-type bound from uniform cumulant bounds, proved (finitely supported laws).**
Let `μ = Σ_λ w_λ δ_λ` be a centred probability law with `Var μ > 0` and FMN uniform cumulant
bounds with parameters `(D, N, A)`. With `C₀ = (N/D)·(2eDA/√Var)³`, for every `a`,
`|ℙ[X ≤ a√Var] − Φ(a)| ≤ 59·C₀^{1/3}`. -/
theorem kolmogorov_atomic (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) {N D A : ℝ}
    (hN : 0 < N) (hD : 0 < D) (hA : 0 < A) (hcent : ∫ x, x ∂(atomic Λ w) = 0)
    (hvar : 0 < variance id (atomic Λ w)) (hcum : UniformCumulantBound (atomic Λ w) N D A)
    (a : ℝ) :
    |(atomic Λ w).real (Iic (a * √(variance id (atomic Λ w))))
        - (gaussianReal 0 1).real (Iic a)|
      ≤ 59 * C0 (atomic Λ w) N D A ^ (1 / 3 : ℝ) := by
  haveI := isProbabilityMeasure_atomic hw h1
  set μ := atomic Λ w with hμ
  set σ := √(variance id μ) with hσ
  have hσpos : 0 < σ := Real.sqrt_pos.2 hvar
  have hσsq : σ ^ 2 = variance id μ := Real.sq_sqrt hvar.le
  have hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ :=
    fun t => integrable_atomic Λ w _
  have h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1 := by
    have hV := variance_of_integral_eq_zero (X := id) (μ := μ) measurable_id.aemeasurable
      (by simpa using hcent)
    simp only [id] at hV
    rw [hμ, integral_atomic Λ w hw] at hV
    have : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = (∑ l ∈ Λ, w l * l ^ 2) / σ ^ 2 := by
      rw [Finset.sum_div]; refine Finset.sum_congr rfl fun l _ => ?_; ring
    rw [this, ← hV, ← hσsq, div_self (by positivity)]
  rw [atomic_real_Iic hw hσpos]
  change |Fd Λ w σ a - Phi a| ≤ _
  set C := C0 μ N D A with hC
  have hCpos : 0 < C := by
    rw [hC, C0]; have := Real.exp_pos 1; positivity
  have hPhi0 := measureReal_nonneg (μ := gaussianReal 0 1) (s := Iic a)
  have hPhi1 := measureReal_le_one (μ := gaussianReal 0 1) (s := Iic a)
  have hF0 := Fd_nonneg σ hw a
  have hF1 := Fd_le_one σ hw h1 a
  set y := C ^ (1 / 3 : ℝ) with hy
  have hy0 : 0 ≤ y := Real.rpow_nonneg hCpos.le _
  have hy3 : y ^ 3 = C := by
    rw [hy, ← Real.rpow_natCast, ← Real.rpow_mul hCpos.le]; norm_num
  rcases le_or_gt C (1 / 4) with hC4 | hC4
  · set u := C ^ (1 / 6 : ℝ) with hu
    have hu0 : 0 < u := Real.rpow_pos_of_pos hCpos _
    have hu6 : u ^ 6 = C := by
      rw [hu, ← Real.rpow_natCast, ← Real.rpow_mul hCpos.le]; norm_num
    have hu2 : u ^ 2 = y := by
      rw [hu, hy, ← Real.rpow_natCast, ← Real.rpow_mul hCpos.le]; norm_num
    have hu3 : u ^ 3 ≤ 1 / 2 := by
      have h0 : 0 < u ^ 3 := by positivity
      nlinarith [show (u ^ 3) ^ 2 = u ^ 6 by ring]
    have hψ : ∀ t : ℝ, |t| ≤ 1 / (4 * u ^ 6) →
        ‖psi Λ w σ t - (Real.exp (-t ^ 2 / 2) : ℂ)‖
          ≤ u ^ 6 * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := fun t ht => by
      rw [hu6] at ht ⊢
      rw [psi_eq_charFun hw]
      exact norm_charFun_sub_le hexp hcent hvar hN hD hA hcum ht
    have := abs_Fd_sub_Phi_le_of_charFun σ hw h1 h2 hu0 hu3 hψ a
    rwa [hu2] at this
  · have hy59 : 1 ≤ 59 * y := by
      by_contra hcon; push_neg at hcon
      have : y < 1 / 59 := by linarith
      have : y ^ 3 < (1 / 59) ^ 3 := pow_lt_pow_left₀ this hy0 (by norm_num)
      rw [hy3] at this; norm_num at this; linarith
    refine le_trans ?_ hy59
    rw [abs_le, Phi]; constructor <;> linarith
end QOU.Observations.QCltEsseenKolmogorov
