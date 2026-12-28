import MathlibExt.QMat.GlAction

/-!
# The actions on the rows and on the columns commute

`row_col_comm`: the actions of `U_q(𝔤𝔩)` on the rows and on the columns of a quantum matrix commute.

*Proof.* Let `C` be the set of functions on which all elements of the two algebras commute. On `1`
and on the entries it is enough to check the generators (`comm_of_gen`). If `x` and `y` are in `C`,
so is `x y`, because both actions pass to products by their coproducts. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.4.
-/

set_option autoImplicit false

namespace QMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

variable (hq : q * qi = 1)

/-- On a stable submodule it is enough to check the generators. -/
theorem comm_of_gen (W : Submodule R (Alg R q qi I J))
    (hr : ∀ x, ∀ w ∈ W, rowAct I J hq (UqGl.gen q qi x) w ∈ W)
    (hc : ∀ y, ∀ w ∈ W, colAct I J hq (UqGl.gen q qi y) w ∈ W)
    (h : ∀ x y, ∀ w ∈ W, rowAct I J hq (UqGl.gen q qi x) (colAct I J hq (UqGl.gen q qi y) w) =
      colAct I J hq (UqGl.gen q qi y) (rowAct I J hq (UqGl.gen q qi x) w))
    (u : UqGl R q qi I) (v : UqGl R q qi J) {w : Alg R q qi I J} (hw : w ∈ W) :
    rowAct I J hq u (colAct I J hq v w) = colAct I J hq v (rowAct I J hq u w) := by
  have h1 : ∀ u : UqGl R q qi I, (∀ w ∈ W, rowAct I J hq u w ∈ W) ∧
      ∀ y, ∀ w ∈ W, rowAct I J hq u (colAct I J hq (UqGl.gen q qi y) w) =
        colAct I J hq (UqGl.gen q qi y) (rowAct I J hq u w) := by
    let S : Subalgebra R (UqGl R q qi I) :=
      { carrier := {u | (∀ w ∈ W, rowAct I J hq u w ∈ W) ∧
          ∀ y, ∀ w ∈ W, rowAct I J hq u (colAct I J hq (UqGl.gen q qi y) w) =
            colAct I J hq (UqGl.gen q qi y) (rowAct I J hq u w)}
        mul_mem' := fun {a b} ha hb => ⟨fun w hw => by
            rw [map_mul]; exact ha.1 _ (hb.1 _ hw), fun y w hw => by
            rw [map_mul, Module.End.mul_apply, hb.2 y w hw, ha.2 y _ (hb.1 w hw)]; rfl⟩
        add_mem' := fun {a b} ha hb => ⟨fun w hw => by
            rw [map_add]; exact W.add_mem (ha.1 _ hw) (hb.1 _ hw), fun y w hw => by
            rw [map_add, LinearMap.add_apply, hb.2 y w hw, ha.2 y w hw, LinearMap.add_apply,
                map_add]⟩
        algebraMap_mem' := fun r => ⟨fun w hw => by
            rw [AlgHom.commutes, Module.algebraMap_end_apply]; exact W.smul_mem r hw, fun y w _ =>
                by
            rw [AlgHom.commutes, Module.algebraMap_end_apply, Module.algebraMap_end_apply,
              map_smul]⟩ }
    exact UqGl.mem_of_gen S fun x => ⟨hr x, h x⟩
  have h2 : ∀ v : UqGl R q qi J, (∀ w ∈ W, colAct I J hq v w ∈ W) ∧
      ∀ u, ∀ w ∈ W, rowAct I J hq u (colAct I J hq v w) =
        colAct I J hq v (rowAct I J hq u w) := by
    let S : Subalgebra R (UqGl R q qi J) :=
      { carrier := {v | (∀ w ∈ W, colAct I J hq v w ∈ W) ∧
          ∀ u, ∀ w ∈ W, rowAct I J hq u (colAct I J hq v w) =
            colAct I J hq v (rowAct I J hq u w)}
        mul_mem' := fun {a b} ha hb => ⟨fun w hw => by
            rw [map_mul]; exact ha.1 _ (hb.1 _ hw), fun u w hw => by
            rw [map_mul, Module.End.mul_apply, ha.2 u _ (hb.1 w hw), hb.2 u w hw]; rfl⟩
        add_mem' := fun {a b} ha hb => ⟨fun w hw => by
            rw [map_add]; exact W.add_mem (ha.1 _ hw) (hb.1 _ hw), fun u w hw => by
            rw [map_add, LinearMap.add_apply, map_add, hb.2 u w hw, ha.2 u w hw]; rfl⟩
        algebraMap_mem' := fun r => ⟨fun w hw => by
            rw [AlgHom.commutes, Module.algebraMap_end_apply]; exact W.smul_mem r hw, fun u w _ =>
                by
            rw [AlgHom.commutes, Module.algebraMap_end_apply, Module.algebraMap_end_apply,
              map_smul]⟩ }
    exact UqGl.mem_of_gen S fun y => ⟨hc y, fun u => (h1 u).2 y⟩
  exact (h2 v).2 u w hw

/-- A generator multiplies `1` by a scalar. -/
theorem rowOp_one_smul (x : GlGen I) : ∃ c : R, rowOp (q := q) (qi := qi) R J hq x 1 = c • 1 := by
  rw [rowOp_one]
  cases x
  exacts [⟨1, (one_smul _ _).symm⟩, ⟨1, (one_smul _ _).symm⟩, ⟨0, (zero_smul _ _).symm⟩,
    ⟨0, (zero_smul _ _).symm⟩, ⟨0, (zero_smul _ _).symm⟩]

/-- A generator maps an entry to a multiple of an entry of the same column; the row and the factor
do not depend on the column. -/
theorem rowOp_X (x : GlGen I) (i : I) : ∃ (c : R) (i' : I), ∀ j : J,
    rowOp (q := q) (qi := qi) R J hq x (X R q qi i j) = c • X R q qi i' j := by
  cases x with
  | k c => exact ⟨_, i, fun j => rowOp_k_X hq c i j⟩
  | k' c => exact ⟨_, i, fun j => rowOp_k'_X hq c i j⟩
  | d c =>
    refine ⟨if i = c then 1 else 0, i, fun j => ?_⟩
    rw [rowOp_d_X]; split_ifs
    exacts [(one_smul _ _).symm, (zero_smul _ _).symm]
  | e a =>
    refine ⟨if i = a.1.2 then 1 else 0, a.1.1, fun j => ?_⟩
    rw [rowOp_e_X]; split_ifs
    exacts [(one_smul _ _).symm, (zero_smul _ _).symm]
  | f a =>
    refine ⟨if i = a.1.1 then 1 else 0, a.1.2, fun j => ?_⟩
    rw [rowOp_f_X]; split_ifs
    exacts [(one_smul _ _).symm, (zero_smul _ _).symm]

theorem colAct_X (y : GlGen J) (j : J) : ∃ (c : R) (j' : J), ∀ i : I,
    colAct I J hq (UqGl.gen q qi y) (X R q qi i j) = c • X R q qi i j' := by
  obtain ⟨c, j', h⟩ := rowOp_X (R := R) (q := q) (qi := qi) (J := I) hq y j
  refine ⟨c, j', fun i => ?_⟩
  rw [colAct_apply, transpose_X, rowAct_gen, h, map_smul, transpose_symm_X]

/-- **The two actions commute.** -/
theorem row_col_comm (u : UqGl R q qi I) (v : UqGl R q qi J) (z : Alg R q qi I J) :
    rowAct I J hq u (colAct I J hq v z) = colAct I J hq v (rowAct I J hq u z) := by
  revert u v
  refine induction (R := R) (q := q) (qi := qi) (p := fun z => ∀ u v,
    rowAct I J hq u (colAct I J hq v z) = colAct I J hq v (rowAct I J hq u z)) ?_ ?_ ?_ ?_ z
  · intro u v
    have hr : ∀ x, ∃ c : R, rowAct I J hq (UqGl.gen q qi x) 1 = c • 1 := fun x => by
      rw [rowAct_gen]; exact rowOp_one_smul hq x
    have hc : ∀ y, ∃ c : R, colAct I J hq (UqGl.gen q qi y) 1 = c • 1 := fun y => by
      obtain ⟨c, h⟩ := rowOp_one_smul (R := R) (q := q) (qi := qi) (J := I) hq y
      exact ⟨c, by rw [colAct_apply, map_one, rowAct_gen, h, map_smul, map_one]⟩
    refine comm_of_gen hq (Submodule.span R {1}) ?_ ?_ ?_ u v (Submodule.mem_span_singleton_self _)
    · intro x w hw
      obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hw
      obtain ⟨c, h⟩ := hr x
      rw [map_smul, h]
      exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _))
    · intro x w hw
      obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hw
      obtain ⟨c, h⟩ := hc x
      rw [map_smul, h]
      exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _))
    · intro x y w hw
      obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hw
      obtain ⟨c, h⟩ := hr x
      obtain ⟨d, h'⟩ := hc y
      simp only [map_smul, h, h', smul_comm c d]
  · intro c a h u v; simp only [map_smul, h]
  · intro a b ha hb u v; simp only [map_add, ha, hb]
  · intro i j a ha u v
    have hX : ∀ u v, rowAct I J hq u (colAct I J hq v (X R q qi i j)) =
        colAct I J hq v (rowAct I J hq u (X R q qi i j)) := fun u v => by
      refine comm_of_gen hq (Submodule.span R (Set.range fun p : I × J =>
          X R q qi p.1 p.2)) ?_ ?_ ?_
        u v (Submodule.subset_span ⟨(i, j), rfl⟩)
      · intro x w hw
        induction hw using Submodule.span_induction with
        | mem w hw =>
          obtain ⟨⟨i, j⟩, rfl⟩ := hw
          obtain ⟨c, i', h⟩ := rowOp_X (R := R) (q := q) (qi := qi) (J := J) hq x i
          rw [rowAct_gen, h]
          exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨(i', j), rfl⟩)
        | zero => rw [map_zero]; exact Submodule.zero_mem _
        | add a b _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
        | smul r a _ ha => rw [map_smul]; exact Submodule.smul_mem _ _ ha
      · intro y w hw
        induction hw using Submodule.span_induction with
        | mem w hw =>
          obtain ⟨⟨i, j⟩, rfl⟩ := hw
          obtain ⟨c, j', h⟩ := colAct_X (R := R) (q := q) (qi := qi) (I := I) hq y j
          rw [h]
          exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨(i, j'), rfl⟩)
        | zero => rw [map_zero]; exact Submodule.zero_mem _
        | add a b _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
        | smul r a _ ha => rw [map_smul]; exact Submodule.smul_mem _ _ ha
      · intro x y w hw
        induction hw using Submodule.span_induction with
        | mem w hw =>
          obtain ⟨⟨i, j⟩, rfl⟩ := hw
          obtain ⟨c, i', h⟩ := rowOp_X (R := R) (q := q) (qi := qi) (J := J) hq x i
          obtain ⟨d, j', h'⟩ := colAct_X (R := R) (q := q) (qi := qi) (I := I) hq y j
          simp only [rowAct_gen, h, h', map_smul, smul_comm c d]
        | zero => simp only [map_zero]
        | add a b _ _ ha hb => simp only [map_add, ha, hb]
        | smul r a _ ha => simp only [map_smul, ha]
    have h1 := rowAct_mul (J := J) hq u
    have h2 := colAct_mul (I := I) hq v
    rw [← LinearMap.mul'_apply (R := R), h2, h1, h1, h2]
    congr 1
    generalize UqGl.comul hq u = U
    generalize UqGl.comul hq v = V
    induction U using TensorProduct.induction_on with
    | zero => simp only [map_zero, LinearMap.zero_apply]
    | add U U' h h' => simp only [map_add, LinearMap.add_apply, h, h']
    | tmul u u' =>
      induction V using TensorProduct.induction_on with
      | zero => simp only [map_zero, LinearMap.zero_apply]
      | add V V' h h' => simp only [map_add, LinearMap.add_apply, h, h']
      | tmul v v' => rw [colAct₂_tmul, rowAct₂_tmul, rowAct₂_tmul, colAct₂_tmul, hX, ha]

end QMat
