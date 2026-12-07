/-
Copyright (c) 2026 QOU contributors.
-/
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.StdBasis

/-!
# A unitriangular family is a basis, over any commutative ring

Let `P : M →ₗ[R] (ι → R)` be an injective "coefficient map" with `ι` finite, and let
`Y : ι → M` be a family whose coefficient matrix `P (Y A) B` is **unitriangular** for a rank
function `rk : ι → ℕ`: the diagonal entries `P (Y A) A` are units, and an off-diagonal entry
`P (Y A) B` is nonzero only if `rk B < rk A`. Then `Y` is linearly independent and spans `M`,
so `M` is free with basis `Y`.

This is the dimension-free replacement for "a spanning family whose size is the dimension is
a basis": it needs no field, no rank and no determinant, only the elimination that a
triangular matrix with unit diagonal permits. It is the linear-algebra half of the
Dipper–James / Du standard-basis argument over a commutative ring.
-/

namespace Module.Basis

open Finset

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]

section Coeff

variable (Z : ι → (ι → R)) (rk : ι → ℕ)
  (hdiag : ∀ A, IsUnit (Z A A)) (htri : ∀ A B, B ≠ A → Z A B ≠ 0 → rk B < rk A)
include hdiag htri

/-- Every standard basis vector lies in the span of a unitriangular family. -/
theorem unitriangular_single_mem_span (B : ι) : (Pi.single B (1 : R) : ι → R) ∈ Submodule.span R (Set.range Z) := by
  induction hB : rk B using Nat.strong_induction_on generalizing B with
  | _ k ih =>
  obtain ⟨u, hu⟩ := hdiag B
  -- `Z B = (Z B B) e_B + Σ_{C ≠ B} (Z B C) e_C`, and every such `C` has smaller rank
  have hsplit : Z B = Z B B • (Pi.single B (1 : R) : ι → R)
      + ∑ C ∈ univ.erase B, Z B C • (Pi.single C (1 : R) : ι → R) := by
    rw [Finset.add_sum_erase univ (fun C => Z B C • (Pi.single C (1 : R) : ι → R)) (mem_univ B)]
    funext x
    simp [Finset.sum_apply, Pi.single_apply]
  have hrest : ∑ C ∈ univ.erase B, Z B C • (Pi.single C (1 : R) : ι → R)
      ∈ Submodule.span R (Set.range Z) := by
    refine Submodule.sum_mem _ fun C hC => ?_
    by_cases hz : Z B C = 0
    · rw [hz, zero_smul]; exact Submodule.zero_mem _
    · exact Submodule.smul_mem _ _
        (ih _ (hB ▸ htri B C (Finset.ne_of_mem_erase hC) hz) C rfl)
  have hZ : Z B ∈ Submodule.span R (Set.range Z) := Submodule.subset_span ⟨B, rfl⟩
  have hlead : Z B B • (Pi.single B (1 : R) : ι → R) ∈ Submodule.span R (Set.range Z) := by
    have key : Z B B • (Pi.single B (1 : R) : ι → R)
        = Z B - ∑ C ∈ univ.erase B, Z B C • (Pi.single C (1 : R) : ι → R) := by
      rw [eq_sub_iff_add_eq, ← hsplit]
    rw [key]
    exact Submodule.sub_mem _ hZ hrest
  have := Submodule.smul_mem _ (↑u⁻¹ : R) hlead
  rwa [smul_smul, ← hu, Units.inv_mul, one_smul] at this

theorem unitriangular_span_eq_top : Submodule.span R (Set.range Z) = ⊤ := by
  refine eq_top_iff.2 fun v _ => ?_
  have hv : v = ∑ B, v B • (Pi.single B (1 : R) : ι → R) := by
    funext x; simp [Finset.sum_apply, Pi.single_apply]
  rw [hv]
  exact Submodule.sum_mem _ fun B _ =>
    Submodule.smul_mem _ _ (unitriangular_single_mem_span Z rk hdiag htri B)

theorem unitriangular_linearIndependent : LinearIndependent R Z := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hc
  by_contra hne
  push_neg at hne
  -- a nonzero coefficient of maximal rank
  set S := univ.filter fun A => c A ≠ 0 with hS
  have hSne : S.Nonempty := by obtain ⟨A, hA⟩ := hne; exact ⟨A, by simp [hS, hA]⟩
  obtain ⟨A, hAS, hmax⟩ := S.exists_max_image rk hSne
  have hcA : c A ≠ 0 := by simpa [hS] using hAS
  have hev := congrFun hc A
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hev
  rw [← Finset.add_sum_erase _ _ (mem_univ A)] at hev
  have hzero : ∑ A' ∈ univ.erase A, c A' * Z A' A = 0 := by
    refine Finset.sum_eq_zero fun A' hA' => ?_
    by_cases hc' : c A' = 0
    · rw [hc', zero_mul]
    · by_contra hz
      have hz' : Z A' A ≠ 0 := right_ne_zero_of_mul hz
      have hlt := htri A' A (Finset.ne_of_mem_erase hA').symm hz'
      have := hmax A' (by simp [hS, hc'])
      omega
  rw [hzero, add_zero] at hev
  exact hcA ((hdiag A).mul_left_eq_zero.1 hev)

end Coeff

/-- **A unitriangular family is a basis.** If the coefficient map `P` is injective and the
coefficients of `Y` are unitriangular for `rk`, then `Y` is linearly independent and spans. -/
theorem linearIndependent_and_span_of_triangular (P : M →ₗ[R] (ι → R))
    (hP : Function.Injective P) (Y : ι → M) (rk : ι → ℕ)
    (hdiag : ∀ A, IsUnit (P (Y A) A)) (htri : ∀ A B, B ≠ A → P (Y A) B ≠ 0 → rk B < rk A) :
    LinearIndependent R Y ∧ Submodule.span R (Set.range Y) = ⊤ := by
  have hli := unitriangular_linearIndependent (fun A => P (Y A)) rk hdiag htri
  have hsp := unitriangular_span_eq_top (fun A => P (Y A)) rk hdiag htri
  refine ⟨LinearIndependent.of_comp P hli, ?_⟩
  refine eq_top_iff.2 fun x _ => ?_
  have hx : P x ∈ Submodule.span R (Set.range fun A => P (Y A)) := hsp ▸ Submodule.mem_top
  rw [show (Set.range fun A => P (Y A)) = P '' Set.range Y by
    ext v; simp [Set.mem_image]] at hx
  rw [← Submodule.map_span] at hx
  obtain ⟨y, hy, hyx⟩ := hx
  rwa [← hP hyx]

/-- The basis given by a unitriangular family. -/
noncomputable def basisOfTriangular (P : M →ₗ[R] (ι → R))
    (hP : Function.Injective P) (Y : ι → M) (rk : ι → ℕ)
    (hdiag : ∀ A, IsUnit (P (Y A) A)) (htri : ∀ A B, B ≠ A → P (Y A) B ≠ 0 → rk B < rk A) :
    Module.Basis ι R M :=
  Module.Basis.mk (linearIndependent_and_span_of_triangular P hP Y rk hdiag htri).1
    (linearIndependent_and_span_of_triangular P hP Y rk hdiag htri).2.ge

end Module.Basis
