import MathlibExt.LatticeSiegelGram
import Mathlib.LinearAlgebra.Determinant

/-!
# Reduction by elements of determinant one

The reduction theorem moves every frame into a Siegel set by a change of basis in `GL_n(ℤ)`.
Changing the sign of the first vector of the new frame keeps it in the Siegel set, so the change
of basis can be taken in `SL_n(ℤ)`: `exists_det_one_isSiegel`.
-/

namespace LatticeReduction

open Finset
open LinearMap (BilinForm)

variable {K V : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K]
  [AddCommGroup V] [Module K V] {B : BilinForm K V} (hB : PosDef B) {n : ℕ}

omit [Archimedean K] in
/-- The frame `∑_j g(e_i)_j b_j` obtained from `b` by an integral change of basis `g` is again
linearly independent. -/
theorem linearIndependent_equiv_frame {b : Fin n → V} (hb : LinearIndependent K b)
    (g : (Fin n → ℤ) ≃ₗ[ℤ] (Fin n → ℤ)) :
    LinearIndependent K fun i => ∑ j, g (Pi.single i 1) j • b j := by
  refine linearIndependent_of_smul hb one_ne_zero fun p => ?_
  set L := Fintype.linearCombination ℤ b
  have hL (x : Fin n → ℤ) : L x = ∑ j, x j • b j := Fintype.linearCombination_apply ℤ b x
  have hx (x : Fin n → ℤ) : x = ∑ l, x l • Pi.single l 1 := by
    ext k; simp [Finset.sum_apply, Pi.single_apply]
  set z := g.symm (Pi.single p 1)
  have h1 : b p = ∑ l, z l • L (g (Pi.single l 1)) :=
    calc b p = L (Pi.single p 1) := by simp [hL, Pi.single_apply]
      _ = L (g (∑ l, z l • Pi.single l 1)) := by rw [← hx, g.apply_symm_apply]
      _ = _ := by rw [map_sum, map_sum]; simp_rw [map_zsmul]
  rw [one_smul, h1]
  refine Submodule.sum_mem _ fun l _ => zsmul_mem ?_ _
  rw [hL]
  exact Submodule.subset_span (Set.mem_range_self l)

include hB in
/-- **Reduction theorem for `SL_n(ℤ)`.** Every frame is moved into the Siegel set with constants
`t ≥ 4/3` and `u ≥ 1/2` by an integral change of basis of determinant one. -/
theorem exists_det_one_isSiegel {t u : K} (hu : 1 ≤ 2 * u) (ht : 4 ≤ 3 * t) {b : Fin n → V}
    (hb : LinearIndependent K b) :
    ∃ g : (Fin n → ℤ) ≃ₗ[ℤ] (Fin n → ℤ), LinearMap.det (g : (Fin n → ℤ) →ₗ[ℤ] Fin n → ℤ) = 1 ∧
      IsSiegel B t u fun i => ∑ j, g (Pi.single i 1) j • b j := by
  obtain ⟨g, hg⟩ := exists_equiv_isSiegel hB hu ht hb
  rcases Int.isUnit_iff.mp (LinearEquiv.isUnit_det' g) with h | h
  · exact ⟨g, h, hg⟩
  cases n with
  | zero =>
    exact absurd (h.symm.trans (LinearMap.det_eq_one_of_subsingleton _)) (by decide)
  | succ m =>
    set s : Fin (m + 1) → ℤ := fun i => if i = 0 then -1 else 1
    have hs (i : Fin (m + 1)) : s i * s i = 1 := by simp only [s]; split_ifs <;> rfl
    set σl : (Fin (m + 1) → ℤ) →ₗ[ℤ] Fin (m + 1) → ℤ :=
      LinearMap.pi fun i => (s i • LinearMap.id).comp (LinearMap.proj i)
    have hσ (x : Fin (m + 1) → ℤ) : σl (σl x) = x := by
      funext i; simp [σl, ← mul_assoc, hs]
    set σ := LinearEquiv.ofInvolutive σl hσ
    have hσs (i : Fin (m + 1)) : σ (Pi.single i 1) = s i • Pi.single i 1 := by
      funext k
      simp only [σ, LinearEquiv.coe_ofInvolutive, σl, LinearMap.pi_apply, LinearMap.comp_apply,
        LinearMap.proj_apply, LinearMap.smul_apply, LinearMap.id_apply, Pi.smul_apply,
        Pi.single_apply, smul_eq_mul]
      split_ifs with hk
      · subst hk; simp
      · simp [Pi.single_apply, hk]
    have hdet : LinearMap.det σl = -1 := by
      have : LinearMap.det σl = ∏ i, LinearMap.det (s i • LinearMap.id : ℤ →ₗ[ℤ] ℤ) :=
        LinearMap.det_pi _
      rw [this]
      simp only [LinearMap.det_smul, LinearMap.det_id, Module.finrank_self, pow_one, mul_one]
      rw [Fin.prod_univ_succ]
      simp [s]
    refine ⟨σ.trans g, ?_, ?_⟩
    · rw [LinearEquiv.coe_trans, LinearMap.det_comp, h]
      change -1 * LinearMap.det σl = 1
      rw [hdet]; rfl
    · have hli := linearIndependent_equiv_frame hb g
      have e : (fun i => ∑ j, (σ.trans g) (Pi.single i 1) j • b j) =
          fun i => (s i : K) • ∑ j, g (Pi.single i 1) j • b j := by
        funext i
        rw [LinearEquiv.trans_apply, hσs, map_zsmul, Finset.smul_sum]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Pi.smul_apply, smul_eq_mul, mul_smul, Int.cast_smul_eq_zsmul]
      rw [e]
      exact (isSiegel_sign hB hli fun i => by rw [← Int.cast_mul, hs, Int.cast_one]).mpr hg

end LatticeReduction
