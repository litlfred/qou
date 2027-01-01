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

/-- **`prop:kinematic-inertia-dispersion-equivalence`.** Over any commutative ring `R`, each
clause carrying only its own hypotheses:

* the kinematic inertia `2 * coeff 2 E` is the constant term of `∂_v² E`;
* a velocity-independent dispersion refutes the equality with `mHol` as soon as `mHol β₀ ≠ 0`;
* item 1: a causal-cone dispersion with no linear drift and left-regular rest term has inertia
  `(q - 1)² e₀`, hence the equality with `mHol` is `(q - 1)² e₀ = mHol`;
* item 2: the cleared Dirac-trace identity, and the `q = 1` obstruction: a causal-cone dispersion
  at `q = 1` has zero inertia whatever its rest term, so it does not match a non-zero `mHol`;
* item 3: the susceptibility criterion for `[n]_q` left-regular. -/
theorem kinematic_inertia_dispersion_equivalence
    {R : Type*} [CommRing R] {BraidClass : Type*} (mHol : BraidClass → R) :
    (∀ E : PowerSeries R,
      PowerSeries.constantCoeff (formalDeriv R (formalDeriv R E)) = kinematicInertia E) ∧
    (∀ (e₀ : BraidClass → R) (β₀ : BraidClass), mHol β₀ ≠ 0 →
      ¬ BraidKinematicInertialEquivalence BraidClass (fun β => PowerSeries.C (e₀ β)) mHol) ∧
    (∀ (q : R) (E : BraidClass → PowerSeries R),
      (∀ β, SatisfiesCausalConeDispersion q (E β)) →
      (∀ β, PowerSeries.coeff 1 (E β) = 0) →
      (∀ β, IsLeftRegular (PowerSeries.constantCoeff (E β))) →
      (∀ β, kinematicInertia (E β) = (q - 1) ^ 2 * PowerSeries.constantCoeff (E β)) ∧
      (BraidKinematicInertialEquivalence BraidClass E mHol ↔
        ∀ β, (q - 1) ^ 2 * PowerSeries.constantCoeff (E β) = mHol β)) ∧
    ((∀ (q qi A C : R), q * qi = 1 →
        q ^ 2 * ((q - 1) ^ 2 * ((1 - qi) ^ 2 * A - qi ^ 2 * C)) =
          (q - 1) ^ 2 * ((q - 1) ^ 2 * A - C)) ∧
      ∀ (E : PowerSeries R) (β₀ : BraidClass), mHol β₀ ≠ 0 →
        SatisfiesCausalConeDispersion 1 E → PowerSeries.coeff 1 E = 0 →
        IsLeftRegular (PowerSeries.constantCoeff E) → kinematicInertia E ≠ mHol β₀) ∧
    (∀ (qNumN hbar : R) (E : BraidClass → PowerSeries R) (μ : BraidClass → R),
      IsLeftRegular qNumN → (∀ β, qNumN * kinematicInertia (E β) = hbar * μ β ^ 2) →
      (BraidKinematicInertialEquivalence BraidClass E mHol ↔
        ∀ β, hbar * μ β ^ 2 = qNumN * mHol β)) := by
  refine ⟨kinematicInertia_eq_dderiv_zero,
    fun e₀ β₀ h => not_braidKinematicInertialEquivalence_constant e₀ mHol β₀ h,
    fun q E hdisp he1 hreg =>
      ⟨fun β => kinematicInertia_eq_of_causalConeDispersion (hdisp β) (he1 β) (hreg β),
        braidKinematicInertialEquivalence_iff_causalCone_restEnergy q E mHol hdisp he1 hreg⟩,
    ⟨fun q qi A C hq => (dirac_velocity_hamiltonian_inertia_and_q1_obstruction hq A C).1,
      fun E β₀ hne hdisp he1 hreg h => hne ?_⟩,
    fun qNumN hbar E μ hregN hres => ⟨fun h β => ?_, fun h => ⟨fun β => ?_⟩⟩⟩
  · rw [← h, kinematicInertia_eq_of_causalConeDispersion hdisp he1 hreg]
    ring
  · exact (kinematic_eq_holonomy_iff_resolvent_susceptibility hregN (hres β)).mp
      (h.kinematic_eq_holonomy β)
  · exact (kinematic_eq_holonomy_iff_resolvent_susceptibility hregN (hres β)).mpr (h β)

end QOU.BraidsAndKnots
