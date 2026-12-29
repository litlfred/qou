import MathlibExt.SlTwoTripleWeightTwo

/-!
# Complex Lie algebras of dimension 7 that are spanned by their brackets

Let `L` be a complex Lie algebra of dimension 7 that is spanned by its brackets. Then `L` has an
`𝔰𝔩(2)`-triple `h, e, f` whose orthogonal complement `Q` for the Killing form is commutative, and an
element `α e + β f + γ h` with `γ² + α β ≠ 0` acts on `Q` by a bijection
(`exists_commutative_complement`). So `L` is `𝔰𝔩(2) ⋉ ℂ⁴`, and `ℂ⁴` has no vector that is invariant
under `𝔰𝔩(2)`.

`Q` has dimension 4 and is a module of the triple. The proof goes through its highest weight `n`.

* `n = 0`: then `Q` is a Lie algebra of dimension 4 spanned by its brackets. There is none
  (`not_perfect_of_finrank_four`).
* `n = 1`: if `Q` has an invariant vector, then the invariant vectors form a Lie algebra of
  dimension 2, and `L` is not spanned by its brackets (`no_mixed_weight`). Otherwise the brackets on
  `Q` are zero by the Jacobi identity (`commute_of_weight_one`).
* `n = 2`: then `L` has a linear functional that is zero on all brackets (`no_weight_two`).
* `n = 3`: the brackets on `Q` are zero because of their weights (`commute_of_weight_three`).

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
-/

namespace MathlibExt.ThreeSymmetric

open LieAlgebra Module
open LieModule (toEnd traceForm_comm traceForm_apply_lie_apply)

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] {h e f : L}

/-- A linear functional whose kernel is stable under an `𝔰𝔩(2)`-triple is zero on the brackets with
the triple. -/
theorem functional_lie_eq_zero (t : IsSl2Triple h e f) {φ : L →ₗ[ℂ] ℂ}
    (hφ : ∀ x, φ x = 0 → φ ⁅e, x⁆ = 0 ∧ φ ⁅f, x⁆ = 0 ∧ φ ⁅h, x⁆ = 0) (x : L) :
    φ ⁅e, x⁆ = 0 ∧ φ ⁅f, x⁆ = 0 ∧ φ ⁅h, x⁆ = 0 := by
  by_cases h0 : ∀ v, φ v = 0
  · exact ⟨h0 _, h0 _, h0 _⟩
  push_neg at h0
  obtain ⟨v, hv⟩ := h0
  have k : ∀ y, φ (y - (φ y / φ v) • v) = 0 := fun y => by
    rw [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ hv, sub_self]
  have ke : ∀ y, φ ⁅e, y⁆ = φ y / φ v * φ ⁅e, v⁆ := fun y => by
    have := (hφ _ (k y)).1
    rw [lie_sub, lie_smul, map_sub, map_smul, smul_eq_mul] at this
    exact sub_eq_zero.1 this
  have kf : ∀ y, φ ⁅f, y⁆ = φ y / φ v * φ ⁅f, v⁆ := fun y => by
    have := (hφ _ (k y)).2.1
    rw [lie_sub, lie_smul, map_sub, map_smul, smul_eq_mul] at this
    exact sub_eq_zero.1 this
  have kh : ∀ y, φ ⁅h, y⁆ = φ y / φ v * φ ⁅h, v⁆ := fun y => by
    have := (hφ _ (k y)).2.2
    rw [lie_sub, lie_smul, map_sub, map_smul, smul_eq_mul] at this
    exact sub_eq_zero.1 this
  have a1 : φ ⁅e, x⁆ = 0 := by
    have a := congrArg φ (lie_lie h e x)
    rw [t.lie_h_e_smul ℂ, smul_lie, map_smul, map_sub, kh, ke ⁅h, x⁆, kh x, ke x, smul_eq_mul] at a
    rw [ke]
    linear_combination (1 / 2 : ℂ) * a
  have a2 : φ ⁅f, x⁆ = 0 := by
    have a := congrArg φ (lie_lie h f x)
    rw [t.lie_lie_smul_f ℂ, neg_lie, smul_lie, map_neg, map_smul, map_sub, kh, kf ⁅h, x⁆, kh x,
      kf x, smul_eq_mul] at a
    rw [kf]
    linear_combination (-1 / 2 : ℂ) * a
  refine ⟨a1, a2, ?_⟩
  have a := congrArg φ (lie_lie e f x)
  rw [t.lie_e_f, map_sub, ke, kf ⁅e, x⁆, a1, a2] at a
  rw [a]; ring

section

variable (t : IsSl2Triple h e f) (hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ))
include t hκ

/-- A submodule of codimension 1 in the complement of a triple gives a linear functional that is
zero on it, on the triple and on the brackets with the triple. -/
theorem exists_functional [Module.Finite ℂ L] {Z : Submodule ℂ L} (hZ : Z ≤ tripleCompl h e f)
    (hd : finrank ℂ Z + 1 = finrank ℂ (tripleCompl h e f))
    (st : ∀ x ∈ Z, ⁅e, x⁆ ∈ Z ∧ ⁅f, x⁆ ∈ Z ∧ ⁅h, x⁆ ∈ Z) :
    ∃ φ : L →ₗ[ℂ] ℂ, φ ≠ 0 ∧
      (∀ x, φ x = 0 → ∃ p q r : ℂ, ∃ z ∈ Z, x = p • e + q • f + r • h + z) ∧
      ∀ x, φ ⁅e, x⁆ = 0 ∧ φ ⁅f, x⁆ = 0 ∧ φ ⁅h, x⁆ = 0 := by
  let A : Submodule ℂ L := Submodule.span ℂ {e, f, h}
  have hA : ∀ a ∈ A, a ∈ tripleCompl h e f → a = 0 := fun a ha ha' => by
    obtain ⟨p, q, r, rfl⟩ := Submodule.mem_span_triple.1 ha
    obtain ⟨rfl, rfl, rfl⟩ := triple_disjoint t hκ ha'
    simp
  have ne : A ⊔ Z ≠ ⊤ := fun k => by
    have le : tripleCompl h e f ≤ Z := fun m hm => by
      obtain ⟨a, ha, z, hz, rfl⟩ := Submodule.mem_sup.1 (k ▸ Submodule.mem_top : m ∈ A ⊔ Z)
      rw [hA a ha (by simpa using Submodule.sub_mem _ hm (hZ hz)), zero_add]
      exact hz
    have := Submodule.finrank_mono le
    omega
  obtain ⟨φ, φ0, hφ⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 ne)
  have fA : ∀ a ∈ A, φ a = 0 := fun a ha => hφ (Submodule.mem_sup_left ha)
  have fZ : ∀ a ∈ Z, φ a = 0 := fun a ha => hφ (Submodule.mem_sup_right ha)
  have me : e ∈ A := Submodule.subset_span (by simp)
  have mf : f ∈ A := Submodule.subset_span (by simp)
  have mh : h ∈ A := Submodule.subset_span (by simp)
  have dec : ∀ x, ∃ p q r : ℂ, ∃ m ∈ tripleCompl h e f, x = p • e + q • f + r • h + m := fun x => by
    obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ x
    exact ⟨p, q, r, _, hm, by abel⟩
  have hAm : ∀ p q r : ℂ, p • e + q • f + r • h ∈ A := fun p q r =>
    Submodule.mem_span_triple.2 ⟨p, q, r, rfl⟩
  -- the kernel in the complement is `Z`
  have ker : ∀ m ∈ tripleCompl h e f, φ m = 0 → m ∈ Z := by
    have lt : tripleCompl h e f ⊓ LinearMap.ker φ < tripleCompl h e f :=
      lt_of_le_of_ne inf_le_left fun k => φ0 (LinearMap.ext fun x => by
        obtain ⟨p, q, r, m, hm, rfl⟩ := dec x
        have : m ∈ LinearMap.ker φ := (k.symm.le hm).2
        rw [map_add, fA _ (hAm p q r), this, add_zero, LinearMap.zero_apply])
    have d := Submodule.finrank_lt_finrank_of_lt lt
    have eq : Z = tripleCompl h e f ⊓ LinearMap.ker φ :=
      Submodule.eq_of_le_of_finrank_le (le_inf hZ fun z hz => fZ z hz) (by omega)
    intro m hm h0
    rw [eq]; exact ⟨hm, h0⟩
  refine ⟨φ, φ0, fun x hx => ?_, functional_lie_eq_zero t fun x hx => ?_⟩
  · obtain ⟨p, q, r, m, hm, rfl⟩ := dec x
    rw [map_add, fA _ (hAm p q r), zero_add] at hx
    exact ⟨p, q, r, m, ker m hm hx, rfl⟩
  obtain ⟨p, q, r, m, hm, rfl⟩ := dec x
  rw [map_add, fA _ (hAm p q r), zero_add] at hx
  obtain ⟨s1, s2, s3⟩ := st m (ker m hm hx)
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  simp only [lie_add, lie_smul, lie_self, he, hf, ef, eh, fh, fe, map_add, map_smul, map_neg,
    fA e me, fA f mf, fA h mh, fZ _ s1, fZ _ s2, fZ _ s3, smul_zero, neg_zero, add_zero, map_zero,
    and_self]

omit t hκ in
/-- No Lie algebra of dimension 4 is spanned by its brackets. -/
theorem not_perfect_of_finrank_four [Module.Finite ℂ L] (h4 : finrank ℂ L = 4)
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) : False := by
  have : Nontrivial L := nontrivial_of_finrank_pos (R := ℂ) (by omega)
  obtain ⟨h, e, f, t, hκ, -⟩ := exists_triple (by omega) hL
  have hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ) := hκ
  have d := finrank_tripleCompl_add t hκ
  obtain ⟨φ, φ0, -, hφ⟩ := exists_functional t hκ (Z := ⊥) bot_le (by rw [finrank_bot]; omega)
    (fun x hx => by
      rw [Submodule.mem_bot] at hx
      simp [hx])
  have d1 : finrank ℂ (tripleCompl h e f) = 1 := by omega
  obtain ⟨q, -, hq⟩ := finrank_eq_one_iff'.1 d1
  have com : ∀ x ∈ tripleCompl h e f, ∀ y ∈ tripleCompl h e f, ⁅x, y⁆ = 0 := fun x hx y hy => by
    obtain ⟨c, hc⟩ := hq ⟨x, hx⟩
    obtain ⟨c', hc'⟩ := hq ⟨y, hy⟩
    rw [show x = c • (q : L) from (congrArg Subtype.val hc).symm,
      show y = c' • (q : L) from (congrArg Subtype.val hc').symm, smul_lie, lie_smul, lie_self,
      smul_zero, smul_zero]
  refine φ0 (LinearMap.ext fun x => ?_)
  have : x ∈ Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} := by rw [hL]; trivial
  refine (Submodule.span_le (p := LinearMap.ker φ)).2 ?_ this
  rintro _ ⟨x, y, rfl⟩
  obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ x
  obtain ⟨p', q', r', hm'⟩ := triple_decomp t hκ y
  obtain ⟨m, em⟩ : ∃ m, m = x - (p • e + q • f + r • h) := ⟨_, rfl⟩
  obtain ⟨m', em'⟩ : ∃ m', m' = y - (p' • e + q' • f + r' • h) := ⟨_, rfl⟩
  rw [← em] at hm
  rw [← em'] at hm'
  have ex : x = p • e + q • f + r • h + m := by rw [em]; abel
  have ey : y = p' • e + q' • f + r' • h + m' := by rw [em']; abel
  change φ ⁅x, y⁆ = 0
  have a : ∀ u, φ ⁅p • e + q • f + r • h, u⁆ = 0 := fun u => by
    simp only [add_lie, smul_lie, map_add, map_smul, (hφ u).1, (hφ u).2.1, (hφ u).2.2, smul_zero,
      add_zero]
  have b : φ ⁅m, p' • e + q' • f + r' • h⁆ = 0 := by
    rw [← lie_skew, map_neg]
    simp only [add_lie, smul_lie, map_add, map_smul, (hφ m).1, (hφ m).2.1, (hφ m).2.2, smul_zero,
      add_zero, neg_zero]
  rw [ex, add_lie, map_add, a, zero_add, ey, lie_add, map_add, b, com m hm m' hm', map_zero,
    add_zero]

variable (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤)
include hL

/-- The complement of dimension 4 has no primitive vector of weight 2. -/
theorem no_weight_two [Module.Finite ℂ L] (h7 : finrank ℂ L = 7) {z : L}
    (hz : z ∈ tripleCompl h e f) (P : IsSl2Triple.HasPrimitiveVectorWith t z ((2 : ℕ) : ℂ)) :
    False := by
  have d := finrank_tripleCompl_add t hκ
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  obtain ⟨z₁, d1⟩ : ∃ z₁, z₁ = ⁅f, z⁆ := ⟨_, rfl⟩
  obtain ⟨z₂, d2⟩ : ∃ z₂, z₂ = ⁅f, z₁⁆ := ⟨_, rfl⟩
  have m1 : z₁ ∈ tripleCompl h e f := by rw [d1]; exact (lie_mem_tripleCompl t hz).2.1
  have m2 : z₂ ∈ tripleCompl h e f := by rw [d2]; exact (lie_mem_tripleCompl t m1).2.1
  have r1 : ⁅h, z⁆ = (2 : ℂ) • z := by have := P.lie_h; push_cast at this; exact this
  have r2 : ⁅e, z⁆ = 0 := P.lie_e
  have r3 : ⁅h, z₁⁆ = 0 := by rw [d1, leibniz_lie, hf, r1, lie_smul, neg_lie, smul_lie]; module
  have r4 : ⁅h, z₂⁆ = -((2 : ℂ) • z₂) := by
    rw [d2, leibniz_lie, hf, r3, lie_zero, neg_lie, smul_lie]; module
  have r5 : ⁅e, z₁⁆ = (2 : ℂ) • z := by rw [d1, leibniz_lie, ef, r1, r2, lie_zero, add_zero]
  have r6 : ⁅e, z₂⁆ = (2 : ℂ) • z₁ := by
    rw [d2, leibniz_lie, ef, r3, r5, lie_smul, ← d1, zero_add]
  have r7 : ⁅f, z₂⁆ = 0 := by
    have := P.pow_toEnd_f_eq_zero_of_eq_nat rfl
    rw [pow_succ', pow_two, Module.End.mul_apply, Module.End.mul_apply] at this
    rw [d2, d1]; exact this
  have n1 : z₁ ≠ 0 := fun k => P.ne_zero (by
    rw [k, lie_zero] at r5
    exact (smul_eq_zero.1 r5.symm).resolve_left two_ne_zero)
  have n2 : z₂ ≠ 0 := fun k => n1 (by
    rw [k, lie_zero] at r6
    exact (smul_eq_zero.1 r6.symm).resolve_left two_ne_zero)
  have li : LinearIndependent ℂ ![z, z₁, z₂] :=
    (toEnd ℂ L L h).eigenvectors_linearIndependent' ![(2 : ℂ), 0, -2]
      (by intro i j; fin_cases i <;> fin_cases j <;> norm_num) _ fun i => by
        rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
        fin_cases i
        · exact ⟨r1, P.ne_zero⟩
        · exact ⟨r3.trans (zero_smul ℂ z₁).symm, n1⟩
        · exact ⟨r4.trans (neg_smul _ _).symm, n2⟩
  have hr : Set.range ![z, z₁, z₂] = {z, z₁, z₂} := by
    ext x; simp only [Set.mem_range, Fin.exists_fin_succ]; simp [eq_comm]
  have dZ : finrank ℂ (Submodule.span ℂ {z, z₁, z₂}) = 3 := by
    rw [← hr, finrank_span_eq_card li, Fintype.card_fin]
  have mz : z ∈ Submodule.span ℂ {z, z₁, z₂} := Submodule.subset_span (by simp)
  have mz1 : z₁ ∈ Submodule.span ℂ {z, z₁, z₂} := Submodule.subset_span (by simp)
  have mz2 : z₂ ∈ Submodule.span ℂ {z, z₁, z₂} := Submodule.subset_span (by simp)
  obtain ⟨φ, φ0, kφ, hφ⟩ := exists_functional t hκ (Z := Submodule.span ℂ {z, z₁, z₂})
    (Submodule.span_le.2 (by
      rintro x (rfl | rfl | rfl)
      exacts [hz, m1, m2])) (by omega) (fun x hx => by
    obtain ⟨p, q, r, rfl⟩ := Submodule.mem_span_triple.1 hx
    simp only [lie_add, lie_smul, r1, r2, r3, r4, r5, r6, r7, ← d1, ← d2]
    exact ⟨Submodule.mem_span_triple.2 ⟨2 * q, 2 * r, 0, by module⟩,
      Submodule.mem_span_triple.2 ⟨0, p, q, by module⟩,
      Submodule.mem_span_triple.2 ⟨2 * p, 0, -2 * r, by module⟩⟩)
  -- the form `φ [x, y]` is invariant under the triple
  have ie : ∀ a x, φ ⁅⁅e, a⁆, x⁆ = -φ ⁅a, ⁅e, x⁆⁆ := fun a x => by
    rw [lie_lie, map_sub, (hφ _).1, zero_sub]
  have if' : ∀ a x, φ ⁅⁅f, a⁆, x⁆ = -φ ⁅a, ⁅f, x⁆⁆ := fun a x => by
    rw [lie_lie, map_sub, (hφ _).2.1, zero_sub]
  have sk : ∀ a x, φ ⁅a, x⁆ = -φ ⁅x, a⁆ := fun a x => by rw [← map_neg, lie_skew]
  have c0 : φ ⁅z, z₁⁆ = 0 := by
    have := (hφ ⁅z, z₁⁆).2.2
    rw [leibniz_lie, r1, r3, lie_zero, add_zero, smul_lie, map_smul, smul_eq_mul] at this
    exact (mul_eq_zero.1 this).resolve_left two_ne_zero
  have c1 : φ ⁅z, z₂⁆ = 0 := by
    have := if' z z₁
    rw [← d1, ← d2, lie_self, map_zero] at this
    exact neg_eq_zero.1 this.symm
  have ca : ∀ x, φ ⁅z, x⁆ = 0 := fun x => by
    have k : 2 * φ ⁅z, x⁆ = φ ⁅z, ⁅f, ⁅e, x⁆⁆⁆ := by
      have := ie z₁ x
      rw [r5, smul_lie, map_smul, smul_eq_mul, d1, if', neg_neg] at this
      exact this
    obtain ⟨p, q, r, w, hw, ew⟩ := kφ _ (hφ x).1
    obtain ⟨p', q', r', rfl⟩ := Submodule.mem_span_triple.1 hw
    have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
    have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
    have pz : φ z₁ = 0 := by rw [d1]; exact (hφ z).2.1
    rw [ew] at k
    simp only [lie_add, lie_smul, lie_self, fh, fe, ← d1, ← d2, r7, lie_neg, map_add, map_smul,
      map_neg, c0, c1, sk z f, sk z h, pz, (hφ z).2.2, smul_zero, neg_zero, add_zero] at k
    exact (mul_eq_zero.1 k).resolve_left two_ne_zero
  have cb : ∀ x, φ ⁅z₁, x⁆ = 0 := fun x => by rw [d1, if', ca, neg_zero]
  have cc : ∀ x, φ ⁅z₂, x⁆ = 0 := fun x => by rw [d2, if', cb, neg_zero]
  have key : ∀ x, φ x = 0 → ∀ y, φ ⁅x, y⁆ = 0 := fun x hx y => by
    obtain ⟨p, q, r, w, hw, rfl⟩ := kφ _ hx
    obtain ⟨p', q', r', rfl⟩ := Submodule.mem_span_triple.1 hw
    simp only [add_lie, smul_lie, map_add, map_smul, ca, cb, cc, (hφ y).1, (hφ y).2.1, (hφ y).2.2,
      smul_zero, add_zero]
  obtain ⟨v, hv⟩ : ∃ v, φ v ≠ 0 := by
    by_contra! k
    exact φ0 (LinearMap.ext k)
  have ex : ∀ y, ∃ c : ℂ, ∃ w, φ w = 0 ∧ y = w + c • v := fun y =>
    ⟨φ y / φ v, y - (φ y / φ v) • v, by
      rw [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ hv, sub_self], by abel⟩
  refine φ0 (LinearMap.ext fun x => ?_)
  have : x ∈ Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} := by rw [hL]; trivial
  refine (Submodule.span_le (p := LinearMap.ker φ)).2 ?_ this
  rintro _ ⟨x, y, rfl⟩
  obtain ⟨c, w, hw, rfl⟩ := ex x
  obtain ⟨c', w', hw', rfl⟩ := ex y
  change φ _ = 0
  rw [add_lie, map_add, key w hw, zero_add, lie_add, map_add, sk _ w', key w' hw', neg_zero,
    zero_add, smul_lie, lie_smul, lie_self, smul_zero, smul_zero, map_zero]

end

section weightOne

variable (t : IsSl2Triple h e f) (hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ))
  (hE : ∀ x ∈ tripleCompl h e f, ⁅e, ⁅e, x⁆⁆ = 0)
include t hE

/-- If the square of `ad e` is zero on the complement, then `ad h` is the identity on the image of
`ad e`. -/
theorem lie_h_lie_e {x : L} (hx : x ∈ tripleCompl h e f) : ⁅h, ⁅e, x⁆⁆ = ⁅e, x⁆ := by
  have he := t.lie_h_e_smul ℂ
  have ef := t.lie_e_f
  have a1 : ⁅h, ⁅e, x⁆⁆ = (2 : ℂ) • ⁅e, x⁆ + ⁅e, ⁅h, x⁆⁆ := by rw [leibniz_lie, he, smul_lie]
  have a2 : ⁅e, ⁅f, x⁆⁆ = ⁅h, x⁆ + ⁅f, ⁅e, x⁆⁆ := by rw [leibniz_lie, ef]
  have a3 : ⁅e, ⁅f, ⁅e, x⁆⁆⁆ = ⁅h, ⁅e, x⁆⁆ := by
    rw [leibniz_lie e f, ef, hE x hx, lie_zero, add_zero]
  have a4 := hE _ (lie_mem_tripleCompl t hx).2.1
  rw [a2, lie_add, a3] at a4
  have a5 : (2 : ℂ) • ⁅h, ⁅e, x⁆⁆ = (2 : ℂ) • ⁅e, x⁆ := by
    linear_combination (norm := module) a1 + a4
  exact smul_right_injective L two_ne_zero a5

/-- The square of `ad f` is zero on the image of `ad e`. -/
theorem lie_f_lie_f_lie_e {x : L} (hx : x ∈ tripleCompl h e f) : ⁅f, ⁅f, ⁅e, x⁆⁆⁆ = 0 := by
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have m := (lie_mem_tripleCompl t hx).1
  have a1 := lie_h_lie_e t hE hx
  have a2 : ⁅h, ⁅f, ⁅e, x⁆⁆⁆ = -⁅f, ⁅e, x⁆⁆ := by
    rw [leibniz_lie, hf, a1, neg_lie, smul_lie]; module
  have a3 : ⁅h, ⁅f, ⁅f, ⁅e, x⁆⁆⁆⁆ = -((3 : ℂ) • ⁅f, ⁅f, ⁅e, x⁆⁆⁆) := by
    rw [leibniz_lie h f, hf, a2, neg_lie, smul_lie, lie_neg]; module
  have a4 : ⁅e, ⁅f, ⁅e, x⁆⁆⁆ = ⁅e, x⁆ := by
    rw [leibniz_lie e f, ef, hE x hx, lie_zero, add_zero, a1]
  have a5 : ⁅e, ⁅f, ⁅f, ⁅e, x⁆⁆⁆⁆ = 0 := by
    rw [leibniz_lie e f, ef, a2, a4]; abel
  have a6 := lie_h_lie_e t hE (lie_mem_tripleCompl t (lie_mem_tripleCompl t
    (lie_mem_tripleCompl t m).2.1).2.1).2.1
  have a7 : ⁅e, ⁅f, ⁅f, ⁅f, ⁅e, x⁆⁆⁆⁆⁆ = -((3 : ℂ) • ⁅f, ⁅f, ⁅e, x⁆⁆⁆) := by
    rw [leibniz_lie e f, ef, a5, lie_zero, add_zero, a3]
  rw [a7, lie_neg, lie_smul, a3] at a6
  have : (12 : ℂ) • ⁅f, ⁅f, ⁅e, x⁆⁆⁆ = 0 := by linear_combination (norm := module) a6
  exact (smul_eq_zero.1 this).resolve_left (by norm_num)

/-- The part of a vector of the complement that commutes with the triple. -/
theorem lie_sub_eq_zero {x : L} (hx : x ∈ tripleCompl h e f) :
    ⁅e, x - ⁅e, ⁅f, x⁆⁆ - ⁅f, ⁅e, x⁆⁆⁆ = 0 ∧ ⁅f, x - ⁅e, ⁅f, x⁆⁆ - ⁅f, ⁅e, x⁆⁆⁆ = 0 := by
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have mx := lie_mem_tripleCompl t hx
  have a1 := lie_h_lie_e t hE hx
  have a2 := lie_h_lie_e t hE mx.2.1
  obtain ⟨y, dy⟩ : ∃ y, y = x - ⁅e, ⁅f, x⁆⁆ - ⁅f, ⁅e, x⁆⁆ := ⟨_, rfl⟩
  have my : y ∈ tripleCompl h e f := by
    rw [dy]
    exact Submodule.sub_mem _ (Submodule.sub_mem _ hx (lie_mem_tripleCompl t mx.2.1).1)
      (lie_mem_tripleCompl t mx.1).2.1
  have ey : ⁅e, y⁆ = 0 := by
    rw [dy, lie_sub, lie_sub, hE _ mx.2.1, leibniz_lie e f, ef, hE x hx, lie_zero, add_zero, a1]
    abel
  have hy : ⁅h, y⁆ = 0 := by
    have k : ⁅h, x⁆ = ⁅e, ⁅f, x⁆⁆ - ⁅f, ⁅e, x⁆⁆ := by rw [← ef, lie_lie]
    rw [dy, lie_sub, lie_sub, a2, leibniz_lie h f, hf, a1, neg_lie, smul_lie, k]; module
  rw [← dy]
  refine ⟨ey, ?_⟩
  have b1 : ⁅e, ⁅f, y⁆⁆ = 0 := by rw [leibniz_lie, ef, hy, ey, lie_zero, add_zero]
  have b2 : ⁅h, ⁅f, y⁆⁆ = -((2 : ℂ) • ⁅f, y⁆) := by
    rw [leibniz_lie, hf, hy, lie_zero, add_zero, neg_lie, smul_lie]
  have b3 := lie_h_lie_e t hE (lie_mem_tripleCompl t (lie_mem_tripleCompl t my).2.1).2.1
  have b4 : ⁅e, ⁅f, ⁅f, y⁆⁆⁆ = -((2 : ℂ) • ⁅f, y⁆) := by
    rw [leibniz_lie e f, ef, b1, lie_zero, add_zero, b2]
  rw [b4, lie_neg, lie_smul, b2] at b3
  have : (6 : ℂ) • ⁅f, y⁆ = 0 := by linear_combination (norm := module) b3
  exact (smul_eq_zero.1 this).resolve_left (by norm_num)

variable (hC : ∀ x ∈ tripleCompl h e f, ⁅e, x⁆ = 0 → ⁅f, x⁆ = 0 → x = 0)

include hC in
/-- An element of the triple acts on the complement with a square that is a scalar. -/
theorem lie_lie_of_weight_one {x : L} (hx : x ∈ tripleCompl h e f) (α β γ : ℂ) :
    ⁅α • e + β • f + γ • h, ⁅α • e + β • f + γ • h, x⁆⁆ = (γ ^ 2 + α * β) • x := by
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have mx := lie_mem_tripleCompl t hx
  have a1 := lie_h_lie_e t hE hx
  have a2 := lie_h_lie_e t hE mx.2.1
  have k : ⁅h, x⁆ = ⁅e, ⁅f, x⁆⁆ - ⁅f, ⁅e, x⁆⁆ := by rw [← ef, lie_lie]
  have s : x = ⁅e, ⁅f, x⁆⁆ + ⁅f, ⁅e, x⁆⁆ := by
    obtain ⟨b1, b2⟩ := lie_sub_eq_zero t hE hx
    have := hC _ (Submodule.sub_mem _ (Submodule.sub_mem _ hx (lie_mem_tripleCompl t mx.2.1).1)
      (lie_mem_tripleCompl t mx.1).2.1) b1 b2
    rw [← sub_eq_zero, ← this]; abel
  have hhe : ⁅h, ⁅f, ⁅e, x⁆⁆⁆ = -⁅f, ⁅e, x⁆⁆ := by
    rw [leibniz_lie, hf, a1, neg_lie, smul_lie]; module
  have ff : ⁅f, ⁅f, x⁆⁆ = 0 := by
    have k1 := lie_f_lie_f_lie_e t hE mx.2.1
    have k2 := lie_f_lie_f_lie_e t hE hx
    have := congrArg (fun y => ⁅f, ⁅f, y⁆⁆) s
    simp only [lie_add, k1, k2, add_zero] at this
    exact this
  have eh : ⁅e, ⁅h, x⁆⁆ = -⁅e, x⁆ := by
    have : ⁅h, ⁅e, x⁆⁆ = (2 : ℂ) • ⁅e, x⁆ + ⁅e, ⁅h, x⁆⁆ := by
      rw [leibniz_lie, t.lie_h_e_smul ℂ, smul_lie]
    rw [a1] at this
    linear_combination (norm := module) -this
  have hf1 : ⁅h, ⁅f, x⁆⁆ = -⁅f, x⁆ := by
    have : ⁅e, ⁅f, ⁅f, x⁆⁆⁆ = ⁅h, ⁅f, x⁆⁆ + ⁅f, ⁅e, ⁅f, x⁆⁆⁆ := by rw [leibniz_lie e f, ef]
    have k2 : ⁅f, ⁅e, ⁅f, x⁆⁆⁆ = ⁅f, x⁆ := by
      have := congrArg (fun y => ⁅f, y⁆) s
      simp only [lie_add, lie_f_lie_f_lie_e t hE hx, add_zero] at this
      exact this.symm
    rw [ff, lie_zero, k2] at this
    exact (neg_eq_of_add_eq_zero_left this.symm).symm
  have fh : ⁅f, ⁅h, x⁆⁆ = ⁅f, x⁆ := by
    have : ⁅h, ⁅f, x⁆⁆ = -((2 : ℂ) • ⁅f, x⁆) + ⁅f, ⁅h, x⁆⁆ := by
      rw [leibniz_lie, hf, neg_lie, smul_lie]
    rw [hf1] at this
    linear_combination (norm := module) -this
  have hh : ⁅h, ⁅h, x⁆⁆ = x := by
    conv_rhs => rw [s]
    rw [k, lie_sub, a2, hhe]; abel
  simp only [add_lie, smul_lie, lie_add, lie_smul, hE x hx, ff, hh, eh, fh, a1, hf1]
  linear_combination (norm := module) (-(α * β)) • s

include hκ hC in
/-- If the complement has only the weights 1 and -1, then it is commutative. -/
theorem commute_of_weight_one {x y : L} (hx : x ∈ tripleCompl h e f) (hy : y ∈ tripleCompl h e f) :
    ⁅x, y⁆ = 0 := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have hh : ∀ m ∈ tripleCompl h e f, ⁅h, ⁅h, m⁆⁆ = m := fun m hm => by
    have := lie_lie_of_weight_one t hE hC hm 0 0 1
    simpa using this
  -- the weight spaces of `ad h` for the weights 2 and 0
  have w2 : ∀ u : L, ⁅h, u⁆ = (2 : ℂ) • u → ∃ c : ℂ, u = c • e := fun u hu => by
    obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ u
    obtain ⟨m, em⟩ : ∃ m, m = u - (p • e + q • f + r • h) := ⟨_, rfl⟩
    rw [← em] at hm
    have eu : u = p • e + q • f + r • h + m := by rw [em]; abel
    have k : (0 : ℂ) • e + (4 * q) • f + (2 * r) • h = ⁅h, m⁆ - (2 : ℂ) • m := by
      rw [eu] at hu
      simp only [lie_add, lie_smul, he, hf, lie_self, smul_zero, add_zero] at hu
      linear_combination (norm := module) -hu
    obtain ⟨-, q0, r0⟩ := triple_disjoint t hκ (k ▸ Submodule.sub_mem _
      (lie_mem_tripleCompl t hm).2.2 (Submodule.smul_mem _ _ hm))
    have q0 : q = 0 := by linear_combination (1 / 4 : ℂ) * q0
    have r0 : r = 0 := by linear_combination (1 / 2 : ℂ) * r0
    rw [q0, r0] at k
    have k1 : ⁅h, m⁆ = (2 : ℂ) • m := by linear_combination (norm := module) -k
    have k2 := hh m hm
    rw [k1, lie_smul, k1] at k2
    have : (3 : ℂ) • m = 0 := by linear_combination (norm := module) k2
    have m0 := (smul_eq_zero.1 this).resolve_left (by norm_num)
    exact ⟨p, by rw [eu, q0, r0, m0]; module⟩
  have w0 : ∀ u : L, ⁅h, u⁆ = 0 → ∃ c : ℂ, u = c • h := fun u hu => by
    obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ u
    obtain ⟨m, em⟩ : ∃ m, m = u - (p • e + q • f + r • h) := ⟨_, rfl⟩
    rw [← em] at hm
    have eu : u = p • e + q • f + r • h + m := by rw [em]; abel
    have k : (-2 * p) • e + (2 * q) • f + (0 : ℂ) • h = ⁅h, m⁆ := by
      rw [eu] at hu
      simp only [lie_add, lie_smul, he, hf, lie_self, smul_zero, add_zero] at hu
      linear_combination (norm := module) -hu
    obtain ⟨p0, q0, -⟩ := triple_disjoint t hκ (k ▸ (lie_mem_tripleCompl t hm).2.2)
    have p0 : p = 0 := by linear_combination (-1 / 2 : ℂ) * p0
    have q0 : q = 0 := by linear_combination (1 / 2 : ℂ) * q0
    have k2 := hh m hm
    rw [← k, p0, q0] at k2
    have m0 : m = 0 := by rw [← k2]; simp
    exact ⟨r, by rw [eu, p0, q0, m0]; module⟩
  -- vectors of weight 1
  have wt : ∀ a ∈ tripleCompl h e f, ⁅h, a⁆ = a → ⁅e, a⁆ = 0 →
      ⁅f, ⁅f, a⁆⁆ = 0 ∧ ⁅e, ⁅f, a⁆⁆ = a ∧ ⁅h, ⁅f, a⁆⁆ = -⁅f, a⁆ := fun a ha h1 h2 => by
    have k : ⁅e, ⁅f, a⁆⁆ = a := by rw [leibniz_lie, ef, h1, h2, lie_zero, add_zero]
    refine ⟨?_, k, by rw [leibniz_lie, hf, h1, neg_lie, smul_lie]; module⟩
    have := lie_f_lie_f_lie_e t hE (lie_mem_tripleCompl t ha).2.1
    rwa [k] at this
  have c0 : ∀ a ∈ tripleCompl h e f, ⁅h, a⁆ = a → ⁅e, a⁆ = 0 → ⁅a, ⁅f, a⁆⁆ = 0 :=
    fun a ha h1 h2 => by
      obtain ⟨-, k2, k3⟩ := wt a ha h1 h2
      obtain ⟨c, hc⟩ := w0 ⁅a, ⁅f, a⁆⁆ (by rw [leibniz_lie, h1, k3, lie_neg, add_neg_cancel])
      have : ⁅e, ⁅a, ⁅f, a⁆⁆⁆ = 0 := by rw [leibniz_lie, h2, zero_lie, k2, lie_self, add_zero]
      rw [hc, lie_smul, eh] at this
      have : c = 0 := ((smul_eq_zero.1 this).resolve_right
        (neg_ne_zero.2 (smul_ne_zero two_ne_zero t.e_ne_zero)))
      rw [hc, this, zero_smul]
  have ab : ∀ a ∈ tripleCompl h e f, ⁅h, a⁆ = a → ⁅e, a⁆ = 0 →
      ∀ b ∈ tripleCompl h e f, ⁅h, b⁆ = b → ⁅e, b⁆ = 0 →
      ⁅a, b⁆ = 0 ∧ ⁅⁅f, a⁆, b⁆ = 0 ∧ ⁅⁅f, a⁆, ⁅f, b⁆⁆ = 0 := fun a ha h1 h2 b hb h1' h2' => by
    obtain ⟨k1, k2, k3⟩ := wt a ha h1 h2
    obtain ⟨c, hc⟩ := w2 ⁅a, b⁆ (by rw [leibniz_lie, h1, h1', two_smul])
    obtain ⟨c', hc'⟩ := w0 ⁅⁅f, a⁆, b⁆ (by rw [leibniz_lie, k3, h1', neg_lie, neg_add_cancel])
    have e1 : (c + 2 * c') • e = 0 := by
      have : ⁅e, ⁅⁅f, a⁆, b⁆⁆ = ⁅a, b⁆ := by rw [leibniz_lie, k2, h2', lie_zero, add_zero]
      rw [hc, hc', lie_smul, eh] at this
      linear_combination (norm := module) -this
    have e1 := (smul_eq_zero.1 e1).resolve_right t.e_ne_zero
    have e2 : (c - c') • a = 0 := by
      have : ⁅⁅a, ⁅f, a⁆⁆, b⁆ = ⁅a, ⁅⁅f, a⁆, b⁆⁆ - ⁅⁅f, a⁆, ⁅a, b⁆⁆ := lie_lie _ _ _
      rw [c0 a ha h1 h2, zero_lie, hc, hc', lie_smul, lie_smul, ← lie_skew a h, h1,
        ← lie_skew _ e, k2] at this
      linear_combination (norm := module) -this
    have z1 : ⁅a, b⁆ = 0 := by
      rcases smul_eq_zero.1 e2 with k | k
      · have : c = 0 := by linear_combination (1 / 3 : ℂ) * e1 + (2 / 3 : ℂ) * k
        rw [hc, this, zero_smul]
      · rw [k, zero_lie]
    have z2 : ⁅⁅f, a⁆, b⁆ = 0 := by
      rcases smul_eq_zero.1 e2 with k | k
      · have : c' = 0 := by linear_combination (1 / 3 : ℂ) * e1 - (1 / 3 : ℂ) * k
        rw [hc', this, zero_smul]
      · rw [k, lie_zero, zero_lie]
    refine ⟨z1, z2, ?_⟩
    have := congrArg (fun u => ⁅f, u⁆) z2
    change ⁅f, ⁅⁅f, a⁆, b⁆⁆ = ⁅f, (0 : L)⁆ at this
    rwa [leibniz_lie f, k1, zero_lie, zero_add, lie_zero] at this
  -- every vector is `a + [f, b]` with vectors `a`, `b` of weight 1
  have dec : ∀ x ∈ tripleCompl h e f, ∃ a ∈ tripleCompl h e f, ∃ b ∈ tripleCompl h e f,
      x = a + ⁅f, b⁆ ∧ (⁅h, a⁆ = a ∧ ⁅e, a⁆ = 0) ∧ ⁅h, b⁆ = b ∧ ⁅e, b⁆ = 0 := fun x hx => by
    have mx := lie_mem_tripleCompl t hx
    have m1 := (lie_mem_tripleCompl t mx.2.1).1
    refine ⟨_, m1, _, mx.1, ?_, ⟨lie_h_lie_e t hE mx.2.1, hE _ mx.2.1⟩, lie_h_lie_e t hE hx,
      hE x hx⟩
    obtain ⟨b1, b2⟩ := lie_sub_eq_zero t hE hx
    have := hC _ (Submodule.sub_mem _ (Submodule.sub_mem _ hx m1)
      (lie_mem_tripleCompl t mx.1).2.1) b1 b2
    rw [← sub_eq_zero, ← this]; abel
  obtain ⟨a, ha, b, hb, rfl, ⟨a1, a2⟩, b1, b2⟩ := dec x hx
  obtain ⟨a', ha', b', hb', rfl, ⟨a1', a2'⟩, b1', b2'⟩ := dec y hy
  have k1 := ab a ha a1 a2 a' ha' a1' a2'
  have k2 := ab b hb b1 b2 a' ha' a1' a2'
  have k3 := ab b hb b1 b2 b' hb' b1' b2'
  have k4 := ab b' hb' b1' b2' a ha a1 a2
  have k5 : ⁅a, ⁅f, b'⁆⁆ = 0 := by rw [← lie_skew, k4.2.1, neg_zero]
  rw [add_lie, lie_add, lie_add, k1.1, k2.2.1, k3.2.2, k5, add_zero, add_zero]

include hκ in
/-- In dimension 7 a Lie algebra that is spanned by its brackets has no complement with the weights
1, 0, 0, -1. -/
theorem no_mixed_weight [Module.Finite ℂ L] (h7 : finrank ℂ L = 7)
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) {z : L}
    (hz : z ∈ tripleCompl h e f) (z0 : z ≠ 0) (r1 : ⁅h, z⁆ = z) (r2 : ⁅e, z⁆ = 0) :
    ∀ x ∈ tripleCompl h e f, ⁅e, x⁆ = 0 → ⁅f, x⁆ = 0 → x = 0 := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have d := finrank_tripleCompl_add t hκ
  by_contra! hy
  obtain ⟨y₀, m₀, e₀, f₀, n₀⟩ := hy
  have hH : ∀ x : L, ⁅e, x⁆ = 0 → ⁅f, x⁆ = 0 → ⁅h, x⁆ = 0 := fun x h1 h2 => by
    rw [← ef, lie_lie, h1, h2, lie_zero, lie_zero, sub_zero]
  let A : Submodule ℂ L := tripleCompl h e f ⊓ LinearMap.ker (toEnd ℂ L L e) ⊓
    LinearMap.ker (toEnd ℂ L L h - 1)
  have hA : ∀ a, a ∈ A ↔ (a ∈ tripleCompl h e f ∧ ⁅e, a⁆ = 0) ∧ ⁅h, a⁆ = a := fun a => by
    change (_ ∧ ⁅e, a⁆ = 0) ∧ ⁅h, a⁆ - a = 0 ↔ _
    rw [sub_eq_zero]
    exact Iff.rfl
  let C : Submodule ℂ L := tripleCompl h e f ⊓ LinearMap.ker (toEnd ℂ L L e) ⊓
    LinearMap.ker (toEnd ℂ L L f)
  have hC : ∀ a, a ∈ C ↔ (a ∈ tripleCompl h e f ∧ ⁅e, a⁆ = 0) ∧ ⁅f, a⁆ = 0 := fun a => Iff.rfl
  have fa : ∀ a ∈ A, ⁅e, ⁅f, a⁆⁆ = a := fun a ha => by
    rw [leibniz_lie, ef, ((hA a).1 ha).1.2, ((hA a).1 ha).2, lie_zero, add_zero]
  -- the dimensions of the weight spaces
  let Ψ : A × A × C →ₗ[ℂ] tripleCompl h e f :=
    LinearMap.codRestrict _ (A.subtype.coprod
      (((toEnd ℂ L L f) ∘ₗ A.subtype).coprod C.subtype)) fun x => Submodule.add_mem _
        ((hA _).1 x.1.2).1.1 (Submodule.add_mem _ (lie_mem_tripleCompl t ((hA _).1 x.2.1.2).1.1).2.1
          ((hC _).1 x.2.2.2).1.1)
  have hΨ : ∀ x, ((Ψ x : tripleCompl h e f) : L) = x.1 + (⁅f, (x.2.1 : L)⁆ + x.2.2) := fun _ => rfl
  have un : ∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ C, a + (⁅f, b⁆ + c) = 0 → a = 0 ∧ b = 0 ∧ c = 0 :=
    fun a ha b hb c hc k => by
      have k1 := congrArg (fun x => ⁅e, x⁆) k
      simp only [lie_add, ((hA a).1 ha).1.2, fa b hb, ((hC c).1 hc).1.2, zero_add, add_zero,
        lie_zero] at k1
      rw [k1, lie_zero, zero_add] at k
      have k2 := congrArg (fun x => ⁅h, x⁆) k
      simp only [lie_add, ((hA a).1 ha).2, hH c ((hC c).1 hc).1.2 ((hC c).1 hc).2, add_zero,
        lie_zero] at k2
      rw [k2, zero_add] at k
      exact ⟨k2, k1, k⟩
  have bij : Function.Bijective Ψ := by
    constructor
    · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      have := congrArg Subtype.val hx
      rw [hΨ] at this
      obtain ⟨a, b, c⟩ := un _ x.1.2 _ x.2.1.2 _ x.2.2.2 this
      exact Prod.ext (Subtype.ext a) (Prod.ext (Subtype.ext b) (Subtype.ext c))
    · intro x
      have mx := lie_mem_tripleCompl t x.2
      have m1 := (lie_mem_tripleCompl t mx.2.1).1
      obtain ⟨b1, b2⟩ := lie_sub_eq_zero t hE x.2
      refine ⟨⟨⟨_, (hA _).2 ⟨⟨m1, hE _ mx.2.1⟩, lie_h_lie_e t hE mx.2.1⟩⟩,
        ⟨_, (hA _).2 ⟨⟨mx.1, hE _ x.2⟩, lie_h_lie_e t hE x.2⟩⟩,
        ⟨_, (hC _).2 ⟨⟨Submodule.sub_mem _ (Submodule.sub_mem _ x.2 m1)
          (lie_mem_tripleCompl t mx.1).2.1, b1⟩, b2⟩⟩⟩, Subtype.ext ?_⟩
      rw [hΨ]
      change ⁅e, ⁅f, (x : L)⁆⁆ + (⁅f, ⁅e, (x : L)⁆⁆ + ((x : L) - ⁅e, ⁅f, (x : L)⁆⁆ -
        ⁅f, ⁅e, (x : L)⁆⁆)) = _
      abel
  have dim := (LinearEquiv.ofBijective Ψ bij).finrank_eq
  rw [finrank_prod, finrank_prod] at dim
  have mzA : z ∈ A := (hA z).2 ⟨⟨hz, r2⟩, r1⟩
  have pA : 0 < finrank ℂ A := finrank_pos_iff_exists_ne_zero.2
    ⟨⟨z, mzA⟩, fun k => z0 (congrArg Subtype.val k)⟩
  have pC : 0 < finrank ℂ C := finrank_pos_iff_exists_ne_zero.2
    ⟨⟨y₀, (hC _).2 ⟨⟨m₀, e₀⟩, f₀⟩⟩, fun k => n₀ (congrArg Subtype.val k)⟩
  have dA : finrank ℂ A = 1 := by omega
  have dC : finrank ℂ C = 2 := by omega
  -- the vector `z' = [f, z]` and the brackets with the vectors of weight 0
  obtain ⟨z', dz⟩ : ∃ z', z' = ⁅f, z⁆ := ⟨_, rfl⟩
  have r3 : ⁅e, z'⁆ = z := by rw [dz, fa z mzA]
  have r4 : ⁅f, z'⁆ = 0 := by
    have := lie_f_lie_f_lie_e t hE (lie_mem_tripleCompl t hz).2.1
    rwa [fa z mzA, ← dz] at this
  have r5 : ⁅h, z'⁆ = -z' := by rw [dz, leibniz_lie, hf, r1, neg_lie, smul_lie]; module
  have mA : ∀ a ∈ A, ∃ c : ℂ, a = c • z := fun a ha => by
    obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (⟨z, mzA⟩ : A)
      (fun k => z0 (congrArg Subtype.val k))).1 dA ⟨a, ha⟩
    exact ⟨c, (congrArg Subtype.val hc).symm⟩
  have sw : ∀ x y : L, ⁅x, y⁆ = 0 → ⁅y, x⁆ = 0 := fun x y k => by rw [← lie_skew, k, neg_zero]
  have mC : ∀ x, ⁅e, x⁆ = 0 → ⁅f, x⁆ = 0 → x ∈ C := fun x h1 h2 => by
    refine (hC x).2 ⟨⟨mem_tripleCompl.2 ⟨?_, ?_, ?_⟩, h1⟩, h2⟩
    · have := traceForm_apply_lie_apply ℂ L L h e x
      rw [he, h1, map_zero, map_smul, LinearMap.smul_apply] at this
      exact (smul_eq_zero.1 this).resolve_left two_ne_zero
    · have := traceForm_apply_lie_apply ℂ L L h f x
      rw [hf, h2, map_zero, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply,
        neg_eq_zero] at this
      exact (smul_eq_zero.1 this).resolve_left two_ne_zero
    · have := traceForm_apply_lie_apply ℂ L L e f x
      rwa [ef, h2, map_zero] at this
  have cz : ∀ y ∈ C, ∃ c : ℂ, ⁅y, z⁆ = c • z ∧ ⁅y, z'⁆ = c • z' := fun y hy => by
    obtain ⟨⟨-, h1⟩, h2⟩ := (hC y).1 hy
    have h3 := hH y h1 h2
    obtain ⟨c, hc⟩ := mA ⁅y, z⁆ ((hA _).2 ⟨⟨mem_tripleCompl.2 (by
      simp only [← traceForm_apply_lie_apply, h1, h2, h3, map_zero, LinearMap.zero_apply,
        and_self]), by rw [leibniz_lie, h1, zero_lie, r2, lie_zero, add_zero]⟩, by
      rw [leibniz_lie, h3, zero_lie, r1, zero_add]⟩)
    exact ⟨c, hc, by rw [dz, leibniz_lie, sw f y h2, zero_lie, zero_add, hc, lie_smul]⟩
  obtain ⟨y₁, n₁, hy₁⟩ := exists_span_pair dC (mC y₀ e₀ f₀) n₀
  obtain ⟨g, dg⟩ : ∃ g, g = ⁅y₀, y₁⁆ := ⟨_, rfl⟩
  have cc : ∀ y ∈ C, ∀ y' ∈ C, ∃ c : ℂ, ⁅y, y'⁆ = c • g := fun y hy y' hy' => by
    obtain ⟨p, q, rfl⟩ := hy₁ y hy
    obtain ⟨p', q', rfl⟩ := hy₁ y' hy'
    refine ⟨p * q' - q * p', ?_⟩
    simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, ← lie_skew y₁ y₀, ← dg]
    module
  obtain ⟨c₀, dc⟩ : ∃ c₀, c₀ = ⁅z, z'⁆ := ⟨_, rfl⟩
  have mc : c₀ ∈ C := mC _ (by rw [dc, leibniz_lie, r2, r3, zero_lie, lie_self, add_zero])
    (by rw [dc, leibniz_lie, ← dz, r4, lie_self, lie_zero, add_zero])
  have mg : g ∈ C := by
    obtain ⟨⟨-, h1⟩, h2⟩ := (hC y₁).1 n₁
    exact mC _ (by rw [dg, leibniz_lie, e₀, h1, zero_lie, lie_zero, add_zero])
      (by rw [dg, leibniz_lie, f₀, h2, zero_lie, lie_zero, add_zero])
  -- the vectors of weight 0 are combinations of `c₀` and `g`
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  let U : Submodule ℂ L := Submodule.span ℂ {e, f, h} ⊔
    (Submodule.span ℂ {z, z'} ⊔ Submodule.span ℂ {c₀, g})
  have hU : ∀ x, x ∈ U := fun x => by
    have : x ∈ Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} := by rw [hL]; trivial
    refine Submodule.span_le.2 ?_ this
    have dec : ∀ x : L, ∃ p q r a b : ℂ, ∃ c ∈ C,
        x = p • e + q • f + r • h + (a • z + b • z' + c) := fun x => by
      obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ x
      obtain ⟨m, em⟩ := bij.2 ⟨_, hm⟩
      have em := congrArg Subtype.val em
      rw [hΨ] at em
      obtain ⟨a, ha⟩ := mA _ m.1.2
      obtain ⟨b, hb⟩ := mA _ m.2.1.2
      rw [ha, hb, lie_smul, ← dz] at em
      exact ⟨p, q, r, a, b, _, m.2.2.2, by rw [add_assoc (a • z), em]; module⟩
    rintro _ ⟨x, x', rfl⟩
    obtain ⟨p, q, r, a, b, c, mc, rfl⟩ := dec x
    obtain ⟨p', q', r', a', b', c', mc', rfl⟩ := dec x'
    obtain ⟨⟨-, h1⟩, h2⟩ := (hC c).1 mc
    obtain ⟨⟨-, h1'⟩, h2'⟩ := (hC c').1 mc'
    obtain ⟨χ, x1, x2⟩ := cz c mc
    obtain ⟨χ', x1', x2'⟩ := cz c' mc'
    obtain ⟨k, hk⟩ := cc c mc c' mc'
    refine Submodule.mem_sup.2 ⟨(2 * (r * p' - p * r')) • e + (2 * (q * r' - r * q')) • f +
      (p * q' - q * p') • h, Submodule.mem_span_triple.2 ⟨_, _, _, rfl⟩, _,
      Submodule.mem_sup.2 ⟨(p * b' + r * a' - p' * b - r' * a + χ * a' - χ' * a) • z +
        (q * a' - r * b' - q' * a + r' * b + χ * b' - χ' * b) • z',
        Submodule.mem_span_pair.2 ⟨_, _, rfl⟩, (a * b' - b * a') • c₀ + k • g,
        Submodule.mem_span_pair.2 ⟨_, _, rfl⟩, rfl⟩, ?_⟩
    simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, he, hf, ef, eh, fh, fe, r1, r2, r3,
      r4, r5, ← dz, ← dc, h1', h2', hH c' h1' h2', x1, x2, hk,
      ← lie_skew z e, ← lie_skew z f, ← lie_skew z h, ← lie_skew z' e, ← lie_skew z' f,
      ← lie_skew z' h, ← lie_skew z' z, ← lie_skew z c', ← lie_skew z' c', x1', x2',
      sw e c h1, sw f c h2, sw h c (hH c h1 h2)]
    module
  have hC' : ∀ y ∈ C, ∃ m n : ℂ, y = m • c₀ + n • g := fun y hy => by
    obtain ⟨u, hu, w, hw, e1⟩ := Submodule.mem_sup.1 (hU y)
    obtain ⟨v, hv, v', hv', rfl⟩ := Submodule.mem_sup.1 hw
    obtain ⟨p, q, r, rfl⟩ := Submodule.mem_span_triple.1 hu
    obtain ⟨a, b, rfl⟩ := Submodule.mem_span_pair.1 hv
    obtain ⟨m, n, rfl⟩ := Submodule.mem_span_pair.1 hv'
    have mv : m • c₀ + n • g ∈ C := Submodule.add_mem _ (Submodule.smul_mem _ _ mc)
      (Submodule.smul_mem _ _ mg)
    have mu : p • e + q • f + r • h ∈ tripleCompl h e f := by
      rw [eq_sub_of_add_eq e1]
      exact Submodule.sub_mem _ ((hC y).1 hy).1.1 (Submodule.add_mem _ (Submodule.add_mem _
        (Submodule.smul_mem _ _ hz) (Submodule.smul_mem _ _ (by
          rw [dz]; exact (lie_mem_tripleCompl t hz).2.1))) ((hC _).1 mv).1.1)
    obtain ⟨rfl, rfl, rfl⟩ := triple_disjoint t hκ mu
    simp only [zero_smul, zero_add] at e1
    obtain ⟨a0, b0, c0⟩ := un (a • z) (A.smul_mem _ mzA) (b • z) (A.smul_mem _ mzA)
      (m • c₀ + n • g - y) (C.sub_mem mv hy) (by rw [lie_smul, ← dz, ← e1]; abel)
    exact ⟨m, n, (sub_eq_zero.1 c0).symm⟩
  have no : ∀ v : L, ¬ ∀ y ∈ C, ∃ c : ℂ, y = c • v := fun v k => by
    have le : C ≤ Submodule.span ℂ {v} := fun y hy => by
      obtain ⟨c, hc⟩ := k y hy
      exact Submodule.mem_span_singleton.2 ⟨c, hc.symm⟩
    have k1 := Submodule.finrank_mono le
    have k2 : finrank ℂ (Submodule.span ℂ {v}) ≤ 1 := by
      have := finrank_span_le_card (R := ℂ) ({v} : Set L)
      simpa using this
    omega
  obtain ⟨χ, x1, x2⟩ := cz g mg
  obtain ⟨k, hk⟩ := cc g mg c₀ mc
  have gc : ⁅g, c₀⁆ = (2 * χ) • c₀ := by
    rw [dc, leibniz_lie, x1, x2, smul_lie, lie_smul]; module
  by_cases χ0 : χ = 0
  · -- then the vectors of weight 0 commute
    rw [χ0, mul_zero, zero_smul] at gc
    have g0 : g = 0 := by
      obtain ⟨m, n, e1⟩ := hC' y₀ (mC y₀ e₀ f₀)
      obtain ⟨m', n', e2⟩ := hC' y₁ n₁
      rw [dg, e1, e2]
      simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, gc, sw g c₀ gc, smul_zero,
        add_zero]
    refine no c₀ fun y hy => ?_
    obtain ⟨m, n, e1⟩ := hC' y hy
    exact ⟨m, by rw [e1, g0, smul_zero, add_zero]⟩
  · have c1 : c₀ = (k / (2 * χ)) • g := by
      have h2 : (2 * χ) ≠ 0 := mul_ne_zero two_ne_zero χ0
      rw [div_eq_inv_mul, mul_smul, ← hk, gc, smul_smul, inv_mul_cancel₀ h2, one_smul]
    refine no g fun y hy => ?_
    obtain ⟨m, n, e1⟩ := hC' y hy
    exact ⟨m * (k / (2 * χ)) + n, by
      nth_rewrite 1 [e1]
      nth_rewrite 1 [c1]
      module⟩

end weightOne

/-- **The complement in dimension 7 with a primitive vector of weight 3.** It is commutative, and
the elements of the triple that are not nilpotent act on it by bijections. -/
theorem commute_of_weight_three [Module.Finite ℂ L] (t : IsSl2Triple h e f)
    (hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ)) (h7 : finrank ℂ L = 7) {z : L}
    (hz : z ∈ tripleCompl h e f) (P : IsSl2Triple.HasPrimitiveVectorWith t z ((3 : ℕ) : ℂ)) :
    (∀ x ∈ tripleCompl h e f, ∀ y ∈ tripleCompl h e f, ⁅x, y⁆ = 0) ∧
      ∀ α β γ : ℂ, γ ^ 2 + α * β ≠ 0 → ∀ v ∈ tripleCompl h e f, ∃ w ∈ tripleCompl h e f,
        ⁅α • e + β • f + γ • h, w⁆ = v := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have d := finrank_tripleCompl_add t hκ
  obtain ⟨z₁, d1⟩ : ∃ z₁, z₁ = ⁅f, z⁆ := ⟨_, rfl⟩
  obtain ⟨z₂, d2⟩ : ∃ z₂, z₂ = ⁅f, z₁⁆ := ⟨_, rfl⟩
  obtain ⟨z₃, d3⟩ : ∃ z₃, z₃ = ⁅f, z₂⁆ := ⟨_, rfl⟩
  have m1 : z₁ ∈ tripleCompl h e f := by rw [d1]; exact (lie_mem_tripleCompl t hz).2.1
  have m2 : z₂ ∈ tripleCompl h e f := by rw [d2]; exact (lie_mem_tripleCompl t m1).2.1
  have m3 : z₃ ∈ tripleCompl h e f := by rw [d3]; exact (lie_mem_tripleCompl t m2).2.1
  have h0 : ⁅h, z⁆ = (3 : ℂ) • z := by have := P.lie_h; push_cast at this; exact this
  have e0 : ⁅e, z⁆ = 0 := P.lie_e
  have h1 : ⁅h, z₁⁆ = z₁ := by rw [d1, leibniz_lie, hf, h0, lie_smul, neg_lie, smul_lie]; module
  have h2 : ⁅h, z₂⁆ = -z₂ := by rw [d2, leibniz_lie, hf, h1, neg_lie, smul_lie]; module
  have h3 : ⁅h, z₃⁆ = -((3 : ℂ) • z₃) := by
    rw [d3, leibniz_lie, hf, h2, lie_neg, neg_lie, smul_lie]; module
  have e1 : ⁅e, z₁⁆ = (3 : ℂ) • z := by rw [d1, leibniz_lie, ef, h0, e0, lie_zero, add_zero]
  have e2 : ⁅e, z₂⁆ = (4 : ℂ) • z₁ := by
    rw [d2, leibniz_lie, ef, h1, e1, lie_smul, ← d1]; module
  have e3 : ⁅e, z₃⁆ = (3 : ℂ) • z₂ := by
    rw [d3, leibniz_lie, ef, h2, e2, lie_smul, ← d2]; module
  have f3 : ⁅f, z₃⁆ = 0 := by
    have := P.pow_toEnd_f_eq_zero_of_eq_nat rfl
    rw [pow_succ', pow_succ', pow_two, Module.End.mul_apply, Module.End.mul_apply,
      Module.End.mul_apply] at this
    rw [d3, d2, d1]; exact this
  have three : (3 : ℂ) ≠ 0 := by norm_num
  have n1 : z₁ ≠ 0 := fun k => P.ne_zero (by
    rw [k, lie_zero] at e1; exact (smul_eq_zero.1 e1.symm).resolve_left three)
  have n2 : z₂ ≠ 0 := fun k => n1 (by
    rw [k, lie_zero] at e2; exact (smul_eq_zero.1 e2.symm).resolve_left (by norm_num))
  have n3 : z₃ ≠ 0 := fun k => n2 (by
    rw [k, lie_zero] at e3; exact (smul_eq_zero.1 e3.symm).resolve_left three)
  have li : LinearIndependent ℂ (![⟨z, hz⟩, ⟨z₁, m1⟩, ⟨z₂, m2⟩, ⟨z₃, m3⟩] :
      Fin 4 → tripleCompl h e f) := by
    refine LinearIndependent.of_comp (tripleCompl h e f).subtype ?_
    refine (toEnd ℂ L L h).eigenvectors_linearIndependent' ![(3 : ℂ), 1, -1, -3]
      (by intro i j; fin_cases i <;> fin_cases j <;> norm_num) _ fun i => ?_
    rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
    fin_cases i
    · exact ⟨h0, P.ne_zero⟩
    · exact ⟨h1.trans (one_smul ℂ z₁).symm, n1⟩
    · exact ⟨h2.trans (by simp), n2⟩
    · exact ⟨h3.trans (neg_smul _ _).symm, n3⟩
  let b : Basis (Fin 4) ℂ (tripleCompl h e f) :=
    basisOfLinearIndependentOfCardEqFinrank li (by rw [Fintype.card_fin]; omega)
  have hb : ⇑b = ![⟨z, hz⟩, ⟨z₁, m1⟩, ⟨z₂, m2⟩, ⟨z₃, m3⟩] :=
    coe_basisOfLinearIndependentOfCardEqFinrank _ _
  have ex : ∀ x ∈ tripleCompl h e f, ∃ p q r s : ℂ, x = p • z + q • z₁ + r • z₂ + s • z₃ :=
    fun x hx => ⟨b.repr ⟨x, hx⟩ 0, b.repr ⟨x, hx⟩ 1, b.repr ⟨x, hx⟩ 2, b.repr ⟨x, hx⟩ 3, by
      have := congrArg Subtype.val (b.sum_repr ⟨x, hx⟩)
      rw [Fin.sum_univ_four, hb] at this
      exact this.symm⟩
  have un : ∀ p q r s : ℂ, p • z + q • z₁ + r • z₂ + s • z₃ = 0 →
      p = 0 ∧ q = 0 ∧ r = 0 ∧ s = 0 := fun p q r s k => by
    have := Fintype.linearIndependent_iff.1 li ![p, q, r, s] (Subtype.ext (by
      rw [Fin.sum_univ_four]; exact k))
    exact ⟨this 0, this 1, this 2, this 3⟩
  -- the vectors of weight 4 and 0
  have w4 : ∀ u : L, ⁅h, u⁆ = (4 : ℂ) • u → u = 0 := fun u hu => by
    obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ u
    obtain ⟨m, em⟩ : ∃ m, m = u - (p • e + q • f + r • h) := ⟨_, rfl⟩
    rw [← em] at hm
    have eu : u = p • e + q • f + r • h + m := by rw [em]; abel
    have k : (2 * p) • e + (6 * q) • f + (4 * r) • h = ⁅h, m⁆ - (4 : ℂ) • m := by
      rw [eu] at hu
      simp only [lie_add, lie_smul, he, hf, lie_self, smul_zero, add_zero] at hu
      linear_combination (norm := module) -hu
    obtain ⟨p0, q0, r0⟩ := triple_disjoint t hκ (k ▸ Submodule.sub_mem _
      (lie_mem_tripleCompl t hm).2.2 (Submodule.smul_mem _ _ hm))
    have p0 : p = 0 := by linear_combination (1 / 2 : ℂ) * p0
    have q0 : q = 0 := by linear_combination (1 / 6 : ℂ) * q0
    have r0 : r = 0 := by linear_combination (1 / 4 : ℂ) * r0
    obtain ⟨a, b, c, d, rfl⟩ := ex m hm
    rw [p0, q0, r0] at k
    simp only [lie_add, lie_smul, h0, h1, h2, h3] at k
    obtain ⟨a0, b0, c0, d0⟩ := un (-a) (-3 * b) (-5 * c) (-7 * d) (by
      linear_combination (norm := module) -k)
    have a0 : a = 0 := by linear_combination -a0
    have b0 : b = 0 := by linear_combination (-1 / 3 : ℂ) * b0
    have c0 : c = 0 := by linear_combination (-1 / 5 : ℂ) * c0
    have d0 : d = 0 := by linear_combination (-1 / 7 : ℂ) * d0
    rw [eu, p0, q0, r0, a0, b0, c0, d0]; module
  have w0 : ∀ u : L, ⁅h, u⁆ = 0 → ∃ c : ℂ, u = c • h := fun u hu => by
    obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ u
    obtain ⟨m, em⟩ : ∃ m, m = u - (p • e + q • f + r • h) := ⟨_, rfl⟩
    rw [← em] at hm
    have eu : u = p • e + q • f + r • h + m := by rw [em]; abel
    have k : (-2 * p) • e + (2 * q) • f + (0 : ℂ) • h = ⁅h, m⁆ := by
      rw [eu] at hu
      simp only [lie_add, lie_smul, he, hf, lie_self, smul_zero, add_zero] at hu
      linear_combination (norm := module) -hu
    obtain ⟨p0, q0, -⟩ := triple_disjoint t hκ (k ▸ (lie_mem_tripleCompl t hm).2.2)
    have p0 : p = 0 := by linear_combination (-1 / 2 : ℂ) * p0
    have q0 : q = 0 := by linear_combination (1 / 2 : ℂ) * q0
    obtain ⟨a, b, c, d, rfl⟩ := ex m hm
    rw [p0, q0] at k
    simp only [lie_add, lie_smul, h0, h1, h2, h3] at k
    obtain ⟨a0, b0, c0, d0⟩ := un (3 * a) b (-c) (-3 * d) (by
      linear_combination (norm := module) -k)
    have a0 : a = 0 := by linear_combination (1 / 3 : ℂ) * a0
    have c0 : c = 0 := by linear_combination -c0
    have d0 : d = 0 := by linear_combination (-1 / 3 : ℂ) * d0
    exact ⟨r, by rw [eu, p0, q0, a0, b0, c0, d0]; module⟩
  -- the brackets in the complement
  have g01 : ⁅z, z₁⁆ = 0 := w4 _ (by rw [leibniz_lie, h0, h1, smul_lie]; module)
  have g02 : ⁅z, z₂⁆ = 0 := by
    have := congrArg (fun u => ⁅f, u⁆) g01
    change ⁅f, ⁅z, z₁⁆⁆ = ⁅f, (0 : L)⁆ at this
    rwa [leibniz_lie, ← d1, ← d2, lie_self, zero_add, lie_zero] at this
  have g03 : ⁅z, z₃⁆ = 0 := by
    obtain ⟨c, hc⟩ := w0 ⁅z, z₃⁆ (by rw [leibniz_lie, h0, h3, smul_lie, lie_neg, lie_smul]; module)
    have k : ⁅e, ⁅z, z₃⁆⁆ = 0 := by
      rw [leibniz_lie, e0, e3, zero_lie, lie_smul, g02, smul_zero, add_zero]
    rw [hc, lie_smul, eh] at k
    have := (smul_eq_zero.1 k).resolve_right (neg_ne_zero.2 (smul_ne_zero two_ne_zero t.e_ne_zero))
    rw [hc, this, zero_smul]
  have g12 : ⁅z₁, z₂⁆ = 0 := by
    have := congrArg (fun u => ⁅f, u⁆) g02
    change ⁅f, ⁅z, z₂⁆⁆ = ⁅f, (0 : L)⁆ at this
    rwa [leibniz_lie, ← d1, ← d3, g03, add_zero, lie_zero] at this
  have g13 : ⁅z₁, z₃⁆ = 0 := by
    have := congrArg (fun u => ⁅f, u⁆) g12
    change ⁅f, ⁅z₁, z₂⁆⁆ = ⁅f, (0 : L)⁆ at this
    rwa [leibniz_lie, ← d2, ← d3, lie_self, zero_add, lie_zero] at this
  have g23 : ⁅z₂, z₃⁆ = 0 := by
    have := congrArg (fun u => ⁅f, u⁆) g13
    change ⁅f, ⁅z₁, z₃⁆⁆ = ⁅f, (0 : L)⁆ at this
    rwa [leibniz_lie, ← d2, f3, lie_zero, add_zero, lie_zero] at this
  have sw : ∀ x y : L, ⁅x, y⁆ = 0 → ⁅y, x⁆ = 0 := fun x y k => by rw [← lie_skew, k, neg_zero]
  refine ⟨fun x hx y hy => ?_, fun α β γ c0 v hv => ?_⟩
  · obtain ⟨a, b, c, d, rfl⟩ := ex x hx
    obtain ⟨a', b', c', d', rfl⟩ := ex y hy
    simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, g01, g02, g03, g12, g13, g23,
      sw _ _ g01, sw _ _ g02, sw _ _ g03, sw _ _ g12, sw _ _ g13, sw _ _ g23, smul_zero, add_zero]
  · obtain ⟨s, ds⟩ : ∃ s, s = α • e + β • f + γ • h := ⟨_, rfl⟩
    have st : ∀ x ∈ tripleCompl h e f, ⁅s, x⁆ ∈ tripleCompl h e f := fun x hx => by
      obtain ⟨a, b, c⟩ := lie_mem_tripleCompl t hx
      rw [ds]
      simp only [add_lie, smul_lie]
      exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ a)
        (Submodule.smul_mem _ _ b)) (Submodule.smul_mem _ _ c)
    have s0 : ⁅s, z⁆ = (3 * γ) • z + β • z₁ := by
      rw [ds]; simp only [add_lie, smul_lie, e0, h0, ← d1]; module
    have s1 : ⁅s, z₁⁆ = (3 * α) • z + γ • z₁ + β • z₂ := by
      rw [ds]; simp only [add_lie, smul_lie, e1, h1, ← d2]; module
    have s2 : ⁅s, z₂⁆ = (4 * α) • z₁ - γ • z₂ + β • z₃ := by
      rw [ds]; simp only [add_lie, smul_lie, e2, h2, ← d3]; module
    have s3 : ⁅s, z₃⁆ = (3 * α) • z₂ - (3 * γ) • z₃ := by
      rw [ds]; simp only [add_lie, smul_lie, e3, h3, f3]; module
    obtain ⟨c, dc⟩ : ∃ c, c = γ ^ 2 + α * β := ⟨_, rfl⟩
    rw [← dc] at c0
    have pol : ⁅s, ⁅s, ⁅s, ⁅s, v⁆⁆⁆⁆ - (10 * c) • ⁅s, ⁅s, v⁆⁆ + (9 * c ^ 2) • v = 0 := by
      obtain ⟨p, q, r, u, rfl⟩ := ex v hv
      have q0 : ⁅s, ⁅s, z⁆⁆ = (9 * γ ^ 2 + 3 * α * β) • z + (4 * β * γ) • z₁ + β ^ 2 • z₂ := by
        simp only [s0, s1, lie_add, lie_smul]; module
      have q1 : ⁅s, ⁅s, z₁⁆⁆ = (12 * α * γ) • z + (γ ^ 2 + 7 * α * β) • z₁ + β ^ 2 • z₃ := by
        simp only [s0, s1, s2, lie_add, lie_smul]; module
      have q2 : ⁅s, ⁅s, z₂⁆⁆ = (12 * α ^ 2) • z + (γ ^ 2 + 7 * α * β) • z₂ -
          (4 * β * γ) • z₃ := by
        simp only [s1, s2, s3, lie_add, lie_sub, lie_smul]; module
      have q3 : ⁅s, ⁅s, z₃⁆⁆ = (12 * α ^ 2) • z₁ - (12 * α * γ) • z₂ +
          (9 * γ ^ 2 + 3 * α * β) • z₃ := by
        simp only [s2, s3, lie_sub, lie_smul]; module
      simp only [lie_add, lie_sub, lie_smul, q0, q1, q2, q3, dc]
      module
    refine ⟨((1 / (9 * c ^ 2)) : ℂ) • ((10 * c) • ⁅s, v⁆ - ⁅s, ⁅s, ⁅s, v⁆⁆⁆),
      Submodule.smul_mem _ _ (Submodule.sub_mem _ (Submodule.smul_mem _ _ (st _ hv))
        (st _ (st _ (st _ hv)))), ?_⟩
    rw [← ds, lie_smul, lie_sub, lie_smul,
      show (10 * c) • ⁅s, ⁅s, v⁆⁆ - ⁅s, ⁅s, ⁅s, ⁅s, v⁆⁆⁆⁆ = (9 * c ^ 2) • v by
        linear_combination (norm := module) -pol, smul_smul,
      one_div_mul_cancel (mul_ne_zero (by norm_num) (pow_ne_zero 2 c0)), one_smul]

/-- **A complex Lie algebra of dimension 7 that is spanned by its brackets** contains an
`𝔰𝔩(2)`-triple whose complement is commutative, and the elements of the triple that are not
nilpotent act on the complement by bijections. -/
theorem exists_commutative_complement [Module.Finite ℂ L] (h7 : finrank ℂ L = 7)
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) :
    ∃ h e f : L, IsSl2Triple h e f ∧ LieModule.traceForm ℂ L L h h ≠ (0 : ℂ) ∧
      (∀ x ∈ tripleCompl h e f, ∀ y ∈ tripleCompl h e f, ⁅x, y⁆ = 0) ∧
      ∀ α β γ : ℂ, γ ^ 2 + α * β ≠ 0 → ∀ v ∈ tripleCompl h e f, ∃ w ∈ tripleCompl h e f,
        ⁅α • e + β • f + γ • h, w⁆ = v := by
  have : Nontrivial L := nontrivial_of_finrank_pos (R := ℂ) (by omega)
  obtain ⟨h, e, f, t, hκ, hn⟩ := exists_triple (by omega) hL
  have hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ) := hκ
  refine ⟨h, e, f, t, hκ, ?_⟩
  have d := finrank_tripleCompl_add t hκ
  obtain ⟨n, z, hz, P, hmax⟩ := exists_primitive_max t (fun k => by
    rw [k, finrank_bot] at d; omega) hn
  have hlt := weight_lt_finrank t hz P
  have hn : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := by omega
  rcases hn with rfl | rfl | rfl | rfl
  · -- weight 0: the complement would be a Lie algebra of dimension 4 spanned by its brackets
    obtain ⟨N, eN, perf, -⟩ := exists_perfect_complement t hκ hL fun x hx => by
      have := hmax x hx
      rwa [zero_add, pow_one] at this
    refine (not_perfect_of_finrank_four (L := N) ?_ perf).elim
    have : finrank ℂ N = finrank ℂ (tripleCompl h e f) :=
      congrArg (fun S : Submodule ℂ L => finrank ℂ S) eN
    omega
  · have hE : ∀ x ∈ tripleCompl h e f, ⁅e, ⁅e, x⁆⁆ = 0 := fun x hx => by
      have := hmax x hx
      rwa [pow_two, Module.End.mul_apply] at this
    have hC := no_mixed_weight t hκ hE h7 hL hz P.ne_zero (by
      have := P.lie_h; rwa [Nat.cast_one, one_smul] at this) P.lie_e
    refine ⟨fun x hx y hy => commute_of_weight_one t hκ hE hC hx hy, fun α β γ c0 v hv => ?_⟩
    obtain ⟨a, b, c⟩ := lie_mem_tripleCompl t hv
    refine ⟨(γ ^ 2 + α * β)⁻¹ • ⁅α • e + β • f + γ • h, v⁆, Submodule.smul_mem _ _ ?_, ?_⟩
    · simp only [add_lie, smul_lie]
      exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ a)
        (Submodule.smul_mem _ _ b)) (Submodule.smul_mem _ _ c)
    · rw [lie_smul, lie_lie_of_weight_one t hE hC hv, smul_smul, inv_mul_cancel₀ c0, one_smul]
  · exact (no_weight_two t hκ hL h7 hz P).elim
  · exact commute_of_weight_three t hκ h7 hz P

end MathlibExt.ThreeSymmetric
