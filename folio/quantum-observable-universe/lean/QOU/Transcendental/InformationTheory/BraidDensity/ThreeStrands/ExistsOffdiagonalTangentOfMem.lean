import QOU.Transcendental.InformationTheory.BraidDensity.ThreeStrands.GatePow

/-!
# exists offdiagonal tangent of mem

**A tangent direction that is off-diagonal for a projection.** Let `u = c + (d - c) P` and `x` be
noncommuting elements of the braid image, `P` a projection, `‖d - c‖ < 1`, and `x` at distance
less than one from a scalar. Then the closed commutator subgroup has a tangent direction `X ≠ 0`
with vanishing diagonal corners for `P`.

One step of `ThreeStrands.lean`.

Archimedean step: T3 `exists_offdiagonal_tangent_of_mem`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- **A tangent direction that is off-diagonal for a projection.** Let `u = c + (d - c) P` and `x` be
noncommuting elements of the braid image, `P` a projection, `‖d - c‖ < 1`, and `x` at distance less
than one from a scalar. Then the closed commutator subgroup has a tangent direction `X ≠ 0` with
vanishing diagonal corners for `P`. -/
theorem exists_offdiagonal_tangent_of_mem {n : ℕ} {u x : unitary (Lev B.toData n)}
    (hum : u ∈ Grp B n) (hxm : x ∈ Grp B n) {P : Lev B.toData n} (hPP : P * P = P)
    (hPs : star P = P) {c d : ℂ} (hc0 : c ≠ 0) (hd0 : d ≠ 0) (hcd : c ≠ d)
    (hu' : (u : Lev B.toData n) = c • 1 + (d - c) • P) (hk1 : ‖d - c‖ < 1) {μ : ℂ}
    (hdist : ‖(x : Lev B.toData n) - μ • 1‖ < 1) (hne : (x : Lev B.toData n) * u ≠ u * x) :
    ∃ X ∈ cspan (Cl B n), X ≠ 0 ∧ P * X * P = 0 ∧ (1 - P) * X * (1 - P) = 0 := by
  obtain ⟨X, hX, hX0, hf⟩ := exists_tangent_of_two_eigenvalues hPP hPs hcd hu' hk1 hdist hne
    (isClosed_Cl B n)
    (Subgroup.le_topologicalClosure _ (Subgroup.commutator_mem_commutator hxm hum))
    (fun y hy => commutator_mem_Cl B hum hy)
  -- the two diagonal corners vanish on brackets with `u`
  have corner : ∀ (R : Lev B.toData n) (t : ℂ), t ≠ 0 → (u : Lev B.toData n) * R = t • R →
      R * u = t • R → R * X * R = 0 := by
    intro R t ht h1 h2
    let f : Lev B.toData n →L[ℝ] Lev B.toData n :=
      LinearMap.toContinuousLinearMap
        ((LinearMap.mulLeft ℝ R).comp (LinearMap.mulRight ℝ R))
    have hfa : ∀ y, f y = R * (y * R) := fun _ => rfl
    have h3 := hf f (fun y => by
      rw [hfa, sub_mul, mul_sub, mul_assoc y, h1, mul_assoc (u : Lev B.toData n), ← mul_assoc R u,
        h2, mul_smul_comm, mul_smul_comm, smul_mul_assoc, sub_self])
    rw [hfa, mul_assoc X, h1, mul_smul_comm, mul_smul_comm, ← mul_assoc] at h3
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h3).resolve_left ht
  refine ⟨X, Submodule.subset_span hX, hX0, corner P _ hd0 ?_ ?_, corner (1 - P) _ hc0 ?_ ?_⟩ <;>
  · rw [hu']
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      hPP]
    module

end Braid

end QOU.PathTower
