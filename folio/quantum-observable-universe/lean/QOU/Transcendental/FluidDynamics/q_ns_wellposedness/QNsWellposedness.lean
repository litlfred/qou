import QOU.Transcendental.FluidDynamics.q_ns_wellposedness.QNsSpectralDecayOfNoTransfer
import Mathlib.Analysis.SpecialFunctions.Exp
import QOU.Transcendental.FluidDynamics.q_ns_energy_and_decay

/-!
# `q_ns_wellposedness`, step 3 of 5: `q_ns_wellposedness`

Split from `QOU.Transcendental.FluidDynamics.q_ns_wellposedness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 q_ns_wellposedness
-/


namespace QOU.FluidDynamics

open Set


/-- **Global regularity of the q-deformed Navier--Stokes equation**
    ([`thm:q-ns-wellposedness`]).

    The block's claim, assembled.  Existence, uniqueness and smoothness
    are the class's open inputs; the energy inequality is **derived** from
    the energy balance.  Per-mode spectral decay is no longer a conjunct
    (owner ruling 2026-11-27): it holds only for transfer-free flows and
    is stated separately as `q_ns_spectral_decay_of_no_transfer`. -/
theorem q_ns_wellposedness [ctx : QNsWellposednessContext] :
    (∃! sol : ℝ → ctx.Velocity × ctx.Pressure, ctx.IsSolution sol) ∧
    (∀ sol : ℝ → ctx.Velocity × ctx.Pressure, ctx.IsSolution sol →
      ctx.Smooth (fun t => (sol t).1) ∧
      (∀ t : ℝ, 0 ≤ t →
        ctx.norm_sq (sol t).1
          + 2 * ctx.ν_q * ctx.dissipation (fun s => (sol s).1) t
          ≤ ctx.norm_sq ctx.v₀)) :=
  ⟨ctx.existence_uniqueness, fun sol hsol =>
    ⟨ctx.smooth_of_isSolution sol hsol,
     fun t ht => q_ns_energy_inequality sol hsol t ht⟩⟩

/-- Canonical resting-fluid instance of `QNsWellposednessContext` at substrate
    parameter `q = 2` (`ν_q = 1/4 > 0`), with `Velocity = Unit`, `Pressure = Unit`,
    and unique stationary equilibrium trajectory `sol = fun _ => ((), ())`.
    Witnesses that all fields and differential hypotheses of
    `QNsWellposednessContext` are mutually consistent and non-vacuous. -/
noncomputable def canonicalQNsWellposednessContext : QNsWellposednessContext where
  q := 2
  q_gt_one := by norm_num
  ν_q := (1 - (2 : ℝ)⁻¹) / 2
  ν_q_eq := rfl
  ν_q_pos := by norm_num
  Velocity := Unit
  Pressure := Unit
  v₀ := ()
  norm_sq := fun _ => 0
  dissipation := fun _ _ => 0
  v_hat := fun _ _ => 0
  q_int := fun k => k
  Smooth := fun _ => True
  IsSolution := fun sol => sol = fun _ => ((), ())
  energyRate := fun _ _ => 0
  dissipationRate := fun _ _ => 0
  modalRate := fun _ _ _ => 0
  transfer := fun _ _ _ => 0
  existence_uniqueness := ⟨fun _ => ((), ()), rfl, fun _ h => h⟩
  smooth_of_isSolution := fun _ _ => trivial
  initial_datum := fun _ _ => rfl
  dissipation_zero := fun _ _ => rfl
  energy_continuousOn := fun _ _ _ => continuousOn_const
  energy_hasDeriv := fun _ _ _ t _ => by
    simpa using (hasDerivWithinAt_const t (Ici t) (0 : ℝ))
  energy_balance := fun _ _ _ _ => by norm_num
  modal_continuousOn := fun _ _ _ _ => continuousOn_const
  modal_hasDeriv := fun _ _ _ _ t _ => by
    simpa using (hasDerivWithinAt_const t (Ici t) (0 : ℝ))
  modal_balance := fun _ _ _ _ _ => by norm_num


end QOU.FluidDynamics
