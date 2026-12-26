import QOU.Transcendental.Confinement.SU3Susceptibility
import QOU.Transcendental.Confinement.TorusChargeExact

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The lattice topological susceptibility of `SU(3)` at `β = 0`

On the periodic lattice `(ZMod L)⁴`, `L ≥ 2`, at `β = 0` (Haar measure, weight `1`), for every
constant `c`

  `⟨(Q + c)²⟩ = (2 / 3) L⁴ + c²`   (`su3_susceptibility_zero`).

So `Q` has mean `0`, and its variance per site is `2 / 3` whatever the volume. With the usual
normalisation of the charge, `1 / 4π²`, this is `1 / (24 π⁴)`. Different sites are uncorrelated:
all of it is a contact term.

Archimedean step: T3 `su3_susceptibility_zero`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset UnitaryDesign
open QOU.StandardModel.TorusPlaquetteCharge
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.TorusChargeMean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **The susceptibility of the plaquette charge at `β = 0`, exactly.** -/
theorem su3_susceptibility_zero (h3 : Module.finrank ℂ V = 3) (L : ℕ) [NeZero L] (hL : 1 < L)
    (c : ℝ) :
    linkIntegral (Link L) (SU V) (torusWeight V L 0 *
        (torusCharge h3 L + algebraMap ℝ C(Link L → SU V, ℝ) c) ^ 2) =
      2 / 3 * (L : ℝ) ^ 4 + c ^ 2 := by
  obtain ⟨d, hd⟩ := exists_design (V := V) h3
  choose g hg using hd
  have hw : torusWeight V L 0 = 1 := by
    ext U
    refine prod_eq_one fun p _ => ?_
    change Real.exp (0 / 3 * reTr V _) = 1
    rw [zero_div, zero_mul, Real.exp_zero]
  rw [hw, one_mul]
  exact mean_charge_sq_eq (t := opTrace h3) (ρ := opHom)
    (LinearMap.continuous_of_finiteDimensional _)
    (continuous_subtype_val.comp continuous_subtype_val) hL (linkMean (Link L) (SU V))
    (fun _ => rfl) d g hg c

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
