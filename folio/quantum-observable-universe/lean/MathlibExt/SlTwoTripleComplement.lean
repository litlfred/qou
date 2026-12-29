import MathlibExt.SlTwoTripleSum

/-!
# The orthogonal complement of an `𝔰𝔩(2)`-triple

Let `h, e, f` be an `𝔰𝔩(2)`-triple with `κ(h, h) ≠ 0` in a complex Lie algebra `L`, where `κ` is the
Killing form. The orthogonal complement `Q` of the triple is stable under the triple, and `L` is the
direct sum of the triple and `Q`. If `L` has dimension 6, then `Q` has dimension 3 and has a
primitive vector of weight 0, 1 or 2 (`exists_primitive`).

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
-/

namespace MathlibExt.ThreeSymmetric

open LieAlgebra Module
open LieModule (toEnd traceForm_comm traceForm_apply_lie_apply)

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] {h e f : L}

local notation "𝐁" => LieModule.traceForm ℂ L L

/-- The orthogonal complement of a triple for the Killing form. -/
noncomputable def tripleCompl (h e f : L) : Submodule ℂ L :=
  LinearMap.ker (𝐁 e) ⊓ LinearMap.ker (𝐁 f) ⊓
    LinearMap.ker (𝐁 h)

/-- A vector is in the complement if it is orthogonal to `e`, `f` and `h`. -/
theorem mem_tripleCompl {x : L} : x ∈ tripleCompl h e f ↔
    𝐁 e x = 0 ∧ 𝐁 f x = 0 ∧ 𝐁 h x = 0 := by
  simp only [tripleCompl, Submodule.mem_inf, LinearMap.mem_ker, and_assoc]

section

variable (t : IsSl2Triple h e f)
include t

/-- The values of the Killing form on the triple. -/
theorem triple_forms : 𝐁 e e = 0 ∧ 𝐁 f f = 0 ∧
    𝐁 h e = 0 ∧ 𝐁 h f = 0 ∧
    2 * 𝐁 e f = 𝐁 h h := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have inv := fun x y z : L => traceForm_apply_lie_apply ℂ L L x y z
  have a := inv h e e
  have b := inv h f f
  have c := inv h h e
  have d := inv h h f
  have k := inv e f h
  rw [he, lie_self] at a
  rw [hf, lie_self] at b
  rw [he, lie_self] at c
  rw [hf, lie_self] at d
  rw [ef, fh] at k
  simp only [map_smul, map_neg, map_zero, LinearMap.smul_apply, LinearMap.neg_apply,
    LinearMap.zero_apply, smul_eq_mul] at a b c d k
  refine ⟨?_, ?_, ?_, ?_, k.symm⟩
  · linear_combination (1 / 2 : ℂ) * a
  · linear_combination (-1 / 2 : ℂ) * b
  · linear_combination (-1 / 2 : ℂ) * c
  · linear_combination (1 / 2 : ℂ) * d

/-- The complement is stable under the triple. -/
theorem lie_mem_tripleCompl {x : L} (hx : x ∈ tripleCompl h e f) :
    ⁅e, x⁆ ∈ tripleCompl h e f ∧ ⁅f, x⁆ ∈ tripleCompl h e f ∧ ⁅h, x⁆ ∈ tripleCompl h e f := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  obtain ⟨a, b, c⟩ := mem_tripleCompl.1 hx
  simp only [mem_tripleCompl, ← traceForm_apply_lie_apply, he, hf, ef, eh, fh, fe, lie_self,
    map_smul, map_neg, map_zero, LinearMap.smul_apply, LinearMap.neg_apply, LinearMap.zero_apply,
    a, b, c, smul_zero, neg_zero, and_self]

variable (hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ))
include hκ

/-- The triple meets its complement in zero. -/
theorem triple_disjoint {α β γ : ℂ} (H : α • e + β • f + γ • h ∈ tripleCompl h e f) :
    α = 0 ∧ β = 0 ∧ γ = 0 := by
  obtain ⟨a1, a2, a3, a4, a5⟩ := triple_forms t
  have a3' : 𝐁 e h = 0 := by rw [traceForm_comm, a3]
  have a4' : 𝐁 f h = 0 := by rw [traceForm_comm, a4]
  have a6 : 𝐁 f e = 𝐁 e f := traceForm_comm ℂ L L f e
  have h0 : 𝐁 e f ≠ 0 := fun k => hκ (by rw [← a5, k, mul_zero])
  obtain ⟨a, b, c⟩ := mem_tripleCompl.1 H
  simp only [map_add, map_smul, smul_eq_mul, a1, a2, a3, a4, a3', a4', a6, mul_zero, zero_add,
    add_zero] at a b c
  exact ⟨(mul_eq_zero.1 b).resolve_right h0, (mul_eq_zero.1 a).resolve_right h0,
    (mul_eq_zero.1 c).resolve_right hκ⟩

/-- The Lie algebra is the sum of the triple and its complement. -/
theorem triple_decomp (x : L) :
    ∃ α β γ : ℂ, x - (α • e + β • f + γ • h) ∈ tripleCompl h e f := by
  obtain ⟨a1, a2, a3, a4, a5⟩ := triple_forms t
  have a3' : 𝐁 e h = 0 := by rw [traceForm_comm, a3]
  have a4' : 𝐁 f h = 0 := by rw [traceForm_comm, a4]
  have a6 : 𝐁 f e = 𝐁 e f := traceForm_comm ℂ L L f e
  have h0 : 𝐁 e f ≠ 0 := fun k => hκ (by rw [← a5, k, mul_zero])
  refine ⟨𝐁 f x / 𝐁 e f, 𝐁 e x / 𝐁 e f,
    𝐁 h x / 𝐁 h h, mem_tripleCompl.2 ?_⟩
  simp only [map_sub, map_add, map_smul, smul_eq_mul, a1, a2, a3, a4, a3', a4', a6, mul_zero,
    zero_add, add_zero, div_mul_cancel₀ _ h0, div_mul_cancel₀ _ hκ, sub_self, and_self]

/-- A basis of the complement and the triple are independent. -/
theorem triple_basis_indep {v : Fin 3 → L} (hv : LinearIndependent ℂ v)
    (hM : ∀ i, v i ∈ tripleCompl h e f) :
    LinearIndependent ℂ (Sum.elim ![e, f, h] v : Fin 3 ⊕ Fin 3 → L) := by
  rw [Fintype.linearIndependent_iff]
  intro c hc
  rw [Fintype.sum_sum_type] at hc
  simp only [Sum.elim_inl, Sum.elim_inr] at hc
  have m : ∑ i, c (Sum.inr i) • v i ∈ tripleCompl h e f :=
    Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (hM i)
  have s : ∑ i, c (Sum.inl i) • (![e, f, h] : Fin 3 → L) i ∈ tripleCompl h e f := by
    rw [eq_neg_of_add_eq_zero_left hc]; exact Submodule.neg_mem _ m
  rw [Fin.sum_univ_three] at s
  obtain ⟨x, y, z⟩ := triple_disjoint t hκ s
  have s0 : ∑ i, c (Sum.inl i) • (![e, f, h] : Fin 3 → L) i = 0 := by
    rw [Fin.sum_univ_three, x, y, z]; simp
  rw [s0, zero_add] at hc
  rintro (i | i)
  · fin_cases i <;> assumption
  · exact Fintype.linearIndependent_iff.1 hv _ hc i

/-- The dimension of the complement. -/
theorem finrank_tripleCompl_add [Module.Finite ℂ L] :
    finrank ℂ (tripleCompl h e f) + 3 = finrank ℂ L := by
  let π : L →ₗ[ℂ] ℂ × ℂ × ℂ := (𝐁 e).prod
    ((𝐁 f).prod (𝐁 h))
  have k : LinearMap.ker π = tripleCompl h e f := by
    ext x
    rw [mem_tripleCompl, LinearMap.mem_ker]
    simp only [π, LinearMap.prod_apply, Pi.prod, Function.prod, Prod.mk_eq_zero]
  obtain ⟨a1, a2, a3, a4, a5⟩ := triple_forms t
  have a3' : 𝐁 e h = 0 := by rw [traceForm_comm, a3]
  have a4' : 𝐁 f h = 0 := by rw [traceForm_comm, a4]
  have a6 : 𝐁 f e = 𝐁 e f := traceForm_comm ℂ L L f e
  have h0 : 𝐁 e f ≠ 0 := fun k => hκ (by rw [← a5, k, mul_zero])
  have s : Function.Surjective π := fun y => by
    refine ⟨(y.2.1 / 𝐁 e f) • e + (y.1 / 𝐁 e f) • f + (y.2.2 / 𝐁 h h) • h,
      Prod.ext ?_ (Prod.ext ?_ ?_)⟩
    · change 𝐁 e _ = _
      simp only [map_add, map_smul, smul_eq_mul, a1, a3', mul_zero, zero_add, add_zero,
        div_mul_cancel₀ _ h0]
    · change 𝐁 f _ = _
      simp only [map_add, map_smul, smul_eq_mul, a2, a4', a6, mul_zero, add_zero,
        div_mul_cancel₀ _ h0]
    · change 𝐁 h _ = _
      simp only [map_add, map_smul, smul_eq_mul, a3, a4, mul_zero, zero_add,
        div_mul_cancel₀ _ hκ]
  have := π.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.2 s, finrank_top, k, finrank_prod, finrank_prod,
    finrank_self] at this
  omega

/-- The complement has dimension 3 if the Lie algebra has dimension 6. -/
theorem finrank_tripleCompl [Module.Finite ℂ L] (h6 : finrank ℂ L = 6) :
    finrank ℂ (tripleCompl h e f) = 3 := by
  have := finrank_tripleCompl_add t hκ
  omega

omit hκ in
/-- The weight of a primitive vector in the complement is less than the dimension of the
complement. -/
theorem weight_lt_finrank [Module.Finite ℂ L] {z : L} {n : ℕ}
    (hz : z ∈ tripleCompl h e f) (P : IsSl2Triple.HasPrimitiveVectorWith t z (n : ℂ)) :
    n < finrank ℂ (tripleCompl h e f) := by
  let v : Fin (n + 1) → L := fun i => ((toEnd ℂ L L f) ^ (i : ℕ)) z
  have mem : ∀ k : ℕ, ((toEnd ℂ L L f) ^ k) z ∈ tripleCompl h e f := fun k => by
    induction k with
    | zero => exact hz
    | succ k ih => rw [pow_succ', Module.End.mul_apply]; exact (lie_mem_tripleCompl t ih).2.1
  have li : LinearIndependent ℂ v :=
    (toEnd ℂ L L h).eigenvectors_linearIndependent' (fun i : Fin (n + 1) => (n : ℂ) - 2 * (i : ℕ))
      (fun i j hij => Fin.ext (by
        have : ((i : ℕ) : ℂ) = (j : ℕ) := by
          simp only at hij; linear_combination (-1 / 2 : ℂ) * hij
        exact_mod_cast this)) v fun i =>
        Module.End.hasEigenvector_iff.2 ⟨Module.End.mem_eigenspace_iff.2
          (P.lie_h_pow_toEnd_f _), P.pow_toEnd_f_ne_zero_of_eq_nat rfl (by omega)⟩
  have h4 := finrank_span_eq_card li
  rw [Fintype.card_fin] at h4
  have le : Submodule.span ℂ (Set.range v) ≤ tripleCompl h e f :=
    Submodule.span_le.2 (by rintro _ ⟨i, rfl⟩; exact mem i)
  have := Submodule.finrank_mono le
  omega

omit hκ in
/-- The complement contains a primitive vector whose weight `n` is the largest one: the power
`n + 1` of `ad e` is zero on the complement. -/
theorem exists_primitive_max (hQ : tripleCompl h e f ≠ ⊥) (hn : IsNilpotent (ad ℂ L e)) :
    ∃ (n : ℕ) (z : L), z ∈ tripleCompl h e f ∧
      IsSl2Triple.HasPrimitiveVectorWith t z (n : ℂ) ∧
      ∀ x ∈ tripleCompl h e f, ((ad ℂ L e) ^ (n + 1)) x = 0 := by
  have he := t.lie_h_e_smul ℂ
  obtain ⟨N, hN⟩ := hn
  -- the last power of `ad e` that is not zero on the complement
  have ex : ∃ n, ∀ x ∈ tripleCompl h e f, ((ad ℂ L e) ^ n) x = 0 := ⟨N, fun x _ => by rw [hN]; rfl⟩
  have n0 : ¬ ∀ x ∈ tripleCompl h e f, ((ad ℂ L e) ^ 0) x = 0 := fun k =>
    hQ ((Submodule.eq_bot_iff _).2 fun x hx => k x hx)
  obtain ⟨n, h1, h2⟩ := Nat.exists_not_and_succ_of_not_zero_of_exists n0 ex
  push_neg at h1
  obtain ⟨x, hx, hz⟩ := h1
  have mem : ∀ k, ((ad ℂ L e) ^ k) x ∈ tripleCompl h e f := fun k => by
    induction k with
    | zero => exact hx
    | succ k ih => rw [pow_succ', Module.End.mul_apply]; exact (lie_mem_tripleCompl t ih).1
  have wt : ⁅h, ((ad ℂ L e) ^ n) x⁆ = (n : ℂ) • ((ad ℂ L e) ^ n) x := by
    have := ad_pow_comm he t.lie_e_f n x
    rw [h2 _ hx, h2 _ (lie_mem_tripleCompl t hx).2.1, lie_zero, zero_add] at this
    exact sub_eq_zero.1 ((smul_eq_zero.1 this.symm).resolve_left (Nat.cast_add_one_ne_zero n))
  have P : IsSl2Triple.HasPrimitiveVectorWith t (((ad ℂ L e) ^ n) x) (n : ℂ) :=
    ⟨hz, wt, by
      have := h2 _ hx
      rwa [pow_succ', Module.End.mul_apply] at this⟩
  exact ⟨n, _, mem n, P, h2⟩

/-- The complement contains a primitive vector of weight 0, 1 or 2, and weight 0 occurs only if `e`
acts by zero. -/
theorem exists_primitive [Module.Finite ℂ L] (h6 : finrank ℂ L = 6) (hn : IsNilpotent (ad ℂ L e)) :
    ∃ (n : ℕ) (z : L), n ≤ 2 ∧ z ∈ tripleCompl h e f ∧
      IsSl2Triple.HasPrimitiveVectorWith t z (n : ℂ) ∧
      (n = 0 → ∀ x ∈ tripleCompl h e f, ⁅e, x⁆ = 0) := by
  have h3 := finrank_tripleCompl t hκ h6
  obtain ⟨n, z, hz, P, h2⟩ := exists_primitive_max t (fun k => by
    rw [k, finrank_bot] at h3; omega) hn
  have := weight_lt_finrank t hz P
  refine ⟨n, z, by omega, hz, P, fun k y hy => ?_⟩
  have := h2 y hy
  rwa [k, zero_add, pow_one] at this

end

end MathlibExt.ThreeSymmetric
