import QOU.StandardModel.TorusChargeOscillation
import QOU.Transcendental.Confinement.HeatBathVariance
import QOU.Transcendental.Confinement.SU3Susceptibility
import QOU.Transcendental.Confinement.SU3WilsonRatio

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
  obtain ⟨hr, ht⟩ := wilson_ratio (V := V) h3 hβ (by linarith)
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
