import MathlibExt.SlTwoTripleComplement

/-!
# The complement of an `𝔰𝔩(2)`-triple: weights 0 and 2

Let `h, e, f` be an `𝔰𝔩(2)`-triple in a complex Lie algebra `L` of dimension 6, and let `Q` be its
orthogonal complement.

* If `Q` has highest weight 0, then `Q` is a Lie algebra that commutes with the triple. If `L` is
  spanned by its brackets, `Q` has a triple of its own (`second_triple_of_weight_zero`).
* If `Q` has highest weight 2, then `L` is `𝔰𝔩(2) ⊗ ℂ[X] / (X² - c X - a)` (`exists_copy`). If the
  polynomial has two roots, `L` has two commuting triples (`triples_of_two_roots`). If it has a
  double root, `L` has a derivation of nonzero trace (`no_double_root`).

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
-/

namespace MathlibExt.ThreeSymmetric

open LieAlgebra Module
open LieModule (toEnd traceForm_comm traceForm_apply_lie_apply)

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] [Module.Finite ℂ L] {h e f : L}

local notation "𝐁" => LieModule.traceForm ℂ L L

variable (t : IsSl2Triple h e f) (hκ : LieModule.traceForm ℂ L L h h ≠ (0 : ℂ))
  (h6 : finrank ℂ L = 6)
/-- The vectors `z, f', h'` are a copy of `e, f, h` on which the triple acts in the same way. Its
brackets are given by two numbers `a` and `c`. The algebra is `𝔰𝔩(2) ⊗ ℂ[X] / (X² - c X - a)`. -/
structure IsCopy (h e f h' z f' : L) (a c : ℂ) : Prop where
  r1 : ⁅h, z⁆ = (2 : ℂ) • z
  r2 : ⁅e, z⁆ = 0
  r3 : ⁅f, z⁆ = -h'
  r4 : ⁅f, h'⁆ = (2 : ℂ) • f'
  r5 : ⁅h, h'⁆ = 0
  r6 : ⁅e, h'⁆ = -((2 : ℂ) • z)
  r7 : ⁅h, f'⁆ = -((2 : ℂ) • f')
  r8 : ⁅e, f'⁆ = h'
  r9 : ⁅f, f'⁆ = 0
  r10 : ⁅z, f'⁆ = a • h + c • h'
  r11 : ⁅z, h'⁆ = -((2 : ℂ) • (a • e + c • z))
  r12 : ⁅h', f'⁆ = -((2 : ℂ) • (a • f + c • f'))

include t hκ h6

omit [Module.Finite ℂ L] in
/-- A basis from a triple and three vectors of the complement. -/
theorem exists_triple_basis {v : Fin 3 → L} (hv : LinearIndependent ℂ v)
    (hM : ∀ i, v i ∈ tripleCompl h e f) : ∃ b : Basis (Fin 3 ⊕ Fin 3) ℂ L,
      (∀ i, b (Sum.inl i) = (![e, f, h] : Fin 3 → L) i) ∧ ∀ i, b (Sum.inr i) = v i :=
  ⟨basisOfLinearIndependentOfCardEqFinrank (triple_basis_indep t hκ hv hM) (by rw [h6]; rfl),
    fun i => by rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl,
    fun i => by rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl⟩

omit [Module.Finite ℂ L] h6 in
/-- If `e` acts by zero on the complement, then the complement is an ideal that commutes with the
triple, and it is spanned by its brackets. -/
theorem exists_perfect_complement
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤)
    (hE : ∀ x ∈ tripleCompl h e f, ⁅e, x⁆ = 0) :
    ∃ N : LieSubalgebra ℂ L, N.toSubmodule = tripleCompl h e f ∧
      Submodule.span ℂ {z : N | ∃ x y : N, ⁅x, y⁆ = z} = ⊤ ∧
      ∀ x ∈ tripleCompl h e f, ⁅f, x⁆ = 0 := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  have hH : ∀ x ∈ tripleCompl h e f, ⁅h, x⁆ = 0 := fun x hx => by
    rw [← ef, lie_lie, hE x hx, hE _ (lie_mem_tripleCompl t hx).2.1, lie_zero, sub_zero]
  have hF : ∀ x ∈ tripleCompl h e f, ⁅f, x⁆ = 0 := fun x hx => by
    have := hH _ (lie_mem_tripleCompl t hx).2.1
    rw [leibniz_lie, hH x hx, hf, lie_zero, add_zero, neg_lie, smul_lie, neg_eq_zero] at this
    exact (smul_eq_zero.1 this).resolve_left two_ne_zero
  have cl : ∀ x ∈ tripleCompl h e f, ∀ y : L, ⁅x, y⁆ ∈ tripleCompl h e f := fun x hx y => by
    rw [mem_tripleCompl]
    simp only [← traceForm_apply_lie_apply, hE x hx, hF x hx, hH x hx, map_zero,
      LinearMap.zero_apply, and_self]
  let N : LieSubalgebra ℂ L :=
    { tripleCompl h e f with lie_mem' := fun {x y} hx _ => cl x hx y }
  have hN : ∀ x : L, x ∈ N ↔ x ∈ tripleCompl h e f := fun _ => Iff.rfl
  let Q : Submodule ℂ L := (Submodule.span ℂ {z : N | ∃ x y : N, ⁅x, y⁆ = z}).map
    N.toSubmodule.subtype
  have hQ : ∀ x y, x ∈ tripleCompl h e f → y ∈ tripleCompl h e f → ⁅x, y⁆ ∈ Q := fun x y hx hy =>
    ⟨⁅(⟨x, hx⟩ : N), ⟨y, hy⟩⁆, Submodule.subset_span ⟨_, _, rfl⟩, rfl⟩
  have hQN : Q ≤ tripleCompl h e f := by
    rintro _ ⟨x, -, rfl⟩; exact x.2
  let W : Submodule ℂ L := Submodule.span ℂ {e, f, h} ⊔ Q
  have hW : ∀ x : L, x ∈ W := fun x => by
    have : x ∈ Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} := by rw [hL]; trivial
    refine Submodule.span_le.2 ?_ this
    rintro _ ⟨x, y, rfl⟩
    obtain ⟨a, b, c, hm⟩ := triple_decomp t hκ x
    obtain ⟨a', b', c', hm'⟩ := triple_decomp t hκ y
    obtain ⟨m, em⟩ : ∃ m, m = x - (a • e + b • f + c • h) := ⟨_, rfl⟩
    obtain ⟨m', em'⟩ : ∃ m', m' = y - (a' • e + b' • f + c' • h) := ⟨_, rfl⟩
    rw [← em] at hm
    rw [← em'] at hm'
    have ex : x = a • e + b • f + c • h + m := by rw [em]; abel
    have ey : y = a' • e + b' • f + c' • h + m' := by rw [em']; abel
    have k1 : ⁅m, e⁆ = 0 := by rw [← lie_skew, hE m hm, neg_zero]
    have k2 : ⁅m, f⁆ = 0 := by rw [← lie_skew, hF m hm, neg_zero]
    have k3 : ⁅m, h⁆ = 0 := by rw [← lie_skew, hH m hm, neg_zero]
    refine Submodule.mem_sup.2 ⟨(2 * (c * a' - a * c')) • e + (2 * (b * c' - c * b')) • f +
      (a * b' - b * a') • h, Submodule.mem_span_triple.2 ⟨_, _, _, rfl⟩,
      ⁅m, m'⁆, hQ m m' hm hm', ?_⟩
    rw [ex, ey]
    simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, he, hf, ef, eh, fh, fe, k1, k2, k3,
      hE m' hm', hF m' hm', hH m' hm']
    module
  have perf : Submodule.span ℂ {z : N | ∃ x y : N, ⁅x, y⁆ = z} = ⊤ := by
    rw [Submodule.eq_top_iff']
    intro x
    obtain ⟨s, hs, q, hq, e1⟩ := Submodule.mem_sup.1 (hW x)
    obtain ⟨a, b, c, rfl⟩ := Submodule.mem_span_triple.1 hs
    have : a • e + b • f + c • h ∈ tripleCompl h e f := by
      rw [eq_sub_of_add_eq e1]; exact Submodule.sub_mem _ x.2 (hQN hq)
    obtain ⟨rfl, rfl, rfl⟩ := triple_disjoint t hκ this
    simp only [zero_smul, zero_add] at e1
    obtain ⟨y, hy, hy'⟩ := hq
    have : y = x := Subtype.ext (hy'.trans e1)
    rwa [← this]
  exact ⟨N, rfl, perf, hF⟩

/-- If `e` acts by zero on the complement, then the complement contains a second triple, and the two
triples commute. -/
theorem second_triple_of_weight_zero
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤)
    (hE : ∀ x ∈ tripleCompl h e f, ⁅e, x⁆ = 0) :
    ∃ h' e' f' : L, IsSl2Triple h' e' f' ∧ ⁅e, e'⁆ = 0 ∧ ⁅e, f'⁆ = 0 ∧ ⁅f, e'⁆ = 0 ∧
      ⁅f, f'⁆ = 0 := by
  obtain ⟨N, eN, perf, hF⟩ := exists_perfect_complement t hκ hL hE
  have m : ∀ x : N, (x : L) ∈ tripleCompl h e f := fun x => eN ▸ x.2
  have d : finrank ℂ N = 3 := (congrArg (fun S : Submodule ℂ L => finrank ℂ S) eN).trans
    (finrank_tripleCompl t hκ h6)
  have nt : Nontrivial N := nontrivial_of_finrank_pos (R := ℂ) (by omega)
  obtain ⟨h', e', f', t', -⟩ := exists_triple (L := N) (by omega) perf
  refine ⟨h', e', f', ⟨fun k => t'.h_ne_zero (Subtype.ext k), congrArg Subtype.val t'.lie_e_f,
    congrArg Subtype.val t'.lie_h_e_nsmul, congrArg Subtype.val t'.lie_h_f_nsmul⟩, hE _ (m e'),
    hE _ (m f'), hF _ (m e'), hF _ (m f')⟩

/-- A primitive vector of weight 2 in the complement generates a copy of the triple. -/
theorem exists_copy {z : L} (hz : z ∈ tripleCompl h e f)
    (P : IsSl2Triple.HasPrimitiveVectorWith t z ((2 : ℕ) : ℂ)) :
    ∃ (h' f' : L) (a c : ℂ) (b : Basis (Fin 3 ⊕ Fin 3) ℂ L), IsCopy h e f h' z f' a c ∧ h' ≠ 0 ∧
      h' ∈ tripleCompl h e f ∧ (∀ i, b (Sum.inl i) = (![e, f, h] : Fin 3 → L) i) ∧
      ∀ i, b (Sum.inr i) = (![z, f', h'] : Fin 3 → L) i := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  -- the copy `e', h', f'` of the triple in the complement
  obtain ⟨h', dh⟩ : ∃ h', h' = -⁅f, z⁆ := ⟨_, rfl⟩
  obtain ⟨f', df⟩ : ∃ f', f' = (1 / 2 : ℂ) • ⁅f, h'⁆ := ⟨_, rfl⟩
  have mh : h' ∈ tripleCompl h e f := by
    rw [dh]; exact Submodule.neg_mem _ (lie_mem_tripleCompl t hz).2.1
  have mf : f' ∈ tripleCompl h e f := by
    rw [df]; exact Submodule.smul_mem _ _ (lie_mem_tripleCompl t mh).2.1
  have r1 : ⁅h, z⁆ = (2 : ℂ) • z := by have := P.lie_h; push_cast at this; exact this
  have r2 : ⁅e, z⁆ = 0 := P.lie_e
  have r3 : ⁅f, z⁆ = -h' := by rw [dh, neg_neg]
  have r4 : ⁅f, h'⁆ = (2 : ℂ) • f' := by rw [df]; module
  have r5 : ⁅h, h'⁆ = 0 := by
    rw [dh, lie_neg, leibniz_lie, hf, r1, lie_smul, neg_lie, smul_lie]; module
  have r6 : ⁅e, h'⁆ = -((2 : ℂ) • z) := by
    rw [dh, lie_neg, leibniz_lie, ef, r1, r2, lie_zero, add_zero]
  have r7 : ⁅h, f'⁆ = -((2 : ℂ) • f') := by
    rw [df, lie_smul, leibniz_lie, hf, r5, lie_zero, neg_lie, smul_lie]; module
  have r8 : ⁅e, f'⁆ = h' := by
    rw [df, lie_smul, leibniz_lie, ef, r5, r6, lie_neg, lie_smul, r3]; module
  have f2 : ((toEnd ℂ L L f) ^ 2) z = -((2 : ℂ) • f') := by
    rw [pow_two, Module.End.mul_apply]
    change ⁅f, ⁅f, z⁆⁆ = _
    rw [r3, lie_neg, r4]
  have r9 : ⁅f, f'⁆ = 0 := by
    have := P.pow_toEnd_f_eq_zero_of_eq_nat rfl
    rw [pow_succ', Module.End.mul_apply, f2] at this
    change ⁅f, -((2 : ℂ) • f')⁆ = 0 at this
    rw [lie_neg, lie_smul, neg_eq_zero] at this
    exact (smul_eq_zero.1 this).resolve_left two_ne_zero
  have h0 : h' ≠ 0 := fun k => P.pow_toEnd_f_ne_zero_of_eq_nat rfl (i := 1) (by omega) (by
    rw [pow_one]; change ⁅f, z⁆ = 0; rw [r3, k, neg_zero])
  have f0 : f' ≠ 0 := fun k => P.pow_toEnd_f_ne_zero_of_eq_nat rfl (i := 2) (by omega) (by
    rw [f2, k, smul_zero, neg_zero])
  have li : LinearIndependent ℂ ![z, f', h'] :=
    (toEnd ℂ L L h).eigenvectors_linearIndependent' ![(2 : ℂ), -2, 0]
      (by intro i j; fin_cases i <;> fin_cases j <;> norm_num) _ fun i => by
        rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
        fin_cases i
        · exact ⟨r1, P.ne_zero⟩
        · exact ⟨by change ⁅h, f'⁆ = (-2 : ℂ) • f'; rw [r7, neg_smul], f0⟩
        · exact ⟨by change ⁅h, h'⁆ = (0 : ℂ) • h'; rw [r5, zero_smul], h0⟩
  obtain ⟨b, b1, b2⟩ := exists_triple_basis t hκ h6 li (fun i => by
    fin_cases i
    exacts [hz, mf, mh])
  -- the brackets inside the complement
  obtain ⟨a, c, r10⟩ : ∃ a c : ℂ, ⁅z, f'⁆ = a • h + c • h' := by
    have w : ∀ i, toEnd ℂ L L h (b i) = Sum.elim ![(2 : ℂ), -2, 0] ![2, -2, 0] i • b i := by
      rintro (i | i)
      · rw [b1]
        fin_cases i
        · exact he
        · exact hf.trans (neg_smul _ _).symm
        · exact (lie_self h).trans (zero_smul ℂ h).symm
      · rw [b2]
        fin_cases i
        · exact r1
        · exact r7.trans (neg_smul _ _).symm
        · exact r5.trans (zero_smul ℂ h').symm
    have w0 : toEnd ℂ L L h ⁅z, f'⁆ = (0 : ℂ) • ⁅z, f'⁆ := by
      change ⁅h, ⁅z, f'⁆⁆ = _
      rw [leibniz_lie, r1, r7, smul_lie, lie_neg, lie_smul]; module
    have k := fun i => repr_eq_zero_of_eigen b w w0 (i := i)
    have k0 := k (Sum.inl 0) (by simp)
    have k1 := k (Sum.inl 1) (by simp)
    have k2 := k (Sum.inr 0) (by simp)
    have k3 := k (Sum.inr 1) (by simp)
    refine ⟨b.repr ⁅z, f'⁆ (Sum.inl 2), b.repr ⁅z, f'⁆ (Sum.inr 2), ?_⟩
    conv_lhs => rw [← b.sum_repr ⁅z, f'⁆, Fintype.sum_sum_type, Fin.sum_univ_three,
      Fin.sum_univ_three, k0, k1, k2, k3]
    simp only [zero_smul, zero_add, b1, b2]
    rfl
  have r11 : ⁅z, h'⁆ = -((2 : ℂ) • (a • e + c • z)) := by
    have := congrArg (fun x => ⁅e, x⁆) r10
    simp only [leibniz_lie e, r2, r8, zero_lie, zero_add, lie_add, lie_smul, eh, r6] at this
    rw [this]; module
  have r12 : ⁅h', f'⁆ = -((2 : ℂ) • (a • f + c • f')) := by
    have := congrArg (fun x => ⁅f, x⁆) r10
    simp only [leibniz_lie f, r3, r9, lie_zero, add_zero, lie_add, lie_smul, fh, r4,
      neg_lie] at this
    rw [← neg_neg ⁅h', f'⁆, this]; module
  exact ⟨h', f', a, c, b, ⟨r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12⟩,
    h0, mh, b1, b2⟩

omit [Module.Finite ℂ L] hκ h6 in
/-- If the polynomial `X² - c X - a` has a double root `r`, then the algebra has a derivation with
trace 3. -/
theorem no_double_root
    (hD : ∀ D : Module.End ℂ L, (∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆) → LinearMap.trace ℂ L D = 0)
    {h' z f' : L} {a r : ℂ} (C : IsCopy h e f h' z f' a (2 * r)) (ha : a = -(r * r))
    {b : Basis (Fin 3 ⊕ Fin 3) ℂ L} (b1 : ∀ i, b (Sum.inl i) = (![e, f, h] : Fin 3 → L) i)
    (b2 : ∀ i, b (Sum.inr i) = (![z, f', h'] : Fin 3 → L) i) : False := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  obtain ⟨r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12⟩ := C
  have zf' : ⁅f', z⁆ = -(a • h + (2 * r) • h') := by rw [← lie_skew, r10]
  have ze : ⁅z, e⁆ = 0 := by rw [← lie_skew, r2, neg_zero]
  have zf : ⁅z, f⁆ = h' := by rw [← lie_skew, r3, neg_neg]
  have f'e : ⁅f', e⁆ = -h' := by rw [← lie_skew, r8]
  have f'f : ⁅f', f⁆ = 0 := by rw [← lie_skew, r9, neg_zero]
  have h'e : ⁅h', e⁆ = (2 : ℂ) • z := by rw [← lie_skew, r6, neg_neg]
  have h'f : ⁅h', f⁆ = -((2 : ℂ) • f') := by rw [← lie_skew, r4]
  have h'z : ⁅h', z⁆ = (2 : ℂ) • (a • e + (2 * r) • z) := by rw [← lie_skew, r11, neg_neg]
  have := sum_repr_eq_zero b (Sum.elim ![0, 0, 0] ![z - r • e, f' - r • f, h' - r • h]) hD
    (fun D hd => by
      have D1 : D e = 0 := by have := hd (Sum.inl 0); rw [b1] at this; exact this
      have D2 : D f = 0 := by have := hd (Sum.inl 1); rw [b1] at this; exact this
      have D3 : D h = 0 := by have := hd (Sum.inl 2); rw [b1] at this; exact this
      have D4 : D z = z - r • e := by have := hd (Sum.inr 0); rw [b2] at this; exact this
      have D5 : D f' = f' - r • f := by have := hd (Sum.inr 1); rw [b2] at this; exact this
      have D6 : D h' = h' - r • h := by have := hd (Sum.inr 2); rw [b2] at this; exact this
      have f'h : ⁅f', h⁆ = (2 : ℂ) • f' := by rw [← lie_skew, r7, neg_neg]
      have h'h : ⁅h', h⁆ = 0 := by rw [← lie_skew, r5, neg_zero]
      have zh : ⁅z, h⁆ = -((2 : ℂ) • z) := by rw [← lie_skew, r1]
      have f'h' : ⁅f', h'⁆ = (2 : ℂ) • (a • f + (2 * r) • f') := by
        rw [← lie_skew, r12, neg_neg]
      rintro (i | i) (j | j) <;> simp only [b1, b2] <;> fin_cases i <;> fin_cases j <;>
        simp [he, hf, ef, eh, fh, fe, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, zf', ze,
          zf, f'e, f'f, h'e, h'f, h'z, f'h, h'h, zh, f'h', D1, D2, D3, D4, D5, D6, ha] <;> module)
  rw [Fintype.sum_sum_type, Fin.sum_univ_three, Fin.sum_univ_three] at this
  have q1 : b.repr (z - r • e) (Sum.inr 0) = 1 := by
    have e1 : z = b (Sum.inr 0) := (b2 0).symm
    have e2 : e = b (Sum.inl 0) := (b1 0).symm
    rw [e1, e2, map_sub, map_smul, b.repr_self, b.repr_self]; simp
  have q2 : b.repr (f' - r • f) (Sum.inr 1) = 1 := by
    have e1 : f' = b (Sum.inr 1) := (b2 1).symm
    have e2 : f = b (Sum.inl 1) := (b1 1).symm
    rw [e1, e2, map_sub, map_smul, b.repr_self, b.repr_self]; simp
  have q3 : b.repr (h' - r • h) (Sum.inr 2) = 1 := by
    have e1 : h' = b (Sum.inr 2) := (b2 2).symm
    have e2 : h = b (Sum.inl 2) := (b1 2).symm
    rw [e1, e2, map_sub, map_smul, b.repr_self, b.repr_self]; simp
  replace this : b.repr 0 (Sum.inl 0) + b.repr 0 (Sum.inl 1) + b.repr 0 (Sum.inl 2) +
    (b.repr (z - r • e) (Sum.inr 0) + b.repr (f' - r • f) (Sum.inr 1) +
      b.repr (h' - r • h) (Sum.inr 2)) = 0 := this
  rw [q1, q2, q3, map_zero] at this
  norm_num at this

omit [Module.Finite ℂ L] h6 in
/-- If the polynomial `X² - c X - a` has two different roots, then the algebra is the sum of two
triples. -/
theorem triples_of_two_roots {h' z f' : L} {a c r s : ℂ} (C : IsCopy h e f h' z f' a c)
    (h0 : h' ≠ 0) (mh : h' ∈ tripleCompl h e f) (hc : c = r + s) (ha : a = -(r * s))
    (hrs : r - s ≠ 0) :
    ∃ h₁ e₁ f₁ h₂ e₂ f₂ : L, IsSl2Triple h₁ e₁ f₁ ∧ IsSl2Triple h₂ e₂ f₂ ∧ ⁅e₁, e₂⁆ = 0 ∧
      ⁅e₁, f₂⁆ = 0 ∧ ⁅f₁, e₂⁆ = 0 ∧ ⁅f₁, f₂⁆ = 0 := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  obtain ⟨r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12⟩ := C
  have zf' : ⁅f', z⁆ = -(a • h + c • h') := by rw [← lie_skew, r10]
  have ze : ⁅z, e⁆ = 0 := by rw [← lie_skew, r2, neg_zero]
  have zf : ⁅z, f⁆ = h' := by rw [← lie_skew, r3, neg_neg]
  have f'e : ⁅f', e⁆ = -h' := by rw [← lie_skew, r8]
  have f'f : ⁅f', f⁆ = 0 := by rw [← lie_skew, r9, neg_zero]
  have h'e : ⁅h', e⁆ = (2 : ℂ) • z := by rw [← lie_skew, r6, neg_neg]
  have h'f : ⁅h', f⁆ = -((2 : ℂ) • f') := by rw [← lie_skew, r4]
  have h'z : ⁅h', z⁆ = (2 : ℂ) • (a • e + c • z) := by rw [← lie_skew, r11, neg_neg]
  have key : ∀ r s k : ℂ, c = r + s → a = -(r * s) → k * (r - s) = 1 →
      IsSl2Triple (k • (h' - s • h)) (k • (z - s • e)) (k • (f' - s • f)) := by
    intro r s k hc ha hk
    have k0 : k ≠ 0 := left_ne_zero_of_mul_eq_one hk
    refine ⟨smul_ne_zero k0 fun n => ?_, ?_, ?_, ?_⟩
    · obtain ⟨-, -, s0⟩ := triple_disjoint t hκ (α := 0) (β := 0) (γ := s) (by
        rw [zero_smul, zero_smul, add_zero, zero_add, ← sub_eq_zero.1 n]; exact mh)
      rw [s0, zero_smul, sub_zero] at n
      exact h0 n
    · simp only [smul_lie, lie_smul, sub_lie, lie_sub, r10, r8, zf, ef, hc, ha]
      match_scalars
      · linear_combination (-k * s) * hk
      · linear_combination k * hk
    · rw [← ofNat_smul_eq_nsmul ℂ]
      simp only [smul_lie, lie_smul, sub_lie, lie_sub, h'z, h'e, r1, he, hc, ha]
      match_scalars
      · linear_combination (-2 * k * s) * hk
      · linear_combination (2 * k) * hk
    · rw [← ofNat_smul_eq_nsmul ℂ]
      simp only [smul_lie, lie_smul, sub_lie, lie_sub, r12, h'f, r7, hf, hc, ha]
      match_scalars
      · linear_combination (2 * k * s) * hk
      · linear_combination (-2 * k) * hk
  refine ⟨_, _, _, _, _, _, key r s (r - s)⁻¹ hc ha (inv_mul_cancel₀ hrs),
    key s r (s - r)⁻¹ (by rw [hc, add_comm]) (by rw [ha, mul_comm])
      (inv_mul_cancel₀ fun k => hrs (by linear_combination -k)), ?_, ?_, ?_, ?_⟩ <;>
  simp only [smul_lie, lie_smul, sub_lie, lie_sub, lie_self, r10, zf', ze, zf, r2, r3, r8, r9,
    f'e, f'f, ef, fe, hc, ha] <;> module

/-- **Weight 2.** If the derivations have trace zero, then the algebra is the sum of two triples. -/
theorem triples_of_weight_two
    (hD : ∀ D : Module.End ℂ L, (∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆) → LinearMap.trace ℂ L D = 0)
    {z : L} (hz : z ∈ tripleCompl h e f)
    (P : IsSl2Triple.HasPrimitiveVectorWith t z ((2 : ℕ) : ℂ)) :
    ∃ h₁ e₁ f₁ h₂ e₂ f₂ : L, IsSl2Triple h₁ e₁ f₁ ∧ IsSl2Triple h₂ e₂ f₂ ∧ ⁅e₁, e₂⁆ = 0 ∧
      ⁅e₁, f₂⁆ = 0 ∧ ⁅f₁, e₂⁆ = 0 ∧ ⁅f₁, f₂⁆ = 0 := by
  obtain ⟨h', f', a, c, b, C, h0, mh, b1, b2⟩ := exists_copy t hκ h6 hz P
  obtain ⟨r, hr⟩ : ∃ r : ℂ, r * r = c * r + a := by
    obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (c ^ 2 / 4 + a) (n := 2) two_pos
    exact ⟨s + c / 2, by linear_combination hs⟩
  by_cases hrc : 2 * r = c
  · subst hrc
    exact (no_double_root t hD C (by linear_combination -hr) b1 b2).elim
  · exact triples_of_two_roots t hκ C h0 mh (r := r) (s := c - r) (by ring)
      (by linear_combination -hr) fun k => hrc (by linear_combination k)

end MathlibExt.ThreeSymmetric
