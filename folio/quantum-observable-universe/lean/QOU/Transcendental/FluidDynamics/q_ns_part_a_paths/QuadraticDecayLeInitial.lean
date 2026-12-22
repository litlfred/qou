import QOU.Transcendental.FluidDynamics.q_ns_part_a_paths

/-!
# `q_ns_part_a_paths`, step 2 of 2: `quadratic_decay_le_initial`

Split from `QOU.Transcendental.FluidDynamics.q_ns_part_a_paths` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 quadratic_decay_le_initial
-/

namespace QOU.FluidDynamics.PartAPaths

open QOU.FluidDynamics.PhysicalLayerLeray

/-- **V4, exact exponential decay.** If a quadratic functional `Q`
    (enstrophy, energy, ...) scales as `Q(s·u) = s²·Q(u)` and the flow is
    the exact rescaling `U(t) = e^{−νμt}·u` with `νμ ≥ 0` (the Beltrami
    eigen-solution `beltrami_eigen_ns`), then `Q(U(t)) ≤ Q(u)` for every
    `t ≥ 0`. So the supremum over time is attained at `t = 0`, and
    Beltrami eigen-data held fixed in the substrate layer are not Part A
    data. -/
theorem quadratic_decay_le_initial {V : Type*} [SMul ℝ V] (Q : V → ℝ)
    (hQ : ∀ (s : ℝ) (u : V), Q (s • u) = s ^ 2 * Q u)
    (hQnn : ∀ u, 0 ≤ Q u) (u : V) {νμ t : ℝ} (hνμ : 0 ≤ νμ) (ht : 0 ≤ t) :
    Q (Real.exp (-(νμ * t)) • u) ≤ Q u := by
  rw [hQ]
  have he : Real.exp (-(νμ * t)) ≤ 1 := by
    apply Real.exp_le_one_iff.mpr
    have : 0 ≤ νμ * t := mul_nonneg hνμ ht
    linarith
  have he0 : 0 ≤ Real.exp (-(νμ * t)) := (Real.exp_pos _).le
  have hsq : Real.exp (-(νμ * t)) ^ 2 ≤ 1 := by
    calc Real.exp (-(νμ * t)) ^ 2 ≤ 1 ^ 2 := pow_le_pow_left₀ he0 he 2
      _ = 1 := one_pow 2
  calc Real.exp (-(νμ * t)) ^ 2 * Q u ≤ 1 * Q u :=
        mul_le_mul_of_nonneg_right hsq (hQnn u)
    _ = Q u := one_mul _

end QOU.FluidDynamics.PartAPaths
