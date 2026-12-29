import MathlibExt.QMat.GlWeights

/-!
# The row operators satisfy the relations between `E` and `F`, and the Serre relations

* `ef_rowOp`, `ef_ne_rowOp`: the relations of the `E_a` with the `F_b`.
* `ee_rowOp`, `ff_rowOp`: operators for distant neighbours commute.
* `serre_e_rowOp`, `serre_f_rowOp`: the Serre relations.

*Proof.* Each relation is an operator that vanishes at `1` and at the entries. By the coproduct it
has a skew product rule, because the mixed terms cancel (`cop_serre_e` and the lemmas before it). So
it is `0`. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.4.
-/

set_option autoImplicit false

namespace QMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

variable (hq : q * qi = 1)

theorem eee_X {a b c : Adj I} (h : ¬(c.1.1 = b.1.2 ∧ b.1.1 = a.1.2)) (i : I) (j : J) :
    rowOp R J hq (.e a) (rowOp R J hq (.e b) (rowOp R J hq (.e c) (X R q qi i j))) = 0 := by
  rw [rowOp_e_X]
  by_cases h1 : i = c.1.2
  · rw [if_pos h1, rowOp_e_X]
    by_cases h2 : c.1.1 = b.1.2
    · rw [if_pos h2, rowOp_e_X, if_neg fun h3 => h ⟨h2, h3⟩]
    · rw [if_neg h2, map_zero]
  · rw [if_neg h1, map_zero, map_zero]

theorem fff_X {a b c : Adj I} (h : ¬(c.1.2 = b.1.1 ∧ b.1.2 = a.1.1)) (i : I) (j : J) :
    rowOp R J hq (.f a) (rowOp R J hq (.f b) (rowOp R J hq (.f c) (X R q qi i j))) = 0 := by
  rw [rowOp_f_X]
  by_cases h1 : i = c.1.1
  · rw [if_pos h1, rowOp_f_X]
    by_cases h2 : c.1.2 = b.1.1
    · rw [if_pos h2, rowOp_f_X, if_neg fun h3 => h ⟨h2, h3⟩]
    · rw [if_neg h2, map_zero]
  · rw [if_neg h1, map_zero, map_zero]

/-- Two pairs of neighbours do not form a cycle. -/
theorem no_cycle (a b : Adj I) (h1 : a.1.1 = b.1.2) (h2 : b.1.1 = a.1.2) : False :=
  lt_irrefl a.1.1 ((a.2.1.trans_eq h2.symm).trans (b.2.1.trans_eq h1.symm))

theorem serre_apply {M : Type*} [AddCommGroup M] [Module R M] (V W : Module.End R M) (x : M) :
    serre q qi V W x = V (V (W x)) - (q + qi) • V (W (V x)) + W (V (V x)) := rfl

theorem serre_e_rowOp {a b : Adj I} (h : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1) :
    serre q qi (rowOp R J hq (.e a)) (rowOp R J hq (.e b)) = 0 := by
  have hc := Carries.serre (rowOp_mul' (J := J) hq (.e a)) (rowOp_mul' hq (.e b))
  rw [cop_serre_e hq (isWt_genOnR hq) (genOnR_mul_genOnL hq) h] at hc
  rw [gH_genOnR, gH_genOnR, genOnL, genOnL, genOnR, genOnR, ← onL_serre, ← onR_serre, ← map_mul,
      ← map_mul] at hc
  refine Carries.eq_zero (gH (rowOp R J hq) a * gH (rowOp R J hq) a * gH (rowOp R J hq) b) 1
    (by rwa [map_one, one_mul]) ?_ fun i j => ?_
  · have h1 (c : Adj I) : rowOp (q := q) (qi := qi) R J hq (.e c) 1 = 0 := rowOp_one hq (.e c)
    rw [serre_apply, h1, h1, map_zero, map_zero, map_zero, map_zero, smul_zero, sub_zero, add_zero]
  · rw [serre_apply, eee_X hq (fun h => a.2.1.ne h.2), eee_X hq (fun h => no_cycle a b h.1 h.2),
      eee_X hq (fun h => a.2.1.ne h.1), smul_zero, sub_zero, add_zero]

theorem serre_f_rowOp {a b : Adj I} (h : a.1.2 = b.1.1 ∨ b.1.2 = a.1.1) :
    serre q qi (rowOp R J hq (.f a)) (rowOp R J hq (.f b)) = 0 := by
  have hc := Carries.serre (rowOp_mul' (J := J) hq (.f a)) (rowOp_mul' hq (.f b))
  rw [cop_serre_f hq (isWt_genOnL hq) (genOnR_mul_genOnL hq) h] at hc
  rw [gH'_genOnL, gH'_genOnL, genOnL, genOnL, genOnR, genOnR, ← onL_serre, ← onR_serre, ← map_mul,
      ← map_mul] at hc
  refine Carries.eq_zero 1 (gH' (rowOp R J hq) a * gH' (rowOp R J hq) a * gH' (rowOp R J hq) b)
    (by rwa [map_one, mul_one]) ?_ fun i j => ?_
  · have h1 (c : Adj I) : rowOp (q := q) (qi := qi) R J hq (.f c) 1 = 0 := rowOp_one hq (.f c)
    rw [serre_apply, h1, h1, map_zero, map_zero, map_zero, map_zero, smul_zero, sub_zero, add_zero]
  · rw [serre_apply, fff_X hq (fun h => a.2.1.ne' h.2),
      fff_X hq (fun h => no_cycle a b h.2.symm h.1.symm),
      fff_X hq (fun h => a.2.1.ne' h.1), smul_zero, sub_zero, add_zero]

theorem ee_rowOp {a b : Adj I} (h1 : a.1.2 ≠ b.1.1) (h2 : b.1.2 ≠ a.1.1) :
    rowOp (q := q) (qi := qi) R J hq (.e a) * rowOp R J hq (.e b) -
      rowOp R J hq (.e b) * rowOp R J hq (.e a) = 0 := by
  by_cases hab : a = b
  · rw [hab, sub_self]
  have ha := rowOp_mul' (J := J) hq (.e a)
  have hb := rowOp_mul' (J := J) hq (.e b)
  have hc := (Carries.mul ha hb).sub (Carries.mul hb ha)
  rw [cop_ee hq (isWt_genOnR hq) (genOnR_mul_genOnL hq) (hw_far hab h1 h2)] at hc
  simp only [gH_genOnR, genOnL, genOnR, ← onL_sub, ← onR_sub, ← map_mul] at hc
  refine Carries.eq_zero (gH (rowOp R J hq) a * gH (rowOp R J hq) b) 1
    (by rwa [map_one, one_mul]) ?_
    fun i j => ?_
  · simp only [LinearMap.sub_apply, Module.End.mul_apply, rowOp_one, map_zero, sub_zero]
  · simp only [LinearMap.sub_apply, Module.End.mul_apply, rowOp_e_X,
      apply_ite (rowOp R J hq (.e a)), apply_ite (rowOp R J hq (.e b)), map_zero, h1.symm,
      h2.symm, if_false, ite_self, sub_zero]

theorem ff_rowOp {a b : Adj I} (h1 : a.1.2 ≠ b.1.1) (h2 : b.1.2 ≠ a.1.1) :
    rowOp (q := q) (qi := qi) R J hq (.f a) * rowOp R J hq (.f b) -
      rowOp R J hq (.f b) * rowOp R J hq (.f a) = 0 := by
  by_cases hab : a = b
  · rw [hab, sub_self]
  have ha := rowOp_mul' (J := J) hq (.f a)
  have hb := rowOp_mul' (J := J) hq (.f b)
  have hc := (Carries.mul ha hb).sub (Carries.mul hb ha)
  rw [cop_ff hq (isWt_genOnL hq) (genOnR_mul_genOnL hq) (hw_far hab h1 h2)] at hc
  simp only [gH'_genOnL, genOnL, genOnR, ← onL_sub, ← onR_sub, ← map_mul] at hc
  refine Carries.eq_zero 1 (gH' (rowOp R J hq) a * gH' (rowOp R J hq) b)
    (by rwa [map_one, mul_one]) ?_
    fun i j => ?_
  · simp only [LinearMap.sub_apply, Module.End.mul_apply, rowOp_one, map_zero, sub_zero]
  · simp only [LinearMap.sub_apply, Module.End.mul_apply, rowOp_f_X,
      apply_ite (rowOp R J hq (.f a)), apply_ite (rowOp R J hq (.f b)), map_zero, h1, h2,
          if_false, ite_self, sub_zero]

/-- The commutator of `E_a` and `F_b` is carried by its own skew coproduct. -/
theorem carries_ef (a b : Adj I) :
    Carries (rowOp (q := q) (qi := qi) R J hq (.e a) * rowOp R J hq (.f b) -
      rowOp R J hq (.f b) * rowOp R J hq (.e a))
      (onL (rowOp (q := q) (qi := qi) R J hq (.e a) * rowOp R J hq (.f b) -
        rowOp R J hq (.f b) * rowOp R J hq (.e a)) * onR (gH (rowOp R J hq) a) +
      onL (gH' (rowOp R J hq) b) * onR (rowOp R J hq (.e a) * rowOp R J hq (.f b) -
        rowOp R J hq (.f b) * rowOp R J hq (.e a))) := by
  have ha := rowOp_mul' (J := J) hq (.e a)
  have hb := rowOp_mul' (J := J) hq (.f b)
  have hc := (Carries.mul ha hb).sub (Carries.mul hb ha)
  rw [cop_ef hq (isWt_genOnL hq) (isWt_genOnR hq) (genOnR_mul_genOnL hq)] at hc
  simpa only [gH_genOnR, gH'_genOnL, genOnL, genOnR, ← onL_sub, ← onR_sub, ← map_mul] using hc

theorem ef_ne_rowOp {a b : Adj I} (hab : a ≠ b) :
    rowOp (q := q) (qi := qi) R J hq (.e a) * rowOp R J hq (.f b) -
      rowOp R J hq (.f b) * rowOp R J hq (.e a) = 0 := by
  have h3 : a.1.1 ≠ b.1.1 := fun h => hab (Subtype.ext (Prod.ext h (a.2.unique_right (h ▸ b.2))))
  have h4 : a.1.2 ≠ b.1.2 := fun h => hab (Subtype.ext (Prod.ext (a.2.unique_left (h ▸ b.2)) h))
  refine Carries.eq_zero (gH (rowOp R J hq) a) (gH' (rowOp R J hq) b) (carries_ef hq a b) ?_
    fun i j => ?_
  · simp only [LinearMap.sub_apply, Module.End.mul_apply, rowOp_one, map_zero, sub_zero]
  · simp only [LinearMap.sub_apply, Module.End.mul_apply, rowOp_f_X, rowOp_e_X,
      apply_ite (rowOp R J hq (.e a)), apply_ite (rowOp R J hq (.f b)), map_zero, h3, h4.symm,
          if_false, ite_self, sub_zero]

theorem ef_rowOp (a : Adj I) :
    (q - qi) • (rowOp (q := q) (qi := qi) R J hq (.e a) * rowOp R J hq (.f a) -
      rowOp R J hq (.f a) * rowOp R J hq (.e a)) =
      gH (rowOp R J hq) a - gH' (rowOp R J hq) a := by
  have hH : ∀ x y : Alg R q qi I J, gH (rowOp R J hq) a (x * y) =
      gH (rowOp R J hq) a x * gH (rowOp R J hq) a y := fun x y => by
    rw [gH_rowOp]; exact map_mul (scale J _) x y
  have hH' : ∀ x y : Alg R q qi I J, gH' (rowOp R J hq) a (x * y) =
      gH' (rowOp R J hq) a x * gH' (rowOp R J hq) a y := fun x y => by
    rw [gH'_rowOp]; exact map_mul (scale J _) x y
  refine sub_eq_zero.1 (eq_zero_of_skew (gH (rowOp R J hq) a) (gH' (rowOp R J hq) a)
    (fun x y => ?_) ?_ fun i j => ?_)
  · have h := carries_ef hq a a (x ⊗ₜ y)
    rw [LinearMap.mul'_apply] at h
    have h' : _ = (rowOp (q := q) (qi := qi) R J hq (.e a) * rowOp R J hq (.f a) -
        rowOp R J hq (.f a) * rowOp R J hq (.e a)) x * gH (rowOp R J hq) a y +
        gH' (rowOp R J hq) a x * (rowOp R J hq (.e a) * rowOp R J hq (.f a) -
        rowOp R J hq (.f a) * rowOp R J hq (.e a)) y := h
    rw [LinearMap.sub_apply, LinearMap.smul_apply, h', LinearMap.sub_apply (gH _ a), hH, hH']
    simp only [LinearMap.sub_apply, LinearMap.smul_apply]
    simp only [smul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
    abel
  · rw [gH_rowOp, gH'_rowOp]
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, rowOp_one, map_zero,
      smul_zero, AlgHom.toLinearMap_apply, map_one, sub_self]
  · have h := a.2.1.ne
    rw [gH_rowOp, gH'_rowOp]
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, rowOp_f_X,
      rowOp_e_X, apply_ite (rowOp R J hq (.e a)), apply_ite (rowOp R J hq (.f a)), map_zero,
      if_true, AlgHom.toLinearMap_apply, scale_X, wt]
    by_cases h1 : i = a.1.1
    · simp [h1, h, sub_smul]
    · by_cases h2 : i = a.1.2
      · simp [h2, h.symm, sub_smul]
      · simp [h1, h2]

end QMat
