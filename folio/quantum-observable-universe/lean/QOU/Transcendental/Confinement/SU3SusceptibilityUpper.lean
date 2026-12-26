import QOU.StandardModel.TorusChargeOscillation
import QOU.Transcendental.Confinement.HeatBathVariance
import QOU.Transcendental.Confinement.SU3Susceptibility

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# An upper bound for the lattice topological susceptibility of `SU(3)`

On the periodic lattice `(ZMod L)⁴`, for every `L ≥ 1` and `0 ≤ β < 2 / 27`, the variance of the
plaquette charge in the Wilson weight satisfies

  `⟨Q²⟩ - ⟨Q⟩² ≤ 5184 L⁴ / (1 - 27 β / 2)`   (`su3_susceptibility_upper_bound`).

With the usual normalisation `1 / 4π²` the susceptibility is at most `648 / (π⁴ (2 - 27 β))`,
whatever the volume. The constant is not sharp: at `β = 0` the value is `2 / 3` in place of `5184`.

There are `4 L⁴` links and one link changes `Q` by at most `36`. A plaquette factor varies by at
most `exp (3 β / 2)`, every link lies in `6` plaquettes, and each of them has `3` other links. So the
total influence on a link is at most `18 tanh (3 β / 4) ≤ 27 β / 2`, and
`HeatBathVariance.heatBath_variance` applies when this is less than `1`.

Archimedean step: T3 `su3_susceptibility_upper_bound`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset UnitaryDesign
open QOU.StandardModel.TorusPlaquetteCharge
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.TorusChargeMean
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **The susceptibility of the plaquette charge is bounded, uniformly in the volume, for
`0 ≤ β < 2 / 27`.** -/
theorem su3_susceptibility_upper_bound (h3 : Module.finrank ℂ V = 3) (L : ℕ) [NeZero L] {β : ℝ}
    (hβ : 0 ≤ β) (hβ' : β < 2 / 27) :
    linkIntegral (Link L) (SU V) (torusWeight V L β * (torusCharge h3 L * torusCharge h3 L)) /
          linkIntegral (Link L) (SU V) (torusWeight V L β) -
        (linkIntegral (Link L) (SU V) (torusWeight V L β * torusCharge h3 L) /
          linkIntegral (Link L) (SU V) (torusWeight V L β)) ^ 2 ≤
      5184 * (L : ℝ) ^ 4 / (1 - 27 * β / 2) := by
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
  have h := heatBath_variance (linkAverage (Link L) (SU V)) uses_pl sum_uses_plaquette
    sum_uses_link (f := wilson V β) (fun a => Real.exp_pos _) (Real.exp_pos _)
    (Real.exp_le_one_iff.2 (by linarith)) hr (hα.trans_lt (by linarith)) (torusWeight V L β)
    (fun _ => rfl) (torusCharge h3 L) (D := 36) (by norm_num)
    (abs_charge_sub_le (opTrace h3) opHom fun _ => rfl)
  refine h.trans ?_
  have hcard : (Fintype.card (Link L) : ℝ) * 36 ^ 2 = 5184 * (L : ℝ) ^ 4 := by
    simp only [Fintype.card_prod, Fintype.card_fun, ZMod.card, Fintype.card_fin]
    push_cast; ring
  rw [hcard]
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
