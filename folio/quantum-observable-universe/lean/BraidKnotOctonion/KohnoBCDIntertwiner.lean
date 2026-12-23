import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.Abel

/-!
# An intertwiner between two representations with the same kernel

Let `θ, ρ : F → A` be two representations of an algebra and `w_i`, `w'_i` elements of `F` whose
images under `θ` are dual bases of `θ(F)` for a linear functional `τ`. If `ker θ ⊆ ker ρ`, then

`U = Σ_i ρ(w_i) θ(w'_i)`   satisfies   `ρ(x) U = U θ(x)`   for all `x` (`intertwine`).

No trace property of `τ` is used.
-/

namespace QOU.KohnoBCD.Intertwiner

section Algebra

variable {K F A : Type*} [CommRing K] [Ring F] [Algebra K F] [Ring A] [Algebra K A]
  {ι : Type*} [Fintype ι]

/-- `U = Σ_i ρ(w_i) θ(w'_i)`. -/
def twist (θ ρ : F →ₐ[K] A) (w w' : ι → F) : A := ∑ i, ρ (w i) * θ (w' i)

/-- **The intertwiner.** `θ(w_i)` and `θ(w'_i)` are dual bases of the image of `θ` for the
functional `τ`, and the kernel of `θ` is contained in that of `ρ`. -/
theorem intertwine (θ ρ : F →ₐ[K] A) (w w' : ι → F) (τ : A →ₗ[K] K)
    (hker : ∀ x, θ x = 0 → ρ x = 0)
    (hw : ∀ x, θ x = ∑ k, τ (θ (w' k * x)) • θ (w k))
    (hw' : ∀ x, θ x = ∑ k, τ (θ (x * w k)) • θ (w' k)) (x : F) :
    ρ x * twist θ ρ w w' = twist θ ρ w w' * θ x := by
  have hρ (y : F) : ρ y = ∑ k, τ (θ (w' k * y)) • ρ (w k) := by
    have h := hker (y - ∑ k, τ (θ (w' k * y)) • w k) (by
      simp only [map_sub, map_sum, map_smul, ← hw, sub_self])
    simpa only [map_sub, map_sum, map_smul, sub_eq_zero] using h
  calc ρ x * twist θ ρ w w' = ∑ i, ρ (x * w i) * θ (w' i) := by
        rw [twist, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [map_mul, mul_assoc]
    _ = ∑ i, ∑ k, τ (θ (w' k * (x * w i))) • (ρ (w k) * θ (w' i)) :=
        Finset.sum_congr rfl fun i _ => by
          rw [hρ (x * w i), Finset.sum_mul]
          exact Finset.sum_congr rfl fun k _ => smul_mul_assoc _ _ _
    _ = ∑ k, ρ (w k) * θ (w' k * x) := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [hw' (w' k * x), Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [mul_smul_comm, mul_assoc]
    _ = twist θ ρ w w' * θ x := by
        rw [twist, Finset.sum_mul]
        exact Finset.sum_congr rfl fun k _ => by rw [map_mul, mul_assoc]

end Algebra

end QOU.KohnoBCD.Intertwiner
