import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
import Mathlib.RingTheory.Localization.Integer
import Mathlib.RingTheory.Localization.Module
import MathlibExt.IntegerGroup

/-!
# The stabiliser of the integral lattice

Let `K` be the ring of fractions of a commutative ring `R`.  The automorphisms of `K^N` that
preserve the lattice `R^N` form the group `GL_N(R)`, and the elements of a double coset of this
group have a common denominator.

* `GeneralLinear.unitOf_mem`: an automorphism that preserves the lattice belongs to `GL_N(R)`.
* `GeneralLinear.exists_denominator_mul`: the common denominator.
-/

namespace MathlibExt.GeneralLinear

open scoped nonZeroDivisors

variable {R K : Type} [CommRing R] [CommRing K] [Algebra R K] {N : ℕ}

variable (R K N) in
/-- The lattice `R^N` in `K^N`. -/
def ringLattice : Submodule R (Fin N → K) :=
  LinearMap.range ((Algebra.linearMap R K).compLeft (Fin N))

theorem mem_ringLattice {v : Fin N → K} :
    v ∈ ringLattice R K N ↔ ∃ w : Fin N → R, v = fun i => algebraMap R K (w i) :=
  ⟨fun ⟨w, h⟩ => ⟨w, h.symm⟩, fun ⟨w, h⟩ => ⟨w, h.symm⟩⟩

theorem mem_integralEnd {x : (Fin N → K) →ₗ[K] Fin N → K} :
    x ∈ integralEnd R K (Fin N) ↔ ∀ v ∈ ringLattice R K N, x v ∈ ringLattice R K N := by
  constructor
  · intro h v hv
    obtain ⟨w, rfl⟩ := mem_ringLattice.1 hv
    exact mem_ringLattice.2 (h w)
  · exact fun h w => mem_ringLattice.1 (h _ (mem_ringLattice.2 ⟨w, rfl⟩))

theorem algebraMap_mul_smul (m m' : R) (v : Fin N → K) :
    algebraMap R K (m * m') • v = m • algebraMap R K m' • v := by
  rw [map_mul, mul_smul, algebraMap_smul]

variable [IsFractionRing R K]

/-- The unit of an automorphism over the ring `R`. -/
noncomputable def unitOf (γ : (Fin N → K) ≃ₗ[R] (Fin N → K)) : GLK K (Fin N) :=
  (LinearMap.GeneralLinearGroup.generalLinearEquiv K (Fin N → K)).symm
    (γ.extendScalarsOfIsLocalization R⁰ K)

theorem unitOf_apply (γ : (Fin N → K) ≃ₗ[R] (Fin N → K)) (v : Fin N → K) :
    (unitOf γ : (Fin N → K) →ₗ[K] Fin N → K) v = γ v := rfl

theorem unitOf_inv_apply (γ : (Fin N → K) ≃ₗ[R] (Fin N → K)) (v : Fin N → K) :
    (↑(unitOf γ)⁻¹ : (Fin N → K) →ₗ[K] Fin N → K) v = γ.symm v := rfl

theorem unitOf_mem {γ : (Fin N → K) ≃ₗ[R] (Fin N → K)}
    (h : (ringLattice R K N).map (γ : (Fin N → K) →ₗ[R] (Fin N → K)) = ringLattice R K N) :
    unitOf γ ∈ (integralEnd R K (Fin N)).units := by
  refine Submonoid.mem_units_iff _ _ |>.2 ⟨mem_integralEnd.2 fun v hv => ?_,
    mem_integralEnd.2 fun v hv => ?_⟩
  · rw [unitOf_apply, ← h]
    exact Submodule.mem_map_of_mem hv
  · rw [← h] at hv
    obtain ⟨w, hw, rfl⟩ := hv
    rw [unitOf_inv_apply]
    exact (γ.symm_apply_apply w).symm ▸ hw

/-- A linear map of `K^N` has a common denominator. -/
theorem exists_denominator (x : (Fin N → K) →ₗ[K] Fin N → K) :
    ∃ m ∈ R⁰, ∀ v ∈ ringLattice R K N, algebraMap R K m • x v ∈ ringLattice R K N := by
  obtain ⟨m, hm⟩ := IsLocalization.exist_integer_multiples_of_finite R⁰
    fun p : Fin N × Fin N => x (Pi.single p.1 1) p.2
  refine ⟨m, m.2, fun v hv => ?_⟩
  obtain ⟨w, rfl⟩ := mem_ringLattice.1 hv
  choose y hy using hm
  have h₁ (k : Fin N) : algebraMap R K m • x (Pi.single k 1) ∈ ringLattice R K N :=
    mem_ringLattice.2 ⟨fun l => y (k, l), funext fun l =>
      (algebraMap_smul K (m : R) (x (Pi.single k 1) l)).trans (hy (k, l)).symm⟩
  have h₂ : (fun i => algebraMap R K (w i)) = ∑ k, (w k) • (Pi.single k 1 : Fin N → K) := by
    funext i
    rw [Finset.sum_apply, Finset.sum_eq_single i]
    · rw [Pi.smul_apply, Pi.single_eq_same, Algebra.smul_def, mul_one]
    · intro k _ hk
      rw [Pi.smul_apply, Pi.single_eq_of_ne hk.symm, smul_zero]
    · exact fun h => absurd (Finset.mem_univ i) h
  rw [h₂, map_sum, Finset.smul_sum]
  refine Submodule.sum_mem _ fun k _ => ?_
  have h₃ : algebraMap R K m • x (w k • (Pi.single k 1 : Fin N → K)) =
      w k • algebraMap R K m • x (Pi.single k 1) := by
    rw [LinearMap.map_smul_of_tower, smul_comm]
  rw [h₃]
  exact Submodule.smul_mem _ _ (h₁ k)

/-- A common denominator of the elements of a double coset of `GL_N(𝓞)`. -/
theorem exists_denominator_mul (a b : GLK K (Fin N)) : ∃ m ∈ R⁰,
    ∀ g ∈ (integralEnd R K (Fin N)).units, ∀ v ∈ ringLattice R K N,
      algebraMap R K m • (↑(a * g * b) : (Fin N → K) →ₗ[K] Fin N → K) v ∈ ringLattice R K N := by
  obtain ⟨m, hm, h⟩ := exists_denominator (R := R) (a : (Fin N → K) →ₗ[K] Fin N → K)
  obtain ⟨m', hm', h'⟩ := exists_denominator (R := R) (b : (Fin N → K) →ₗ[K] Fin N → K)
  refine ⟨m * m', mul_mem hm hm', fun g hg v hv => ?_⟩
  have h₁ := h _ (mem_integralEnd.1 (Submonoid.mem_units_iff _ _ |>.1 hg).1 _ (h' v hv))
  have h₂ : algebraMap R K (m * m') • (↑(a * g * b) : (Fin N → K) →ₗ[K] Fin N → K) v =
      algebraMap R K m • (a : (Fin N → K) →ₗ[K] Fin N → K) ((g : (Fin N → K) →ₗ[K] Fin N → K)
        (algebraMap R K m' • (b : (Fin N → K) →ₗ[K] Fin N → K) v)) := by
    rw [map_smul, map_smul, map_mul, mul_smul]
    rfl
  rw [h₂]
  exact h₁

end MathlibExt.GeneralLinear
