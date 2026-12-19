import QOU.Transcendental.Observations.QCltEsseenSharpKernel
import QOU.Transcendental.Observations.QCltEsseenSharpFourier
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenKolmogorov
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Esseen's smoothing inequality and the sharp (`n^{−1/2}`) Kolmogorov bound

Replaces the Gaussian smoothing of `QCltEsseenSmoothing` (rate `C₀^{1/3}`) by Esseen's
smoothing with the Fejér kernel `kern T` (`QCltEsseenSharpKernel`), whose Fourier transform is
the triangle `(1 − |t|/T)₊`, supported on `[−T, T]`.

* `le_integral_mul_kern`, **`abs_le_of_smooth`** (un-smoothing): if `Δ = F − G` with `F`
  nondecreasing, `G` `m`-Lipschitz, `|Δ| ≤ 1`, and `|∫ Δ(x − y) kern T y dy| ≤ B` for all `x`,
  then `sup |Δ| ≤ 2B + 24m/(πT)`.
* **`abs_smooth_le`** (Fourier side): for a probability law `ν` with a first moment, if
  `‖φ_ν(t) − e^{−t²/2}‖ ≤ C|t|³e^{−t²/4}` on `|t| ≤ T`, then
  `|∫ (F_ν − Φ)(x − y) kern T y dy| ≤ 2C/√π`. Proof: Fubini and
  `QCltEsseenSharpFourier.integral_D_mul_exp`, `∫ (F_ν − Φ)(z) e^{isz} dz = (φ_Φ(s) − φ_ν(s))/(is)`.
* **`esseen`**: `|F_ν(a) − Φ(a)| ≤ 4C/√π + 24/(π√(2π)T)`.
* **`kolmogorov_sharp`**: for a centred law with all exponential moments, `Var > 0` and FMN
  uniform cumulant bounds `(D, N, A)`, `|ℙ[X ≤ a√Var] − Φ(a)| ≤ 15·C₀`,
  `C₀ = (N/D)(2eDA/√Var)³` (from `T = 1/(4C₀)` and `QCltEsseenCharFun.norm_charFun_sub_le`;
  `4/√π + 96/(π√(2π)) ≈ 14.45 ≤ 15`, `esseen_const_le`).
* `kolmogorov_atomic_sharp`, `kolmogorov_rate_sharp`: the finitely supported and sequence forms
  (rate `n^{−1/2}`).
* `C0_eq_fmn`, **`fmn_sharp`**: in the normalisation of
  `QCltBerryEsseenCited.FMNCorollary30`, `15·C₀ = 120e³·(A/σ̃)³·√(D/N)`. The proved constant is
  `120e³ ≈ 2410`, not the cited `76.36`: `FMNCorollary30` itself is **not** proved here (it also
  assumes only a finite mgf near `0`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Observations.QCltEsseenSharp

open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier

variable {T : ℝ}

/-! ## 1. Un-smoothing -/

section Unsmooth

theorem integral_sub_eq_add (G : ℝ → ℝ) (c : ℝ) :
    ∫ y, G (c - y) * kern T y = ∫ y, G (c + y) * kern T y := by
  rw [← integral_neg_eq_self (fun y => G (c + y) * kern T y)]
  simp only [kern_neg, sub_eq_add_neg]

theorem integrable_mul_kern (hT : 0 < T) {G : ℝ → ℝ} (hG : Measurable G) {M : ℝ}
    (hM : ∀ z, |G z| ≤ M) (c : ℝ) (σ : ℝ) :
    Integrable (fun y => G (c + σ * y) * kern T y) := by
  refine ((integrable_kern hT).const_mul M).mono'
    ((hG.comp (by fun_prop)).mul measurable_kern).aestronglyMeasurable
    (Filter.Eventually.of_forall fun y => ?_)
  rw [norm_mul, Real.norm_eq_abs, Real.norm_of_nonneg (kern_nonneg hT y)]
  exact mul_le_mul_of_nonneg_right (hM _) (kern_nonneg hT y)

/-- **The un-smoothing step.** If `|G| ≤ M`, `G(x₀) ≥ 0` and `G(x₀ + s) ≥ G(x₀) − m s` for
`s ≥ 0`, then at `x = x₀ + M/(2m)`, `∫ G(x − y) kern T y dy ≥ G(x₀) − M/2 − 12m/(πT)`. -/
theorem le_integral_mul_kern (hT : 0 < T) {G : ℝ → ℝ} (hG : Measurable G) {M m : ℝ}
    (hM0 : 0 < M) (hm : 0 < m) (hM : ∀ z, |G z| ≤ M) {x₀ : ℝ} (h0 : 0 ≤ G x₀)
    (hinc : ∀ s, 0 ≤ s → G x₀ - m * s ≤ G (x₀ + s)) :
    G x₀ - M / 2 - 12 * m / (π * T) ≤ ∫ y, G (x₀ + M / (2 * m) - y) * kern T y := by
  set h := M / (2 * m) with hh
  have hh0 : 0 < h := by positivity
  set c := x₀ + h
  have hπ := Real.pi_pos
  have i1 : Integrable (fun y => G (c - y) * kern T y) := by
    simpa [sub_eq_add_neg] using integrable_mul_kern hT hG hM c (-1)
  have i2 : Integrable (fun y => G (c + y) * kern T y) := by
    simpa using integrable_mul_kern hT hG hM c 1
  have hk := integrable_kern hT
  have hsum : 2 * ∫ y, G (c - y) * kern T y
      = ∫ y, (G (c - y) + G (c + y)) * kern T y := by
    rw [two_mul]
    nth_rewrite 2 [integral_sub_eq_add G c]
    rw [← integral_add i1 i2]
    simp only [add_mul]
  have hlow : ∫ y, (-(2 * M) * kern T y + (2 * G x₀ + M) * (Ioc (-h) h).indicator (kern T) y)
      ≤ ∫ y, (G (c - y) + G (c + y)) * kern T y := by
    refine integral_mono ((hk.const_mul _).add
      ((hk.indicator measurableSet_Ioc).const_mul _)) (by simpa [add_mul] using i1.add i2)
      fun y => ?_
    have hk0 := kern_nonneg hT y
    have a1 := abs_le.1 (hM (c - y))
    have a2 := abs_le.1 (hM (c + y))
    by_cases hy : y ∈ Ioc (-h) h
    · rw [indicator_of_mem hy]
      have b1 := hinc (h - y) (by linarith [hy.2])
      have b2 := hinc (h + y) (by linarith [hy.1])
      have e1 : x₀ + (h - y) = c - y := by ring
      have e2 : x₀ + (h + y) = c + y := by ring
      rw [e1] at b1; rw [e2] at b2
      have : m * (h - y) + m * (h + y) = M := by rw [hh]; field_simp; ring
      nlinarith
    · rw [indicator_of_notMem hy]
      nlinarith
  rw [integral_add (hk.const_mul _) ((hk.indicator measurableSet_Ioc).const_mul _),
    integral_const_mul, integral_const_mul, integral_kern hT,
    integral_indicator measurableSet_Ioc] at hlow
  have hI := integral_Ioc_kern_ge hT hh0
  have hτ : 4 / (π * T * h) = 8 * m / (π * T * M) := by rw [hh]; field_simp; ring
  have hG0 : G x₀ ≤ M := (abs_le.1 (hM x₀)).2
  have hfac : 0 ≤ 2 * G x₀ + M := by linarith
  have h3 : (2 * G x₀ + M) * (1 - 4 / (π * T * h))
      ≤ (2 * G x₀ + M) * ∫ y in Ioc (-h) h, kern T y := mul_le_mul_of_nonneg_left hI hfac
  have h4 : (2 * G x₀ + M) * (8 * m / (π * T * M)) ≤ 3 * M * (8 * m / (π * T * M)) :=
    mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  have h5 : 3 * M * (8 * m / (π * T * M)) = 24 * m / (π * T) := by field_simp; ring
  rw [hτ] at h3
  set τ := 8 * m / (π * T * M)
  have h3' : (2 * G x₀ + M) - (2 * G x₀ + M) * τ
      ≤ (2 * G x₀ + M) * ∫ y in Ioc (-h) h, kern T y := by
    linarith [h3, show (2 * G x₀ + M) * (1 - τ) = (2 * G x₀ + M) - (2 * G x₀ + M) * τ by ring]
  have h6 : 24 * m / (π * T) = 2 * (12 * m / (π * T)) := by ring
  linarith

/-- **Un-smoothing (Esseen's lemma, abstract form).** Let `|Δ| ≤ 1` be measurable with
`Δ(x + s) ≥ Δ(x) − m s` for `s ≥ 0` (a nondecreasing function minus an `m`-Lipschitz one). If
`|∫ Δ(x − y) kern T y dy| ≤ B` for every `x`, then `|Δ(a)| ≤ 2B + 24m/(πT)` for every `a`. -/
theorem abs_le_of_smooth (hT : 0 < T) {Δ : ℝ → ℝ} (hΔm : Measurable Δ)
    (hΔb : ∀ z, |Δ z| ≤ 1) {m : ℝ} (hm : 0 < m) (hup : ∀ x s, 0 ≤ s → Δ x - m * s ≤ Δ (x + s))
    {B : ℝ} (hB : ∀ x, |∫ y, Δ (x - y) * kern T y| ≤ B) (a : ℝ) :
    |Δ a| ≤ 2 * B + 24 * m / (π * T) := by
  have hπ := Real.pi_pos
  have hbdd : BddAbove (range fun z => |Δ z|) := ⟨1, by rintro _ ⟨z, rfl⟩; exact hΔb z⟩
  set M := ⨆ z, |Δ z| with hMdef
  have hle : ∀ z, |Δ z| ≤ M := fun z => le_ciSup hbdd z
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB 0)
  have hc0 : 0 ≤ 24 * m / (π * T) := by positivity
  rcases (abs_nonneg (Δ 0)).trans (hle 0) |>.eq_or_lt with hM0 | hM0
  · linarith [hle a, hM0]
  have key : ∀ x₀, |Δ x₀| ≤ B + M / 2 + 12 * m / (π * T) := by
    intro x₀
    rcases le_or_gt 0 (Δ x₀) with h0 | h0
    · have := le_integral_mul_kern hT hΔm hM0 hm hle h0 (fun s hs => hup x₀ s hs)
      have hb := (le_abs_self _).trans (hB (x₀ + M / (2 * m)))
      rw [abs_of_nonneg h0]; linarith
    · set G : ℝ → ℝ := fun z => -Δ (-z)
      have hGm : Measurable G := (hΔm.comp measurable_neg).neg
      have hGb : ∀ z, |G z| ≤ M := fun z => by simp only [G, abs_neg]; exact hle _
      have hG0 : 0 ≤ G (-x₀) := by simp only [G, neg_neg]; linarith
      have hinc : ∀ s, 0 ≤ s → G (-x₀) - m * s ≤ G (-x₀ + s) := fun s hs => by
        have := hup (x₀ - s) s hs
        simp only [G, neg_neg, neg_add, sub_add_cancel] at this ⊢
        rw [← sub_eq_add_neg]; linarith
      have := le_integral_mul_kern hT hGm hM0 hm hGb hG0 hinc
      have e : ∫ y, G (-x₀ + M / (2 * m) - y) * kern T y
          = -∫ y, Δ (x₀ - M / (2 * m) - y) * kern T y := by
        rw [integral_sub_eq_add Δ, ← integral_neg]
        congr 1; funext y; simp only [G]; ring_nf
      have hb := (neg_le_abs _).trans (hB (x₀ - M / (2 * m)))
      rw [abs_of_neg h0]
      simp only [G, neg_neg] at this
      linarith
  have hM : M ≤ B + M / 2 + 12 * m / (π * T) := ciSup_le key
  have h6 : 24 * m / (π * T) = 2 * (12 * m / (π * T)) := by ring
  linarith [hle a]

end Unsmooth

/-! ## 2. The smoothed difference, by Fourier -/

section Fourier

open QOU.Observations.QCltEsseenSmoothing

variable {ν : Measure ℝ}

/-- `F_ν − Φ`. -/
noncomputable def Dlt (ν : Measure ℝ) (z : ℝ) : ℝ :=
  ν.real (Iic z) - (gaussianReal 0 1).real (Iic z)

theorem Dlt_eq (ν : Measure ℝ) : Dlt ν = fun z => D ν z - D (gaussianReal 0 1) z := by
  funext z; simp only [Dlt, D]; ring

theorem measurable_cdf (ν : Measure ℝ) [IsFiniteMeasure ν] :
    Measurable fun z => ν.real (Iic z) :=
  Monotone.measurable fun _ _ h => measureReal_mono (Iic_subset_Iic.2 h)

theorem measurable_D (μ : Measure ℝ) [IsFiniteMeasure μ] : Measurable (D μ) :=
  (measurable_cdf μ).sub (measurable_const.indicator measurableSet_Ici)

theorem measurable_Dlt [IsFiniteMeasure ν] : Measurable (Dlt ν) :=
  (measurable_cdf ν).sub (measurable_cdf _)

theorem integrable_id_gaussian : Integrable id (gaussianReal 0 1) :=
  memLp_one_iff_integrable.1 (by exact_mod_cast memLp_id_gaussianReal (μ := 0) (v := 1) 1)

theorem integrable_Dlt [IsProbabilityMeasure ν] (hν : Integrable id ν) : Integrable (Dlt ν) := by
  rw [Dlt_eq]; exact (integrable_D hν).sub (integrable_D integrable_id_gaussian)

theorem integral_Dlt_mul_exp [IsProbabilityMeasure ν] (hν : Integrable id ν) {s : ℝ}
    (hs : s ≠ 0) : ∫ z : ℝ, (Dlt ν z : ℂ) * cexp (s * z * I)
      = (charFun (gaussianReal 0 1) s - charFun ν s) / (s * I) := by
  have hi : ∀ (μ : Measure ℝ) [IsProbabilityMeasure μ], Integrable id μ →
      Integrable (fun z : ℝ => (D μ z : ℂ) * cexp (s * z * I)) := fun μ _ hμ => by
    refine (integrable_D hμ).norm.mono'
      ((Complex.measurable_ofReal.comp (measurable_D μ)).mul (by fun_prop)).aestronglyMeasurable
      (Filter.Eventually.of_forall fun z => ?_)
    have : cexp (s * z * I) = cexp ((s * z : ℝ) * I) := by push_cast; rfl
    rw [this, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real]
  simp_rw [Dlt_eq, ofReal_sub, sub_mul]
  rw [integral_sub (hi ν hν) (hi _ integrable_id_gaussian), integral_D_mul_exp hν hs,
    integral_D_mul_exp integrable_id_gaussian hs]
  ring

theorem integral_sq_exp_four : ∫ t : ℝ, t ^ 2 * Real.exp (-t ^ 2 / 4) = 4 * √π := by
  have h := integral_sq_mul_exp (s := 2) (by norm_num)
  have e : ((2 : NNReal) : ℝ) = 2 := by norm_num
  rw [e, show (2 : ℝ) * 2 = 4 by norm_num, show 2 * π * 2 = 2 ^ 2 * π by ring,
    Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)] at h
  rw [h]; ring

/-- **The smoothed difference is controlled by the characteristic functions.** If
`‖φ_ν(t) − e^{−t²/2}‖ ≤ C|t|³e^{−t²/4}` on `|t| ≤ T`, then for every `x`,
`|∫ (F_ν − Φ)(x − y) kern T y dy| ≤ 2C/√π`. -/
theorem abs_smooth_le (hT : 0 < T) [IsProbabilityMeasure ν] (hν : Integrable id ν) {C : ℝ}
    (hC : 0 ≤ C) (hψ : ∀ t : ℝ, |t| ≤ T →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4))
    (x : ℝ) : |∫ y, Dlt ν (x - y) * kern T y| ≤ 2 * C / √π := by
  have hπ := Real.pi_pos
  set Δ := Dlt ν with hΔdef
  have hΔi : Integrable Δ := integrable_Dlt hν
  have hΔm : Measurable Δ := measurable_Dlt
  have e1 : ∫ y, Δ (x - y) * kern T y = ∫ z, Δ z * kern T (x - z) := by
    rw [← integral_sub_left_eq_self (fun z => Δ z * kern T (x - z)) volume x]
    simp only [sub_sub_cancel]
  set F : ℝ → ℝ → ℂ := fun z t =>
    (2 * π : ℂ)⁻¹ * (Δ z : ℂ) * (cexp (t * (x - z : ℝ) * I) * (tri T t : ℂ)) with hF
  have e2 : ((∫ z, Δ z * kern T (x - z) : ℝ) : ℂ) = ∫ z, ∫ t, F z t := by
    rw [show ((∫ z, Δ z * kern T (x - z) : ℝ) : ℂ) = ∫ z, ((Δ z * kern T (x - z) : ℝ) : ℂ) from
      integral_ofReal.symm]
    refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
    simp only [hF, integral_const_mul, integral_exp_tri hT]
    push_cast
    field_simp
  have hFi : Integrable (Function.uncurry F) (volume.prod volume) := by
    have hd := ((hΔi.norm.mul_prod (integrable_tri hT)).const_mul (2 * π)⁻¹)
    refine hd.mono' ?_ (Filter.Eventually.of_forall fun p => ?_)
    · have := continuous_tri (T := T)
      refine Measurable.aestronglyMeasurable ?_
      simp only [hF]
      fun_prop
    · simp only [Function.uncurry, hF, norm_mul, norm_inv, norm_real, Real.norm_eq_abs,
        abs_of_nonneg (tri_nonneg _)]
      have : cexp (p.2 * (x - p.1 : ℝ) * I) = cexp ((p.2 * (x - p.1) : ℝ) * I) := by
        push_cast; rfl
      rw [this, norm_exp_ofReal_mul_I]
      have h2 : ‖(2 : ℂ)‖ = 2 := by simp
      rw [h2, abs_of_pos hπ]; apply le_of_eq; ring
  rw [integral_integral_swap hFi] at e2
  have hinner : ∀ t : ℝ, t ≠ 0 → ‖∫ z, F z t‖ ≤ (2 * π)⁻¹ * (C * (t ^ 2 * Real.exp (-t ^ 2 / 4)))
      := by
    intro t ht
    have e3 : ∫ z, F z t = (2 * π : ℂ)⁻¹ * (cexp (t * x * I) * (tri T t : ℂ)) *
        ∫ z : ℝ, (Δ z : ℂ) * cexp ((-t : ℝ) * z * I) := by
      rw [← integral_const_mul]
      refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
      simp only [hF]
      rw [show (t : ℂ) * ((x - z : ℝ) : ℂ) * I = t * x * I + (-t : ℝ) * z * I by push_cast; ring,
        Complex.exp_add]
      ring
    rw [e3, integral_Dlt_mul_exp hν (neg_ne_zero.2 ht)]
    rcases le_or_gt T |t| with htT | htT
    · rw [tri_eq_zero hT htT]; simp only [ofReal_zero, mul_zero, zero_mul, norm_zero]
      positivity
    have hg : charFun (gaussianReal 0 1) (-t) = (Real.exp (-t ^ 2 / 2) : ℂ) := by
      rw [charFun_gaussianReal]; push_cast; ring_nf
    have hb := hψ (-t) (by rw [abs_neg]; exact htT.le)
    simp only [abs_neg, neg_sq] at hb
    rw [← norm_neg, neg_sub] at hb
    rw [norm_mul, norm_mul, norm_mul, norm_div, hg]
    have h2 : ‖(2 * π : ℂ)⁻¹‖ = (2 * π)⁻¹ := by
      rw [show (2 * π : ℂ) = ((2 * π : ℝ) : ℂ) by push_cast; rfl, norm_inv, norm_real,
        Real.norm_of_nonneg (by positivity)]
    have h3 : ‖cexp (t * x * I)‖ = 1 := by
      rw [show (t : ℂ) * x * I = ((t * x : ℝ) : ℂ) * I by push_cast; rfl, norm_exp_ofReal_mul_I]
    have h4 : ‖((-t : ℝ) : ℂ) * I‖ = |t| := by
      rw [norm_mul, Complex.norm_I, mul_one, norm_real, Real.norm_eq_abs, abs_neg]
    rw [h2, h3, h4, norm_real, Real.norm_of_nonneg (tri_nonneg _), one_mul]
    have ht0 : 0 < |t| := abs_pos.2 ht
    have htri := tri_le_one hT t
    have hn0 := norm_nonneg ((Real.exp (-t ^ 2 / 2) : ℂ) - charFun ν (-t))
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    rw [← mul_div_assoc, div_le_iff₀ ht0]
    calc tri T t * ‖(Real.exp (-t ^ 2 / 2) : ℂ) - charFun ν (-t)‖
        ≤ 1 * (C * |t| ^ 3 * Real.exp (-t ^ 2 / 4)) :=
          mul_le_mul htri hb hn0 zero_le_one
      _ = C * (t ^ 2 * Real.exp (-t ^ 2 / 4)) * |t| := by
          rw [← sq_abs t]; ring
  have hne : ∀ᵐ t : ℝ, t ≠ 0 := by
    rw [ae_iff]; simp
  have hgi : Integrable (fun t : ℝ => (2 * π)⁻¹ * (C * (t ^ 2 * Real.exp (-t ^ 2 / 4)))) := by
    have := integrable_sq_mul_exp (s := 2) (by norm_num)
    simp only [show (2 : ℝ) * 2 = 4 by norm_num] at this
    exact (this.const_mul C).const_mul _
  have hfin := norm_integral_le_of_norm_le hgi (hne.mono hinner)
  rw [← e2, integral_const_mul, integral_const_mul, integral_sq_exp_four, norm_real,
    Real.norm_eq_abs, ← e1] at hfin
  refine hfin.trans (le_of_eq ?_)
  have hs := Real.sq_sqrt hπ.le
  have hs0 := Real.sqrt_pos.2 hπ
  field_simp
  rw [hs]; ring

end Fourier

/-! ## 3. Esseen's inequality and the sharp Kolmogorov bound -/

section Esseen

open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited

variable {ν : Measure ℝ}

/-- `Φ` is `(2π)^{−1/2}`-Lipschitz. -/
theorem Phi_sub_le_sharp {a b : ℝ} (hab : a ≤ b) :
    (gaussianReal 0 1).real (Iic b) - (gaussianReal 0 1).real (Iic a)
      ≤ (√(2 * π))⁻¹ * (b - a) := by
  rw [gaussianReal_Iic_sub 0 one_ne_zero hab]
  have h := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc a b)
    (f := gaussianPDFReal 0 1) (C := (√(2 * π))⁻¹) (by simp) fun x _ => by
      rw [Real.norm_of_nonneg (gaussianPDFReal_nonneg _ _ _)]
      simpa using gaussianPDFReal_le 0 1 x
  rw [Real.volume_real_Ioc_of_le hab] at h
  linarith [le_abs_self (∫ x in Ioc a b, gaussianPDFReal 0 1 x), Real.norm_eq_abs
    (∫ x in Ioc a b, gaussianPDFReal 0 1 x)]

/-- **Esseen's smoothing inequality, Gaussian target.** Let `ν` be a probability law on `ℝ`
with a first moment, `T > 0`, `C ≥ 0`, and `‖φ_ν(t) − e^{−t²/2}‖ ≤ C|t|³e^{−t²/4}` for
`|t| ≤ T`. Then `|ν(−∞, a] − Φ(a)| ≤ 4C/√π + 24/(π√(2π) T)` for every `a`. -/
theorem esseen [IsProbabilityMeasure ν] (hν : Integrable id ν) (hT : 0 < T) {C : ℝ}
    (hC : 0 ≤ C) (hψ : ∀ t : ℝ, |t| ≤ T →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4))
    (a : ℝ) : |ν.real (Iic a) - (gaussianReal 0 1).real (Iic a)|
      ≤ 4 * C / √π + 24 * (√(2 * π))⁻¹ / (π * T) := by
  have hb : ∀ z, |Dlt ν z| ≤ 1 := fun z => by
    rw [Dlt, abs_le]
    constructor <;> linarith [measureReal_nonneg (μ := ν) (s := Iic z),
      measureReal_le_one (μ := ν) (s := Iic z),
      measureReal_nonneg (μ := gaussianReal 0 1) (s := Iic z),
      measureReal_le_one (μ := gaussianReal 0 1) (s := Iic z)]
  have hup : ∀ x s, 0 ≤ s → Dlt ν x - (√(2 * π))⁻¹ * s ≤ Dlt ν (x + s) := fun x s hs => by
    have h1 : ν.real (Iic x) ≤ ν.real (Iic (x + s)) :=
      measureReal_mono (Iic_subset_Iic.2 (by linarith))
    have h2 := Phi_sub_le_sharp (show x ≤ x + s by linarith)
    rw [add_sub_cancel_left] at h2
    simp only [Dlt]; linarith
  have := abs_le_of_smooth hT measurable_Dlt hb (by positivity) hup
    (abs_smooth_le hT hν hC hψ) a
  refine this.trans (le_of_eq ?_)
  ring

theorem integrable_id_of_exp {μ : Measure ℝ}
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) : Integrable id μ := by
  refine ((hexp 1).add (hexp (-1))).mono' measurable_id.aestronglyMeasurable
    (Filter.Eventually.of_forall fun x => ?_)
  rw [Real.norm_eq_abs, id]
  have h1 := Real.add_one_le_exp x
  have h2 := Real.add_one_le_exp (-x)
  simp only [one_mul, neg_mul, Pi.add_apply]
  rcases le_or_gt 0 x with hx | hx
  · rw [abs_of_nonneg hx]; linarith [Real.exp_pos (-x)]
  · rw [abs_of_neg hx]; linarith [Real.exp_pos x]

/-- The numerical constant: `4/√π + 96/(π√(2π)) ≈ 14.45 ≤ 15`. -/
theorem esseen_const_le : 4 / √π + 96 * (√(2 * π))⁻¹ / π ≤ 15 := by
  have hπ := Real.pi_gt_d2
  have h1 : (1.77 : ℝ) ≤ √π := Real.le_sqrt_of_sq_le (by nlinarith)
  have h2 : (2.5 : ℝ) ≤ √(2 * π) := Real.le_sqrt_of_sq_le (by nlinarith)
  have hp : 0 < π := Real.pi_pos
  have e1 : 4 / √π ≤ 2.26 := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  have hs : (√(2 * π))⁻¹ ≤ 0.4 := by
    rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
  have e2 : 96 * (√(2 * π))⁻¹ / π ≤ 12.24 := by
    rw [div_le_iff₀ hp]; nlinarith
  linarith

/-- **Berry–Esseen at the sharp rate from uniform cumulant bounds, proved.** Let `μ` be a
centred probability law on `ℝ` with `E e^{tX} < ∞` for all `t`, `Var μ > 0`, and FMN uniform
cumulant bounds with parameters `(D, N, A)`. With `C₀ = (N/D)·(2eDA/√Var)³`, for every `a`,
`|ℙ[X ≤ a√Var] − Φ(a)| ≤ 15·C₀`. -/
theorem kolmogorov_sharp {μ : Measure ℝ} [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hvar : 0 < variance id μ) {N D A : ℝ} (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hcum : UniformCumulantBound μ N D A) (a : ℝ) :
    |μ.real (Iic (a * √(variance id μ))) - (gaussianReal 0 1).real (Iic a)|
      ≤ 15 * C0 μ N D A := by
  set σ := √(variance id μ) with hσ
  have hσpos : 0 < σ := Real.sqrt_pos.2 hvar
  set C := C0 μ N D A with hCdef
  have hCpos : 0 < C := by
    rw [hCdef, C0]; have := Real.exp_pos 1; positivity
  have hmeas : Measurable fun x : ℝ => σ⁻¹ * x := measurable_const.mul measurable_id
  set ν := μ.map (fun x : ℝ => σ⁻¹ * x) with hν
  haveI : IsProbabilityMeasure ν := Measure.isProbabilityMeasure_map hmeas.aemeasurable
  have hνi : Integrable id ν := by
    rw [hν, integrable_map_measure measurable_id.aestronglyMeasurable hmeas.aemeasurable]
    exact (integrable_id_of_exp hexp).const_mul σ⁻¹
  have hT : 0 < 1 / (4 * C) := by positivity
  have hψ : ∀ t : ℝ, |t| ≤ 1 / (4 * C) →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4) :=
    fun t ht => by
      rw [hν, charFun_map_mul, ← div_eq_inv_mul]
      exact norm_charFun_sub_le hexp hcent hvar hN hD hA hcum ht
  have hF : ν.real (Iic a) = μ.real (Iic (a * σ)) := by
    rw [hν, map_measureReal_apply hmeas measurableSet_Iic]
    congr 1
    ext x
    simp only [mem_preimage, mem_Iic, inv_mul_le_iff₀ hσpos]
    rw [mul_comm]
  have key := esseen hνi hT hCpos.le hψ a
  rw [hF] at key
  refine key.trans ?_
  have hk := esseen_const_le
  have e : 4 * C / √π + 24 * (√(2 * π))⁻¹ / (π * (1 / (4 * C)))
      = C * (4 / √π + 96 * (√(2 * π))⁻¹ / π) := by
    field_simp; ring
  rw [e]
  nlinarith

/-- **FMN form of `kolmogorov_sharp`**: `C₀ = 8e³·(A/σ̃)³·√(D/N)`, `σ̃² = Var/(ND)`, so the
bound reads `d_Kol ≤ 120e³·A³/σ̃³·√(D/N)` (`120e³ ≈ 2410`, against `76.36` in
`FMNCorollary30`). -/
theorem C0_eq_fmn {μ : Measure ℝ} {N D A : ℝ} (hN : 0 < N) (hD : 0 < D)
    (hvar : 0 < variance id μ) :
    C0 μ N D A = 8 * Real.exp 1 ^ 3 * A ^ 3 / (√(variance id μ / (N * D))) ^ 3 * √(D / N) := by
  have hsN := Real.sq_sqrt hN.le
  have hsD := Real.sq_sqrt hD.le
  have hsN0 := Real.sqrt_pos.2 hN
  have hsD0 := Real.sqrt_pos.2 hD
  have hsV0 := Real.sqrt_pos.2 hvar
  rw [C0, Real.sqrt_div hvar.le, Real.sqrt_mul hN.le, Real.sqrt_div hD.le]
  field_simp
  rw [show √D ^ 4 = (√D ^ 2) ^ 2 by ring, hsD, hsN]
  ring

/-- **`FMNCorollary30` with the constant `120e³` in place of `76.36`**, for laws with all
exponential moments (proved; `120e³ ≈ 2410`). -/
theorem fmn_sharp {μ : Measure ℝ} [IsProbabilityMeasure μ] {N D A : ℝ} (hN : 0 < N)
    (hD : 0 < D) (hA : 0 < A) (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
    (hcent : ∫ x, x ∂μ = 0) (hvar : 0 < variance id μ) (hcum : UniformCumulantBound μ N D A)
    (a : ℝ) :
    |μ.real (Iic (a * √(variance id μ))) - (gaussianReal 0 1).real (Iic a)|
      ≤ 120 * Real.exp 1 ^ 3 * A ^ 3 / (√(variance id μ / (N * D))) ^ 3 * √(D / N) := by
  refine (kolmogorov_sharp hexp hcent hvar hN hD hA hcum a).trans (le_of_eq ?_)
  rw [C0_eq_fmn hN hD hvar]; ring

/-- **The sharp rate for finitely supported laws** (replaces
`QCltEsseenKolmogorov.kolmogorov_atomic`, `59·C₀^{1/3}` ↦ `15·C₀`). -/
theorem kolmogorov_atomic_sharp {Λ : Finset ℝ} {w : ℝ → ℝ} (hw : ∀ l ∈ Λ, 0 ≤ w l)
    (h1 : ∑ l ∈ Λ, w l = 1) {N D A : ℝ} (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hcent : ∫ x, x ∂(QCltMarkovSpectralMeasure.atomic Λ w) = 0)
    (hvar : 0 < variance id (QCltMarkovSpectralMeasure.atomic Λ w))
    (hcum : UniformCumulantBound (QCltMarkovSpectralMeasure.atomic Λ w) N D A) (a : ℝ) :
    |(QCltMarkovSpectralMeasure.atomic Λ w).real
        (Iic (a * √(variance id (QCltMarkovSpectralMeasure.atomic Λ w))))
        - (gaussianReal 0 1).real (Iic a)|
      ≤ 15 * C0 (QCltMarkovSpectralMeasure.atomic Λ w) N D A := by
  haveI := QCltEsseenKolmogorov.isProbabilityMeasure_atomic hw h1
  exact kolmogorov_sharp (fun t => QCltMarkovSpectralMeasure.integrable_atomic Λ w _) hcent
    hvar hN hD hA hcum a

/-- **A proved `n^{−1/2}` Kolmogorov rate** (replaces
`QCltEsseenKolmogorov.kolmogorov_rate_atomic`). Under `Var(μ_n) ≥ nDs²`,
`|ℙ[Y_n ≤ a] − Φ(a)| ≤ 120e³A³√D/(s³√n)`. -/
theorem kolmogorov_rate_sharp (Λ : ℕ → Finset ℝ) (w : ℕ → ℝ → ℝ)
    (hw : ∀ n, ∀ l ∈ Λ n, 0 ≤ w n l) (h1 : ∀ n, ∑ l ∈ Λ n, w n l = 1) {D A s : ℝ}
    (hD : 0 < D) (hA : 0 < A) (hs : 0 < s)
    (hcent : ∀ n, ∫ x, x ∂(QCltMarkovSpectralMeasure.atomic (Λ n) (w n)) = 0)
    (hcum : ∀ n : ℕ, 1 ≤ n →
      UniformCumulantBound (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)) n D A)
    (hvar : ∀ n : ℕ, 1 ≤ n →
      (n : ℝ) * D * s ^ 2 ≤ variance id (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)))
    (n : ℕ) (hn : 1 ≤ n) (a : ℝ) :
    |(QCltMarkovSpectralMeasure.atomic (Λ n) (w n)).real
        (Iic (a * √(variance id (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)))))
        - (gaussianReal 0 1).real (Iic a)|
      ≤ 15 * (8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √(n : ℝ))) := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hV : 0 < variance id (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)) :=
    lt_of_lt_of_le (by positivity) (hvar n hn)
  refine (kolmogorov_atomic_sharp (hw n) (h1 n) hN hD hA (hcent n) hV (hcum n hn) a).trans ?_
  gcongr
  exact QCltEsseenKolmogorov.C0_le hN hD hA hs (hvar n hn)

end Esseen

end QOU.Observations.QCltEsseenSharp
