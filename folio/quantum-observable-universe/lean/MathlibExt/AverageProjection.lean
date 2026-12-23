import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Module.BigOperators

/-!
# Averaging a projection over a finite group

Let a finite group `G` act on a module `V` over a commutative ring in which `|G|` is invertible, and let `K ⊆ V` be a stable submodule. If `e` maps `V` to `K` and is
the identity on `K`, then so does the average of the operators `g e g⁻¹`, and the average commutes with `G` (`average_commute`).

* **`exists_commuting`**: if moreover `e` commutes with operators `a_i` that commute with `G`, then some map onto `K`, the identity on `K`, commutes with `G` and with the `a_i`.

Base ring: any commutative ring in which `|G|` is invertible.
-/

set_option autoImplicit false

namespace AverageProjection

variable {R V G I : Type*} [CommRing R] [AddCommGroup V] [Module R V] [Group G] [Fintype G]

theorem exists_commuting (u : Rˣ) (hu : (u : R) = Fintype.card G) (ρ : G →* Module.End R V) (a : I → Module.End R V) (ha : ∀ g i, Commute (ρ g) (a i))
    (K : Submodule R V) (hK : ∀ g, ∀ v ∈ K, ρ g v ∈ K) (e : Module.End R V) (hea : ∀ i, Commute e (a i)) (he : ∀ v, e v ∈ K) (he' : ∀ v ∈ K, e v = v) :
    ∃ c : Module.End R V, (∀ i, Commute c (a i)) ∧ (∀ g, Commute c (ρ g)) ∧ (∀ v, c v ∈ K) ∧ ∀ v ∈ K, c v = v := by
  have hinv : ∀ (g : G) v, ρ g (ρ g⁻¹ v) = v := fun g v => by rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]
  refine ⟨((u⁻¹ : Rˣ) : R) • ∑ g, ρ g * e * ρ g⁻¹, fun i => ?_, fun h => ?_, fun v => ?_, fun v hv => ?_⟩
  · exact (Commute.sum_left _ _ _ fun g _ => ((ha g i).mul_left (hea i)).mul_left (ha _ i)).smul_left _
  · refine Commute.smul_left ?_ _
    rw [commute_iff_eq, Finset.sum_mul, Finset.mul_sum]
    refine Fintype.sum_equiv (Equiv.mulLeft h⁻¹) _ _ fun g => ?_
    simp only [Equiv.coe_mulLeft, mul_inv_rev, inv_inv]
    rw [← mul_assoc, ← mul_assoc, ← map_mul ρ h, mul_inv_cancel_left, mul_assoc _ (ρ g⁻¹), ← map_mul]
  · rw [LinearMap.smul_apply, LinearMap.sum_apply]
    exact K.smul_mem _ (K.sum_mem fun g _ => hK g _ (he _))
  · rw [LinearMap.smul_apply, LinearMap.sum_apply, Finset.sum_congr rfl fun g _ => show (ρ g * e * ρ g⁻¹) v = v from
      (congrArg (ρ g) (he' _ (hK g⁻¹ v hv))).trans (hinv g v), Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul R, ← hu, smul_smul,
      u.inv_mul, one_smul]

end AverageProjection
