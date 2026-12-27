import CompactQuantumMetrics.OqSLTorusWeights
import MathlibExt.EigenvectorSum

/-!
# Left-invariant operators on `O_q(SL_n)` and matrix coefficients

A linear operator `Δ` on `O_q(SL_n)` is **left-invariant** if it commutes with the left coaction,
which is the coproduct. Such an operator sends the matrix coefficient `(c, d)` of `V^{⊗m}` to a
combination of the coefficients `(c, e)` with the same row (`map_strandProd`). So each row is a
stable submodule with finitely many generators.

Suppose that `Δ` also preserves the weights of a circle that acts on the right
(`InvariantOperator`). Then a matrix coefficient in which every column label is the same extreme
label is an eigenvector (`apply_const`), and on `O_q(SL_2)` the operator sends `x₀₀ x₁₁` to a
combination of itself and a constant (`apply_antiparallel`). Both hold over every commutative ring, without a spectral theorem.

If a polynomial with roots whose differences are units kills a matrix coefficient, the coefficient
is a sum of eigenvectors in the same row and of the same weight
(`InvariantOperator.exists_eigenvector_sum`).
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

open Finset TensorProduct

variable {R : Type*} [CommRing R] {q : Rˣ} {n m : ℕ}

theorem comul_strandProd (c d : Fin m → Fin n) :
    Coalgebra.comul (R := R) (strandProd R q c d) =
      ∑ e : Fin m → Fin n, strandProd R q c e ⊗ₜ[R] strandProd R q e d := by
  induction m with
  | zero => simp [strandProd, Algebra.TensorProduct.one_def]
  | succ m ih =>
    have h : ∀ c d : Fin (m + 1) → Fin n, strandProd R q c d =
        slx R q n (c 0) (d 0) * strandProd R q (Fin.tail c) (Fin.tail d) := fun c d => by
      rw [strandProd, List.ofFn_succ, List.prod_cons]; rfl
    rw [h, Bialgebra.comul_mul, sl_comul_x, ih, sum_mul_sum, ← sum_product',
      ← (Fin.consEquiv fun _ => Fin n).sum_comp]
    refine sum_congr rfl fun p _ => ?_
    rw [Algebra.TensorProduct.tmul_mul_tmul, h c, h _ d]
    rfl

theorem counit_strandProd (c d : Fin m → Fin n) :
    Coalgebra.counit (R := R) (strandProd R q c d) = if c = d then 1 else 0 := by
  rw [strandProd, ← Bialgebra.counitAlgHom_apply, map_list_prod, List.map_ofFn]
  simp only [Function.comp_def, Bialgebra.counitAlgHom_apply, sl_counit_x]
  split_ifs with h
  · subst h; simp [List.ofFn_const]
  · obtain ⟨k, hk⟩ := Function.ne_iff.1 h
    exact List.prod_eq_zero (List.mem_ofFn.2 ⟨k, if_neg hk⟩)

/-- An operator that commutes with the left coaction. -/
def IsLeftInvariant (Δ : OqSL R q n →ₗ[R] OqSL R q n) : Prop :=
  ∀ a, Coalgebra.comul (R := R) (Δ a) = Δ.lTensor _ (Coalgebra.comul a)

/-- **A left-invariant operator keeps the row of a matrix coefficient.** -/
theorem map_strandProd {Δ : OqSL R q n →ₗ[R] OqSL R q n} (hΔ : IsLeftInvariant Δ)
    (c d : Fin m → Fin n) : Δ (strandProd R q c d) =
      ∑ e : Fin m → Fin n, Coalgebra.counit (R := R) (Δ (strandProd R q e d)) •
        strandProd R q c e := by
  have h := congrArg (TensorProduct.rid R _) (Coalgebra.lTensor_counit_comul (R := R)
    (Δ (strandProd R q c d)))
  rw [TensorProduct.rid_tmul, one_smul, hΔ, comul_strandProd] at h
  rw [← h]
  simp only [map_sum, LinearMap.lTensor_tmul, TensorProduct.rid_tmul]

/-- An operator that commutes with the left coaction and preserves the weights of the circle that
acts by `κ` on the right. -/
structure InvariantOperator (R : Type*) [CommRing R] (q : Rˣ) {n : ℕ} (κ : Fin n → ℤ)
    (hκ : ∑ i, κ i = 0) where
  /-- The operator. -/
  toFun : OqSL R q n →ₗ[R] OqSL R q n
  /-- It commutes with the left coaction. -/
  left : IsLeftInvariant toFun
  /-- It preserves the right weights. -/
  weight : ∀ w, ∀ a ∈ torusWeight R q 0 κ (by simp) hκ w,
    toFun a ∈ torusWeight R q 0 κ (by simp) hκ w

variable {κ : Fin n → ℤ} {hκ : ∑ i, κ i = 0}

/-- An element of weight `w` that is a sum of homogeneous elements is the sum of those of weight
`w`. -/
theorem eq_sum_of_mem {ρ : Fin n → ℤ} {hρ : ∑ i, ρ i = 0} {ι : Type*} (s : Finset ι)
    (g : ι → OqSL R q n) (v : ι → ℤ) (hg : ∀ i, g i ∈ torusWeight R q ρ κ hρ hκ (v i)) {w : ℤ}
    (h : ∑ i ∈ s, g i ∈ torusWeight R q ρ κ hρ hκ w) :
    ∑ i ∈ s, g i = ∑ i ∈ s, if v i = w then g i else 0 := by
  have h1 : GradedRing.proj (torusWeight R q ρ κ hρ hκ) w (∑ i ∈ s, g i) = ∑ i ∈ s, g i := by
    rw [GradedRing.proj_apply, DirectSum.decompose_of_mem_same _ h]
  rw [← h1, map_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [GradedRing.proj_apply]
  split_ifs with hi
  · rw [DirectSum.decompose_of_mem_same _ (hi ▸ hg i)]
  · rw [DirectSum.decompose_of_mem_ne _ (hg i) hi]

/-- The action on a matrix coefficient keeps the row, and the weight of the column. -/
theorem InvariantOperator.apply_strandProd (Δ : InvariantOperator R q κ hκ) (c d : Fin m → Fin n) :
    Δ.toFun (strandProd R q c d) = ∑ e : Fin m → Fin n, if ∑ k, κ (e k) = ∑ k, κ (d k) then
      Coalgebra.counit (R := R) (Δ.toFun (strandProd R q e d)) • strandProd R q c e else 0 := by
  have hm : ∀ (r : R) (e : Fin m → Fin n), r • strandProd R q c e ∈
      torusWeight R q 0 κ (by simp) hκ (∑ k, κ (e k)) := fun r e => by
    simpa using smul_strandProd_mem (R := R) (q := q) (ρ := 0) (κ := κ) (hρ := by simp)
      (hκ := hκ) r c e
  have h := Δ.weight _ _ (by simpa using hm 1 d)
  rw [map_strandProd Δ.left] at h ⊢
  exact eq_sum_of_mem _ _ _ (fun e => hm _ e) h

/-- **An extreme matrix coefficient is an eigenvector** of every invariant operator. -/
theorem InvariantOperator.apply_const (Δ : InvariantOperator R q κ hκ) (c d : Fin m → Fin n)
    (hd : ∀ e : Fin m → Fin n, ∑ k, κ (e k) = ∑ k, κ (d k) → e = d) :
    Δ.toFun (strandProd R q c d) =
      Coalgebra.counit (R := R) (Δ.toFun (strandProd R q d d)) • strandProd R q c d := by
  rw [Δ.apply_strandProd, sum_eq_single d]
  · rw [if_pos rfl]
  · exact fun e _ he => if_neg fun h => he (hd e h)
  · exact fun h => absurd (mem_univ _) h

/-- A constant is an eigenvector. -/
theorem InvariantOperator.apply_one (Δ : InvariantOperator R q κ hκ) :
    Δ.toFun 1 = Coalgebra.counit (R := R) (Δ.toFun 1) • 1 := by
  have h := Δ.apply_const (m := 0) Fin.elim0 Fin.elim0 fun e _ => Subsingleton.elim _ _
  simpa [strandProd] using h

section Two

variable {κ : Fin 2 → ℤ} {hκ : ∑ i, κ i = 0}

theorem slx_det : slx R q 2 0 0 * slx R q 2 1 1 -
    (q : R) • (slx R q 2 0 1 * slx R q 2 1 0) = 1 := by
  have h := det_slx (R := R) (q := q) (n := 2)
  have hu : (Finset.univ : Finset (Equiv.Perm (Fin 2))) = {1, Equiv.swap 0 1} := by decide
  have h0 : inversions (n := 2) ⇑(1 : Equiv.Perm (Fin 2)) = 0 := by decide
  have h1 : inversions (n := 2) ⇑(Equiv.swap (0 : Fin 2) 1) = 1 := by decide
  rw [det_eq_sum_perm, hu, Finset.sum_pair (by decide), h0, h1] at h
  simpa [sub_eq_add_neg] using h

theorem slx_det' : slx R q 2 1 1 * slx R q 2 0 0 -
    ((q⁻¹ : Rˣ) : R) • (slx R q 2 1 0 * slx R q 2 0 1) = 1 := by
  have h := slx_det (R := R) (q := q)
  have h1 := (isFRT_slx (R := R) (q := q) (n := 2)).diag (i := 0) (k := 1) (j := 0) (l := 1)
    (by decide) (by decide)
  have h2 := (isFRT_slx (R := R) (q := q) (n := 2)).anti (i := 0) (k := 1) (j := 1) (l := 0)
    (by decide) (by decide)
  rw [h1, h2] at h
  rw [← h]; module

/-- **The antiparallel coefficients on `O_q(SL_2)`.** Every invariant operator sends `x₀₀ x₁₁` and
`x₁₁ x₀₀` to a combination of themselves and `1`. -/
theorem InvariantOperator.apply_antiparallel (h0 : κ 0 ≠ κ 1) (Δ : InvariantOperator R q κ hκ)
    (i : Fin 2) : ∃ μ ν : R, Δ.toFun (slx R q 2 i i * slx R q 2 (1 - i) (1 - i)) =
      μ • (slx R q 2 i i * slx R q 2 (1 - i) (1 - i)) + ν • 1 := by
  have hs : ∀ c d : Fin 2 → Fin 2, strandProd R q c d =
      slx R q 2 (c 0) (d 0) * slx R q 2 (c 1) (d 1) := fun c d => by simp [strandProd]
  have h := Δ.apply_strandProd ![i, 1 - i] ![i, 1 - i]
  simp only [hs] at h
  rw [← (finTwoArrowEquiv (Fin 2)).symm.sum_comp, Fintype.sum_prod_type] at h
  have h1 := slx_det (R := R) (q := q)
  have h2 := slx_det' (R := R) (q := q)
  let ε : OqSL R q 2 → R := fun a => Coalgebra.counit (R := R) (Δ.toFun a)
  fin_cases i
  · refine ⟨ε (slx R q 2 0 0 * slx R q 2 1 1) +
        ε (slx R q 2 1 0 * slx R q 2 0 1) * ((q⁻¹ : Rˣ) : R),
      -(ε (slx R q 2 1 0 * slx R q 2 0 1) * ((q⁻¹ : Rˣ) : R)), ?_⟩
    have h3 : slx R q 2 0 1 * slx R q 2 1 0 =
        ((q⁻¹ : Rˣ) : R) • (slx R q 2 0 0 * slx R q 2 1 1 - 1) := by
      rw [← h1, sub_sub_cancel, smul_smul, Units.inv_mul, one_smul]
    simp [Fin.sum_univ_two, h0, h0.symm, h3] at h ⊢
    rw [h, if_pos (add_comm _ _)]; simp only [ε]; module
  · refine ⟨ε (slx R q 2 1 1 * slx R q 2 0 0) + ε (slx R q 2 0 1 * slx R q 2 1 0) * (q : R),
      -(ε (slx R q 2 0 1 * slx R q 2 1 0) * (q : R)), ?_⟩
    have h3 : slx R q 2 1 0 * slx R q 2 0 1 =
        (q : R) • (slx R q 2 1 1 * slx R q 2 0 0 - 1) := by
      rw [← h2, sub_sub_cancel, smul_smul, Units.mul_inv, one_smul]
    simp [Fin.sum_univ_two, h0, h0.symm, h3] at h ⊢
    rw [h, if_pos (add_comm _ _)]; simp only [ε]; module

end Two

section Rows

/-- The combinations of the matrix coefficients in row `c` that have right weight `w`. -/
noncomputable def rowWeight (R : Type*) [CommRing R] (q : Rˣ) (κ : Fin n → ℤ) (hκ : ∑ i, κ i = 0)
    (c : Fin m → Fin n) (w : ℤ) : Submodule R (OqSL R q n) :=
  Submodule.span R (Set.range (strandProd R q c)) ⊓ torusWeight R q 0 κ (by simp) hκ w

/-- In one row, the right weight fixes the weight of the two-sided action. -/
theorem mem_of_rowWeight {ρ κ' : Fin n → ℤ} {hρ : ∑ i, ρ i = 0} {hκ' : ∑ i, κ' i = 0} (s : ℤ)
    (hs : κ' = s • κ) {c : Fin m → Fin n} {w : ℤ} {a : OqSL R q n}
    (ha : a ∈ rowWeight R q κ hκ c w) :
    a ∈ torusWeight R q ρ κ' hρ hκ' (∑ k, ρ (c k) + s * w) := by
  obtain ⟨h1, h2⟩ := ha
  obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun R).1 h1
  rw [eq_sum_of_mem _ _ (fun e => ∑ k, κ (e k)) (fun e => by
    simpa using smul_strandProd_mem (R := R) (q := q) (ρ := 0) (κ := κ) (hρ := by simp)
      (hκ := hκ) (f e) c e) h2]
  refine Submodule.sum_mem _ fun e _ => ?_
  split_ifs with h
  · have h3 := smul_strandProd_mem (R := R) (q := q) (hρ := hρ) (hκ := hκ') (f e) c e
    simpa [hs, sum_add_distrib, ← mul_sum, h] using h3
  · exact zero_mem _

theorem InvariantOperator.map_rowWeight (Δ : InvariantOperator R q κ hκ) (c : Fin m → Fin n)
    (w : ℤ) : ∀ a ∈ rowWeight R q κ hκ c w, Δ.toFun a ∈ rowWeight R q κ hκ c w := by
  rintro a ⟨h1, h2⟩
  refine ⟨?_, Δ.weight w a h2⟩
  have h : Submodule.span R (Set.range (strandProd R q c)) ≤
      (Submodule.span R (Set.range (strandProd R q c))).comap Δ.toFun := by
    rw [Submodule.span_le]
    rintro _ ⟨d, rfl⟩
    refine Submodule.mem_comap.2 ?_
    rw [map_strandProd Δ.left]
    exact Submodule.sum_mem _ fun e _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨e, rfl⟩)
  exact h h1

/-- A matrix coefficient lies in the submodule of its row and its weight. -/
theorem mem_rowWeight (c d : Fin m → Fin n) :
    strandProd R q c d ∈ rowWeight R q κ hκ c (∑ k, κ (d k)) :=
  ⟨Submodule.subset_span ⟨d, rfl⟩, by
    simpa using strandProd_mem (R := R) (q := q) (ρ := 0) (hρ := by simp) (hκ := hκ) c d⟩

/-- The product of `Δ - μ` over the scalars `μ` of a list `l` kills `a`. -/
def InvariantOperator.Kills (Δ : InvariantOperator R q κ hκ) (l : List R) (a : OqSL R q n) :
    Prop := LinearMap.killList Δ.toFun l a = 0

/-- **A matrix coefficient is a sum of eigenvectors of the same weight** if the product of `Δ - μ`
over a list of scalars with unit differences kills it. -/
theorem InvariantOperator.exists_eigenvector_sum (Δ : InvariantOperator R q κ hκ) (l : List R)
    (hl : l.Pairwise fun μ ν => IsUnit (ν - μ)) (c d : Fin m → Fin n)
    (h : Δ.Kills l (strandProd R q c d)) :
    ∃ f : Fin l.length → OqSL R q n, strandProd R q c d = ∑ i, f i ∧
      ∀ i, f i ∈ rowWeight R q κ hκ c (∑ k, κ (d k)) ∧ Δ.toFun (f i) = l.get i • f i :=
  LinearMap.exists_eigenvector_sum Δ.toFun _ (Δ.map_rowWeight c _) l hl (mem_rowWeight c d) h

end Rows

end QOU.AlgebraicSubstrate.OqMat
