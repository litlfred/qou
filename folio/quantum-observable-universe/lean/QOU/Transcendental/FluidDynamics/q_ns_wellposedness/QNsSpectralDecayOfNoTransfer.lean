import QOU.Transcendental.FluidDynamics.q_ns_wellposedness
import Mathlib.Analysis.SpecialFunctions.Exp
import QOU.Transcendental.FluidDynamics.q_ns_energy_and_decay

/-!
# `q_ns_wellposedness`, step 2 of 5: `q_ns_spectral_decay_of_no_transfer`

Split from `QOU.Transcendental.FluidDynamics.q_ns_wellposedness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 q_ns_spectral_decay_of_no_transfer
-/


namespace QOU.FluidDynamics

open Set


/-- **`Δ_q`-spectral decay for transfer-free flows**
    ([`thm:q-ns-wellposedness`] property (iii), as weakened 2026-11-27):
    if the nonlinear transfer into mode `k` is nonpositive along the
    solution, then `|v̂_k(t)| ≤ |v̂_k(0)| · exp(−ν_q [k]_q² t)`.

    **Proved**, from the modal balance.  The hypothesis `hnt` holds for the
    linear Stokes flow and for Beltrami eigenfields; it does **not** hold
    for the nonlinear flow in general, where triads move energy between
    modes. -/
theorem q_ns_spectral_decay_of_no_transfer [ctx : QNsWellposednessContext]
    (sol : ℝ → ctx.Velocity × ctx.Pressure) (hsol : ctx.IsSolution sol)
    (k : ℕ) (hnt : ∀ s, 0 ≤ s → ctx.transfer k (fun s => (sol s).1) s ≤ 0)
    (t : ℝ) (ht : 0 ≤ t) :
    ctx.v_hat k (sol t).1
      ≤ ctx.v_hat k ctx.v₀ * Real.exp (-(ctx.ν_q * (ctx.q_int k) ^ 2) * t) := by
  have key :=
    modal_decay_of_deriv_le
      (a := fun s => ctx.v_hat k (sol s).1)
      (a' := fun s => ctx.modalRate k (fun s => (sol s).1) s)
      (c := ctx.ν_q * (ctx.q_int k) ^ 2) (T := t)
      (ctx.modal_continuousOn sol hsol k t)
      (fun s hs => ctx.modal_hasDeriv sol hsol k t s hs)
      (fun s hs => by
        have h1 := ctx.modal_balance sol hsol k s hs.1
        have h2 := hnt s hs.1
        linarith)
      t ⟨ht, le_rfl⟩
  rw [← ctx.initial_datum sol hsol]
  exact key


end QOU.FluidDynamics
