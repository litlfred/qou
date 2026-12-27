import QOU.Transcendental.Confinement.SU3UnitaryDesign
import QOU.Transcendental.Confinement.TorusChargeMean

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A positive lower bound for the lattice topological susceptibility of `SU(3)`

On the periodic lattice `(ZMod L)⁴` with `L > 2` even, take link variables in `SU(3)` with Haar
measure and Wilson weight `exp ((β / 3) Re tr P)` on every plaquette. Let `Q` be the plaquette
charge `∑ y, tr F₀₁F₂₃ - tr F₀₂F₁₃ + tr F₀₃F₁₂`. For every `β ≥ 0` and every constant `c`

  `exp (-18 β) (L⁴ / 9) ⟨1⟩ ≤ ⟨(Q + c)²⟩`   (`su3_susceptibility_lower_bound`).

So the variance of `Q` per site is at least `exp (-18 β) / 9`, whatever the volume. With the usual
normalisation of the charge, `1 / 4π²`, this is `exp (-18 β) / (144 π⁴)`.

The proof is `TorusChargeMean.mean_charge_sq_ge`. The only facts used about the integral are that it
is positive, linear and unchanged when links are multiplied by group elements.

`Q` is not an integer. At `β = 0` the bound is positive although distant sites are uncorrelated, so
it is no evidence about the continuum susceptibility.

Archimedean step: T3 `su3_susceptibility_lower_bound`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset UnitaryDesign
open QOU.StandardModel.TorusPlaquetteCharge
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.TorusChargeMean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- The operator of a group element, as a homomorphism. -/
def opHom : SU V →* (V →L[ℂ] V) where
  toFun := op
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The Wilson weight of the periodic lattice. -/
noncomputable def torusWeight (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [CompleteSpace V] [FiniteDimensional ℂ V] (L : ℕ) [NeZero L] (β : ℝ) : C(Link L → SU V, ℝ) :=
  weightC L (wilson V β)

/-- The plaquette charge of the periodic lattice, without the factor `1 / 4π²`. -/
noncomputable def torusCharge (h3 : Module.finrank ℂ V = 3) (L : ℕ) [NeZero L] :
    C(Link L → SU V, ℝ) :=
  chargeC (opTrace h3) opHom (LinearMap.continuous_of_finiteDimensional _)
    (continuous_subtype_val.comp continuous_subtype_val) L

/-- **The susceptibility of the plaquette charge is positive, uniformly in the volume, for every
`β ≥ 0`.** -/
theorem su3_susceptibility_lower_bound (h3 : Module.finrank ℂ V = 3) (L : ℕ) [NeZero L]
    (h2 : 2 ∣ L) (hL : 2 < L) {β : ℝ} (hβ : 0 ≤ β) (c : ℝ) :
    Real.exp (-(18 * β)) * ((L : ℝ) ^ 4 / 9) *
        linkIntegral (Link L) (SU V) (torusWeight V L β) ≤
      linkIntegral (Link L) (SU V) (torusWeight V L β *
        (torusCharge h3 L + algebraMap ℝ C(Link L → SU V, ℝ) c) ^ 2) := by
  obtain ⟨d, hd⟩ := exists_design (V := V) h3
  choose g hg using hd
  have hr : ∀ a b, Real.exp (-(3 * β / 2)) * wilson V β a ≤ wilson V β b := fun a b => by
    have ha : reTr V a ≤ 3 :=
      (abs_le.1 (SU3TraceBound.re_trace_bounds h3 (op a) a.1.2 a.2).2).2
    have hb : -(3 / 2) ≤ reTr V b := (SU3TraceBound.re_trace_bounds h3 (op b) b.1.2 b.2).1
    change Real.exp (-(3 * β / 2)) * Real.exp (β / 3 * reTr V a) ≤ Real.exp (β / 3 * reTr V b)
    rw [← Real.exp_add]
    exact Real.exp_le_exp.2 (by nlinarith)
  have h5 : Real.exp (-(18 * β)) = Real.exp (-(3 * β / 2)) ^ 12 := by
    rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
  rw [h5]
  exact mean_charge_sq_ge (t := opTrace h3) (ρ := opHom)
    (LinearMap.continuous_of_finiteDimensional _)
    (continuous_subtype_val.comp continuous_subtype_val) h2 hL (linkMean (Link L) (SU V))
    (fun _ => rfl) d g hg (wilson V β) (fun a => Real.exp_pos _) (Real.exp_pos _).le
    (Real.exp_le_one_iff.2 (by linarith)) hr c

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
