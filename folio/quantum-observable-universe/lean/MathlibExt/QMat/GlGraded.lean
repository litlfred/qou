import MathlibExt.QMat.GlFormulas

/-!
# The homogeneous components of a quantum matrix algebra

`homog d` is the span of the products of `d` entries.

* `homog_eq_span`: the ordered monomials of degree `d` span `homog d`.
* `exists_homogBasis`: they are a basis of `homog d`.
* `rowAct_homog`, `colAct_homog`: both actions preserve `homog d`.

*Proof.* `X_ij ↦ X_ij T` is an algebra map to the polynomials in `T`. It multiplies `homog d` by
`T^d`. So in the expansion of an element of `homog d` in ordered monomials only the degree `d`
occurs. For the actions: the span of the entries is stable, and the coproduct gives the products. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.1, Theorem 5.4.
-/

set_option autoImplicit false

namespace QMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

variable (R q qi I J) in
/-- The span of the entries. -/
noncomputable def entries : Submodule R (Alg R q qi I J) :=
  Submodule.span R (Set.range fun p : I × J => X R q qi p.1 p.2)

variable (R q qi I J) in
/-- The functions of degree `d`: the span of the products of `d` entries. -/
noncomputable def homog (d : ℕ) : Submodule R (Alg R q qi I J) := entries R q qi I J ^ d

theorem X_mem (i : I) (j : J) : X R q qi i j ∈ entries R q qi I J :=
  Submodule.subset_span ⟨(i, j), rfl⟩

/-- Scaling by the degree. -/
noncomputable def degMap : Alg R q qi I J →ₐ[R] Polynomial (Alg R q qi I J) :=
  lift (Y := fun i j => Polynomial.monomial 1 (X R q qi i j)) fun i k j l => by
    simp only [Polynomial.monomial_mul_monomial, Polynomial.smul_monomial, ← map_add]
    exact congrArg _ (isQMat_X i k j l)

theorem degMap_homog (d : ℕ) {x : Alg R q qi I J} (hx : x ∈ homog R q qi I J d) :
    degMap x = Polynomial.monomial d x := by
  have h1 : ∀ x ∈ entries R q qi I J, degMap x = Polynomial.monomial 1 x := fun x hx => by
    induction hx using Submodule.span_induction with
    | mem x hx => obtain ⟨p, rfl⟩ := hx; exact lift_X _ _ _
    | zero => rw [map_zero, map_zero]
    | add x y _ _ hx hy => rw [map_add, map_add, hx, hy]
    | smul r x _ hx => rw [map_smul, hx, Polynomial.smul_monomial]
  induction d generalizing x with
  | zero =>
    obtain ⟨r, rfl⟩ := Submodule.mem_one.1 (by simpa only [homog, pow_zero] using hx)
    rw [AlgHom.commutes, Polynomial.algebraMap_apply]; rfl
  | succ d ih =>
    rw [homog, pow_succ] at hx
    induction hx using Submodule.mul_induction_on' with
    | mem_mul_mem a ha b hb => rw [map_mul, ih ha, h1 b hb, Polynomial.monomial_mul_monomial]
    | add x _ y _ hx hy => rw [map_add, map_add, hx, hy]

variable {k n : ℕ}

theorem prod_mem_homog : ∀ {r : ℕ} (e : Fin r → ℕ) (f : Fin r → Alg R q qi I J),
    (∀ i, f i ∈ homog R q qi _ _ (e i)) → (List.ofFn f).prod ∈ homog R q qi _ _ (∑ i, e i)
  | 0, _, _, _ => by
    rw [List.ofFn_zero, List.prod_nil, Fin.sum_univ_zero, homog, pow_zero]
    exact Submodule.one_le.1 le_rfl
  | _ + 1, e, f, h => by
    rw [List.ofFn_succ, List.prod_cons, Fin.sum_univ_succ, homog, pow_add]
    exact Submodule.mul_mem_mul (h 0) (prod_mem_homog _ _ fun i => h i.succ)

theorem mon_mem (m : Fin n → Fin k → ℕ) : mon m ∈ homog R q qi _ _ (∑ j, ∑ i, m j i) :=
  prod_mem_homog _ _ fun j => prod_mem_homog _ _ fun i => Submodule.pow_mem_pow _ (X_mem i j) _

/-- **The ordered monomials of degree `d` span the component of degree `d`.** -/
theorem homog_eq_span (hq : q * qi = 1) (d : ℕ) : homog R q qi (Fin k) (Fin n) d =
    Submodule.span R (mon '' {m | ∑ j, ∑ i, m j i = d}) := by
  refine le_antisymm (fun x hx => ?_) (Submodule.span_le.2 ?_)
  · obtain ⟨B, hB⟩ := exists_monBasis (R := R) hq k n
    have h1 := degMap_homog d hx
    rw [← B.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
    refine Submodule.sum_mem _ fun m hm => ?_
    by_cases hd : ∑ j, ∑ i, m j i = d
    · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨m, hd, (hB m).symm⟩)
    · refine absurd ?_ (Finsupp.mem_support_iff.1 hm)
      have h2 : ∀ y : Alg R q qi (Fin k) (Fin n),
          B.repr ((degMap y).coeff d) m = 0 := fun y => by
        induction B.mem_span y using Submodule.span_induction with
        | mem y hy =>
          obtain ⟨m', rfl⟩ := hy
          rw [hB, degMap_homog _ (mon_mem m'), Polynomial.coeff_monomial]
          split_ifs with h
          · rw [← hB, B.repr_self, Finsupp.single_apply, if_neg (by rintro rfl; exact hd h)]
          · rw [map_zero, Finsupp.zero_apply]
        | zero => rw [map_zero, Polynomial.coeff_zero, map_zero, Finsupp.zero_apply]
        | add y z _ _ hy hz =>
          rw [map_add, Polynomial.coeff_add, map_add, Finsupp.add_apply, hy, hz, add_zero]
        | smul r y _ hy =>
          rw [map_smul, Polynomial.coeff_smul, map_smul, Finsupp.smul_apply, hy, smul_zero]
      have h3 := h2 x
      rwa [h1, Polynomial.coeff_monomial_same] at h3
  · rintro _ ⟨m, rfl, rfl⟩
    exact mon_mem m

/-- **Parshall–Wang**: the ordered monomials of degree `d` are a basis of the component of
degree `d`.

Cited result: arxiv-math-0009181v3#theorem:5.1 -/
theorem exists_homogBasis (hq : q * qi = 1) (k n d : ℕ) :
    ∃ B : Module.Basis {m : Fin n → Fin k → ℕ // ∑ j, ∑ i, m j i = d} R
      (homog R q qi (Fin k) (Fin n) d), ∀ m, (B m : Alg R q qi (Fin k) (Fin n)) = mon m.1 := by
  obtain ⟨B, hB⟩ := exists_monBasis (R := R) hq k n
  have h1 : LinearIndependent R fun m : {m : Fin n → Fin k → ℕ // ∑ j, ∑ i, m j i = d} =>
      (mon m.1 : Alg R q qi (Fin k) (Fin n)) := by
    have := B.linearIndependent.comp (Subtype.val : {m // ∑ j, ∑ i, m j i = d} → _)
      Subtype.val_injective
    simpa only [Function.comp_def, hB] using this
  have h2 : Submodule.span R (Set.range fun m : {m : Fin n → Fin k → ℕ // ∑ j, ∑ i, m j i = d} =>
      (mon m.1 : Alg R q qi (Fin k) (Fin n))) = homog R q qi (Fin k) (Fin n) d := by
    rw [homog_eq_span hq, Set.image_eq_range]; rfl
  exact ⟨(Module.Basis.span h1).map (LinearEquiv.ofEq _ _ h2), fun m => by
    rw [Module.Basis.map_apply, LinearEquiv.coe_ofEq_apply, Module.Basis.span_apply]⟩

/-! ### The actions preserve the degree -/

variable (hq : q * qi = 1)

/-- A stable submodule of generators has stable powers. -/
theorem pow_stable {V : Submodule R (Alg R q qi I J)} (h1 : ∀ u,
    rowAct I J hq u 1 ∈ (1 : Submodule R _))
    (hV : ∀ u, ∀ x ∈ V, rowAct I J hq u x ∈ V) (d : ℕ) :
    ∀ u, ∀ x ∈ V ^ d, rowAct I J hq u x ∈ V ^ d := by
  induction d with
  | zero =>
    intro u x hx
    rw [pow_zero] at hx ⊢
    obtain ⟨r, rfl⟩ := Submodule.mem_one.1 hx
    rw [Algebra.algebraMap_eq_smul_one, map_smul]
    exact Submodule.smul_mem _ _ (h1 u)
  | succ d ih =>
    intro u x hx
    rw [pow_succ] at hx ⊢
    induction hx using Submodule.mul_induction_on' with
    | mem_mul_mem a ha b hb =>
      rw [← LinearMap.mul'_apply (R := R) (A := Alg R q qi I J) (a := a) (b := b), rowAct_mul]
      generalize UqGl.comul hq u = w
      induction w using TensorProduct.induction_on with
      | zero => rw [map_zero, LinearMap.zero_apply, map_zero]; exact Submodule.zero_mem _
      | add w w' h h' =>
        rw [map_add, LinearMap.add_apply, map_add]; exact Submodule.add_mem _ h h'
      | tmul v v' =>
        rw [rowAct₂_tmul, LinearMap.mul'_apply]
        exact Submodule.mul_mem_mul (ih v a ha) (hV v' b hb)
    | add x _ y _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy

/-- A submodule which is stable under the generators is stable. -/
theorem stable_of_gen (V : Submodule R (Alg R q qi I J))
    (h : ∀ x, ∀ v ∈ V, rowAct I J hq (UqGl.gen q qi x) v ∈ V) :
    ∀ u, ∀ v ∈ V, rowAct I J hq u v ∈ V := by
  let S : Subalgebra R (UqGl R q qi I) :=
    { carrier := {u | ∀ v ∈ V, rowAct I J hq u v ∈ V}
      mul_mem' := fun {a b} ha hb v hv => by rw [map_mul]; exact ha _ (hb _ hv)
      add_mem' := fun {a b} ha hb v hv => by rw [map_add]; exact V.add_mem (ha _ hv) (hb _ hv)
      algebraMap_mem' := fun r v hv => by
        rw [AlgHom.commutes, Module.algebraMap_end_apply]; exact V.smul_mem r hv }
  exact UqGl.mem_of_gen S h

theorem rowAct_one (u : UqGl R q qi I) :
    rowAct I J hq u 1 ∈ (1 : Submodule R (Alg R q qi I J)) := by
  refine stable_of_gen hq 1 (fun x v hv => ?_) u 1 (Submodule.one_le.1 le_rfl)
  obtain ⟨r, rfl⟩ := Submodule.mem_one.1 hv
  obtain ⟨c, h⟩ := rowOp_one_smul (R := R) (q := q) (qi := qi) (J := J) hq x
  rw [Algebra.algebraMap_eq_smul_one, map_smul, rowAct_gen, h]
  exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (Submodule.one_le.1 le_rfl))

theorem rowAct_entries (u : UqGl R q qi I) :
    ∀ x ∈ entries R q qi I J, rowAct I J hq u x ∈ entries R q qi I J := by
  refine stable_of_gen hq _ (fun x v hv => ?_) u
  induction hv using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨⟨i, j⟩, rfl⟩ := hw
    obtain ⟨c, i', h⟩ := rowOp_X (R := R) (q := q) (qi := qi) (J := J) hq x i
    rw [rowAct_gen, h]
    exact Submodule.smul_mem _ _ (X_mem i' j)
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add a b _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
  | smul r a _ ha => rw [map_smul]; exact Submodule.smul_mem _ _ ha

/-- **The homogeneous components are invariant**, for the rows. -/
theorem rowAct_homog (d : ℕ) (u : UqGl R q qi I) {x : Alg R q qi I J}
    (hx : x ∈ homog R q qi I J d) : rowAct I J hq u x ∈ homog R q qi I J d :=
  pow_stable hq (rowAct_one hq) (rowAct_entries hq) d u x hx

theorem transpose_entries : (entries R q qi I J).map (transpose R q qi I J hq).toLinearMap =
    entries R q qi J I := by
  rw [entries, Submodule.map_span, ← Set.range_comp, entries]
  congr 1
  ext x
  constructor
  · rintro ⟨⟨i, j⟩, rfl⟩; exact ⟨(j, i), (transpose_X hq i j).symm⟩
  · rintro ⟨⟨j, i⟩, rfl⟩; exact ⟨(i, j), transpose_X hq i j⟩

theorem transpose_homog (d : ℕ) : (homog R q qi I J d).map (transpose R q qi I J hq).toLinearMap =
    homog R q qi J I d := by
  have h := Submodule.map_pow (entries R q qi I J) (transpose R q qi I J hq).toAlgHom d
  have h' := transpose_entries (R := R) (I := I) (J := J) hq
  rw [homog, homog, ← h']
  exact h

theorem mem_transpose (d : ℕ) (x : Alg R q qi I J) :
    transpose R q qi I J hq x ∈ homog R q qi J I d ↔ x ∈ homog R q qi I J d := by
  rw [← transpose_homog hq]
  constructor
  · rintro ⟨y, hy, h⟩
    rwa [← (transpose R q qi I J hq).injective h]
  · exact fun h => ⟨x, h, rfl⟩

/-- **The homogeneous components are invariant**, for the columns. -/
theorem colAct_homog (d : ℕ) (u : UqGl R q qi J) {x : Alg R q qi I J}
    (hx : x ∈ homog R q qi I J d) : colAct I J hq u x ∈ homog R q qi I J d := by
  rw [← mem_transpose hq, colAct_apply, AlgEquiv.apply_symm_apply]
  exact rowAct_homog hq d u ((mem_transpose hq d x).2 hx)

end QMat
