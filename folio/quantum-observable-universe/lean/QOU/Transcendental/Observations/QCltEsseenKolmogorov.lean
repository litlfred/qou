import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure

/-!
# A proved Kolmogorov bound from uniform cumulant bounds (finitely supported laws)

Combines `QCltEsseenCharFun.norm_charFun_sub_le` with
`QCltEsseenSmoothing.abs_Fd_sub_Phi_le_of_charFun` for `μ = Σ_λ w_λ δ_λ`
(`QCltMarkovSpectralMeasure.atomic`).

* **`kolmogorov_atomic`**: the hypotheses of `QCltBerryEsseenCited.FMNCorollary30`, for a
  finitely supported `μ`, give `|ℙ[X ≤ a√Var] − Φ(a)| ≤ 59·C₀^{1/3}`,
  `C₀ = (N/D)(2eDA/√Var)³ = 8e³A³√D/(σ̃³√N)`. That is
  `d_Kol ≤ 118e · (A/σ̃) · (D/N)^{1/6}` (`118e ≈ 320.8`).
* `kolmogorov_rate_atomic`: the sequence form, replacing `kolmogorov_rate_of_FMN`: under
  `Var(μ_n) ≥ nDs²`, `d_Kol ≤ 59·(8e³A³√D/(s³√n))^{1/3}`, a rate `n^{−1/6}`.

## Comparison with the cited corollary

`FMNCorollary30` asserts `d_Kol ≤ 76.36·(A/σ̃)³·√(D/N)`, a rate `N^{−1/2}`. The bound here is
proved, with an explicit constant, at the weaker rate `N^{−1/6}`: Gaussian smoothing over a
window `[−L, L]` replaces Esseen's smoothing inequality. `FMNCorollary30` itself is **not**
proved here, and it is not derivable from `kolmogorov_atomic` (the rates differ). Only finitely
supported laws are covered; this is every law used downstream.

**Sharp rate:** `QCltEsseenSharp.kolmogorov_sharp` / `kolmogorov_atomic_sharp` prove
`d_Kol ≤ 15·C₀` (rate `N^{−1/2}`) by Esseen's smoothing inequality; in the normalisation of
`FMNCorollary30` that is the constant `120e³ ≈ 2410` (`QCltEsseenSharp.fmn_sharp`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Observations.QCltEsseenKolmogorov

open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing

variable {Λ : Finset ℝ} {w : ℝ → ℝ}

/-- The characteristic function of `Σ_λ w_λ δ_λ`. -/
theorem charFun_atomic (hw : ∀ l ∈ Λ, 0 ≤ w l) (s : ℝ) :
    charFun (atomic Λ w) s = ∑ l ∈ Λ, (w l : ℂ) * cexp ((l * s : ℝ) * I) := by
  rw [charFun_apply, atomic, integral_finset_sum_measure fun l _ =>
    (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top]
  refine Finset.sum_congr rfl fun l hl => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (hw l hl)]
  simp [Complex.real_smul, mul_comm]

theorem psi_eq_charFun (hw : ∀ l ∈ Λ, 0 ≤ w l) (σ t : ℝ) :
    psi Λ w σ t = charFun (atomic Λ w) (t / σ) := by
  rw [charFun_atomic hw, psi]
  refine Finset.sum_congr rfl fun l _ => ?_
  congr 4; ring

theorem atomic_real_Iic (hw : ∀ l ∈ Λ, 0 ≤ w l) {σ : ℝ} (hσ : 0 < σ) (a : ℝ) :
    (atomic Λ w).real (Iic (a * σ)) = Fd Λ w σ a := by
  rw [← integral_indicator_one measurableSet_Iic, integral_atomic Λ w hw, Fd]
  refine Finset.sum_congr rfl fun l _ => ?_
  congr 1
  simp only [indicator, mem_Iic, Pi.one_apply, div_le_iff₀ hσ]

theorem isProbabilityMeasure_atomic (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) :
    IsProbabilityMeasure (atomic Λ w) :=
  ⟨by rw [atomic_univ Λ w hw, h1, ENNReal.ofReal_one]⟩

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

/-- `C₀ ≤ 8e³A³√D/(s³√N)` once `Var ≥ N·D·s²`. -/
theorem C0_le {μ : Measure ℝ} {N D A s : ℝ} (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hs : 0 < s) (hvar : N * D * s ^ 2 ≤ variance id μ) :
    C0 μ N D A ≤ 8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √N) := by
  have hND : 0 < N * D := mul_pos hN hD
  have hσ : s * √(N * D) ≤ √(variance id μ) := by
    rw [← Real.sqrt_sq hs.le, ← Real.sqrt_mul (by positivity)]
    exact Real.sqrt_le_sqrt (by linarith)
  have hσ0 : 0 < s * √(N * D) := by positivity
  have hk : 0 < 2 * Real.exp 1 * D * A := by positivity
  have hsN := Real.sq_sqrt hN.le
  have hsD := Real.sq_sqrt hD.le
  have hsN0 := Real.sqrt_pos.2 hN
  have hsD0 := Real.sqrt_pos.2 hD
  calc C0 μ N D A = N / D * (2 * Real.exp 1 * D * A / √(variance id μ)) ^ 3 := rfl
    _ ≤ N / D * (2 * Real.exp 1 * D * A / (s * √(N * D))) ^ 3 := by
        gcongr
    _ = 8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √N) := by
        rw [Real.sqrt_mul hN.le]
        field_simp
        rw [show √D ^ 4 = (√D ^ 2) ^ 2 by ring, hsN, hsD]
        ring

/-- **A proved Kolmogorov rate for finitely supported laws** (replaces
`QCltBerryEsseenCited.kolmogorov_rate_of_FMN`, weaker rate, no cited hypothesis). If
`μ_n = Σ_λ w_{n,λ} δ_λ` are centred probability laws with uniform cumulant bounds
`(D, N_n = n, A)` and `Var(μ_n) ≥ n D s²`, then for `n ≥ 1`,
`|ℙ[Y_n ≤ a] − Φ(a)| ≤ 59·(8e³A³√D/(s³√n))^{1/3} = 118e·(A/s)·(D/n)^{1/6}`. -/
theorem kolmogorov_rate_atomic (Λ : ℕ → Finset ℝ) (w : ℕ → ℝ → ℝ)
    (hw : ∀ n, ∀ l ∈ Λ n, 0 ≤ w n l) (h1 : ∀ n, ∑ l ∈ Λ n, w n l = 1) {D A s : ℝ}
    (hD : 0 < D) (hA : 0 < A) (hs : 0 < s) (hcent : ∀ n, ∫ x, x ∂(atomic (Λ n) (w n)) = 0)
    (hcum : ∀ n : ℕ, 1 ≤ n → UniformCumulantBound (atomic (Λ n) (w n)) n D A)
    (hvar : ∀ n : ℕ, 1 ≤ n → (n : ℝ) * D * s ^ 2 ≤ variance id (atomic (Λ n) (w n)))
    (n : ℕ) (hn : 1 ≤ n) (a : ℝ) :
    |(atomic (Λ n) (w n)).real (Iic (a * √(variance id (atomic (Λ n) (w n)))))
        - (gaussianReal 0 1).real (Iic a)|
      ≤ 59 * (8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √(n : ℝ))) ^ (1 / 3 : ℝ) := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hV : 0 < variance id (atomic (Λ n) (w n)) :=
    lt_of_lt_of_le (by positivity) (hvar n hn)
  refine (kolmogorov_atomic (hw n) (h1 n) hN hD hA (hcent n) hV (hcum n hn) a).trans ?_
  have hC0 : 0 ≤ C0 (atomic (Λ n) (w n)) n D A := by
    unfold C0; have := Real.exp_pos 1; positivity
  gcongr
  exact C0_le hN hD hA hs (hvar n hn)

end QOU.Observations.QCltEsseenKolmogorov
