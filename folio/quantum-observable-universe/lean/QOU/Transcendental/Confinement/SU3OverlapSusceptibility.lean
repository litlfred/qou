import QOU.StandardModel.TorusWilsonKernel
import QOU.StandardModel.TorusChargeOscillation
import QOU.Transcendental.Confinement.HeatBathVarianceLimit
import QOU.Transcendental.Confinement.LinkKernelLimit
import QOU.Transcendental.Confinement.SU3Susceptibility

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The integer lattice charge of `SU(3)`, and a bound on its susceptibility

`overlapCharge L m U` is the charge of the Hermitian Wilson operator `H` of
`QOU.StandardModel.TorusWilsonKernel` on the periodic lattice `(ZMod L)⁴`: half the number of
negative eigenvalues minus half the number of positive ones. It is an integer whenever `H` has no
zero eigenvalue (`TorusWilsonKernel.charge_int`), with no condition on the plaquettes. It is the index of the
overlap Dirac operator.

One link changes it by at most `6` (`TorusWilsonKernel.abs_charge_sub_le`), for every `L`. So for every
`L ≥ 1`, every real `m` and `0 ≤ β < 2 / 27`, with the Wilson weight and Haar measure,

  `⟨Q²⟩ - ⟨Q⟩² ≤ 144 L⁴ / (1 - 27 β / 2)`   (`overlap_susceptibility_upper_bound`).

This is a strong-coupling statement. Nothing is claimed for larger `β`, for the continuum limit, or
about a lower bound.

Archimedean step: T3 `overlap_susceptibility_upper_bound`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset
open QOU.StandardModel.TorusPlaquetteCharge QOU.StandardModel.TorusWilsonKernel
open QOU.Transcendental.Confinement.TorusChargeMean
open QOU.Transcendental.Confinement.HeatBath
open SpectralAsymmetry

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- The integer charge of a lattice gauge field. -/
noncomputable def overlapCharge (L : ℕ) [NeZero L] (m : ℝ) (U : Link L → SU V) : ℝ :=
  (wilsonKernel V L m).charge Real.sign fun l => (op (U l) : V →ₗ[ℂ] V)

/-- **The susceptibility of the integer charge is bounded, uniformly in the volume, for
`0 ≤ β < 2 / 27`.** -/
theorem overlap_susceptibility_upper_bound (h3 : Module.finrank ℂ V = 3) (L : ℕ) [NeZero L] (m : ℝ)
    {β : ℝ} (hβ : 0 ≤ β) (hβ' : β < 2 / 27) :
    expect (torusWeight V L β) (fun U => overlapCharge L m U ^ 2) -
        expect (torusWeight V L β) (overlapCharge L m) ^ 2 ≤
      144 * (L : ℝ) ^ 4 / (1 - 27 * β / 2) := by
  have hr : ∀ a b, Real.exp (-(3 * β / 2)) * wilson V β a ≤ wilson V β b := fun a b => by
    have ha : reTr V a ≤ 3 :=
      (abs_le.1 (SU3TraceBound.re_trace_bounds h3 (op a) a.1.2 a.2).2).2
    have hb : -(3 / 2) ≤ reTr V b := (SU3TraceBound.re_trace_bounds h3 (op b) b.1.2 b.2).1
    change Real.exp (-(3 * β / 2)) * Real.exp (β / 3 * reTr V a) ≤ Real.exp (β / 3 * reTr V b)
    rw [← Real.exp_add]
    exact Real.exp_le_exp.2 (by nlinarith)
  -- `tanh y ≤ y` for `y = 3 β / 4`
  have ht : (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) ≤ 3 * β / 4 := by
    set y := 3 * β / 4 with hy
    have hy0 : 0 ≤ y := by positivity
    have hy1 : y < 1 := by rw [hy]; linarith
    have hlog : 2 * y ≤ Real.log (1 + y) - Real.log (1 - y) := by
      have hs := Real.hasSum_log_sub_log_of_abs_lt_one (abs_lt.2 ⟨by linarith, hy1⟩)
      have := hs.summable.sum_le_tsum {0} fun k _ => by positivity
      rw [hs.tsum_eq, sum_singleton] at this
      simpa using this
    have h1 : Real.exp (2 * y) * (1 - y) ≤ 1 + y := by
      have h2 := Real.exp_le_exp.2 hlog
      rw [Real.exp_sub, Real.exp_log (by linarith), Real.exp_log (by linarith),
        le_div_iff₀ (by linarith)] at h2
      exact h2
    have he : Real.exp (-(3 * β / 2)) * Real.exp (2 * y) = 1 := by
      rw [← Real.exp_add, show -(3 * β / 2) + 2 * y = 0 by rw [hy]; ring, Real.exp_zero]
    have hp := Real.exp_pos (-(3 * β / 2))
    have h2 := mul_le_mul_of_nonneg_left h1 hp.le
    rw [← mul_assoc, he] at h2
    rw [div_le_iff₀ (by linarith)]
    linarith
  have hα : (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) *
      ((6 : ℕ) * ((4 : ℕ) - 1)) ≤ 27 * β / 2 := by
    push_cast; linarith
  have hop : Continuous fun U : Link L → SU V => fun l => op (U l) := continuous_pi fun l =>
    (continuous_subtype_val.comp continuous_subtype_val).comp (continuous_apply l)
  let Fs : ℕ → C(Link L → SU V, ℝ) := fun n =>
    ⟨fun U => (wilsonKernel V L m).charge (ramp n) fun l => (op (U l) : V →ₗ[ℂ] V),
      ((LinkKernelLimit.charge_ramp_spec (wilsonKernel V L m)).1 n).comp hop⟩
  have h := heatBath_variance_limit uses_pl sum_uses_plaquette
    sum_uses_link (f := wilson V β) (fun a => Real.exp_pos _) (Real.exp_pos _)
    (Real.exp_le_one_iff.2 (by linarith)) hr (hα.trans_lt (by linarith)) (torusWeight V L β)
    (fun _ => rfl) (overlapCharge L m) Fs (D := 6)
    (fun U => (LinkKernelLimit.charge_ramp_spec (wilsonKernel V L m)).2 _)
    (fun n U => (wilsonKernel V L m).abs_charge_le
      (fun x => abs_le.2 ⟨neg_one_le_ramp n x, ramp_le_one n x⟩) _) (by norm_num)
    fun n k U U' hU => by
      have := (wilsonKernel V L m).abs_charge_sub_le (ramp_monotone n) (neg_one_le_ramp n)
        (ramp_le_one n) (u := fun l => (op (U l) : V →ₗ[ℂ] V))
        (u' := fun l => (op (U' l) : V →ₗ[ℂ] V)) (l := k) fun j hj => by simp only [hU j hj]
      rw [h3] at this
      exact this.trans (by norm_num)
  refine h.trans ?_
  have hcard : (Fintype.card (Link L) : ℝ) * 6 ^ 2 = 144 * (L : ℝ) ^ 4 := by
    simp only [Fintype.card_prod, Fintype.card_fun, ZMod.card, Fintype.card_fin]
    push_cast; ring
  rw [hcard]
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
