import QOU.Transcendental.InformationTheory.BraidDensity.SpecialUnitary.MemSU

/-!
# Cl le SU

Commutators have determinant one, and this passes to the closure.

One step of `SpecialUnitary.lean`.

Archimedean step: T3 `Cl_le_SU`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory
open scoped commutatorElement

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- The determinant of a block as a homomorphism. -/
noncomputable def detHom (n : ℕ) (c : V) : unitary (Lev B.toData n) →* ℂ where
  toFun g := LinearMap.det (toAlg B.toData n g c)
  map_one' := by
    show LinearMap.det (toAlg B.toData n 1 c) = 1
    rw [map_one]; exact LinearMap.det_id
  map_mul' g h := by
    show LinearMap.det (toAlg B.toData n (g * h : Lev B.toData n) c) = _
    rw [map_mul, Pi.mul_apply, map_mul]

/-- Commutators have determinant one, and this passes to the closure. -/
theorem Cl_le_SU (n : ℕ) : Cl B n ≤ SU B n := by
  have hcont : ∀ c, Continuous (detHom B n c) := by
    intro c
    let ev : Lev B.toData n → EuclideanSpace ℂ (P B.toData n c) →L[ℂ]
      EuclideanSpace ℂ (P B.toData n c) := fun x => x c
    have h1 : Continuous ev := continuous_apply (A := fun c =>
      EuclideanSpace ℂ (P B.toData n c) →L[ℂ] EuclideanSpace ℂ (P B.toData n c)) c
    have h2 : (detHom B n c : unitary (Lev B.toData n) → ℂ) = fun g : unitary (Lev B.toData n) => (ev g).det :=
      funext fun g => LinearMap.det_conj (ev g).toLinearMap (WithLp.linearEquiv 2 ℂ (P B.toData n c → ℂ))
    rw [h2]
    exact (ContinuousLinearMap.continuous_det.comp h1).comp continuous_subtype_val
  refine Subgroup.topologicalClosure_minimal _ ?_ ?_
  · refine Subgroup.commutator_le.2 fun x _ y _ c => ?_
    show detHom B n c ⁅x, y⁆ = 1
    have hi : ∀ z, detHom B n c z * detHom B n c z⁻¹ = 1 := fun z => by
      rw [← map_mul, mul_inv_cancel, map_one]
    rw [commutatorElement_def, map_mul, map_mul, map_mul]
    linear_combination hi x * (detHom B n c y * detHom B n c y⁻¹) + hi y
  · have : (SU B n : Set (unitary (Lev B.toData n))) = ⋂ c, {g | detHom B n c g = 1} := by
      ext g; simp [mem_SU, detHom]
    rw [this]
    exact isClosed_iInter fun c => isClosed_eq (hcont c) continuous_const

end QOU.PathTower
