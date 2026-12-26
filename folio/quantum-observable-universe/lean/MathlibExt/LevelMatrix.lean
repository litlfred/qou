import Mathlib.LinearAlgebra.Matrix.ToLin
import MathlibExt.NerveProduct
import MathlibExt.StableRankStability
import MathlibExt.StableGLBaseChange

/-!
# The matrices of the groups `GL_N(R)` in `GL(R)`

* `KTheory.levelMatrix`: the matrix of an element of `GL_N(R)`, as a subgroup of `GL(R)`.
* `KTheory.levelMatrix_inclusion`: the matrix in `GL_{N+M}(R)` is the block sum with a unit matrix.
* `KTheory.levelMul`: the block sum `GL_N(R) × GL_N(R) → GL_{2N}(R)` on the even and the odd indices, the
  restriction of the product of `KTheory.stableBlocks`.
* `KTheory.levelMatrix_mul`: its matrix.
-/

namespace KTheory

open Matrix

variable {R : Type*} [CommRing R] {N : ℕ}

/-- The matrix of an element of `GL_N(R)`. -/
noncomputable def levelMatrix (g : levelGL R N) : Matrix (Fin N) (Fin N) R :=
  LinearMap.toMatrix' (levelGLEquiv R N g : (Fin N → R) →ₗ[R] Fin N → R)

theorem levelMatrix_apply (g : levelGL R N) (i j : Fin N) :
    levelMatrix g i j = ((g : (StableEnd R)ˣ) : StableEnd R) (Finsupp.single (j : ℕ) 1) i := by
  rw [levelMatrix, LinearMap.toMatrix'_apply]
  refine (levelGLEquiv_apply g _ i).trans ?_
  rw [show (fun j' => if j' = j then (1 : R) else 0) = Pi.single j 1 from
    funext fun l => (Pi.single_apply j 1 l).symm, levelIncl_single]

/-- The basis vectors of index `≥ N` are fixed. -/
theorem levelGL_apply_single_of_le {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R N) {j : ℕ} (hj : N ≤ j) :
    (g : StableEnd R) (Finsupp.single j 1) = Finsupp.single j 1 := by
  have h₀ : (proj (Finset.range N) : StableEnd R) (Finsupp.single j 1) = 0 := Finsupp.ext fun i => by
    rw [proj_apply_eq_ite]
    split_ifs with hi
    · exact Finsupp.single_eq_of_ne (ne_of_lt ((Finset.mem_range.1 hi).trans_le hj))
    · rfl
  have h := LinearMap.congr_fun hg.2 (Finsupp.single j (1 : R))
  rw [Module.End.mul_apply, h₀, map_zero] at h
  exact sub_eq_zero.1 h.symm

/-- **The matrix in a larger group** is the block sum with a unit matrix. -/
theorem levelMatrix_inclusion {M : ℕ} (h : levelGL R N ≤ levelGL R (N + M)) (g : levelGL R N) :
    levelMatrix (Subgroup.inclusion h g) =
      (fromBlocks (levelMatrix g) 0 0 1).submatrix finSumFinEquiv.symm finSumFinEquiv.symm := by
  ext i j
  obtain ⟨i, rfl⟩ := finSumFinEquiv.surjective i
  obtain ⟨j, rfl⟩ := finSumFinEquiv.surjective j
  rw [levelMatrix_apply, submatrix_apply, Equiv.symm_apply_apply, Equiv.symm_apply_apply]
  change ((g : (StableEnd R)ˣ) : StableEnd R) _ _ = _
  rcases i with i | i <;> rcases j with j | j
  · rw [fromBlocks_apply₁₁, levelMatrix_apply]
    rfl
  · rw [fromBlocks_apply₁₂, levelGL_apply_single_of_le g.2 (by simp)]
    exact Finsupp.single_eq_of_ne (by simp; omega)
  · rw [fromBlocks_apply₂₁, levelGL_apply_of_le g.2 (by simp) _]
    exact Finsupp.single_eq_of_ne (by simp; omega)
  · rw [fromBlocks_apply₂₂, levelGL_apply_single_of_le g.2 (by simp)]
    simp [Finsupp.single_apply, Matrix.one_apply, Fin.ext_iff, eq_comm]

/-- The even and the odd indices. -/
noncomputable def evenOddEquiv (N : ℕ) : Fin N ⊕ Fin N ≃ Fin (N + N) :=
  Equiv.ofBijective (Sum.elim (fun i => ⟨2 * i, by omega⟩) fun i => ⟨2 * i + 1, by omega⟩) <| by
    refine (Fintype.bijective_iff_injective_and_card _).2 ⟨?_, by simp⟩
    rintro (i | i) (j | j) h <;> simp [Fin.ext_iff] at h ⊢ <;> omega

variable {e : ℕ → ℕ} (he : Function.Injective e)

theorem push_apply_single (x : StableEnd R) (j : ℕ) :
    push he x (Finsupp.single (e j) 1) = blockIn R e (x (Finsupp.single j 1)) := by
  have h : blockOut R e he (Finsupp.single (e j) 1) = Finsupp.single j 1 :=
    (congrArg _ (Finsupp.mapDomain_single (f := e)).symm).trans
      (LinearMap.congr_fun (blockOut_mul_blockIn he) (Finsupp.single j 1))
  rw [push_apply, LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, h,
    LinearMap.sub_apply, map_sub, Module.End.one_apply, Module.End.one_apply]
  rw [show blockIn R e (Finsupp.single j 1) = Finsupp.single (e j) 1 from Finsupp.mapDomain_single]
  exact add_sub_cancel _ _

theorem push_apply_blockIn {e' : ℕ → ℕ} (h : ∀ i j, e i ≠ e' j) (x : StableEnd R) (v : ℕ →₀ R) :
    push he x (blockIn R e' v) = blockIn R e' v := by
  have h₁ := LinearMap.congr_fun (blockOut_mul_blockIn_of_disjoint (R := R) he h) v
  rw [push_apply, LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply,
    show blockOut R e he (blockIn R e' v) = 0 from h₁, map_zero, map_zero, add_zero]
  rfl

theorem pushGL_mem_levelGL {M : ℕ} (hM : ∀ i < N, e i < M) {g : stableGL R}
    (hg : (g : (StableEnd R)ˣ) ∈ levelGL R N) : (pushGL he g : (StableEnd R)ˣ) ∈ levelGL R M := by
  obtain ⟨c, hc⟩ := sub_one_eq_sum hg
  have h : ((pushGL he g : (StableEnd R)ˣ) : StableEnd R) - 1 =
      ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N, matUnit (e i) (e j) (c i j) := by
    refine (congrArg (· - 1) (push_eq_sum he hc)).trans (add_sub_cancel_left _ _)
  refine ⟨?_, ?_⟩
  · rw [h, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ =>
      proj_mul_matUnit (Finset.mem_range.2 (hM i (Finset.mem_range.1 hi))) _ _
  · rw [h, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun j hj =>
      matUnit_mul_proj (Finset.mem_range.2 (hM j (Finset.mem_range.1 hj))) _ _

/-- The block sum of the groups `GL_N(R)`. -/
noncomputable def levelMul (N : ℕ) : levelGL R N × levelGL R N →* levelGL R (N + N) :=
  (((stableGL R).subtype.comp (stableBlocks R).mul).comp
    ((Subgroup.inclusion (levelGL_le_stableGL R N)).prodMap
      (Subgroup.inclusion (levelGL_le_stableGL R N)))).codRestrict _ fun x =>
    mul_mem (pushGL_mem_levelGL _ (fun i hi => by simp [evenOdd]; omega) x.1.2)
      (pushGL_mem_levelGL _ (fun i hi => by simp [evenOdd]; omega) x.2.2)

theorem levelMul_apply (x : levelGL R N × levelGL R N) (v : ℕ →₀ R) :
    ((levelMul N x : (StableEnd R)ˣ) : StableEnd R) v =
      push (injective_block injective_evenOdd 0) (x.1 : (StableEnd R)ˣ)
        (push (injective_block injective_evenOdd 1) (x.2 : (StableEnd R)ˣ) v) := rfl

/-- **The matrix of a block sum.** -/
theorem levelMatrix_mul (x : levelGL R N × levelGL R N) : levelMatrix (levelMul N x) =
    (fromBlocks (levelMatrix x.1) 0 0 (levelMatrix x.2)).submatrix (evenOddEquiv N).symm
      (evenOddEquiv N).symm := by
  have h₀ : ∀ i j, evenOdd 0 i ≠ evenOdd 1 j := fun i j => by simp [evenOdd]; omega
  have h₁ : ∀ i j, evenOdd 1 i ≠ evenOdd 0 j := fun i j => by simp [evenOdd]; omega
  have hin (k : Fin 2) (v : ℕ →₀ R) (i : ℕ) : blockIn R (evenOdd k) v (evenOdd k i) = v i :=
    Finsupp.mapDomain_apply (injective_block injective_evenOdd k) v i
  have hin' {k l : Fin 2} (h : ∀ i j, evenOdd k i ≠ evenOdd l j) (v : ℕ →₀ R) (i : ℕ) :
      blockIn R (evenOdd l) v (evenOdd k i) = 0 :=
    Finsupp.mapDomain_notin_range v _ fun ⟨j, hj⟩ => h i j hj.symm
  have hs (k : Fin 2) (j : ℕ) : (Finsupp.single (evenOdd k j) 1 : ℕ →₀ R) =
      blockIn R (evenOdd k) (Finsupp.single j 1) := Finsupp.mapDomain_single.symm
  have hl (j : ℕ) : ((levelMul N x : (StableEnd R)ˣ) : StableEnd R) (Finsupp.single (evenOdd 0 j) 1) =
      blockIn R (evenOdd 0) (((x.1 : (StableEnd R)ˣ) : StableEnd R) (Finsupp.single j 1)) := by
    rw [levelMul_apply, hs, push_apply_blockIn _ h₁, ← hs, push_apply_single]
  have hr (j : ℕ) : ((levelMul N x : (StableEnd R)ˣ) : StableEnd R) (Finsupp.single (evenOdd 1 j) 1) =
      blockIn R (evenOdd 1) (((x.2 : (StableEnd R)ˣ) : StableEnd R) (Finsupp.single j 1)) := by
    rw [levelMul_apply, push_apply_single, push_apply_blockIn _ h₀]
  ext i j
  obtain ⟨i, rfl⟩ := (evenOddEquiv N).surjective i
  obtain ⟨j, rfl⟩ := (evenOddEquiv N).surjective j
  rw [levelMatrix_apply, submatrix_apply, Equiv.symm_apply_apply, Equiv.symm_apply_apply]
  rcases i with i | i <;> rcases j with j | j
  · refine (DFunLike.congr_fun (hl j) (evenOdd 0 i)).trans ?_
    rw [hin, fromBlocks_apply₁₁, levelMatrix_apply]
  · refine (DFunLike.congr_fun (hr j) (evenOdd 0 i)).trans ?_
    rw [hin' h₀, fromBlocks_apply₁₂, zero_apply]
  · refine (DFunLike.congr_fun (hl j) (evenOdd 1 i)).trans ?_
    rw [hin' h₁, fromBlocks_apply₂₁, zero_apply]
  · refine (DFunLike.congr_fun (hr j) (evenOdd 1 i)).trans ?_
    rw [hin, fromBlocks_apply₂₂, levelMatrix_apply]

end KTheory
