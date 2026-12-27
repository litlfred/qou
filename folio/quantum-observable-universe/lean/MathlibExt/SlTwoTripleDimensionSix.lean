import MathlibExt.SlTwoTripleWeightTwo

/-!
# Complex Lie algebras of dimension 6 whose derivations have trace zero

Let `L` be a complex Lie algebra of dimension 6 that is spanned by its brackets. If every derivation
of `L` has trace zero, then `L` is `𝔰𝔬(3, ℂ) ⊕ 𝔰𝔬(3, ℂ)` (`exists_equiv_of_trace_derivation`).

`L` has an `𝔰𝔩(2)`-triple, and the highest weight of its orthogonal complement is 0, 1 or 2. Weight
1 is excluded, because `L` would then have a derivation of nonzero trace (`no_weight_one`). The
other two weights give two commuting triples.

Neither hypothesis can be left out. A commutative Lie algebra has the identity as a derivation, and
`𝔰𝔩(2) ⋉ 𝔰𝔩(2)` with a commutative second summand is spanned by its brackets and has a derivation of
trace 3.

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
-/

namespace MathlibExt.ThreeSymmetric

open LieAlgebra Module So3
open LieModule (toEnd traceForm_comm traceForm_apply_lie_apply)

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] [Module.Finite ℂ L] {h e f : L}

variable (t : IsSl2Triple h e f) (hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ))
  (h6 : finrank ℂ L = 6)
include t hκ h6

/-- In the presence of a primitive vector of weight 1, the complement contains a vector on which
`ad h` is zero. -/
theorem exists_zero_vector {z : L} (hz : z ∈ tripleCompl h e f)
    (P : IsSl2Triple.HasPrimitiveVectorWith t z ((1 : ℕ) : ℂ)) :
    ∃ v ∈ tripleCompl h e f, v ≠ 0 ∧ ⁅h, v⁆ = 0 := by
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have r1 : ⁅h, z⁆ = z := by have := P.lie_h; rwa [Nat.cast_one, one_smul] at this
  have r2 : ⁅e, z⁆ = 0 := P.lie_e
  obtain ⟨z', dz⟩ : ∃ z', z' = ⁅f, z⁆ := ⟨_, rfl⟩
  have mz : z' ∈ tripleCompl h e f := by rw [dz]; exact (lie_mem_tripleCompl t hz).2.1
  have r3 : ⁅f, z'⁆ = 0 := by
    have := P.pow_toEnd_f_eq_zero_of_eq_nat rfl
    rw [pow_two, Module.End.mul_apply] at this
    rw [dz]; exact this
  have r4 : ⁅h, z'⁆ = -z' := by rw [dz, leibniz_lie, r1, hf, neg_lie, smul_lie]; module
  have r5 : ⁅e, z'⁆ = z := by rw [dz, leibniz_lie, ef, r1, r2, lie_zero, add_zero]
  have z0 : z' ≠ 0 := by
    rw [dz]
    exact fun k => P.pow_toEnd_f_ne_zero_of_eq_nat rfl (i := 1) (by omega)
      (by rw [pow_one]; exact k)
  have li : LinearIndependent ℂ (![⟨z, hz⟩, ⟨z', mz⟩] : Fin 2 → tripleCompl h e f) := by
    refine LinearIndependent.of_comp (tripleCompl h e f).subtype ?_
    refine (toEnd ℂ L L h).eigenvectors_linearIndependent' ![(1 : ℂ), -1]
      (by intro i j; fin_cases i <;> fin_cases j <;> norm_num) _ fun i => ?_
    rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
    fin_cases i
    · exact ⟨r1.trans (one_smul ℂ z).symm, P.ne_zero⟩
    · exact ⟨r4.trans (by simp), z0⟩
  have d := finrank_tripleCompl t hκ h6
  obtain ⟨v, hv⟩ := exists_linearIndependent_cons_of_lt_finrank (R := ℂ) li (by rw [d]; omega)
  let b : Basis (Fin 3) ℂ (tripleCompl h e f) :=
    basisOfLinearIndependentOfCardEqFinrank hv (by rw [d]; rfl)
  have b0 : b 0 = v := by rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl
  have b1 : b 1 = ⟨z, hz⟩ := by rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl
  have b2 : b 2 = ⟨z', mz⟩ := by rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl
  have ex : ∀ x ∈ tripleCompl h e f, ∃ p q r : ℂ, x = p • (v : L) + q • z + r • z' :=
    fun x hx => ⟨b.repr ⟨x, hx⟩ 0, b.repr ⟨x, hx⟩ 1, b.repr ⟨x, hx⟩ 2, by
      have := congrArg Subtype.val (b.sum_repr ⟨x, hx⟩)
      rw [Fin.sum_univ_three, b0, b1, b2] at this
      exact this.symm⟩
  have un : ∀ p q r : ℂ, p • (v : L) + q • z + r • z' = 0 → p = 0 := fun p q r k => by
    have := Fintype.linearIndependent_iff.1 b.linearIndependent ![p, q, r] (Subtype.ext (by
      rw [Fin.sum_univ_three, b0, b1, b2]; exact k)) 0
    exact this
  obtain ⟨p1, q1, s1, e1⟩ := ex _ (lie_mem_tripleCompl t v.2).1
  obtain ⟨p2, q2, s2, e2⟩ := ex _ (lie_mem_tripleCompl t v.2).2.1
  obtain ⟨p3, q3, s3, e3⟩ := ex _ (lie_mem_tripleCompl t v.2).2.2
  have p0 : p3 = 0 := by
    have k : ⁅h, (v : L)⁆ = ⁅e, ⁅f, (v : L)⁆⁆ - ⁅f, ⁅e, (v : L)⁆⁆ := by
      have := lie_lie e f (v : L)
      rwa [ef] at this
    rw [e1, e2] at k
    simp only [lie_add, lie_smul, e1, e2, r2, r5, r3, ← dz] at k
    rw [e3] at k
    refine un p3 (q3 - (p2 * q1 + s2 - p1 * q2)) (s3 - (p2 * s1 - (p1 * s2 + q1))) ?_
    linear_combination (norm := module) k
  rw [p0, zero_smul, zero_add] at e3
  refine ⟨v - q3 • z + s3 • z', Submodule.add_mem _ (Submodule.sub_mem _ v.2
    (Submodule.smul_mem _ _ hz)) (Submodule.smul_mem _ _ mz), fun k => ?_, ?_⟩
  · exact one_ne_zero (un 1 (-q3) s3 (by rw [← k]; module))
  · rw [lie_add, lie_sub, lie_smul, lie_smul, e3, r1, r4]; module

/-- **Weight 1 does not occur** if the derivations have trace zero. -/
theorem no_weight_one
    (hD : ∀ D : Module.End ℂ L, (∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆) → LinearMap.trace ℂ L D = 0)
    {z : L} (hz : z ∈ tripleCompl h e f)
    (P : IsSl2Triple.HasPrimitiveVectorWith t z ((1 : ℕ) : ℂ)) : False := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  have r1 : ⁅h, z⁆ = z := by have := P.lie_h; rwa [Nat.cast_one, one_smul] at this
  have r2 : ⁅e, z⁆ = 0 := P.lie_e
  obtain ⟨z', dz⟩ : ∃ z', ⁅f, z⁆ = z' := ⟨_, rfl⟩
  have mz : z' ∈ tripleCompl h e f := by rw [← dz]; exact (lie_mem_tripleCompl t hz).2.1
  have r3 : ⁅f, z'⁆ = 0 := by
    have := P.pow_toEnd_f_eq_zero_of_eq_nat rfl
    rw [pow_two, Module.End.mul_apply] at this
    rw [← dz]; exact this
  have r4 : ⁅h, z'⁆ = -z' := by rw [← dz, leibniz_lie, r1, hf, neg_lie, smul_lie]; module
  have r5 : ⁅e, z'⁆ = z := by rw [← dz, leibniz_lie, ef, r1, r2, lie_zero, add_zero]
  have z0 : z' ≠ 0 := by
    rw [← dz]
    exact fun k => P.pow_toEnd_f_ne_zero_of_eq_nat rfl (i := 1) (by omega)
      (by rw [pow_one]; exact k)
  obtain ⟨v, mv, v0, r6⟩ := exists_zero_vector t hκ h6 hz P
  have li : LinearIndependent ℂ ![z, z', v] :=
    (toEnd ℂ L L h).eigenvectors_linearIndependent' ![(1 : ℂ), -1, 0]
      (by intro i j; fin_cases i <;> fin_cases j <;> norm_num) _ fun i => by
        rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
        fin_cases i
        · exact ⟨r1.trans (one_smul ℂ z).symm, P.ne_zero⟩
        · exact ⟨r4.trans (by simp), z0⟩
        · exact ⟨r6.trans (zero_smul ℂ v).symm, v0⟩
  obtain ⟨b, b1, b2⟩ := exists_triple_basis t hκ h6 li (fun i => by
    fin_cases i
    exacts [hz, mz, mv])
  have w : ∀ i, toEnd ℂ L L h (b i) = Sum.elim ![(2 : ℂ), -2, 0] ![1, -1, 0] i • b i := by
    rintro (i | i)
    · rw [b1]
      fin_cases i
      · exact he
      · exact hf.trans (neg_smul _ _).symm
      · exact (lie_self h).trans (zero_smul ℂ h).symm
    · rw [b2]
      fin_cases i
      · exact r1.trans (one_smul ℂ z).symm
      · exact r4.trans (by simp)
      · exact r6.trans (zero_smul ℂ v).symm
  have rep : ∀ x : L, x = b.repr x (Sum.inl 0) • e + b.repr x (Sum.inl 1) • f +
      b.repr x (Sum.inl 2) • h + (b.repr x (Sum.inr 0) • z + b.repr x (Sum.inr 1) • z' +
        b.repr x (Sum.inr 2) • v) := fun x => by
    conv_lhs => rw [← b.sum_repr x, Fintype.sum_sum_type, Fin.sum_univ_three, Fin.sum_univ_three]
    simp only [b1, b2]
    rfl
  -- the complement has no vector of weight `2` or `-2`
  have no2 : ∀ x ∈ tripleCompl h e f, ∀ c : ℂ, c = 2 ∨ c = -2 → ⁅h, x⁆ = c • x → x = 0 := by
    intro x hx c hc hxc
    have k := fun i => repr_eq_zero_of_eigen b w (show toEnd ℂ L L h x = c • x from hxc) (i := i)
    have k2 := k (Sum.inl 2) (by rcases hc with rfl | rfl <;> simp)
    have k3 := k (Sum.inr 0) (by rcases hc with rfl | rfl <;> norm_num)
    have k4 := k (Sum.inr 1) (by rcases hc with rfl | rfl <;> norm_num)
    have k5 := k (Sum.inr 2) (by rcases hc with rfl | rfl <;> simp)
    have e1 := rep x
    rw [k2, k3, k4, k5] at e1
    simp only [zero_smul, add_zero] at e1
    obtain ⟨u1, u2, -⟩ := triple_disjoint t hκ (α := b.repr x (Sum.inl 0))
      (β := b.repr x (Sum.inl 1)) (γ := 0) (by rw [zero_smul, add_zero, ← e1]; exact hx)
    rw [e1, u1, u2, zero_smul, zero_smul, add_zero]
  have r7 : ⁅e, v⁆ = 0 := no2 _ (lie_mem_tripleCompl t mv).1 2 (Or.inl rfl) (by
    rw [leibniz_lie, he, r6, lie_zero, add_zero, smul_lie])
  have r8 : ⁅f, v⁆ = 0 := no2 _ (lie_mem_tripleCompl t mv).2.1 (-2) (Or.inr rfl) (by
    rw [leibniz_lie, hf, r6, lie_zero, add_zero, neg_lie, smul_lie, neg_smul])
  -- `v` acts by a number on `z` and `z'`
  obtain ⟨l, r9⟩ : ∃ l : ℂ, ⁅v, z⁆ = l • z := by
    have k := fun i => repr_eq_zero_of_eigen b w (x := ⁅v, z⁆) (c := 1) (by
      change ⁅h, ⁅v, z⁆⁆ = _
      rw [leibniz_lie, r6, r1, zero_lie, zero_add, one_smul]) (i := i)
    have k0 := k (Sum.inl 0) (by norm_num)
    have k1 := k (Sum.inl 1) (by norm_num)
    have k2 := k (Sum.inl 2) (by simp)
    have k4 := k (Sum.inr 1) (by norm_num)
    have k5 := k (Sum.inr 2) (by simp)
    refine ⟨b.repr ⁅v, z⁆ (Sum.inr 0), (rep _).trans ?_⟩
    rw [k0, k1, k2, k4, k5]; module
  have r10 : ⁅v, z'⁆ = l • z' := by
    rw [← dz, leibniz_lie, ← lie_skew v f, r8, neg_zero, zero_lie, zero_add, r9, lie_smul]
  obtain ⟨a, r11⟩ : ∃ a : ℂ, ⁅z, z'⁆ = a • v := by
    have k := fun i => repr_eq_zero_of_eigen b w (x := ⁅z, z'⁆) (c := 0) (by
      change ⁅h, ⁅z, z'⁆⁆ = _
      rw [leibniz_lie, r1, r4, lie_neg]; module) (i := i)
    have k0 := k (Sum.inl 0) (by simp)
    have k1 := k (Sum.inl 1) (by simp)
    have k3 := k (Sum.inr 0) (by simp)
    have k4 := k (Sum.inr 1) (by simp)
    have e1 := rep ⁅z, z'⁆
    rw [k0, k1, k3, k4] at e1
    simp only [zero_smul, zero_add] at e1
    have := congrArg (fun x => ⁅e, x⁆) e1
    simp only [leibniz_lie e, r2, r5, lie_self, zero_lie, lie_add, lie_smul, eh, r7, smul_zero,
      add_zero] at this
    have c0 : b.repr ⁅z, z'⁆ (Sum.inl 2) = 0 := by
      have : (-2 * b.repr ⁅z, z'⁆ (Sum.inl 2)) • e = 0 := by rw [this]; module
      simpa using (smul_eq_zero.1 this).resolve_right t.e_ne_zero
    exact ⟨_, e1.trans (by rw [c0, zero_smul, zero_add])⟩
  have ev : ∀ x : L, ⁅x, v⁆ = -⁅v, x⁆ := fun x => (lie_skew x v).symm
  have ve : ⁅v, e⁆ = 0 := by rw [← lie_skew, r7, neg_zero]
  have vf : ⁅v, f⁆ = 0 := by rw [← lie_skew, r8, neg_zero]
  have vh : ⁅v, h⁆ = 0 := by rw [← lie_skew, r6, neg_zero]
  -- the trace of `ad v` is `2 l`
  have l0 : l = 0 := by
    have k := hD (ad ℂ L v) fun x y => leibniz_lie v x y
    rw [trace_diag b (w := Sum.elim ![0, 0, 0] ![l, l, 0]) (by
      rintro (i | i)
      · rw [b1]
        fin_cases i
        · exact ve.trans (zero_smul ℂ e).symm
        · exact vf.trans (zero_smul ℂ f).symm
        · exact vh.trans (zero_smul ℂ h).symm
      · rw [b2]
        fin_cases i
        · exact r9
        · exact r10
        · exact (lie_self v).trans (zero_smul ℂ v).symm)] at k
    rw [Fintype.sum_sum_type, Fin.sum_univ_three, Fin.sum_univ_three] at k
    simp at k
    exact k
  rw [l0, zero_smul] at r9 r10
  -- the grading with weights `0, 1, 2`
  have ze : ⁅z, e⁆ = 0 := by rw [← lie_skew, r2, neg_zero]
  have zf : ⁅z, f⁆ = -z' := by rw [← lie_skew, dz]
  have zh : ⁅z, h⁆ = -z := by rw [← lie_skew, r1]
  have z'e : ⁅z', e⁆ = -z := by rw [← lie_skew, r5]
  have z'f : ⁅z', f⁆ = 0 := by rw [← lie_skew, r3, neg_zero]
  have z'h : ⁅z', h⁆ = z' := by rw [← lie_skew, r4, neg_neg]
  have z'z : ⁅z', z⁆ = -(a • v) := by rw [← lie_skew, r11]
  have zv : ⁅z, v⁆ = 0 := by rw [← lie_skew, r9, neg_zero]
  have z'v : ⁅z', v⁆ = 0 := by rw [← lie_skew, r10, neg_zero]
  have := sum_repr_eq_zero b (Sum.elim ![0, 0, 0] ![z, z', (2 : ℂ) • v]) hD (fun D hd => by
    have D1 : D e = 0 := by have := hd (Sum.inl 0); rw [b1] at this; exact this
    have D2 : D f = 0 := by have := hd (Sum.inl 1); rw [b1] at this; exact this
    have D3 : D h = 0 := by have := hd (Sum.inl 2); rw [b1] at this; exact this
    have D4 : D z = z := by have := hd (Sum.inr 0); rw [b2] at this; exact this
    have D5 : D z' = z' := by have := hd (Sum.inr 1); rw [b2] at this; exact this
    have D6 : D v = (2 : ℂ) • v := by have := hd (Sum.inr 2); rw [b2] at this; exact this
    rintro (i | i) (j | j) <;> simp only [b1, b2] <;> fin_cases i <;> fin_cases j <;>
      simp [he, hf, ef, eh, fh, fe, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, ze, zf, zh, z'e,
        z'f, z'h, z'z, zv, z'v, ve, vf, vh, dz, D1, D2, D3, D4, D5, D6] <;> module)
  rw [Fintype.sum_sum_type, Fin.sum_univ_three, Fin.sum_univ_three] at this
  have q1 : b.repr z (Sum.inr 0) = 1 := by
    rw [show z = b (Sum.inr 0) from (b2 0).symm, b.repr_self]; simp
  have q2 : b.repr z' (Sum.inr 1) = 1 := by
    rw [show z' = b (Sum.inr 1) from (b2 1).symm, b.repr_self]; simp
  have q3 : b.repr ((2 : ℂ) • v) (Sum.inr 2) = 2 := by
    rw [show v = b (Sum.inr 2) from (b2 2).symm, map_smul, b.repr_self]; simp
  replace this : b.repr 0 (Sum.inl 0) + b.repr 0 (Sum.inl 1) + b.repr 0 (Sum.inl 2) +
    (b.repr z (Sum.inr 0) + b.repr z' (Sum.inr 1) + b.repr ((2 : ℂ) • v) (Sum.inr 2)) = 0 := this
  rw [q1, q2, q3, map_zero] at this
  norm_num at this

omit t hκ in
/-- **A Lie algebra of dimension 6 over `ℂ` that is spanned by its brackets, and whose derivations
have trace zero, is `𝔰𝔬(3, ℂ) ⊕ 𝔰𝔬(3, ℂ)`.** -/
theorem exists_equiv_of_trace_derivation
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤)
    (hD : ∀ D : Module.End ℂ L, (∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆) →
      LinearMap.trace ℂ L D = 0) :
    ∃ φ : L ≃ₗ[ℂ] So3 ℂ × So3 ℂ, ∀ x y, φ ⁅x, y⁆ = prodLie ℂ (φ x) (φ y) := by
  have : Nontrivial L := nontrivial_of_finrank_pos (R := ℂ) (by omega)
  obtain ⟨h, e, f, t, hκ, hn⟩ := exists_triple (by omega) hL
  have hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ) := hκ
  obtain ⟨n, z, hn2, hz, P, h0⟩ := exists_primitive t hκ h6 hn
  interval_cases n
  · obtain ⟨h', e', f', t', c1, c2, c3, c4⟩ := second_triple_of_weight_zero t hκ h6 hL (h0 rfl)
    exact exists_equiv_of_triples h6 t t' c1 c2 c3 c4
  · exact (no_weight_one t hκ h6 hD hz P).elim
  · obtain ⟨_, _, _, _, _, _, t1, t2, c1, c2, c3, c4⟩ := triples_of_weight_two t hκ h6 hD hz P
    exact exists_equiv_of_triples h6 t1 t2 c1 c2 c3 c4

end MathlibExt.ThreeSymmetric
