import QOU.Transcendental.FluidDynamics.q_turbulence_spectrum

/-!
# `q_turbulence_spectrum`, step 2 of 5: `finite_cascade_depth_unconstrained_false`

Split from `QOU.Transcendental.FluidDynamics.q_turbulence_spectrum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 finite_cascade_depth_unconstrained_false
-/

namespace QOU.FluidDynamics

namespace QTurbulence

/-- **The unconditional form of claim (iii) is refutable as written** — the
    base class never relates the fields the conclusion names, so
    `∀ instances` admits ones that simply disagree. Not an open gap: no
    unconditional `sorry` could ever be discharged. The fix is
    `QTurbulenceCascadeModel` above (bean `qou-octr`, criterion §10
    `proof-unclosable-context-sorry`): the cutoff hypothesis is exactly
    what this counterexample violates (`2^1000000 > 2^{3/4}`). -/
theorem finite_cascade_depth_unconstrained_false :
    ¬ ∀ ctx : QTurbulenceSpectrumContext,
        (ctx.N_modes : ℝ) ≤ (3 : ℝ) / 4 * Real.log ctx.Re_q / Real.log ctx.q := by
  intro h
  have := h { q := 2, q_gt_one := by norm_num, N_flow := 1, N_flow_pos := by norm_num,
              Re_q := 2 * ((1 : ℕ) : ℝ), Re_q_eq := rfl,
              N_modes := 1000000, ε := 1, ε_pos := by norm_num,
              C_q := 1, C_q_pos := by norm_num }
  norm_num at this

end QTurbulence

end QOU.FluidDynamics
