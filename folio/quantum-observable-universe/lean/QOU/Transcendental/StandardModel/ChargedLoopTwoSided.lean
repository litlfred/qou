import QOU.Transcendental.StandardModel.ChargedLoopBound
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# A charged strand in the photon field: a two-sided bound around the dressed one-loop value

`QOU.Transcendental.StandardModel.ChargedLoopBound` puts the response `P` of the vacuum to a
background between `0` and the one-loop value `X = ∑ᵢ wᵢ βᵢ²`, where `wᵢ` is the weight of the closed loop
`i` at the bare gap and `βᵢ` the flux of the background through it. Both sides are far apart when the loops
are long, because the photon changes the gap and `X` does not know it. Here both sides are centred on the
**dressed** one-loop value

    X_ν = ∑ᵢ wᵢ βᵢ² ρᵢ,   ρᵢ = ⟨cos ℓᵢ⟩_ν,

where `⟨·⟩_ν` is the average in the full theory (strand and photon). The factor `ρᵢ` is the weight a loop
keeps once the photon is included at every order; the gap that is seen, not the bare one, is what governs
how `ρᵢ wᵢ` falls with the length of the loop.

* `log_integral_exp_ge`: `log ∫ e^{f+g} - log ∫ e^f` is at least the mean of `g` in the measure `e^f`
  (Jensen's inequality, written so that no convexity library is needed).
* `dressed_ceiling`: the cost of a background is at most `∑ᵢ wᵢ (1 - cos (s βᵢ)) ρᵢ`. This holds for loop
  weights of either sign, so for spin `1/2` as well, and needs no condition on the size of the coupling.
* `screening_lower`, `sqrt_lower`: if `P = X_ν + E[a G]` (the exact identity, by the Mecke formula for the
  loop soup) then `X_ν - r √X_ν ≤ P`, with `r² = E[G²]`. Cauchy–Schwarz is the only estimate.
* `bilin_shift`: completing the square, which turns `E[G²]` into dressed weights of doubly run loops.

By hand, not here: the Mecke identity `P = X_ν + E[a G]`, the bound
`r ≤ ∑ᵢ |wᵢ βᵢ| e^{t Qᵢ / 2} √((ρ(2Jᵢ) - e^{-2 t Qᵢ})/2)` that `bilin_shift` gives for a Gaussian photon,
and (Ginibre 1970) `ρᵢ ≥ e^{-t Qᵢ / 2}` for a spinless strand. No measured value enters.

Archimedean step: T3 dressed_ceiling
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChargedLoopBound

open MeasureTheory Finset

section Jensen

variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)

/-- **Jensen for the exponential, against the measure `e^f μ`.** -/
theorem log_integral_exp_ge (f g : Ω → ℝ) (hf : Integrable (fun ω => Real.exp (f ω)) μ)
    (hfg : Integrable (fun ω => Real.exp (f ω + g ω)) μ)
    (hg : Integrable (fun ω => g ω * Real.exp (f ω)) μ) (hpos : 0 < ∫ ω, Real.exp (f ω) ∂μ) :
    (∫ ω, g ω * Real.exp (f ω) ∂μ) / (∫ ω, Real.exp (f ω) ∂μ)
      ≤ Real.log (∫ ω, Real.exp (f ω + g ω) ∂μ) - Real.log (∫ ω, Real.exp (f ω) ∂μ) := by
  set Z := ∫ ω, Real.exp (f ω) ∂μ
  set m := (∫ ω, g ω * Real.exp (f ω) ∂μ) / Z
  have hpt : ∀ ω, Real.exp m * (Real.exp (f ω) + (g ω * Real.exp (f ω) - m * Real.exp (f ω)))
      ≤ Real.exp (f ω + g ω) := by
    intro ω
    have h1 := Real.add_one_le_exp (g ω - m)
    have h2 : Real.exp (f ω + g ω) = Real.exp m * Real.exp (f ω) * Real.exp (g ω - m) := by
      rw [← Real.exp_add, ← Real.exp_add]; ring_nf
    rw [h2]
    have hp : 0 ≤ Real.exp m * Real.exp (f ω) := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h1 hp]
  have hgm : Integrable (fun ω => g ω * Real.exp (f ω) - m * Real.exp (f ω)) μ :=
    hg.sub (hf.const_mul m)
  have hsum : Integrable (fun ω => Real.exp (f ω) + (g ω * Real.exp (f ω) - m * Real.exp (f ω))) μ :=
    hf.add hgm
  have hint : Integrable (fun ω => Real.exp m * (Real.exp (f ω)
      + (g ω * Real.exp (f ω) - m * Real.exp (f ω)))) μ := hsum.const_mul _
  have hI := integral_mono hint hfg hpt
  have e1 : ∫ ω, Real.exp m * (Real.exp (f ω) + (g ω * Real.exp (f ω) - m * Real.exp (f ω))) ∂μ
      = Real.exp m * Z := by
    rw [integral_const_mul, integral_add hf hgm, integral_sub hg (hf.const_mul m),
      integral_const_mul]
    have hmZ : m * Z = ∫ ω, g ω * Real.exp (f ω) ∂μ := div_mul_cancel₀ _ hpos.ne'
    congr 1
    simp only [Z] at hmZ ⊢
    linarith [hmZ]
  rw [e1] at hI
  have hZm : 0 < Real.exp m * Z := mul_pos (Real.exp_pos _) hpos
  have := Real.log_le_log hZm hI
  rw [Real.log_mul (Real.exp_pos _).ne' hpos.ne', Real.log_exp] at this
  linarith

end Jensen

section Dressed

variable {ι Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]

theorem measurable_loopSum [Countable ι] (w β : ι → ℝ) (ℓ : ι → Ω → ℝ)
    (h0 : Summable fun i => |w i|) (hℓ : ∀ i, Measurable (ℓ i)) (s : ℝ) :
    Measurable fun ω => loopSum w β ℓ ω s := by
  refine measurable_of_tendsto_metrizable' (Filter.atTop : Filter (Finset ι))
    (f := fun S ω => ∑ i ∈ S, w i * Real.cos (ℓ i ω + s * β i)) (fun S => ?_) ?_
  · exact Finset.measurable_sum _ fun i _ =>
      (Real.measurable_cos.comp ((hℓ i).add_const _)).const_mul _
  · rw [tendsto_pi_nhds]
    exact fun ω => (summable_loop w β ℓ h0 ω s).hasSum

/-- The dressed weight of loop `i`: the average of `cos ℓᵢ` in the full theory, photon and strand. -/
noncomputable def dressed (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) (i : ι) : ℝ :=
  (∫ ω, Real.cos (ℓ i ω) * Real.exp (loopSum w β ℓ ω 0) ∂μ) / vac μ w β ℓ 0

/-- **The dressed ceiling.** The cost `log Z(0) - log Z(s)` of a background of strength `s` is at most the
one-loop value with every loop weight `wᵢ` replaced by its dressed value `wᵢ ρᵢ`. The weights may have
either sign. All orders in the coupling are in `ρᵢ`, and there is no condition on its size. -/
theorem dressed_ceiling [Countable ι] (w β : ι → ℝ) (ℓ : ι → Ω → ℝ)
    (h0 : Summable fun i => |w i|) (hℓ : ∀ i, Measurable (ℓ i)) (r : Ω → Ω)
    (hr : MeasurePreserving r μ μ) (hodd : ∀ i ω, ℓ i (r ω) = -ℓ i ω) (s : ℝ) :
    Real.log (vac μ w β ℓ 0) - Real.log (vac μ w β ℓ s)
      ≤ ∑' i, w i * (1 - Real.cos (s * β i)) * dressed μ w β ℓ i := by
  set W0 := fun ω => loopSum w β ℓ ω 0
  set E := fun ω => Real.exp (W0 ω)
  have hm0 := measurable_loopSum w β ℓ h0 hℓ 0
  have hms := measurable_loopSum w β ℓ h0 hℓ s
  have hbE : ∀ ω, |E ω| ≤ Real.exp (∑' i, |w i|) := fun ω => by
    rw [abs_of_pos (Real.exp_pos _)]; exact Real.exp_le_exp.2 (loopSum_le w β ℓ h0 ω 0)
  have hEi : Integrable E μ := integrable_loop μ w β ℓ h0 hℓ 0
  have hW0 : ∀ ω, W0 ω = ∑' i, w i * Real.cos (ℓ i ω) := fun ω => by
    simp only [W0, loopSum, zero_mul, add_zero]
  have hs0 : ∀ ω, Summable fun i => w i * Real.cos (ℓ i ω) := fun ω => by
    simpa using summable_loop w β ℓ h0 ω 0
  -- the difference of loop sums, term by term
  set F : ι → Ω → ℝ := fun i ω =>
    w i * (Real.cos (ℓ i ω + s * β i) - Real.cos (ℓ i ω)) * E ω
  have hFm : ∀ i, Measurable (F i) := fun i =>
    (((Real.measurable_cos.comp ((hℓ i).add_const _)).sub
      (Real.measurable_cos.comp (hℓ i))).const_mul _).mul
      (Real.measurable_exp.comp hm0)
  have hFb : ∀ i ω, ‖F i ω‖ ≤ 2 * |w i| * Real.exp (∑' i, |w i|) := by
    intro i ω
    simp only [F, Real.norm_eq_abs, abs_mul]
    have c1 := Real.abs_cos_le_one (ℓ i ω + s * β i)
    have c2 := Real.abs_cos_le_one (ℓ i ω)
    have hc : |Real.cos (ℓ i ω + s * β i) - Real.cos (ℓ i ω)| ≤ 2 :=
      (abs_sub _ _).trans (by linarith)
    calc |w i| * |Real.cos (ℓ i ω + s * β i) - Real.cos (ℓ i ω)| * |E ω|
        ≤ |w i| * 2 * Real.exp (∑' i, |w i|) :=
          mul_le_mul (mul_le_mul_of_nonneg_left hc (abs_nonneg _)) (hbE ω) (abs_nonneg _)
            (by positivity)
      _ = _ := by ring
  have hFi : ∀ i, Integrable (F i) μ := fun i =>
    Integrable.mono' (integrable_const _) (hFm i).aestronglyMeasurable (Filter.Eventually.of_forall (hFb i))
  have hFs : Summable fun i => ∫ ω, ‖F i ω‖ ∂μ := by
    refine Summable.of_nonneg_of_le (fun i => integral_nonneg fun ω => norm_nonneg _) (fun i => ?_)
      ((h0.mul_left 2).mul_right (Real.exp (∑' i, |w i|)))
    calc ∫ ω, ‖F i ω‖ ∂μ ≤ ∫ _ω, 2 * |w i| * Real.exp (∑' i, |w i|) ∂μ :=
          integral_mono (hFi i).norm (integrable_const _) (hFb i)
      _ = _ := by simp
  have hg_eq : ∀ ω, (loopSum w β ℓ ω s - W0 ω) * E ω = ∑' i, F i ω := by
    intro ω
    rw [hW0 ω]
    simp only [F, loopSum]
    rw [← (summable_loop w β ℓ h0 ω s).tsum_sub (hs0 ω), ← tsum_mul_right]
    exact tsum_congr fun i => by ring
  have hbS : ∀ (v : ℝ) ω, |loopSum w β ℓ ω v| ≤ ∑' i, |w i| := by
    intro v ω
    rw [abs_le]; constructor
    · have := loopSum_le (fun i => -w i) β ℓ (by simpa using h0) ω v
      simp only [loopSum, neg_mul, tsum_neg, abs_neg] at this ⊢; linarith
    · exact loopSum_le w β ℓ h0 ω v
  have hgi : Integrable (fun ω => (loopSum w β ℓ ω s - W0 ω) * Real.exp (W0 ω)) μ := by
    refine Integrable.mono' (integrable_const (2 * (∑' i, |w i|) * Real.exp (∑' i, |w i|)))
      ((hms.sub hm0).mul (Real.measurable_exp.comp hm0)).aestronglyMeasurable
      (Filter.Eventually.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs, abs_mul]
    have h1 : |loopSum w β ℓ ω s - W0 ω| ≤ 2 * ∑' i, |w i| := by
      have a1 := hbS s ω
      have a2 := hbS 0 ω
      linarith [abs_sub (loopSum w β ℓ ω s) (W0 ω)]
    exact mul_le_mul h1 (hbE ω) (abs_nonneg _) (by positivity)
  have hfg : Integrable (fun ω => Real.exp (W0 ω + (loopSum w β ℓ ω s - W0 ω))) μ := by
    simpa using integrable_loop μ w β ℓ h0 hℓ s
  have hpos := vac_pos μ w β ℓ h0 hℓ 0
  have J := log_integral_exp_ge μ W0 (fun ω => loopSum w β ℓ ω s - W0 ω) hEi hfg hgi hpos
  simp only [add_sub_cancel] at J
  change _ ≤ Real.log (vac μ w β ℓ s) - Real.log (vac μ w β ℓ 0) at J
  have hswap : ∫ ω, (loopSum w β ℓ ω s - W0 ω) * Real.exp (W0 ω) ∂μ = ∑' i, ∫ ω, F i ω ∂μ := by
    rw [integral_tsum_of_summable_integral_norm hFi hFs]
    exact integral_congr_ae (Filter.Eventually.of_forall hg_eq)
  -- the sine part vanishes by the symmetry `r`
  have hW0r : ∀ ω, W0 (r ω) = W0 ω := fun ω => by
    rw [hW0, hW0]; exact tsum_congr fun i => by rw [hodd, Real.cos_neg]
  have hcosI : ∀ i, Integrable (fun ω => Real.cos (ℓ i ω) * E ω) μ := fun i =>
    Integrable.mono' (integrable_const (Real.exp (∑' i, |w i|))) ((Real.measurable_cos.comp (hℓ i)).mul
      (Real.measurable_exp.comp hm0)).aestronglyMeasurable
      (Filter.Eventually.of_forall fun ω => by
        rw [Real.norm_eq_abs, abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) (Real.abs_cos_le_one _)).trans (hbE ω))
  have hsinI : ∀ i, Integrable (fun ω => Real.sin (ℓ i ω) * E ω) μ := fun i =>
    Integrable.mono' (integrable_const (Real.exp (∑' i, |w i|))) ((Real.measurable_sin.comp (hℓ i)).mul
      (Real.measurable_exp.comp hm0)).aestronglyMeasurable
      (Filter.Eventually.of_forall fun ω => by
        rw [Real.norm_eq_abs, abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) (Real.abs_sin_le_one _)).trans (hbE ω))
  have hsin : ∀ i, ∫ ω, Real.sin (ℓ i ω) * E ω ∂μ = 0 := by
    intro i
    have h2 : ∫ ω, Real.sin (ℓ i (r ω)) * E (r ω) ∂μ = -∫ ω, Real.sin (ℓ i ω) * E ω ∂μ := by
      rw [← integral_neg]
      refine integral_congr_ae (Filter.Eventually.of_forall fun ω => ?_)
      simp only [E, hodd, hW0r, Real.sin_neg, neg_mul]
    have h3 : ∫ ω, Real.sin (ℓ i (r ω)) * E (r ω) ∂μ = ∫ ω, Real.sin (ℓ i ω) * E ω ∂μ := by
      conv_rhs => rw [← hr.map_eq]
      rw [integral_map hr.measurable.aemeasurable (by rw [hr.map_eq]; exact (hsinI i).aestronglyMeasurable)]
    linarith
  have hFint : ∀ i, ∫ ω, F i ω ∂μ
      = -(w i * (1 - Real.cos (s * β i)) * ∫ ω, Real.cos (ℓ i ω) * E ω ∂μ) := by
    intro i
    have hpt : ∀ ω, F i ω = (w i * (Real.cos (s * β i) - 1)) * (Real.cos (ℓ i ω) * E ω)
        - (w i * Real.sin (s * β i)) * (Real.sin (ℓ i ω) * E ω) := fun ω => by
      simp only [F, Real.cos_add]; ring
    rw [integral_congr_ae (Filter.Eventually.of_forall hpt),
      integral_sub ((hcosI i).const_mul _) ((hsinI i).const_mul _), integral_const_mul,
      integral_const_mul, hsin i]
    ring
  rw [hswap] at J
  simp only [hFint, tsum_neg, neg_div] at J
  have hdr : (∑' i, w i * (1 - Real.cos (s * β i)) * ∫ ω, Real.cos (ℓ i ω) * E ω ∂μ)
      / (∫ ω, Real.exp (W0 ω) ∂μ) = ∑' i, w i * (1 - Real.cos (s * β i)) * dressed μ w β ℓ i := by
    rw [div_eq_mul_inv, ← tsum_mul_right]
    exact tsum_congr fun i => by simp only [dressed, vac, E, W0]; ring
  rw [hdr] at J
  linarith

end Dressed

section Screening

/-- **The lower side from Cauchy–Schwarz.** Currents `j` carry weights `c j ≥ 0`, the background has flux
`a j` through current `j`, and `P = ∑ c a²` is the response. If `P = X + ∑ c a G` for some `G`, then
`X ≤ P + r √P` with `r = √(∑ c G²)`. -/
theorem screening_lower {κ : Type*} (S : Finset κ) (c a G : κ → ℝ) (hc : ∀ j ∈ S, 0 ≤ c j) (X : ℝ)
    (hid : ∑ j ∈ S, c j * a j ^ 2 = X + ∑ j ∈ S, c j * a j * G j) :
    X ≤ ∑ j ∈ S, c j * a j ^ 2
      + Real.sqrt (∑ j ∈ S, c j * G j ^ 2) * Real.sqrt (∑ j ∈ S, c j * a j ^ 2) := by
  have cs := Finset.sum_mul_sq_le_sq_mul_sq S (fun j => Real.sqrt (c j) * a j)
    (fun j => Real.sqrt (c j) * G j)
  have e1 : ∀ j ∈ S, (Real.sqrt (c j) * a j) * (Real.sqrt (c j) * G j) = c j * a j * G j := by
    intro j hj
    have := Real.mul_self_sqrt (hc j hj)
    calc _ = (Real.sqrt (c j) * Real.sqrt (c j)) * a j * G j := by ring
      _ = _ := by rw [this]
  have e2 : ∀ (u : κ → ℝ), ∀ j ∈ S, (Real.sqrt (c j) * u j) ^ 2 = c j * u j ^ 2 := by
    intro u j hj
    rw [mul_pow, Real.sq_sqrt (hc j hj)]
  rw [Finset.sum_congr rfl e1, Finset.sum_congr rfl (e2 a), Finset.sum_congr rfl (e2 G)] at cs
  have hA : 0 ≤ ∑ j ∈ S, c j * a j ^ 2 := Finset.sum_nonneg fun j hj => mul_nonneg (hc j hj) (sq_nonneg _)
  have hB : 0 ≤ ∑ j ∈ S, c j * G j ^ 2 := Finset.sum_nonneg fun j hj => mul_nonneg (hc j hj) (sq_nonneg _)
  have habs : |∑ j ∈ S, c j * a j * G j|
      ≤ Real.sqrt (∑ j ∈ S, c j * G j ^ 2) * Real.sqrt (∑ j ∈ S, c j * a j ^ 2) := by
    rw [← Real.sqrt_mul hB, ← Real.sqrt_sq_eq_abs]
    exact Real.sqrt_le_sqrt (by linarith [cs])
  linarith [neg_abs_le (∑ j ∈ S, c j * a j * G j)]

/-- **Solving the quadratic.** From `X ≤ P + r √P` follow `X - r √X ≤ P` and a lower bound for `√P`. -/
theorem sqrt_lower {P X r : ℝ} (hP : 0 ≤ P) (hX : 0 ≤ X) (hr : 0 ≤ r)
    (h : X ≤ P + r * Real.sqrt P) :
    X - r * Real.sqrt X ≤ P ∧ (Real.sqrt (r ^ 2 + 4 * X) - r) / 2 ≤ Real.sqrt P := by
  set p := Real.sqrt P
  have hp : 0 ≤ p := Real.sqrt_nonneg _
  have hpp : p ^ 2 = P := Real.sq_sqrt hP
  set x := Real.sqrt X
  have hx : 0 ≤ x := Real.sqrt_nonneg _
  have hxx : x ^ 2 = X := Real.sq_sqrt hX
  constructor
  · rcases le_total x p with hxp | hxp
    · nlinarith [mul_nonneg hr hx]
    · nlinarith [mul_le_mul_of_nonneg_left hxp hr]
  · have hq : 0 ≤ p ^ 2 + r * p - X := by nlinarith
    have hd : Real.sqrt (r ^ 2 + 4 * X) ≤ 2 * p + r := by
      rw [Real.sqrt_le_left (by positivity)]
      nlinarith
    linarith

end Screening

section Square

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **Completing the square.** For a symmetric bilinear form, `B(J - 2u, J - 2u) = B(J,J) - 4B(u,J) + 4B(u,u)`.
With `B` the photon propagator this turns the moment `E[e^{2t ⟨u, C J⟩}]` of the screening current into the
dressed weight of the loop `u` run twice. -/
theorem bilin_shift (B : LinearMap.BilinForm R M) (hB : B.IsSymm) (J u : M) :
    B (J - (2 : R) • u) (J - (2 : R) • u) = B J J - 4 * B u J + 4 * B u u := by
  have h := hB.eq u J
  simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul] at h ⊢
  rw [h]
  ring

end Square

end QOU.StandardModel.ChargedLoopBound
