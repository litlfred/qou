/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.Growth
import Mathlib.Analysis.MellinInversion
import Mathlib.Analysis.Fourier.RiemannLebesgueLemma

/-!
# Ramanujan's master theorem

Let `φ` be holomorphic on `Re z > -δ` with `‖φ(z)‖ ≤ C e^{P Re z + A |Im z|}` and `A < π/2`, and let
`F(x) = Σ_k φ(k) (-x)^k / k!` for `x > 0`. For `0 < Re s < δ` the integral `∫₀^∞ x^{s-1} F(x) dx` converges and
equals `Γ(s) φ(-s)`.

**The idea.** `Γ` has a simple pole at `-k` with residue `(-1)^k/k!`, so the `k`-th term of the series is the
residue of `Γ(s) φ(-s) x^{-s}` there. Moving a vertical line of integration to the left collects these residues
one at a time (`OnePole`), and what remains tends to zero because `Γ` is small far to the left between its poles
(`Remainder`). So `F` is the inverse Mellin transform of `Γ(s) φ(-s)` (`MellinBarnes`), and Fourier inversion
turns this round. The lines may be moved freely in `0 < Re s < δ` (`LineIndependence`), which gives the decay of
`F` at both ends that inversion needs (`Growth`).

**The condition `A < π/2`.** `Γ(σ + it)` decays like `e^{-π|t|/2}`, so `A < π/2` is what makes the integral
converge. Hardy's condition `A < π` belongs to the form of the theorem without `Γ`,
`∫₀^∞ x^{s-1} Σ λ(k) (-x)^k dx = π λ(-s) / sin(πs)`. With `A < π` the form with `Γ` is false:
`RamanujanMaster/GrowthConditionSharp.lean`.

-- Ref: [hardy1940] G. H. Hardy, Ramanujan: Twelve Lectures on Subjects Suggested by His Life and Work,
--   Cambridge University Press (1940), ch. XI.

Archimedean step: T3 `Admissible.hasMellin`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology
open scoped FourierTransform

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- **Ramanujan's master theorem.** Let `φ` be holomorphic on `Re z > -δ` with
`‖φ(z)‖ ≤ C e^{P Re z + A |Im z|}` and `A < π/2`, and let `F(x) = Σ_k φ(k) (-x)^k / k!` for
`x > 0`. For `0 < Re s < δ` the integral `∫₀^∞ x^{s-1} F(x) dx` converges and equals
`Γ(s) φ(-s)`. -/
theorem Admissible.hasMellin (H : Admissible φ A P C δ) {F : ℝ → ℂ}
    (hF : ∀ x : ℝ, 0 < x →
      HasSum (fun k : ℕ => φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ)) (F x))
    {s : ℂ} (h0 : 0 < s.re) (h1 : s.re < δ) : HasMellin F s (Gamma s * φ (-s)) := by
  set σ := s.re with hσ
  set G : ℂ → ℂ := fun s => Gamma s * φ (-s) with hG
  set v : ℝ → ℂ := fun y => G (σ + 2 * Real.pi * y * I) with hv
  have h2π : (2 * Real.pi) ≠ 0 := by have := Real.pi_pos; positivity
  have hline := (H.line_integrable one_pos (n := 0) (σ := σ) (by simpa using h0) h1 (by simp)).1
  have hE1 : ∀ s, R φ 1 0 0 s = G s := fun s => by simp [R, hG]
  simp_rw [hE1] at hline
  have hvi : Integrable v := by
    have := hline.comp_mul_left' h2π
    refine this.congr (ae_of_all _ fun y => ?_)
    simp only [hv]; push_cast; rfl
  have hvc : Continuous v := by
    rw [continuous_iff_continuousAt]
    intro y
    have h2 : ((σ : ℂ) + 2 * Real.pi * y * I).re = σ := by simp
    have hd := H.differentiableAt_R one_pos (m := 0) (k := 0) (s := σ + 2 * Real.pi * y * I)
      (by rw [h2]; simpa using h0) (by rw [h2]; exact h1) (by simp)
    have hfe : R φ 1 0 0 = G := funext hE1
    rw [hfe] at hd
    exact ContinuousAt.comp (f := fun y : ℝ => (σ : ℂ) + 2 * Real.pi * y * I) hd.continuousAt
      (by fun_prop)
  have hFv : ∀ x : ℝ, 0 < x → F x = (x : ℂ) ^ (-σ : ℂ) • 𝓕⁻ v (-Real.log x) := fun x hx => by
    rw [H.eq_mellinInv hx (hF x hx) h0 h1, mellinInv_eq_fourierIntegralInv σ _ hx]
  have hinvc : Continuous (𝓕⁻ v) :=
    VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar
      (by exact (innerSL ℝ (E := ℝ)).continuous₂.neg) hvi
  have hFu : ∀ u : ℝ, Real.exp (-σ * u) • F (Real.exp (-u)) = 𝓕⁻ v u := by
    intro u
    rw [hFv _ (Real.exp_pos _), Real.log_exp, neg_neg, ← ofReal_neg,
      ← ofReal_cpow (Real.exp_pos _).le, ← Real.exp_mul, smul_eq_mul, real_smul, ← mul_assoc,
      ← ofReal_mul, ← Real.exp_add, show -σ * u + -u * -σ = 0 by ring]
    simp
  -- integrability of `𝓕⁻ v` from the two bounds
  obtain ⟨a, ha0, haσ⟩ := exists_between h0
  obtain ⟨b, hσb, hbδ⟩ := exists_between h1
  obtain ⟨K1, hK1, hb1⟩ := H.exists_bound hF ha0 (haσ.trans h1)
  obtain ⟨K2, hK2, hb2⟩ := H.exists_bound hF (h0.trans hσb) hbδ
  have hbdd : ∀ (K c : ℝ), (∀ x : ℝ, 0 < x → ‖F x‖ ≤ K * x ^ (-c)) → ∀ u : ℝ,
      ‖𝓕⁻ v u‖ ≤ K * Real.exp (-((σ - c) * u)) := by
    intro K c h u
    rw [← hFu, norm_smul, Real.norm_of_nonneg (Real.exp_pos _).le]
    have := h _ (Real.exp_pos (-u))
    rw [← Real.exp_mul] at this
    refine (mul_le_mul_of_nonneg_left this (Real.exp_pos _).le).trans (le_of_eq ?_)
    rw [mul_left_comm, ← Real.exp_add]; congr 2; ring
  set η := min (σ - a) (b - σ)
  have hη : 0 < η := lt_min (by linarith) (by linarith)
  have hinvi : Integrable (𝓕⁻ v) := by
    refine ((integrable_exp_neg_mul_abs hη).const_mul (max K1 K2)).mono'
      hinvc.aestronglyMeasurable (ae_of_all _ fun u => ?_)
    rcases le_total 0 u with hu | hu
    · refine (hbdd K1 a hb1 u).trans ?_
      rw [abs_of_nonneg hu]
      gcongr
      · exact le_max_left _ _
      · exact min_le_left _ _
    · refine (hbdd K2 b hb2 u).trans ?_
      rw [abs_of_nonpos hu]
      have := mul_le_mul_of_nonneg_right (min_le_right (σ - a) (b - σ)) (neg_nonneg.2 hu)
      refine mul_le_mul (le_max_right _ _) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le
        (hK1.trans (le_max_left _ _))
      have h3 : η * -u ≤ (b - σ) * -u := this
      linarith
  have hfi : Integrable (𝓕 v) := by
    have := hinvi.comp_neg
    refine this.congr (ae_of_all _ fun u => ?_)
    show 𝓕⁻ v (-u) = 𝓕 v u
    rw [Real.fourierIntegralInv_eq_fourierIntegral_neg, neg_neg]
  constructor
  · have hcont : ContinuousOn F (Ioi 0) := by
      have : ContinuousOn (fun x : ℝ => (x : ℂ) ^ (-σ : ℂ) • 𝓕⁻ v (-Real.log x)) (Ioi 0) := by
        intro x hx
        refine ContinuousAt.continuousWithinAt (ContinuousAt.smul ?_ ?_)
        · exact continuousAt_ofReal_cpow_const _ _ (Or.inr (ne_of_gt hx))
        · exact hinvc.continuousAt.comp (Real.continuousAt_log (ne_of_gt hx)).neg
      exact this.congr fun x hx => hFv x hx
    refine mellinConvergent_of_isBigO_rpow (a := b) (b := a)
      (hcont.locallyIntegrableOn measurableSet_Ioi) ?_ hσb ?_ haσ
    · refine Asymptotics.IsBigO.of_bound K2 ?_
      filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
      rw [Real.norm_of_nonneg (Real.rpow_nonneg hx.le _)]
      exact hb2 x hx
    · refine Asymptotics.IsBigO.of_bound K1 ?_
      filter_upwards [self_mem_nhdsWithin] with x hx
      have hx : 0 < x := hx
      rw [Real.norm_of_nonneg (Real.rpow_nonneg hx.le _)]
      exact hb1 x hx
  · rw [mellin_eq_fourierIntegral]
    simp_rw [← hσ, hFu]
    rw [hvc.fourier_inversion_inv hvi hfi]
    simp only [hv, hG]
    have : (σ : ℂ) + 2 * Real.pi * ((s.im / (2 * Real.pi) : ℝ) : ℂ) * I = s := by
      have hpi : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
      push_cast
      rw [mul_div_cancel₀ _ (by simp), hσ, re_add_im]
    rw [this]

end Complex.RamanujanMaster
