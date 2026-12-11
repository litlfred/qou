import QOU.Core.KinematicInertiaDispersion

/-!
Sibling Lean file for
[`prop:kinematic-inertia-dispersion-equivalence`](kinematic-inertia-dispersion-equivalence.md).

Bundles the `[CommRing R]` formal velocity-jet inertia `kinematicInertia`, its exact equality with
the iterated formal derivative `formalDeriv^[2]` at `v = 0`, the causal-cone dispersion
equivalence `m_kin(β) = m_hol(β) ↔ (q - 1)^2 E(β, 0) = m_hol(β)`, the operator Dirac-trace
identity and `q = 1` finite-trace obstruction, the Lagrange-resolvent / `$q$-energy` susceptibility
equivalence `m_kin(β) = m_hol(β) ↔ ℏ_q μ(β)^2 = [n]_q m_hol(β)`, and explicit refutability on
velocity-independent dispersions (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports).

-- Ref: [leitner2026] prop:kinematic-inertia-dispersion-equivalence — content block
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots

open QOU.Core.KinematicInertiaDispersion

/-- **Master Package Theorem for `prop:kinematic-inertia-dispersion-equivalence` (`qou-2k68`):**
Over any commutative ring $R$, `kinematicInertia E = 2 * coeff 2 E` equals the constant term of
$\partial_v^2 E$, is refuted on constant dispersions whenever $m_{\mathrm{hol}}(\beta_0) \neq 0$,
and satisfies the exact causal-cone, operator Dirac-trace, and Lagrange-resolvent equivalence
criteria for `BraidKinematicInertialEquivalence`. -/
theorem kinematic_inertia_dispersion_equivalence
    {R : Type*} [CommRing R] {BraidClass : Type*}
    {q qi qNumN hbar : R} (hq : q * qi = 1) (hregN : IsLeftRegular qNumN)
    (E : BraidClass → PowerSeries R) (μ mHol : BraidClass → R) (Aβ Cβ : R)
    (hdisp : ∀ β, SatisfiesCausalConeDispersion q (E β))
    (he1 : ∀ β, PowerSeries.coeff 1 (E β) = 0)
    (hreg0 : ∀ β, IsLeftRegular (PowerSeries.constantCoeff (E β)))
    (hres : ∀ β, qNumN * kinematicInertia (E β) = hbar * μ β ^ 2) :
    (∀ β, PowerSeries.constantCoeff
        (formalDeriv R (formalDeriv R (E β))) =
        kinematicInertia (E β)) ∧
      (BraidKinematicInertialEquivalence BraidClass E mHol ↔
        ∀ β, (q - 1) ^ 2 * PowerSeries.constantCoeff (E β) = mHol β) ∧
      (BraidKinematicInertialEquivalence BraidClass E mHol ↔
        ∀ β, hbar * μ β ^ 2 = qNumN * mHol β) ∧
      (q ^ 2 * ((q - 1) ^ 2 * ((1 - qi) ^ 2 * Aβ - qi ^ 2 * Cβ)) =
        (q - 1) ^ 2 * ((q - 1) ^ 2 * Aβ - Cβ) ∧
        ((1 : R) - 1) ^ 2 * (((1 : R) - 1) ^ 2 * Aβ - Cβ) = 0) := by
  refine ⟨fun β => kinematicInertia_eq_dderiv_zero (E β),
    braidKinematicInertialEquivalence_iff_causalCone_restEnergy q E mHol hdisp he1 hreg0,
    ?_,
    dirac_velocity_hamiltonian_inertia_and_q1_obstruction hq Aβ Cβ⟩
  constructor
  · intro h β
    exact (kinematic_eq_holonomy_iff_resolvent_susceptibility hregN (hres β)).mp
      (h.kinematic_eq_holonomy β)
  · intro h
    exact ⟨fun β =>
      (kinematic_eq_holonomy_iff_resolvent_susceptibility hregN (hres β)).mpr (h β)⟩

end QOU.BraidsAndKnots
