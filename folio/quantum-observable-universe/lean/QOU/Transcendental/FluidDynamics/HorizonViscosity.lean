import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic

/-!
# Smoothness at the horizon fixes the viscosity (Bredberg-Keeler-Lysov-Strominger)

Bean qou-gd5s. Source: [bredberg2011] I. Bredberg, C. Keeler, V. Lysov, A. Strominger, *From Navier-Stokes to Einstein*, arXiv:1101.2451, §4 and the appendix.

**Setting.** Perturb the flat metric `-r dτ² + 2 dτ dr + dxᵢdxⁱ` in the region `0 < r ≤ r_c` by
`h(r) σᵢⱼ dxⁱdxʲ`, with `σᵢⱼ = ∂ᵢvⱼ + ∂ⱼvᵢ` the strain of the fluid. Three facts enter, and they are
the hypotheses of the theorem:
* the `ij` component of the linearised Einstein equation is `(r h')' = 0`, that is, `r h'` is constant;
* the induced metric on `r = r_c` stays flat, so `h(r_c) = 0`;
* the Brown-York stress on `r = r_c` is that of a fluid of viscosity `η`:
  `r_c^(3/2) Tᵢⱼ = -r_c (1 + r_c h'(r_c)) σᵢⱼ = -η σᵢⱼ`, so `r_c h'(r_c) = η/r_c - 1`.

Here `h` stands for one component, so the last hypothesis carries the factor `σ`.

**Theorem** (`horizon_regular_iff_viscosity_eq`). If `σ ≠ 0`, the metric stays bounded as `r → 0`, the
horizon, if and only if `η = r_c`. The solution is `h = (η/r_c - 1) σ log (r/r_c)`, the logarithmic
term of the paper's appendix with `c₁ = η/r_c - 1`.

**What it does not say.** Deriving the three facts from the Einstein equation is not done in Lean. It
is the linear statement; the paper's nonlinear metric has the same logarithm. Nothing here concerns
the viscosity `ν_q` of `def:q-navier-stokes`: the conditions tested for it are in
`QOU.FluidDynamics.ViscosityRegularityRoutes`, and none of them fixes it.

Archimedean step: T3 horizon_regular_iff_viscosity_eq
-/

namespace QOU.FluidDynamics.HorizonViscosity

open Set

/-- A perturbation with constant flux `r h'`, zero at the cutoff `rc`, whose stress there is that of a
fluid of viscosity `η`, is bounded up to the horizon `r = 0` if and only if `η = rc`. -/
theorem horizon_regular_iff_viscosity_eq {h h' : ℝ → ℝ} {rc η σ : ℝ} (hrc : 0 < rc) (hσ : σ ≠ 0)
    (hd : ∀ r ∈ Ioc 0 rc, HasDerivAt h (h' r) r)
    (hflux : ∀ r ∈ Ioc 0 rc, r * h' r = rc * h' rc) (h0 : h rc = 0)
    (hstress : rc * h' rc = (η / rc - 1) * σ) :
    (∃ C, ∀ r ∈ Ioc 0 rc, |h r| ≤ C) ↔ η = rc := by
  set k := (η / rc - 1) * σ with hk
  have hsol : ∀ r ∈ Ioc 0 rc, h r = k * Real.log (r / rc) := by
    intro r hr
    have hdg : ∀ s ∈ Icc r rc, HasDerivAt (fun s => h s - k * Real.log (s / rc)) 0 s := by
      intro s hs
      have hs0 : 0 < s := hr.1.trans_le hs.1
      have e1 := hd s ⟨hs0, hs.2⟩
      have e2 : HasDerivAt (fun s => k * Real.log (s / rc)) (k * ((1 / rc) / (s / rc))) s :=
        (((hasDerivAt_id s).div_const rc).log (by simp only [id]; positivity)).const_mul k
      have e3 : h' s - k * ((1 / rc) / (s / rc)) = 0 := by
        have := hflux s ⟨hs0, hs.2⟩
        rw [hstress] at this
        field_simp
        linarith
      rw [← e3]; exact e1.sub e2
    have := constant_of_has_deriv_right_zero (f := fun s => h s - k * Real.log (s / rc))
      (fun s hs => (hdg s hs).continuousAt.continuousWithinAt)
      (fun s hs => (hdg s ⟨hs.1, hs.2.le⟩).hasDerivWithinAt) rc ⟨hr.2, le_rfl⟩
    simp only [h0, div_self hrc.ne', Real.log_one, mul_zero, sub_zero] at this
    linarith
  constructor
  · rintro ⟨C, hC⟩
    by_contra hne
    have hk0 : k ≠ 0 := by
      refine mul_ne_zero (fun h => hne ?_) hσ
      field_simp at h; linarith
    set r := rc * Real.exp (-((|C| + 1) / |k|)) with hr
    have hk1 : 0 < |k| := abs_pos.2 hk0
    have hexp : Real.exp (-((|C| + 1) / |k|)) ≤ 1 := by
      rw [Real.exp_le_one_iff]; have : 0 ≤ (|C| + 1) / |k| := by positivity
      linarith
    have hmem : r ∈ Ioc 0 rc := ⟨by positivity, by rw [hr]; exact mul_le_of_le_one_right hrc.le hexp⟩
    have h1 := hC r hmem
    rw [hsol r hmem, hr, mul_div_cancel_left₀ _ hrc.ne', Real.log_exp, abs_mul, abs_neg,
      abs_of_nonneg (by positivity : 0 ≤ (|C| + 1) / |k|), mul_div_cancel₀ _ hk1.ne'] at h1
    linarith [le_abs_self C]
  · intro he
    refine ⟨0, fun r hr => ?_⟩
    rw [hsol r hr, hk, he, div_self hrc.ne']; simp

end QOU.FluidDynamics.HorizonViscosity
