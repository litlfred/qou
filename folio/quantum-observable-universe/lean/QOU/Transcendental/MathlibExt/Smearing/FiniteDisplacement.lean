/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.IsometricSMul

/-!
# Finitely many deck transformations have bounded displacement

Archimedean step: T3 finite_dist_le

Let `Γ` act freely by isometries on a proper metric space, and let `p` be a locally injective map that is constant on
orbits. Then only finitely many elements of `Γ` move a point `x₀` by at most `K`: a closed ball is covered by
finitely many balls on which `p` is injective, and each contains at most one point of the orbit.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open Metric Set

variable {Γ Y M : Type*} [Group Γ] [MetricSpace Y] [ProperSpace Y] [MulAction Γ Y] {p : Y → M}

/-- Finitely many elements move `x₀` by at most `K`. -/
theorem finite_dist_le (hinj : ∀ y, ∃ r > 0, InjOn p (ball y r))
    (hp : ∀ (h : Γ) y, p (h • y) = p y) (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1)
    (x₀ : Y) (K : ℝ) : {h : Γ | dist x₀ (h • x₀) ≤ K}.Finite := by
  choose r hr hi using hinj
  obtain ⟨t, -, ht⟩ := (isCompact_closedBall x₀ K).elim_nhds_subcover (fun y => ball y (r y))
    fun y _ => ball_mem_nhds y (hr y)
  refine (t.finite_toSet.biUnion (t := fun y => {h : Γ | h • x₀ ∈ ball y (r y)}) fun y _ =>
    Set.Subsingleton.finite fun a ha b hb => ?_).subset fun h hh => ?_
  · have := hi y ha hb (by rw [hp, hp])
    have h1 : (b⁻¹ * a) • x₀ = x₀ := by rw [mul_smul, this, inv_smul_smul]
    exact (inv_mul_eq_one.1 (hfree _ _ h1)).symm
  · have : h • x₀ ∈ closedBall x₀ K := by rw [mem_closedBall, dist_comm]; exact hh
    simpa using ht this

end MathlibExt.Smearing
