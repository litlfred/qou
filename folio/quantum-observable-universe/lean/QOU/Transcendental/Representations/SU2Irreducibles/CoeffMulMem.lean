import QOU.Transcendental.Representations.SU2Irreducibles.CoeffMem

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `coeff_mul_mem`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `coeff_mul_mem`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

/-- A product of matrix coefficients is a sum of matrix coefficients: Clebsch–Gordan. -/
lemma coeff_mul_mem (m n l l' v v') : h.coeff m l v * h.coeff n l' v' ∈ h.coeffs := by
  obtain ⟨Φ, hΦ⟩ := (clebsch_gordan (K := ℂ) m n).1
  set L : Module.Dual ℂ ((Fin (m + 1) → ℂ) ⊗[ℂ] (Fin (n + 1) → ℂ)) :=
    LinearMap.mul' ℂ ℂ ∘ₗ TensorProduct.map l l' with hL
  set y := Φ.symm (v ⊗ₜ v') with hy
  have : h.coeff m l v * h.coeff n l' v' = ∑ k : Fin (min m n + 1),
      h.coeff (m + n - 2 * k.val) 
        (L ∘ₗ Φ.toLinearMap ∘ₗ
          LinearMap.single ℂ (fun k : Fin (min m n + 1) => Fin (m + n - 2 * k.val + 1) → ℂ) k) (y k) := by
    ext x
    have h1 : L ((repV m).tprod (repV n) (q x) (v ⊗ₜ v')) =
        l (repV m (q x) v) * l' (repV n (q x) v') := by simp [hL]
    have h2 : (v ⊗ₜ[ℂ] v') = Φ y := (Φ.apply_symm_apply _).symm
    rw [ContinuousMap.mul_apply, ContinuousMap.sum_apply]
    change l _ * l' _ = _
    rw [← h1, h2, ← hΦ]
    change (L ∘ₗ Φ.toLinearMap) _ = _
    rw [← Finset.univ_sum_single (Integrates.repPi _ (q x) y), map_sum]
    rfl
  rw [this]
  exact Submodule.sum_mem _ fun k _ => h.coeff_mem _ _ _

end IsSU2

end QOU.SU2
