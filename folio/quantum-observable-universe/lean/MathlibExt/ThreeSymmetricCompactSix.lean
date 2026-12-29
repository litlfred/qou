import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# Lie algebras of dimension 6 with an invariant inner product

Let `V` be a real Lie algebra of dimension 6 with centre zero and an invariant inner product. This
file proves that `V` is the sum of two orthogonal ideals of dimension 3
(`IsCompactBracket.exists_ideals`), and that each of them is `𝔰𝔬(3)`
(`IsCompactBracket.exists_basis`).

The proof uses no root systems.

1. The bracket with `x` is a skew map. It is injective on the orthogonal complement of the
   centralizer of `x`, so this complement has even dimension.
2. If the centralizer of `x` has dimension 2, take `y` in it, independent of `x`. The two skew maps
   commute on the complement, so some `y - t x` has a kernel there. The centralizer of `y - t x` is
   larger. So some element has a centralizer of dimension 4 (`IsCompactBracket.exists_ker_four`).
3. This centralizer acts on its orthogonal plane by one functional. The kernel of the functional is
   an ideal of dimension 3.

This is the case of isotropy zero in Lemma 5.1 of Butruille: a compact Lie algebra of dimension 6
with centre zero is `𝔰𝔲(2) ⊕ 𝔰𝔲(2)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.ThreeSymmetric

open Module
open scoped InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

/-- An injective skew map lives on a space of even dimension. -/
theorem even_finrank_of_skew {A : V →ₗ[ℝ] V} (hA : ∀ x y, ⟪A x, y⟫_ℝ = -⟪x, A y⟫_ℝ)
    (hinj : ∀ x, A x = 0 → x = 0) : Even (finrank ℝ V) := by
  by_contra hodd
  have hadj : LinearMap.adjoint A = -A := (LinearMap.eq_adjoint_iff _ _).2 (fun x y => by
    rw [LinearMap.neg_apply, inner_neg_left, hA, neg_neg]) |>.symm
  have h1 : LinearMap.det (LinearMap.adjoint A) = LinearMap.det A := by
    let b := stdOrthonormalBasis ℝ V
    rw [← LinearMap.det_toMatrix b.toBasis, ← LinearMap.det_toMatrix b.toBasis A,
      LinearMap.toMatrix_adjoint]
    simp
  rw [hadj, ← neg_one_smul ℝ A, LinearMap.det_smul, (Nat.not_even_iff_odd.1 hodd).neg_one_pow] at h1
  have h0 : LinearMap.det A = 0 := by
    simp at h1; linarith
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (LinearMap.bot_lt_ker_of_det_eq_zero h0).ne'
  exact hx0 (hinj x hx)

/-- Two commuting skew maps on a nonzero space, the first one injective: a combination
`C - t A` has a kernel. -/
theorem exists_singular_of_commute [Nontrivial V] {A C : V →ₗ[ℝ] V}
    (hA : ∀ x y, ⟪A x, y⟫_ℝ = -⟪x, A y⟫_ℝ) (hC : ∀ x y, ⟪C x, y⟫_ℝ = -⟪x, C y⟫_ℝ)
    (hAC : ∀ x, A (C x) = C (A x)) (hinj : ∀ x, A x = 0 → x = 0) :
    ∃ t : ℝ, ∃ v, v ≠ 0 ∧ C v = t • A v := by
  have hi : Function.Injective A := (injective_iff_map_eq_zero A).2 hinj
  let e : V ≃ₗ[ℝ] V := LinearEquiv.ofInjectiveEndo A hi
  have he : ∀ x, A (e.symm x) = x := fun x => e.apply_symm_apply x
  -- `A⁻¹ C` is symmetric
  have hs : ((e.symm : V →ₗ[ℝ] V) ∘ₗ C).IsSymmetric := fun x y => by
    obtain ⟨u, rfl⟩ : ∃ u, A u = x := ⟨_, he x⟩
    obtain ⟨w, rfl⟩ : ∃ w, A w = y := ⟨_, he y⟩
    have q : ∀ u, e.symm (C (A u)) = C u := fun u => hi (by rw [he, hAC])
    change ⟪e.symm (C (A u)), A w⟫_ℝ = ⟪A u, e.symm (C (A w))⟫_ℝ
    rw [q, q, hC, hA, hAC]
  obtain ⟨t, ht⟩ : ∃ t, End.HasEigenvalue ((e.symm : V →ₗ[ℝ] V) ∘ₗ C) t :=
    ⟨_, hs.hasEigenvalue_iSup_of_finiteDimensional⟩
  obtain ⟨v, hv⟩ := ht.exists_hasEigenvector
  refine ⟨t, v, hv.2, ?_⟩
  have := congrArg A hv.apply_eq_smul
  rw [map_smul] at this
  rw [← this]
  exact (he _).symm

omit [FiniteDimensional ℝ V] in
theorem finrank_span_pair {x y : V} (li : LinearIndependent ℝ ![x, y]) :
    finrank ℝ (Submodule.span ℝ {x, y}) = 2 := by
  have hr : Set.range ![x, y] = {x, y} := by
    ext z
    constructor
    · rintro ⟨i, rfl⟩
      fin_cases i
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (rfl | rfl)
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
  have := finrank_span_eq_card li
  rwa [hr, Fintype.card_fin] at this

/-- A bracket on `V` that satisfies the Jacobi identity and preserves the inner product, with
centre zero. -/
structure IsCompactBracket (br : V →ₗ[ℝ] V →ₗ[ℝ] V) : Prop where
  anti : ∀ x y, br x y = -br y x
  jacobi : ∀ x y z, br x (br y z) = br (br x y) z + br y (br x z)
  inv : ∀ x y z, ⟪br x y, z⟫_ℝ = -⟪y, br x z⟫_ℝ
  center : ∀ x, (∀ y, br x y = 0) → x = 0

variable {br : V →ₗ[ℝ] V →ₗ[ℝ] V} (h : IsCompactBracket br)
include h

theorem IsCompactBracket.self (x : V) : br x x = 0 := by
  have := h.anti x x
  have h2 : (2 : ℝ) • br x x = 0 := by rw [two_smul]; nth_rw 1 [this]; exact neg_add_cancel _
  exact (smul_eq_zero.mp h2).resolve_left two_ne_zero

omit [FiniteDimensional ℝ V] in
/-- The centralizer of `x` acts on its orthogonal complement. -/
theorem IsCompactBracket.mem_orth {x y w : V} (hy : br x y = 0)
    (hw : w ∈ (LinearMap.ker (br x))ᗮ) : br y w ∈ (LinearMap.ker (br x))ᗮ := fun z hz => by
  have hz' : br x z = 0 := hz
  have e : br y z ∈ LinearMap.ker (br x) := by
    rw [LinearMap.mem_ker, h.jacobi, hy, hz']; simp
  rw [real_inner_comm, h.inv, real_inner_comm, hw _ e, neg_zero]

/-- The action of `y` on the orthogonal complement of the centralizer of `x`. -/
noncomputable def orthAct (h : IsCompactBracket br) {x y : V} (hy : br x y = 0) :
    (LinearMap.ker (br x))ᗮ →ₗ[ℝ] (LinearMap.ker (br x))ᗮ :=
  (br y).restrict fun _ hw => h.mem_orth hy hw

theorem IsCompactBracket.orth_inj {x : V} (w : V) (hw : w ∈ (LinearMap.ker (br x))ᗮ)
    (h0 : br x w = 0) : w = 0 := inner_self_eq_zero.1 (hw w h0)

/-- The centralizer of an element has even codimension. -/
theorem IsCompactBracket.even_orth (x : V) : Even (finrank ℝ (LinearMap.ker (br x))ᗮ) :=
  even_finrank_of_skew (A := orthAct h (h.self x)) (fun v w => h.inv x v w) fun v hv =>
    Subtype.ext (h.orth_inj v v.2 (congrArg Subtype.val hv))

theorem IsCompactBracket.finrank_ker (x : V) : finrank ℝ (LinearMap.ker (br x)) +
    finrank ℝ (LinearMap.ker (br x))ᗮ = finrank ℝ V := Submodule.finrank_add_finrank_orthogonal _

/-- In dimension 6 some element has a centralizer of dimension 4. -/
theorem IsCompactBracket.exists_ker_four (h6 : finrank ℝ V = 6) :
    ∃ x, finrank ℝ (LinearMap.ker (br x)) = 4 := by
  have : Nontrivial V := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  -- the dimension of a centralizer is 2, 4 or 6, and 6 only for `x = 0`
  have dims : ∀ x, x ≠ 0 → finrank ℝ (LinearMap.ker (br x)) = 2 ∨
      finrank ℝ (LinearMap.ker (br x)) = 4 := fun x hx => by
    obtain ⟨m, hm⟩ := h.even_orth x
    have e := h.finrank_ker x
    have p : 0 < finrank ℝ (LinearMap.ker (br x)) := by
      have : Nontrivial (LinearMap.ker (br x)) := ⟨⟨x, h.self x⟩, 0, fun e =>
        hx (congrArg Subtype.val e)⟩
      exact finrank_pos
    have q : finrank ℝ (LinearMap.ker (br x)) ≠ 6 := fun e6 => hx (h.center x fun y => by
      have : LinearMap.ker (br x) = ⊤ := Submodule.eq_top_of_finrank_eq (by rw [e6, h6])
      exact LinearMap.mem_ker.1 (this ▸ Submodule.mem_top))
    omega
  obtain ⟨x, hx⟩ := exists_ne (0 : V)
  rcases dims x hx with hk | hk
  swap
  · exact ⟨x, hk⟩
  -- a second element of the centralizer
  obtain ⟨y, hy, hyx⟩ : ∃ y ∈ LinearMap.ker (br x), y ∉ Submodule.span ℝ {x} := by
    by_contra hc
    push_neg at hc
    have := Submodule.finrank_mono (show LinearMap.ker (br x) ≤ Submodule.span ℝ {x} from hc)
    rw [finrank_span_singleton hx] at this
    omega
  have hy' : br x y = 0 := hy
  have : Nontrivial (LinearMap.ker (br x))ᗮ := nontrivial_of_finrank_pos (R := ℝ) (by
    have := h.finrank_ker x; omega)
  obtain ⟨t, v, hv, hvt⟩ := exists_singular_of_commute (A := orthAct h (h.self x))
    (C := orthAct h hy') (fun v w => h.inv x v w) (fun v w => h.inv y v w)
    (fun v => Subtype.ext (by
      change br x (br y v) = br y (br x v)
      rw [h.jacobi, hy', map_zero, LinearMap.zero_apply, zero_add]))
    fun v hv => Subtype.ext (h.orth_inj v v.2 (congrArg Subtype.val hv))
  have hvt' : br y v = t • br x v := congrArg Subtype.val hvt
  have hne : y - t • x ≠ 0 := fun e => hyx (Submodule.mem_span_singleton.2
    ⟨t, (sub_eq_zero.1 e).symm⟩)
  refine ⟨y - t • x, (dims _ hne).resolve_left fun h2 => ?_⟩
  -- the centralizer of `x` is spanned by `x` and `y`
  have hspan : LinearMap.ker (br x) = Submodule.span ℝ {x, y} := by
    refine (Submodule.eq_of_le_of_finrank_le (Submodule.span_le.2 ?_) ?_).symm
    · rintro z (rfl | rfl)
      · exact h.self _
      · exact hy
    · rw [hk]
      have li : LinearIndependent ℝ ![x, y] := by
        rw [LinearIndependent.pair_iff' hx]
        exact fun a ha => hyx (Submodule.mem_span_singleton.2 ⟨a, ha⟩)
      rw [finrank_span_pair li]
  have hyx' : br y x = 0 := by rw [h.anti, hy', neg_zero]
  have hle : LinearMap.ker (br x) ≤ LinearMap.ker (br (y - t • x)) := by
    rw [hspan, Submodule.span_le]
    rintro z (rfl | rfl)
    · simp [hyx', h.self]
    · simp [hy', h.self]
  have heq := Submodule.eq_of_le_of_finrank_eq hle (by rw [hk, h2])
  have hvm : (v : V) ∈ LinearMap.ker (br x) := heq.ge (by
    rw [LinearMap.mem_ker, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, hvt',
      sub_self])
  exact hv (Subtype.ext (inner_self_eq_zero.1 (v.2 v hvm)))

/-- In a subspace of dimension 3 that is an ideal, every orthonormal basis satisfies
`[e 0, e 1] = l • e 2` and the cyclic permutations. -/
theorem IsCompactBracket.basis_relations {I : Submodule ℝ V} (hI : ∀ x, ∀ y ∈ I, br x y ∈ I)
    (hI' : ∀ x ∈ Iᗮ, ∀ y ∈ I, br x y = 0) (e : OrthonormalBasis (Fin 3) ℝ I) :
    ∃ l : ℝ, l ≠ 0 ∧ br (e 0) (e 1) = l • (e 2 : V) ∧
      br (e 1) (e 2) = l • (e 0 : V) ∧ br (e 2) (e 0) = l • (e 1 : V) := by
  have ex : ∀ v ∈ I, v = ⟪(e 0 : V), v⟫_ℝ • (e 0 : V) + ⟪(e 1 : V), v⟫_ℝ • (e 1 : V) +
      ⟪(e 2 : V), v⟫_ℝ • (e 2 : V) := fun v hv => by
    have := congrArg Subtype.val (e.sum_repr' ⟨v, hv⟩)
    rw [Fin.sum_univ_three] at this
    exact this.symm
  have z1 : ∀ x y : V, ⟪x, br x y⟫_ℝ = 0 := fun x y => by
    have := h.inv x x y
    rw [h.self, inner_zero_left] at this
    linarith
  have z2 : ∀ x y : V, ⟪y, br x y⟫_ℝ = 0 := fun x y => by
    have := h.inv x y y
    rw [real_inner_comm] at this
    linarith
  have cyc : ∀ x y z : V, ⟪z, br x y⟫_ℝ = ⟪x, br y z⟫_ℝ := fun x y z => by
    have := h.inv y x z
    rw [h.anti y x, inner_neg_left, real_inner_comm] at this
    linarith
  have mem : ∀ i j, br (e i) (e j) ∈ I := fun i j => hI _ _ (e j).2
  obtain ⟨l, hl⟩ : ∃ l, ⟪(e 2 : V), br (e 0) (e 1)⟫_ℝ = l := ⟨_, rfl⟩
  have hl1 : ⟪(e 0 : V), br (e 1) (e 2)⟫_ℝ = l := by rw [← cyc, hl]
  have hl2 : ⟪(e 1 : V), br (e 2) (e 0)⟫_ℝ = l := by rw [← cyc, hl1]
  have r0 : br (e 0) (e 1) = l • (e 2 : V) :=
    (ex _ (mem 0 1)).trans <| by rw [z1, z2, hl, zero_smul, zero_smul, zero_add, zero_add]
  have r1 : br (e 1) (e 2) = l • (e 0 : V) :=
    (ex _ (mem 1 2)).trans <| by rw [z1, z2, hl1, zero_smul, zero_smul, add_zero, add_zero]
  have r2 : br (e 2) (e 0) = l • (e 1 : V) :=
    (ex _ (mem 2 0)).trans <| by rw [z1, z2, hl2, zero_smul, zero_smul, add_zero, zero_add]
  refine ⟨l, fun h0 => ?_, r0, r1, r2⟩
  rw [h0, zero_smul] at r0 r2
  -- otherwise `e 0` is central
  have hc : (e 0 : V) = 0 := h.center _ fun y => by
    obtain ⟨u, hu, w, hw, rfl⟩ := I.exists_add_mem_mem_orthogonal y
    rw [map_add, h.anti _ w, hI' w hw _ (e 0).2, neg_zero, add_zero, ex u hu]
    simp only [map_add, map_smul, h.self, r0, h.anti (e 0) (e 2), r2, neg_zero, smul_zero, add_zero]
  have := e.orthonormal.1 0
  rw [show e 0 = 0 from Subtype.ext hc, norm_zero] at this
  exact zero_ne_one this

/-- A subspace of dimension 3 that is an ideal is `𝔰𝔬(3)`: it has an orthonormal basis with
`[e 0, e 1] = l • e 2` and the cyclic permutations. -/
theorem IsCompactBracket.exists_basis {I : Submodule ℝ V} (hI : ∀ x, ∀ y ∈ I, br x y ∈ I)
    (hI' : ∀ x ∈ Iᗮ, ∀ y ∈ I, br x y = 0) (h3 : finrank ℝ I = 3) :
    ∃ e : OrthonormalBasis (Fin 3) ℝ I, ∃ l : ℝ, l ≠ 0 ∧ br (e 0) (e 1) = l • (e 2 : V) ∧
      br (e 1) (e 2) = l • (e 0 : V) ∧ br (e 2) (e 0) = l • (e 1 : V) :=
  ⟨(stdOrthonormalBasis ℝ I).reindex (finCongr h3), h.basis_relations hI hI' _⟩

/-- If the centralizer of `x` has codimension 2, then `V` is the sum of two commuting ideals, and
one of them has dimension 3: the plane that `x` rotates and one more line generate it. -/
theorem IsCompactBracket.exists_ideal_of_plane {x : V}
    (hW : finrank ℝ (LinearMap.ker (br x))ᗮ = 2) :
    ∃ I : Submodule ℝ V, finrank ℝ I + 3 = finrank ℝ V ∧ finrank ℝ Iᗮ = 3 ∧
      (∀ x, ∀ y ∈ I, br x y ∈ I) ∧ (∀ x, ∀ y ∈ Iᗮ, br x y ∈ Iᗮ) ∧
      ∀ x ∈ Iᗮ, ∀ y ∈ I, br x y = 0 := by
  have : Nontrivial (LinearMap.ker (br x))ᗮ := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  obtain ⟨⟨w, hw⟩, hw0⟩ := exists_ne (0 : (LinearMap.ker (br x))ᗮ)
  have hw0' : w ≠ 0 := fun e => hw0 (Subtype.ext e)
  let W := (LinearMap.ker (br x))ᗮ
  have hu : br x w ∈ W := h.mem_orth (h.self x) hw
  have hu0 : br x w ≠ 0 := fun e => hw0' (h.orth_inj w hw e)
  have z2 : ∀ x y : V, ⟪y, br x y⟫_ℝ = 0 := fun x y => by
    have := h.inv x y y
    rw [real_inner_comm] at this
    linarith
  -- `W` is spanned by `w` and `[x, w]`
  have hspan : Submodule.span ℝ {w, br x w} = W := by
    refine Submodule.eq_of_le_of_finrank_le (Submodule.span_le.2 ?_) ?_
    · rintro z (rfl | rfl)
      · exact hw
      · exact hu
    · rw [show finrank ℝ W = 2 from hW]
      have li : LinearIndependent ℝ ![w, br x w] := by
        rw [LinearIndependent.pair_iff' hw0']
        intro a ha
        have := z2 x w
        rw [← ha, real_inner_smul_right, mul_eq_zero, inner_self_eq_zero] at this
        rcases this with rfl | e
        · exact hu0 (by rw [← ha, zero_smul])
        · exact hw0' e
      rw [finrank_span_pair li]
  -- the action of the centralizer on `W` is a multiple of the action of `x`
  have act : ∀ y, br x y = 0 → ∃ t : ℝ, ∀ z ∈ W, br y z = t • br x z := fun y hy => by
    have hm : br y w ∈ Submodule.span ℝ {w, br x w} := hspan.ge (h.mem_orth hy hw)
    obtain ⟨s, t, hst⟩ := Submodule.mem_span_pair.1 hm
    have hs : s = 0 := by
      have := z2 y w
      rw [← hst, inner_add_right, real_inner_smul_right, real_inner_smul_right, z2, mul_zero,
        add_zero, mul_eq_zero, inner_self_eq_zero] at this
      exact this.resolve_right hw0'
    rw [hs, zero_smul, zero_add] at hst
    refine ⟨t, fun z hz => ?_⟩
    obtain ⟨p, q, rfl⟩ := Submodule.mem_span_pair.1 (hspan.ge hz)
    have e : br y (br x w) = t • br x (br x w) := by
      have := h.jacobi x y w
      rw [hy, map_zero, LinearMap.zero_apply, zero_add, ← hst, map_smul] at this
      exact this.symm
    rw [map_add, map_smul, map_smul, e, ← hst, map_add, map_smul, map_smul]
    module
  -- the ideal
  let I : Submodule ℝ V :=
    { carrier := {y | br x y = 0 ∧ br y w = 0}
      add_mem' := fun {a b} ha hb => ⟨by rw [map_add, ha.1, hb.1, add_zero], by
        rw [map_add, LinearMap.add_apply, ha.2, hb.2, add_zero]⟩
      zero_mem' := ⟨map_zero _, by rw [map_zero]; rfl⟩
      smul_mem' := fun c a ha => ⟨by rw [map_smul, ha.1, smul_zero], by
        rw [map_smul, LinearMap.smul_apply, ha.2, smul_zero]⟩ }
  have IW : ∀ y ∈ I, ∀ z ∈ W, br y z = 0 := fun y hy z hz => by
    obtain ⟨t, ht⟩ := act y hy.1
    have := ht w hw
    rw [hy.2, eq_comm, smul_eq_zero] at this
    rw [ht z hz, this.resolve_right hu0, zero_smul]
  have ideal : ∀ y, ∀ z ∈ I, br y z ∈ I := fun y z hz => by
    obtain ⟨k, hk, v, hv, rfl⟩ := (LinearMap.ker (br x)).exists_add_mem_mem_orthogonal y
    have hk' : br x k = 0 := hk
    rw [map_add, LinearMap.add_apply, h.anti v, IW z hz v hv, neg_zero, add_zero]
    refine ⟨by rw [h.jacobi, hk', hz.1]; simp, ?_⟩
    have e := h.jacobi k z w
    obtain ⟨t, ht⟩ := act k hk'
    rw [hz.2, map_zero, ht w hw, map_smul, IW z hz _ hu, smul_zero, add_zero] at e
    exact e.symm
  have ideal' : ∀ y, ∀ z ∈ Iᗮ, br y z ∈ Iᗮ := fun y z hz u hu' => by
    rw [real_inner_comm, h.inv, real_inner_comm, hz _ (ideal y u hu'), neg_zero]
  have comm : ∀ y ∈ Iᗮ, ∀ z ∈ I, br y z = 0 := fun y hy z hz => by
    have e1 := ideal y z hz
    have e2 := ideal' z y hy
    rw [h.anti] at e2
    exact inner_self_eq_zero.1 ((Submodule.neg_mem_iff _).1 e2 _ e1)
  -- its dimension
  have hker : finrank ℝ I + 3 = finrank ℝ V := by
    let K := LinearMap.ker (br x)
    let ψ : K →ₗ[ℝ] V := (br.flip w).domRestrict K
    have hψ : LinearMap.range ψ = Submodule.span ℝ {br x w} := by
      refine le_antisymm ?_ (Submodule.span_le.2 ?_)
      · rintro _ ⟨y, rfl⟩
        obtain ⟨t, ht⟩ := act y y.2
        exact Submodule.mem_span_singleton.2 ⟨t, (ht w hw).symm⟩
      · rintro _ rfl
        exact ⟨⟨x, h.self x⟩, rfl⟩
    have hI : I = (LinearMap.ker ψ).map K.subtype := by
      ext y
      constructor
      · exact fun hy => ⟨⟨y, hy.1⟩, hy.2, rfl⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨y.2, hy⟩
    have e1 := ψ.finrank_range_add_finrank_ker
    rw [hψ, finrank_span_singleton hu0] at e1
    have e2 : finrank ℝ K + finrank ℝ Kᗮ = finrank ℝ V := h.finrank_ker x
    rw [show finrank ℝ Kᗮ = 2 from hW] at e2
    rw [hI, Submodule.finrank_map_subtype_eq]
    omega
  exact ⟨I, hker, by have := I.finrank_add_finrank_orthogonal; omega, ideal, ideal', comm⟩

/-- **A Lie algebra of dimension 6 with centre zero and an invariant inner product is the sum of two
ideals of dimension 3** that commute. By `exists_basis` each of them is `𝔰𝔬(3)`. -/
theorem IsCompactBracket.exists_ideals (h6 : finrank ℝ V = 6) :
    ∃ I : Submodule ℝ V, finrank ℝ I = 3 ∧ finrank ℝ Iᗮ = 3 ∧ (∀ x, ∀ y ∈ I, br x y ∈ I) ∧
      (∀ x, ∀ y ∈ Iᗮ, br x y ∈ Iᗮ) ∧ ∀ x ∈ Iᗮ, ∀ y ∈ I, br x y = 0 := by
  obtain ⟨x, hx⟩ := h.exists_ker_four h6
  obtain ⟨I, h1, h2⟩ := h.exists_ideal_of_plane (x := x) (by have := h.finrank_ker x; omega)
  exact ⟨I, by omega, h2⟩

end MathlibExt.ThreeSymmetric
