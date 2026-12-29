import MathlibExt.NerveProduct
import MathlibExt.StableRankStability
import MathlibExt.StableGLBaseChange

/-!
# Block sums in the groups `GL_N(R)`

Let `e` be a bijection from the disjoint union of two finite sets to a third one. Two vectors `v` and
`w` give a vector `v ⊕ w` with the coordinates of `v` and of `w` in the places given by `e`
(`KTheory.blockVec`).

* `KTheory.levelGLEquiv_inclusion_blockVec`: an element `g` of `GL_N(R)`, seen in `GL_{N+M}(R)`, maps
  `v ⊕ w` to `g v ⊕ w`.
* `KTheory.levelMul`: the block sum `GL_N(R) × GL_N(R) → GL_{2N}(R)` on the even and the odd indices, the
  restriction of the product of `KTheory.stableBlocks`.
* `KTheory.levelGLEquiv_mul_blockVec`: the block sum of `g` and `h` maps `v ⊕ w` to `g v ⊕ h w`.
-/

namespace KTheory

section BlockVec

variable {κ κ₁ κ₂ X : Type*} (e : κ₁ ⊕ κ₂ ≃ κ)

/-- The vector with the coordinates of `v` and `w` in the places given by `e`. -/
def blockVec (v : κ₁ → X) (w : κ₂ → X) : κ → X := Sum.elim v w ∘ e.symm

@[simp] theorem blockVec_inl (v : κ₁ → X) (w : κ₂ → X) (i : κ₁) : blockVec e v w (e (.inl i)) = v i := by
  simp [blockVec]

@[simp] theorem blockVec_inr (v : κ₁ → X) (w : κ₂ → X) (i : κ₂) : blockVec e v w (e (.inr i)) = w i := by
  simp [blockVec]

theorem blockVec_ext {u u' : κ → X} (h₁ : ∀ i, u (e (.inl i)) = u' (e (.inl i)))
    (h₂ : ∀ i, u (e (.inr i)) = u' (e (.inr i))) : u = u' := funext fun k => by
  obtain ⟨k | k, rfl⟩ := e.surjective k
  exacts [h₁ k, h₂ k]

/-- Every vector is a block vector. -/
theorem blockVec_comp (u : κ → X) : blockVec e (fun i => u (e (.inl i))) (fun i => u (e (.inr i))) = u :=
  blockVec_ext e (by simp) (by simp)

end BlockVec

variable {R : Type*} [CommRing R] {N : ℕ}

theorem levelIncl_blockVec {N₁ N₂ : ℕ} (e : Fin N₁ ⊕ Fin N₂ ≃ Fin N) (v : Fin N₁ → R) (w : Fin N₂ → R) :
    levelIncl R N (blockVec e v w) = ∑ i, Finsupp.single (e (.inl i) : ℕ) (v i) +
      ∑ i, Finsupp.single (e (.inr i) : ℕ) (w i) := by
  rw [levelIncl_apply, ← e.sum_comp, Fintype.sum_sum_type]
  simp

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

/-- **An element of `GL_N(R)` in a larger group** acts on the first block. -/
theorem levelGLEquiv_inclusion_blockVec {M : ℕ} (h : levelGL R N ≤ levelGL R (N + M))
    (g : levelGL R N) (v : Fin N → R) (w : Fin M → R) :
    (levelGLEquiv R (N + M) (Subgroup.inclusion h g)).val
      (blockVec finSumFinEquiv v w) =
        blockVec finSumFinEquiv ((levelGLEquiv R N g).val v) w := by
  have hw : ((g : (StableEnd R)ˣ) : StableEnd R) (∑ i : Fin M, Finsupp.single (N + (i : ℕ)) (w i)) =
      ∑ i : Fin M, Finsupp.single (N + (i : ℕ)) (w i) := by
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← mul_one (w i), ← smul_eq_mul, ← Finsupp.smul_single, map_smul,
      levelGL_apply_single_of_le g.2 (Nat.le_add_right _ _)]
  have h₁ (i : Fin (N + M)) : (levelGLEquiv R (N + M) (Subgroup.inclusion h g)).val (blockVec finSumFinEquiv v w) i =
        ((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R N v) i +
          (∑ i : Fin M, Finsupp.single (N + (i : ℕ)) (w i)) i := by
    refine (levelGLEquiv_apply _ _ i).trans ?_
    rw [levelIncl_blockVec]
    change ((g : (StableEnd R)ˣ) : StableEnd R) (_ + ∑ i : Fin M, Finsupp.single (N + (i : ℕ)) (w i)) _ = _
    rw [map_add, hw, levelIncl_apply]
    rfl
  refine blockVec_ext finSumFinEquiv (fun i => ?_) fun i => ?_
  · rw [h₁, blockVec_inl, Finsupp.finset_sum_apply, Finset.sum_eq_zero fun j _ =>
      Finsupp.single_eq_of_ne (by simp; omega), add_zero]
    exact (levelGLEquiv_apply g v i).symm
  · rw [h₁, blockVec_inr, levelGL_apply_of_le g.2 (by simp), levelIncl_apply, Finsupp.finset_sum_apply,
      Finset.sum_eq_zero fun j _ => Finsupp.single_eq_of_ne (by simp; omega), zero_add,
      Finsupp.finset_sum_apply, Finset.sum_eq_single i]
    · simp
    · exact fun j _ hj => Finsupp.single_eq_of_ne (by simpa [Fin.ext_iff] using hj.symm)
    · exact fun h => (h (Finset.mem_univ _)).elim

/-- The even and the odd indices. -/
noncomputable def evenOddEquiv (N : ℕ) : Fin N ⊕ Fin N ≃ Fin (N + N) :=
  Equiv.ofBijective (Sum.elim (fun i => ⟨2 * i, by omega⟩) fun i => ⟨2 * i + 1, by omega⟩) <| by
    refine (Fintype.bijective_iff_injective_and_card _).2 ⟨?_, by simp⟩
    rintro (i | i) (j | j) h <;> simp [Fin.ext_iff] at h ⊢ <;> omega

variable {e : ℕ → ℕ} (he : Function.Injective e)

theorem push_apply_blockIn_self (x : StableEnd R) (v : ℕ →₀ R) :
    push he x (blockIn R e v) = blockIn R e (x v) := by
  have h : blockOut R e he (blockIn R e v) = v := LinearMap.congr_fun (blockOut_mul_blockIn he) v
  rw [push_apply, LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, h,
    LinearMap.sub_apply, map_sub, Module.End.one_apply, Module.End.one_apply]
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

/-- **The block sum** acts on both blocks. -/
theorem levelGLEquiv_mul_blockVec (x : levelGL R N × levelGL R N) (v w : Fin N → R) :
    (levelGLEquiv R (N + N) (levelMul N x)).val (blockVec (evenOddEquiv N) v w) =
      blockVec (evenOddEquiv N) ((levelGLEquiv R N x.1).val v)
        ((levelGLEquiv R N x.2).val w) := by
  have h₀ : ∀ i j, evenOdd 0 i ≠ evenOdd 1 j := fun i j => by simp [evenOdd]; omega
  have h₁ : ∀ i j, evenOdd 1 i ≠ evenOdd 0 j := fun i j => by simp [evenOdd]; omega
  have hin (k : Fin 2) (v : ℕ →₀ R) (i : ℕ) : blockIn R (evenOdd k) v (evenOdd k i) = v i :=
    Finsupp.mapDomain_apply_of_injective (injective_block injective_evenOdd k) v i
  have hin' {k l : Fin 2} (h : ∀ i j, evenOdd k i ≠ evenOdd l j) (v : ℕ →₀ R) (i : ℕ) :
      blockIn R (evenOdd l) v (evenOdd k i) = 0 :=
    Finsupp.mapDomain_notin_range v _ fun ⟨j, hj⟩ => h i j hj.symm
  have hs (k : Fin 2) (v : Fin N → R) : blockIn R (evenOdd k) (levelIncl R N v) =
      ∑ i : Fin N, Finsupp.single (evenOdd k i) (v i) := by
    rw [levelIncl_apply, map_sum]
    exact Finset.sum_congr rfl fun i _ => Finsupp.mapDomain_single
  have hv : levelIncl R (N + N) (blockVec (evenOddEquiv N) v w) =
      blockIn R (evenOdd 0) (levelIncl R N v) + blockIn R (evenOdd 1) (levelIncl R N w) := by
    rw [levelIncl_blockVec, hs, hs]
    rfl
  have hx : ((levelMul N x : (StableEnd R)ˣ) : StableEnd R)
      (levelIncl R (N + N) (blockVec (evenOddEquiv N) v w)) =
        blockIn R (evenOdd 0) (((x.1 : (StableEnd R)ˣ) : StableEnd R) (levelIncl R N v)) +
          blockIn R (evenOdd 1) (((x.2 : (StableEnd R)ˣ) : StableEnd R) (levelIncl R N w)) := by
    rw [levelMul_apply, hv, map_add, map_add, push_apply_blockIn _ h₁, push_apply_blockIn_self,
      push_apply_blockIn_self, push_apply_blockIn _ h₀]
  refine blockVec_ext (evenOddEquiv N) (fun i => ?_) fun i => ?_
  · refine (levelGLEquiv_apply _ _ _).trans ((DFunLike.congr_fun hx (evenOdd 0 i)).trans ?_)
    rw [Finsupp.add_apply, hin, hin' h₀, add_zero, blockVec_inl]
    exact (levelGLEquiv_apply _ _ _).symm
  · refine (levelGLEquiv_apply _ _ _).trans ((DFunLike.congr_fun hx (evenOdd 1 i)).trans ?_)
    rw [Finsupp.add_apply, hin, hin' h₁, zero_add, blockVec_inr]
    exact (levelGLEquiv_apply _ _ _).symm

end KTheory
