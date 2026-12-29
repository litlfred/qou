import Mathlib.Algebra.Lie.SkewAdjoint
import MathlibExt.LieCohomology.AlternatingInvariants
import MathlibExt.LieCohomology.CycleReversal
import MathlibExt.LieCohomology.LabelInvariants
import MathlibExt.LieCohomology.SymmetricPair

-- Mathlib 2026: the commutator Lie structure on an associative ring is no longer global.
attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# Cohomology of `𝔤𝔩(V)` relative to the orthogonal group

Let `V` have a finite orthonormal basis for a bilinear form `B` over a commutative ring `R` in
which `2` is invertible. Then `End(V)` is the sum of the Lie algebra `K` of skew-adjoint
endomorphisms and the space `P` of self-adjoint ones. Let the symmetries be conjugations by
orthogonal automorphisms, the reflections in the coordinate hyperplanes among them. For trivial
coefficients in any `R`-module `M` and `n ≤ rank V`,

  `Hⁿ(End(V), K; M) ≃ {functions to M from the partitions of n into distinct parts ≡ 1 mod 4}`

(`relCohomologyOrthogonalEquiv`; for the full orthogonal group of `B`,
`relCohomologyOrthogonalGroupEquiv`). Such partitions index the monomials of degree `n` in an exterior
algebra with one generator in each degree `1, 5, 9, …`; the product is not treated here.

The proof has two halves. An invariant form on `P` is determined by its values
`c σ` on the families `E_{a, σ a} + E_{σ a, a}`, and `c` does not change when cycles of `σ` are
reversed, so it vanishes on a cycle of length `≡ 3 mod 4`. Conversely the restriction to `P` of the
`End(V)`-invariant form with coefficients `m` has `c σ = 2^r m σ`, where `r` is the number of cycles.
-/

set_option autoImplicit false

namespace LieCohomology

open Function Equiv Equiv.Perm

/-- The partitions of `n` into distinct parts `≡ 1 mod 4`. -/
abbrev DistinctOneModFour (n : ℕ) : Type :=
  {p : n.Partition // p ∈ Nat.Partition.oddDistincts n ∧ ∀ i ∈ p.parts, i % 4 = 1}

universe u v w

variable {R : Type u} {V : Type v} {M : Type w} {ι : Type*} [CommRing R] [AddCommGroup V]
variable [Module R V] [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
variable (B : LinearMap.BilinForm R V) (b : Module.Basis ι R V)

/-! ## Self-adjoint endomorphisms -/

/-- `B` has the orthonormal basis `b`. -/
def IsOrthonormalBasis : Prop := ∀ i j, B (b i) (b j) = if i = j then 1 else 0

variable {B b} (hB : IsOrthonormalBasis B b)
include hB

namespace IsOrthonormalBasis

theorem apply_left (i : ι) (x : V) : B (b i) x = b.coord i x := by
  conv_lhs => rw [← b.sum_repr x, map_sum]
  simp [hB i, Finset.sum_ite_eq]

theorem apply_right (i : ι) (x : V) : B x (b i) = b.coord i x := by
  conv_lhs => rw [← b.sum_repr x, map_sum, LinearMap.sum_apply]
  simp [hB _ i]

theorem symm (x y : V) : B x y = B y x := by
  conv_lhs => rw [← b.sum_repr y]
  conv_rhs => rw [← b.sum_repr y]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, hB.apply_left,
    hB.apply_right]

omit hB in
variable (B b) in
/-- The transpose of an endomorphism. -/
noncomputable def transpose : Module.End R V →ₗ[R] Module.End R V where
  toFun X := ∑ i, (B (X (b i))).smulRight (b i)
  map_add' X Y := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    ext v; simp [add_smul]
  map_smul' c X := by
    rw [RingHom.id_apply, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    ext v; simp [mul_smul]

omit hB [DecidableEq ι] in
theorem transpose_apply (X : Module.End R V) (v : V) :
    transpose B b X v = ∑ i, B (X (b i)) v • b i := by
  simp [transpose, LinearMap.sum_apply]

theorem apply_transpose (X : Module.End R V) (x y : V) : B x (transpose B b X y) = B (X x) y := by
  rw [transpose_apply, map_sum]
  conv_rhs => rw [← b.sum_repr x, map_sum, map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, hB.apply_right, map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul,
    mul_comm]; rfl

theorem transpose_rankOne (i j : ι) : transpose B b (rankOne b i j) = rankOne b j i := by
  refine b.ext fun k => ?_
  rw [transpose_apply, rankOne_apply_basis]
  simp only [rankOne_apply_basis]
  rw [Finset.sum_eq_single j]
  · rw [if_pos rfl, hB]
    by_cases h : i = k <;> simp [h, eq_comm]
  · intro l _ hl; rw [if_neg hl]; simp
  · simp

theorem transpose_of_mem {X : Module.End R V} (hX : X ∈ B.selfAdjointSubmodule) :
    transpose B b X = X := by
  refine LinearMap.ext fun v => ?_
  rw [transpose_apply]
  conv_rhs => rw [← b.sum_repr (X v)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [((LinearMap.mem_selfAdjointSubmodule X).mp hX) (b i) v, hB.apply_left]; rfl

/-- `X ↦ X + Xᵗ`, with values in the self-adjoint endomorphisms. -/
noncomputable def sym : Module.End R V →ₗ[R] B.selfAdjointSubmodule :=
  (LinearMap.id + transpose B b).codRestrict _ fun X => by
    rw [LinearMap.mem_selfAdjointSubmodule]
    intro x y
    simp only [LinearMap.add_apply, LinearMap.id_apply, map_add]
    rw [hB.apply_transpose, hB.symm (transpose B b X x), hB.apply_transpose, hB.symm x, add_comm]

theorem coe_sym (X : Module.End R V) : (hB.sym X : Module.End R V) = X + transpose B b X := rfl

theorem coe_sym_rankOne (i j : ι) :
    (hB.sym (rankOne b i j) : Module.End R V) = rankOne b i j + rankOne b j i := by
  rw [coe_sym, hB.transpose_rankOne]

theorem sym_rankOne_comm (i j : ι) : hB.sym (rankOne b i j) = hB.sym (rankOne b j i) :=
  Subtype.ext (by rw [coe_sym_rankOne, coe_sym_rankOne, add_comm])

theorem sym_coe (X : B.selfAdjointSubmodule) : hB.sym X = (2 : R) • X :=
  Subtype.ext (by rw [coe_sym, hB.transpose_of_mem X.2, Submodule.coe_smul, two_smul])

omit hB [Fintype ι] [DecidableEq ι] in
theorem _root_.LieCohomology.mem_skewAdjoint_iff (X : Module.End R V) :
    X ∈ skewAdjointLieSubalgebra B ↔ ∀ x y, B (X x) y = -B x (X y) :=
  Iff.rfl

theorem sub_transpose_mem (X : Module.End R V) :
    X - transpose B b X ∈ skewAdjointLieSubalgebra B := by
  rw [mem_skewAdjoint_iff]
  intro x y
  rw [LinearMap.sub_apply, map_sub, LinearMap.sub_apply, LinearMap.sub_apply, map_sub,
    hB.apply_transpose, hB.symm (transpose B b X x), hB.apply_transpose, hB.symm x (X y), neg_sub]

theorem rankOne_sub_mem (k l : ι) :
    rankOne b k l - rankOne b l k ∈ skewAdjointLieSubalgebra B := by
  rw [← hB.transpose_rankOne k l]; exact hB.sub_transpose_mem _

/-- **The symmetric pair of the orthogonal Lie algebra.** -/
theorem isSymmetricPair [LieRingModule (Module.End R V) M] {G : Type*}
    (T : Symmetries R (Module.End R V) M G) (h2 : IsUnit (2 : R))
    (horth : ∀ g, ∃ u : (Module.End R V)ˣ, (∀ x y, B ((u : Module.End R V) x)
      ((u : Module.End R V) y) = B x y) ∧ ∀ X, T.onLie g X = u * X * (u⁻¹ : (Module.End R V)ˣ)) :
    IsSymmetricPair (skewAdjointLieSubalgebra B) B.selfAdjointSubmodule T := by
  have adj := mem_skewAdjoint_iff (B := B)
  have sadj : ∀ X : Module.End R V, X ∈ B.selfAdjointSubmodule ↔ ∀ x y, B (X x) y = B x (X y) :=
    fun X => Iff.rfl
  have lie : ∀ (X Y : Module.End R V) x, ⁅X, Y⁆ x = X (Y x) - Y (X x) := fun _ _ _ => rfl
  obtain ⟨c, hc⟩ := h2.exists_right_inv
  have conj : ∀ (u : (Module.End R V)ˣ), (∀ x y, B ((u : Module.End R V) x)
      ((u : Module.End R V) y) = B x y) → ∀ (X : Module.End R V) x y,
      B ((u * X * (u⁻¹ : (Module.End R V)ˣ) : Module.End R V) x) y =
        B (X (((u⁻¹ : (Module.End R V)ˣ) : Module.End R V) x)) (((u⁻¹ : (Module.End R V)ˣ) : Module.End R V) y) ∧
      B x ((u * X * (u⁻¹ : (Module.End R V)ˣ) : Module.End R V) y) =
        B (((u⁻¹ : (Module.End R V)ˣ) : Module.End R V) x) (X (((u⁻¹ : (Module.End R V)ˣ) : Module.End R V) y)) := by
    intro u hu X x y
    have hi : ∀ z, (u : Module.End R V) (((u⁻¹ : (Module.End R V)ˣ) : Module.End R V) z) = z := fun z => by
      rw [← Module.End.mul_apply, Units.mul_inv, Module.End.one_apply]
    refine ⟨?_, ?_⟩
    · conv_lhs => rw [← hi y]
      exact hu _ _
    · conv_lhs => rw [← hi x]
      exact hu _ _
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · rw [Submodule.disjoint_def]
    intro X hX hX'
    have h₁ : transpose B b X = X := hB.transpose_of_mem hX'
    have h₂ : transpose B b X = -X := by
      refine b.ext fun j => b.ext_elem fun i => ?_
      have := (adj X).mp hX (b i) (b j)
      rw [← hB.apply_transpose, hB.apply_left, hB.apply_left] at this
      simpa using this
    have h₃ : (2 : R) • X = 0 := by
      rw [two_smul]; nth_rw 1 [← h₁]; rw [h₂, neg_add_cancel]
    rw [← one_smul R X, ← hc, mul_comm, mul_smul, h₃, smul_zero]
  · rw [codisjoint_iff, eq_top_iff]
    intro X _
    have h : X = c • (X - transpose B b X) + c • (hB.sym X : Module.End R V) := by
      rw [coe_sym, ← smul_add, sub_add_add_cancel, ← two_smul R, smul_smul, mul_comm, hc, one_smul]
    rw [h]
    exact Submodule.add_mem_sup (Submodule.smul_mem _ _ (hB.sub_transpose_mem X))
      (Submodule.smul_mem _ _ (hB.sym X).2)
  · intro X hX Y hY
    rw [adj] at hX; rw [sadj] at hY ⊢
    intro x y
    rw [lie, lie, map_sub, map_sub, LinearMap.sub_apply, hX, hY, hY, hX]; abel
  · intro X hX Y hY
    rw [sadj] at hX hY; rw [adj]
    intro x y
    rw [lie, lie, map_sub, map_sub, LinearMap.sub_apply, hX, hY, hY, hX]; abel
  · intro g X hX
    obtain ⟨u, hu, hT⟩ := horth g
    rw [adj] at hX ⊢
    intro x y
    rw [hT, (conj u hu X x y).1, (conj u hu X x y).2, hX]
  · intro g X hX
    obtain ⟨u, hu, hT⟩ := horth g
    rw [sadj] at hX ⊢
    intro x y
    rw [hT, (conj u hu X x y).1, (conj u hu X x y).2, hX]

end IsOrthonormalBasis

omit hB in
variable (b) in
/-- The reflection `b_i ↦ -b_i` in a coordinate hyperplane. -/
noncomputable def refl (i : ι) : Module.End R V := 1 - (2 : R) • rankOne b i i

omit hB [Fintype ι] in
theorem refl_apply_basis (i j : ι) :
    refl b i (b j) = (if j = i then (-1 : R) else 1) • b j := by
  rw [refl, LinearMap.sub_apply, LinearMap.smul_apply, rankOne_apply_basis, Module.End.one_apply]
  split_ifs with h
  · rw [h, two_smul, neg_smul, one_smul]; abel
  · rw [smul_zero, sub_zero, one_smul]

omit hB [Fintype ι] in
theorem refl_conj_rankOne (i j k : ι) : refl b i * rankOne b j k * refl b i =
    ((if j = i then (-1 : R) else 1) * if k = i then (-1 : R) else 1) • rankOne b j k := by
  refine b.ext fun l => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, refl_apply_basis, LinearMap.smul_apply,
    map_smul, map_smul, rankOne_apply_basis]
  by_cases h : l = k
  · rw [if_pos h, refl_apply_basis, smul_smul, h, mul_comm]
  · rw [if_neg h, map_zero, smul_zero, smul_zero]

/-! ## Invariant forms as functions of labels -/

section Forms

variable [LieRingModule (Module.End R V) M] {G : Type*} {T : Symmetries R (Module.End R V) M G}
variable (h : IsSymmetricPair (skewAdjointLieSubalgebra B) B.selfAdjointSubmodule T) {n : ℕ}

/-- The values of a form on the families `E_{ij} + E_{ji}`. -/
noncomputable def labelFun (f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M) (w : Fin n × Bool → ι) :
    M := f fun a => hB.sym (rankOne b (w (a, false)) (w (a, true)))

theorem adP_sym_rankOne (k l i j : ι) :
    h.adP ⟨_, hB.rankOne_sub_mem k l⟩ (hB.sym (rankOne b i j)) =
      ((if i = l then hB.sym (rankOne b k j) else 0) -
        (if i = k then hB.sym (rankOne b l j) else 0)) +
      ((if j = l then hB.sym (rankOne b i k) else 0) -
        if j = k then hB.sym (rankOne b i l) else 0) := by
  refine Subtype.ext ?_
  change ⁅rankOne b k l - rankOne b l k, (hB.sym (rankOne b i j) : Module.End R V)⁆ = _
  have hite : ∀ (p : Prop) [Decidable p] (X : B.selfAdjointSubmodule),
      ((if p then X else 0 : B.selfAdjointSubmodule) : Module.End R V) =
        if p then (X : Module.End R V) else 0 := fun p _ X => by split_ifs <;> rfl
  simp only [Submodule.coe_add, Submodule.coe_sub, hite, hB.coe_sym_rankOne, sub_lie, lie_add,
    lie_rankOne]
  split_ifs <;> abel

/-- Invariance under `K` is orthogonal invariance of the function of labels. -/
theorem isOrthogonalFun_labelFun {f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M}
    (hf : ∀ x, sumUpdate (h.adP x) f = 0) : IsOrthogonalFun (labelFun hB f) := by
  intro k l _ w
  have key := DFunLike.congr_fun (hf ⟨_, hB.rankOne_sub_mem k l⟩)
    fun a => hB.sym (rankOne b (w (a, false)) (w (a, true)))
  rw [sumUpdate_apply] at key
  simp only [adP_sym_rankOne, AlternatingMap.map_update_add, AlternatingMap.map_update_sub] at key
  have hite : ∀ (p : Prop) [Decidable p] (X : Fin n → B.selfAdjointSubmodule) (a : Fin n)
      (Y : B.selfAdjointSubmodule), f (update X a (if p then Y else 0)) =
        if p then f (update X a Y) else 0 := fun p _ X a Y => by
    split_ifs
    · rfl
    · exact f.map_update_zero _ _
  have e₁ : ∀ (a : Fin n) (i : ι),
      update (fun a => hB.sym (rankOne b (w (a, false)) (w (a, true)))) a
        (hB.sym (rankOne b i (w (a, true)))) = fun a' =>
          hB.sym (rankOne b (update w (a, false) i (a', false)) (update w (a, false) i (a', true))) :=
    fun a i => by
      ext1 c
      rcases eq_or_ne c a with rfl | hc
      · simp
      · simp [hc]
  have e₂ : ∀ (a : Fin n) (i : ι),
      update (fun a => hB.sym (rankOne b (w (a, false)) (w (a, true)))) a
        (hB.sym (rankOne b (w (a, false)) i)) = fun a' =>
          hB.sym (rankOne b (update w (a, true) i (a', false)) (update w (a, true) i (a', true))) :=
    fun a i => by
      ext1 c
      rcases eq_or_ne c a with rfl | hc
      · simp
      · simp [hc]
  simp only [hite, e₁, e₂] at key
  rw [← sub_eq_zero, ← Finset.sum_sub_distrib, Fintype.sum_prod_type]
  simp only [Fintype.sum_bool, labelFun]
  refine Eq.trans (Finset.sum_congr rfl fun a _ => ?_) key
  abel

/-- Invariance under the reflections makes the function of labels even. -/
theorem isEvenFun_labelFun (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0)
    (hrefl : ∀ i, ∃ g, ∀ X, T.onLie g X = refl b i * X * refl b i)
    (hmod : ∀ g m, T.onMod g m = m) {f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M}
    (hf : ∀ g, (T.onMod g).compAlternatingMap (f.compLinearMap (h.symmP g)) = f) :
    IsEvenFun (labelFun hB f) := by
  intro w i hodd
  obtain ⟨g, hg⟩ := hrefl i
  have key := DFunLike.congr_fun (hf g)
    fun a => hB.sym (rankOne b (w (a, false)) (w (a, true)))
  rw [LinearMap.compAlternatingMap_apply, hmod, AlternatingMap.compLinearMap_apply] at key
  have e : ∀ j k : ι, h.symmP g (hB.sym (rankOne b j k)) =
      ((if j = i then (-1 : R) else 1) * if k = i then (-1 : R) else 1) •
        hB.sym (rankOne b j k) := fun j k => by
    refine Subtype.ext ?_
    change T.onLie g (hB.sym (rankOne b j k) : Module.End R V) = _
    rw [hg, Submodule.coe_smul, hB.coe_sym_rankOne, mul_add, add_mul, refl_conj_rankOne,
      refl_conj_rankOne, smul_add, mul_comm (if k = i then (-1 : R) else 1)]
  simp only [e] at key
  have hs := f.toMultilinearMap.map_smul_univ
    (fun a => (if w (a, false) = i then (-1 : R) else 1) * if w (a, true) = i then (-1 : R) else 1)
    fun a => hB.sym (rankOne b (w (a, false)) (w (a, true)))
  have hp : (∏ a, (if w (a, false) = i then (-1 : R) else 1) *
      if w (a, true) = i then (-1 : R) else 1) = -1 := by
    have h₁ : (∏ c : Fin n × Bool, if w c = i then (-1 : R) else 1) = -1 := by
      rw [Finset.prod_ite, Finset.prod_const, Finset.prod_const_one, mul_one]
      exact Odd.neg_one_pow hodd
    refine Eq.trans ?_ h₁
    rw [Fintype.prod_prod_type]
    refine Finset.prod_congr rfl fun a _ => ?_
    rw [Fintype.prod_bool]; exact mul_comm _ _
  rw [hp] at hs
  have h₃ : labelFun hB f w = -labelFun hB f w :=
    key.symm.trans (hs.trans (by rw [neg_smul, one_smul]; rfl))
  exact h2 _ (by rw [two_nsmul]; exact eq_neg_iff_add_eq_zero.mp h₃)

omit [LieRingModule (Module.End R V) M] in
theorem labelFun_flip (f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M) (s : Fin n → Bool)
    (w : Fin n × Bool → ι) :
    labelFun hB f (fun c => if s c.1 then w (c.1, !c.2) else w c) = labelFun hB f w := by
  refine congrArg f (funext fun a => ?_)
  cases hs : s a
  · simp [hs]
  · simp only [hs, if_true, Bool.not_false, Bool.not_true]
    exact hB.sym_rankOne_comm _ _

omit [LieRingModule (Module.End R V) M] in
/-- A form on self-adjoint endomorphisms is determined by its function of labels. -/
theorem eq_zero_of_labelFun (hu : IsUnit (2 : R)) {f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M}
    (hf : labelFun hB f = 0) : f = 0 := by
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  have h₁ : (f : MultilinearMap R (fun _ : Fin n => B.selfAdjointSubmodule) M).compLinearMap
      (fun _ => hB.sym) = 0 := ext_rankOne (b := b) fun p q =>
    congrFun hf fun c => bif c.2 then q c.1 else p c.1
  ext X
  have h₂ := DFunLike.congr_fun h₁ fun a => c • (X a : Module.End R V)
  refine Eq.trans (congrArg f (funext fun a => ?_)) h₂
  change X a = hB.sym (c • (X a : Module.End R V))
  rw [map_smul, hB.sym_coe, smul_smul, hc, one_smul]

/-- The value of a form on the families `E_{e a, e (σ a)} + E_{e (σ a), e a}`. -/
noncomputable def cycleValue (e : Fin n ↪ ι) (f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M)
    (σ : Perm (Fin n)) : M := f fun a => hB.sym (rankOne b (e a) (e (σ a)))

omit hB [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup M] [Module R M] [Fintype ι]
  [LieRingModule (Module.End R V) M] in
theorem isPairing_edge (e : Fin n ↪ ι) (σ : Perm (Fin n)) :
    IsPairing fun c : Fin n × Bool => bif c.2 then e (σ c.1) else e c.1 := by
  intro i
  by_cases hi : ∃ a, e a = i
  · obtain ⟨a, rfl⟩ := hi
    refine Or.inr (Finset.card_eq_two.mpr ⟨(a, false), (σ⁻¹ a, true), by simp, ?_⟩)
    ext ⟨c, x⟩
    cases x <;> simp [Equiv.Perm.eq_inv_iff_eq, Equiv.eq_symm_apply]
  · refine Or.inl (Finset.card_eq_zero.mpr (Finset.filter_eq_empty_iff.mpr fun c _ hc => ?_))
    obtain ⟨c, x⟩ := c
    cases x
    exacts [hi ⟨_, hc⟩, hi ⟨_, hc⟩]

variable (e : Fin n ↪ ι) {f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M}
  (hO : IsOrthogonalFun (labelFun hB f)) (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0)
include hO h2

omit [LieRingModule (Module.End R V) M] in
/-- The embedding used in `cycleValue` does not matter. -/
theorem cycleValue_eq (p : Fin n ↪ ι) (σ : Perm (Fin n)) :
    cycleValue hB p f σ = cycleValue hB e f σ := by
  obtain ⟨π, hπ⟩ : ∃ π : Perm ι, ∀ a, π (e a) = p a := by
    let E : {x // x ∈ Set.range e} ≃ {x // x ∈ Set.range p} :=
      (Equiv.ofInjective e e.injective).symm.trans (Equiv.ofInjective p p.injective)
    refine ⟨E.extendSubtype, fun a => ?_⟩
    rw [Equiv.extendSubtype_apply_of_mem _ _ ⟨a, rfl⟩]
    change ((Equiv.ofInjective p p.injective) ((Equiv.ofInjective e e.injective).symm _) : ι) = _
    rw [show (⟨e a, a, rfl⟩ : Set.range e) = Equiv.ofInjective e e.injective a from rfl,
      Equiv.symm_apply_apply]; rfl
  have := hO.perm_comp h2 π _ (isPairing_edge e σ)
  refine Eq.trans ?_ this
  refine congrArg f (funext fun a => ?_)
  change _ = hB.sym (rankOne b (π (e a)) (π (e (σ a))))
  rw [hπ, hπ]

omit [LieRingModule (Module.End R V) M] in
theorem cycleValue_conj (τ σ : Perm (Fin n)) :
    cycleValue hB e f (τ * σ * τ⁻¹) = sign τ • cycleValue hB e f σ := by
  have h₁ := f.map_perm (fun a => hB.sym (rankOne b (e a) (e ((τ * σ * τ⁻¹) a)))) τ
  have h₂ : cycleValue hB (τ.toEmbedding.trans e) f σ =
      sign τ • cycleValue hB e f (τ * σ * τ⁻¹) := by
    refine Eq.trans (congrArg f (funext fun a => ?_)) h₁
    simp
  rw [cycleValue_eq hB e hO h2] at h₂
  rw [h₂, smul_smul, Int.units_mul_self, one_smul]

omit [LieRingModule (Module.End R V) M] in
/-- Reversing cycles does not change the value. -/
theorem cycleValue_reverseOn (σ : Perm (Fin n)) (S : Finset (Fin n))
    (hS : ∀ a, σ a ∈ S ↔ a ∈ S) :
    cycleValue hB e f (reverseOn σ S hS) = cycleValue hB e f σ := by
  let p : Fin n ↪ ι := ⟨fun a => if a ∈ S then e (σ a) else e a, fun a a' haa => by
    dsimp only at haa
    split_ifs at haa with ha ha' ha'
    · exact σ.injective (e.injective haa)
    · exact absurd ((hS a).mpr ha) (by rw [e.injective haa]; exact ha')
    · exact absurd ((hS a').mpr ha') (by rw [← e.injective haa]; exact ha)
    · exact e.injective haa⟩
  have hp : ∀ a, p a = if a ∈ S then e (σ a) else e a := fun _ => rfl
  rw [← cycleValue_eq hB e hO h2 p]
  refine congrArg f (funext fun a => ?_)
  rw [hp, hp, reverseOn_apply]
  by_cases ha : a ∈ S
  · have : σ⁻¹ a ∈ S := by rw [← hS, (show ∀ x, σ (σ⁻¹ x) = x from fun x => σ.apply_symm_apply x)]; exact ha
    rw [if_pos ha, if_pos ha, if_pos this, (show ∀ x, σ (σ⁻¹ x) = x from fun x => σ.apply_symm_apply x), hB.sym_rankOne_comm]
  · rw [if_neg ha, if_neg ha, if_neg (fun h => ha ((hS a).mp h))]

omit [LieRingModule (Module.End R V) M] in
/-- The values vanish unless the cycle lengths are distinct and `≡ 1 mod 4`. -/
theorem cycleValue_eq_zero (σ : Perm (Fin n))
    (hσ : ¬ (σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card (Fin n)) ∧
      ∀ i ∈ σ.partition.parts, i % 4 = 1)) : cycleValue hB e f σ = 0 := by
  have hc := cycleValue_conj hB e hO h2
  by_cases ho : σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card (Fin n))
  swap
  · exact signClass_eq_zero (R := R) h2 (m := cycleValue hB e f) hc ho
  push_neg at hσ
  obtain ⟨i, hi, hi4⟩ := hσ ho
  have hodd : Odd i := by
    have := (Finset.mem_filter.mp (Finset.mem_inter.mp ho).1).2 i hi
    exact Nat.not_even_iff_odd.mp this
  have h3 : i % 4 = 3 := by obtain ⟨r, rfl⟩ := hodd; omega
  have hi' : i ∈ σ.cycleType := by
    rw [parts_partition, Multiset.mem_add] at hi
    refine hi.resolve_right fun h' => ?_
    rw [Multiset.eq_of_mem_replicate h'] at h3
    omega
  obtain ⟨S, hS, τ, hτ, hconj⟩ := exists_odd_conj_reverseOn σ hi' h3
  have h₁ := hc τ σ
  rw [hconj, cycleValue_reverseOn hB e hO h2, hτ, Units.neg_smul, one_smul] at h₁
  exact h2 _ (by rw [two_nsmul]; exact eq_neg_iff_add_eq_zero.mp h₁)

omit [LieRingModule (Module.End R V) M] in
/-- **An invariant form is determined by its cycle values.** -/
theorem eq_zero_of_cycleValue (hu : IsUnit (2 : R)) (hE : IsEvenFun (labelFun hB f))
    (h0 : ∀ σ, cycleValue hB e f σ = 0) : f = 0 := by
  refine eq_zero_of_labelFun hB hu (eq_zero_of_isPairing hO hE ?_ fun w hw => ?_)
  · have := Fintype.card_le_of_embedding e
    rw [Fintype.card_prod, Fintype.card_bool]; omega
  · obtain ⟨s, p, σ, hs⟩ := hw.exists_flip
    rw [← h0 σ, ← cycleValue_eq hB e hO h2 p, ← labelFun_flip hB f s w]
    refine congrArg f (funext fun a => ?_)
    obtain ⟨h₁, h₂⟩ := hs a
    cases hsa : s a <;> rw [hsa] at h₁ h₂ <;> simp_all

end Forms

/-! ## Restricting the invariants of `End(V)` -/

section Restrict

variable {n : ℕ} (e : Fin n ↪ ι)

/-- The cycle values of the restriction to `P` of the `End(V)`-invariant form with coefficients
`m`: the sum of `m` over the ways of reversing some of the cycles. -/
theorem ofCoeffs_sym (m : Perm (Fin n) → M) (σ : Perm (Fin n)) :
    ofCoeffs b m (fun a => (hB.sym (rankOne b (e a) (e (σ a))) : Module.End R V)) =
      ∑ S : Finset (Fin n), if hS : ∀ a, σ a ∈ S ↔ a ∈ S then m (reverseOn σ S hS) else 0 := by
  have h₁ : (fun a => (hB.sym (rankOne b (e a) (e (σ a))) : Module.End R V)) =
      (fun a => rankOne b (e (σ a)) (e a)) + fun a => rankOne b (e a) (e (σ a)) := by
    funext a; rw [hB.coe_sym_rankOne, add_comm]; rfl
  rw [h₁, MultilinearMap.map_add_univ]
  refine Finset.sum_congr rfl fun S _ => ?_
  let t : Fin n → Fin n := fun a => if a ∈ S then σ a else a
  let t' : Fin n → Fin n := fun a => if a ∈ S then a else σ a
  have h₂ : S.piecewise (fun a => rankOne b (e (σ a)) (e a)) (fun a => rankOne b (e a) (e (σ a))) =
      fun a => rankOne b (e (t a)) (e (t' a)) := by
    funext a
    by_cases ha : a ∈ S <;> simp [t, t', ha]
  rw [h₂]
  split_ifs with hS
  · -- `t` is a permutation, and `t' = t ∘ reverseOn σ S`
    have ht : Injective t := fun a a' haa => by
      simp only [t] at haa
      split_ifs at haa with ha ha' ha'
      · exact σ.injective haa
      · exact absurd ((hS a).mpr ha) (by rw [haa]; exact ha')
      · exact absurd ((hS a').mpr ha') (by rw [← haa]; exact ha)
      · exact haa
    have ht' : ∀ a, t' a = t (reverseOn σ S hS a) := fun a => by
      simp only [t, t', reverseOn_apply]
      by_cases ha : a ∈ S
      · have : σ⁻¹ a ∈ S := by rw [← hS, (show ∀ x, σ (σ⁻¹ x) = x from fun x => σ.apply_symm_apply x)]; exact ha
        rw [if_pos ha, if_pos ha, if_pos this, (show ∀ x, σ (σ⁻¹ x) = x from fun x => σ.apply_symm_apply x)]
      · rw [if_neg ha, if_neg ha, if_neg (fun h => ha ((hS a).mp h))]
    simp only [ht']
    exact ofCoeffs_embedding b m ((⟨t, ht⟩ : Fin n ↪ Fin n).trans e) (reverseOn σ S hS)
  · -- otherwise no trace monomial contributes
    rw [ofCoeffs_apply]
    refine Finset.sum_eq_zero fun τ _ => ?_
    rw [permTrace_rankOne b τ (fun a => e (t a)) fun a => e (t' a), if_neg, zero_smul]
    intro hτ
    have hτ' : ∀ a, t' a = t (τ a) := fun a => e.injective (congrFun hτ a)
    have hsurj : Surjective t := fun a => by
      by_cases ha : a ∈ S
      · exact ⟨τ a, by rw [← hτ']; simp [t', ha]⟩
      · exact ⟨a, by simp [t, ha]⟩
    have hinj : Injective t := Finite.injective_iff_surjective.mpr hsurj
    refine hS fun a => ⟨fun h₁ => ?_, fun h₁ => ?_⟩ <;> by_contra h₂
    · have : t' a = t' (σ a) := by simp [t', h₁, h₂]
      rw [hτ', hτ'] at this
      have := τ.injective (hinj this)
      rw [← this] at h₁
      exact h₂ h₁
    · have : t a = t (σ a) := by simp [t, h₁, h₂]
      have := hinj this
      rw [← this] at h₂
      exact h₂ h₁

/-- For distinct cycle lengths `≡ 1 mod 4` the cycle value is a power of `2` times the
coefficient. -/
theorem ofCoeffs_sym_of_oneModFour {m : Perm (Fin n) → M}
    (hm : m ∈ signClassFunctions R M (Fin n)) (σ : Perm (Fin n))
    (h4 : ∀ k ∈ σ.cycleType, k % 4 = 1) :
    ofCoeffs b m (fun a => (hB.sym (rankOne b (e a) (e (σ a))) : Module.End R V)) =
      numInvariant σ • m σ := by
  rw [ofCoeffs_sym, numInvariant, ← Finset.sum_const, Finset.sum_filter]
  refine Finset.sum_congr rfl fun S _ => ?_
  split_ifs with hS
  · obtain ⟨τ, hτ, hconj⟩ := exists_even_conj_reverseOn σ h4 S hS
    rw [← hconj, hm, hτ, one_smul]
  · rfl

end Restrict

/-! ## The theorem -/

section Main

variable [LieRingModule (Module.End R V) M] [LieModule R (Module.End R V) M]
variable [LieModule.IsTrivial (Module.End R V) M] {G : Type*}
variable (T : Symmetries R (Module.End R V) M G) {n : ℕ} (e : Fin n ↪ ι) (hu : IsUnit (2 : R))
  (horth : ∀ g, ∃ u : (Module.End R V)ˣ, (∀ x y, B ((u : Module.End R V) x)
    ((u : Module.End R V) y) = B x y) ∧ ∀ X, T.onLie g X = u * X * (u⁻¹ : (Module.End R V)ˣ))
  (hrefl : ∀ i, ∃ g, ∀ X, T.onLie g X = refl b i * X * refl b i)
  (hmod : ∀ g m, T.onMod g m = m)

omit hB [Module R V] [AddCommGroup V] [Fintype ι] [DecidableEq ι]
  [LieRingModule (Module.End R V) M] [LieModule R (Module.End R V) M]
  [LieModule.IsTrivial (Module.End R V) M] in
include hu in
theorem eq_zero_of_two_nsmul_of_isUnit (x : M) (h : (2 : ℕ) • x = 0) : x = 0 := by
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  rw [← one_smul R x, ← hc, mul_smul, two_smul, ← two_nsmul, h, smul_zero]

omit [LieModule R (Module.End R V) M] [LieModule.IsTrivial (Module.End R V) M] in
include horth hmod e in
/-- The restriction to `P` of an `End(V)`-invariant form is invariant. -/
theorem restrict_mem_invForms (F : altInvariants R V M (Fin n)) :
    (F : Module.End R V [⋀^Fin n]→ₗ[R] M).compLinearMap B.selfAdjointSubmodule.subtype ∈
      (hB.isSymmetricPair T hu horth).invForms n := by
  refine ⟨fun x => ?_, fun g => ?_⟩
  · ext v
    have := F.2 x fun a => (v a : Module.End R V)
    rw [sumUpdate_apply]
    refine Eq.trans (Finset.sum_congr rfl fun a _ => ?_) this
    refine congrArg (F : Module.End R V [⋀^Fin n]→ₗ[R] M) ?_
    ext1 c
    rcases eq_or_ne c a with rfl | hc
    · simp only [update_self]; rfl
    · simp [hc]
  · ext v
    obtain ⟨u, -, hT⟩ := horth g
    have := IsInvariant.conj b e F.2 u fun a => (v a : Module.End R V)
    refine Eq.trans (hmod g _) (Eq.trans ?_ this)
    refine congrArg (F : Module.End R V [⋀^Fin n]→ₗ[R] M) (funext fun a => ?_)
    exact hT _

omit [LieRingModule (Module.End R V) M] [LieModule R (Module.End R V) M]
  [LieModule.IsTrivial (Module.End R V) M] in
/-- The cycle values, one for each partition into distinct parts `≡ 1 mod 4`. -/
noncomputable def cycleValues : (B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M) →ₗ[R]
    (DistinctOneModFour (Fintype.card (Fin n)) → M) where
  toFun f p := cycleValue hB e f (repr p.1)
  map_add' f f' := funext fun _ => AlternatingMap.add_apply f f' _
  map_smul' c f := funext fun _ => AlternatingMap.smul_apply f c _

omit [LieRingModule (Module.End R V) M] [LieModule R (Module.End R V) M]
  [LieModule.IsTrivial (Module.End R V) M] in
/-- The cycle values of the restriction of an `End(V)`-invariant form. -/
theorem cycleValues_restrict {m : signClassFunctions R M (Fin n)}
    (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) (p : DistinctOneModFour (Fintype.card (Fin n))) :
    cycleValues hB e ((altInvariantEquiv b e h2 m : Module.End R V [⋀^Fin n]→ₗ[R] M).compLinearMap
      B.selfAdjointSubmodule.subtype) p =
        numInvariant (repr p.1 : Perm (Fin n)) • (m : Perm (Fin n) → M) (repr p.1) := by
  refine ofCoeffs_sym_of_oneModFour hB e m.2 (repr p.1) fun k hk => p.2.2 k ?_
  rw [← partition_repr p.1, parts_partition]
  exact Multiset.mem_add.mpr (Or.inl hk)

omit [LieRingModule (Module.End R V) M] [LieModule R (Module.End R V) M]
  [LieModule.IsTrivial (Module.End R V) M] in
include hu in
/-- Every family of values is that of an `End(V)`-invariant form. -/
theorem exists_cycleValues_restrict (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0)
    (φ : DistinctOneModFour (Fintype.card (Fin n)) → M) :
    ∃ m : signClassFunctions R M (Fin n), cycleValues hB e
      ((altInvariantEquiv b e h2 m : Module.End R V [⋀^Fin n]→ₗ[R] M).compLinearMap
        B.selfAdjointSubmodule.subtype) = φ := by
  have hN : ∀ σ : Perm (Fin n), ∃ v : R, (numInvariant σ : R) * v = 1 := fun σ => by
    obtain ⟨r, hr⟩ := exists_numInvariant_eq σ
    rw [hr, Nat.cast_pow, Nat.cast_ofNat]
    exact (hu.pow r).exists_right_inv
  choose v hv using hN
  let ψ : OddDistinct (Fintype.card (Fin n)) → M := fun q =>
    if hq : ∀ i ∈ q.1.parts, i % 4 = 1 then v (repr q.1) • φ ⟨q.1, q.2, hq⟩ else 0
  refine ⟨(signClassEquiv (R := R) (α := Fin n) h2).symm ψ, funext fun p => ?_⟩
  have hmp : (((signClassEquiv (R := R) (α := Fin n) h2).symm ψ : signClassFunctions R M (Fin n)) :
      Perm (Fin n) → M) (repr p.1) = v (repr p.1) • φ p := by
    have := congrFun ((signClassEquiv (R := R) (α := Fin n) h2).apply_symm_apply ψ) ⟨p.1, p.2.1⟩
    exact this.trans (dif_pos p.2.2)
  rw [cycleValues_restrict, hmp, ← Nat.cast_smul_eq_nsmul R, smul_smul, hv, one_smul]

omit [LieModule R (Module.End R V) M] [LieModule.IsTrivial (Module.End R V) M] in
include hrefl hmod in
/-- An invariant form with zero cycle values is zero. -/
theorem eq_zero_of_cycleValues {f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M}
    (hf : f ∈ (hB.isSymmetricPair T hu horth).invForms n) (h0 : cycleValues hB e f = 0) :
    f = 0 := by
  have h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0 := eq_zero_of_two_nsmul_of_isUnit hu
  obtain ⟨h₁, h₂⟩ := hf
  have hO := isOrthogonalFun_labelFun hB _ h₁
  refine eq_zero_of_cycleValue hB e hO h2 hu
    (isEvenFun_labelFun hB _ h2 hrefl hmod h₂) fun σ => ?_
  by_cases hσ : σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card (Fin n)) ∧
      ∀ i ∈ σ.partition.parts, i % 4 = 1
  · obtain ⟨τ, hτ⟩ := exists_conj_repr σ
    have h₀ : cycleValue hB e f (repr σ.partition) = 0 := congrFun h0 ⟨_, hσ⟩
    rw [← hτ, cycleValue_conj hB e hO h2, h₀, smul_zero]
  · exact cycleValue_eq_zero hB e hO h2 σ hσ

/-- **The invariant forms on self-adjoint endomorphisms in the stable range.** -/
noncomputable def orthogonalFormsEquiv :
    (hB.isSymmetricPair T hu horth).invForms n ≃ₗ[R]
      (DistinctOneModFour (Fintype.card (Fin n)) → M) :=
  LinearEquiv.ofBijective
    (cycleValues hB e ∘ₗ ((hB.isSymmetricPair T hu horth).invForms n).subtype) <| by
    constructor
    · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      exact fun f hf => Subtype.ext (eq_zero_of_cycleValues hB T e hu horth hrefl hmod f.2 hf)
    · intro φ
      obtain ⟨m, hm⟩ := exists_cycleValues_restrict hB e hu (eq_zero_of_two_nsmul_of_isUnit hu) φ
      exact ⟨⟨_, restrict_mem_invForms hB T e hu horth hmod _⟩, hm⟩

omit [LieModule R (Module.End R V) M] [LieModule.IsTrivial (Module.End R V) M] in
include hrefl hmod in
/-- An invariant form on self-adjoint endomorphisms is the restriction of an `End(V)`-invariant
form. -/
theorem exists_restrict_eq (f : (hB.isSymmetricPair T hu horth).invForms n) :
    ∃ m : signClassFunctions R M (Fin n), (altInvariantEquiv b e
      (eq_zero_of_two_nsmul_of_isUnit hu) m : Module.End R V [⋀^Fin n]→ₗ[R] M).compLinearMap
        B.selfAdjointSubmodule.subtype = f := by
  obtain ⟨m, hm⟩ := exists_cycleValues_restrict hB e hu (eq_zero_of_two_nsmul_of_isUnit hu)
    (cycleValues hB e (f : B.selfAdjointSubmodule [⋀^Fin n]→ₗ[R] M))
  exact ⟨m, congrArg Subtype.val ((orthogonalFormsEquiv hB T e hu horth hrefl hmod).injective
    (a₁ := ⟨_, restrict_mem_invForms hB T e hu horth hmod _⟩) hm)⟩

/-- **The cohomology of `𝔤𝔩(V)` relative to the orthogonal group**, in degrees up to the rank of
`V`, for trivial coefficients: the functions from the partitions of `n` into distinct parts
`≡ 1 mod 4`. -/
noncomputable def relCohomologyOrthogonalEquiv :
    relCohomology (skewAdjointLieSubalgebra B) T n ≃ₗ[R]
      (DistinctOneModFour (Fintype.card (Fin n)) → M) :=
  ((hB.isSymmetricPair T hu horth).relCohomologyEquivInvForms n).trans
    (orthogonalFormsEquiv hB T e hu horth hrefl hmod)

end Main

/-! ## The full orthogonal group -/

section Group

omit hB in
variable (B) in
/-- The orthogonal group of `B`. -/
def orthogonalGroup : Subgroup (Module.End R V)ˣ where
  carrier := {u | ∀ x y, B ((u : Module.End R V) x) ((u : Module.End R V) y) = B x y}
  mul_mem' h h' x y := (h _ _).trans (h' x y)
  one_mem' _ _ := rfl
  inv_mem' {u} h x y := by
    have hi : ∀ z, (u : Module.End R V) (((u⁻¹ : (Module.End R V)ˣ) : Module.End R V) z) = z :=
      fun z => DFunLike.congr_fun u.mul_inv z
    rw [← h, hi, hi]

omit hB in
theorem mem_orthogonalGroup (u : (Module.End R V)ˣ) : u ∈ orthogonalGroup B ↔
    ∀ x y, B ((u : Module.End R V) x) ((u : Module.End R V) y) = B x y := Iff.rfl

omit hB [Fintype ι] in
theorem refl_mul_self (i : ι) : refl b i * refl b i = 1 := b.ext fun j => by
  rw [Module.End.mul_apply, refl_apply_basis, map_smul, refl_apply_basis, smul_smul,
    Module.End.one_apply]
  split_ifs <;> simp

variable (b) in
omit hB [Fintype ι] in
/-- The reflection as an automorphism. -/
noncomputable def reflUnit (i : ι) : (Module.End R V)ˣ :=
  ⟨refl b i, refl b i, refl_mul_self i, refl_mul_self i⟩

omit [Fintype ι] in
theorem reflUnit_mem (i : ι) : reflUnit b i ∈ orthogonalGroup B := by
  have h : B.compl₁₂ (refl b i) (refl b i) = B := b.ext fun j => b.ext fun k => by
    rw [LinearMap.compl₁₂_apply, refl_apply_basis, refl_apply_basis, map_smul, map_smul,
      LinearMap.smul_apply, hB, smul_smul, smul_eq_mul]
    by_cases hjk : j = k <;> by_cases hj : j = i <;> simp_all
  exact fun x y => LinearMap.congr_fun (LinearMap.congr_fun h x) y

variable [LieRingModule (Module.End R V) M] [LieModule R (Module.End R V) M]
variable [LieModule.IsTrivial (Module.End R V) M]

omit hB in
variable (B) in
/-- The orthogonal group acting by conjugation on `End(V)`: `g` acts by `X ↦ g⁻¹ X g`. -/
def orthogonalConj (g : orthogonalGroup B) : Module.End R V →ₗ⁅R⁆ Module.End R V where
  toFun X := ((g : (Module.End R V)ˣ)⁻¹ : (Module.End R V)ˣ) * X * (g : (Module.End R V)ˣ)
  map_add' X Y := by rw [mul_add, add_mul]
  map_smul' r X := by rw [RingHom.id_apply, mul_smul_comm, smul_mul_assoc]
  map_lie' {X Y} := by
    generalize (g : (Module.End R V)ˣ) = u
    have h : ∀ A B : Module.End R V, (u⁻¹ : (Module.End R V)ˣ) * (A * B) * (u : Module.End R V) =
        (u⁻¹ : (Module.End R V)ˣ) * A * u * ((u⁻¹ : (Module.End R V)ˣ) * B * u) :=
      fun A B => by simp only [mul_assoc, Units.mul_inv_cancel_left]
    change (u⁻¹ : (Module.End R V)ˣ) * (X * Y - Y * X) * (u : Module.End R V) = _ - _
    rw [mul_sub, sub_mul, h, h]

omit hB in
variable (B M) in
/-- The orthogonal group acting by conjugation on `End(V)` and trivially on `M`. The symmetry of
`g` is `X ↦ g⁻¹ X g` on `End(V)`. -/
def orthogonalSymmetries : Symmetries R (Module.End R V) M (orthogonalGroup B) where
  onLie := orthogonalConj B
  onMod _ := LinearMap.id
  compat g X m := by rw [trivial_lie_zero, trivial_lie_zero, map_zero]

omit hB [LieModule R (Module.End R V) M] in
theorem orthogonalSymmetries_inner (g : orthogonalGroup B) : ∃ u : (Module.End R V)ˣ,
    (∀ x y, B ((u : Module.End R V) x) ((u : Module.End R V) y) = B x y) ∧
      ∀ X, (orthogonalSymmetries M B).onLie g X = u * X * (u⁻¹ : (Module.End R V)ˣ) :=
  ⟨(g : (Module.End R V)ˣ)⁻¹, (orthogonalGroup B).inv_mem g.2, fun X => by rw [inv_inv]; rfl⟩

omit [Fintype ι] [LieModule R (Module.End R V) M] in
theorem orthogonalSymmetries_refl (i : ι) :
    ∃ g, ∀ X, (orthogonalSymmetries M B).onLie g X = refl b i * X * refl b i :=
  ⟨⟨reflUnit b i, reflUnit_mem hB i⟩, fun _ => rfl⟩

variable (M) in
/-- **The cohomology of `𝔤𝔩(V)` relative to the orthogonal group `O(B)`**, in degrees up to the
rank of `V`, for trivial coefficients: the functions from the partitions of `n` into distinct parts
`≡ 1 mod 4`. -/
noncomputable def relCohomologyOrthogonalGroupEquiv {n : ℕ} (e : Fin n ↪ ι) (hu : IsUnit (2 : R)) :
    relCohomology (skewAdjointLieSubalgebra B) (orthogonalSymmetries M B) n ≃ₗ[R]
      (DistinctOneModFour (Fintype.card (Fin n)) → M) :=
  relCohomologyOrthogonalEquiv hB (orthogonalSymmetries M B) e hu
    orthogonalSymmetries_inner (orthogonalSymmetries_refl hB) fun _ _ => rfl

end Group

end LieCohomology
