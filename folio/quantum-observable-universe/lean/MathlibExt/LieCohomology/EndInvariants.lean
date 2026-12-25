import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Data.Fintype.Perm
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Multilinear.Basis
import Mathlib.LinearAlgebra.Multilinear.Basic

/-!
# Invariants of several endomorphisms in the stable range

Let `V` be a free module with a finite basis `b : ι → V` over a commutative ring `R`, and `α` a
finite set of at most `rank V` elements. This file determines the multilinear maps
`f : End(V)^α → M` that are invariant under the Lie algebra `End(V)`, for any `R`-module `M`:

  `∑ₐ f(…, [Y, Xₐ], …) = 0` for every `Y`.

For a permutation `σ` of `α` let `permTrace b σ (X) = ∑_g ∏ₐ ⟨b*_{g a}, Xₐ b_{g (σ a)}⟩`, the sum
over all `g : α → ι`. It is the trace of `(⊗ₐ Xₐ) ∘ σ` on `V^{⊗α}`, a product of traces of
products of the `Xₐ`, one factor for each cycle of `σ`.

* `permTrace_smulRight`, `permTrace_eq_of_basis`: the value on rank one endomorphisms, and
  independence of the basis.
* `isInvariant_permTrace`, `permTrace_conj`: these are invariant.
* `invariantEquiv`: **every invariant `f` is `∑_σ m_σ · permTrace b σ` for exactly one family
  `m : Perm α → M`.**

This is the first fundamental theorem of invariant theory for `𝔤𝔩(V)` together with the absence of
relations, in the stable range `|α| ≤ rank V`. The range is needed for uniqueness: beyond it the
alternating sum of the `permTrace b σ` is zero. In the stable range nothing is assumed on `R`; it
can have any characteristic and be finite. The usual proofs average or divide by factorials.

The proof is direct. Choose an embedding `e : α → ι`. By weights, `f` vanishes on
`(b_{e a} ⊗ b*_{q a})ₐ` unless `q = e ∘ σ` for a permutation `σ`, so the numbers `m_σ` determine `f`
on all families `(b_{e a} ⊗ φₐ)ₐ`. Invariance then moves the vectors `b_{e a}` to arbitrary basis
vectors, one at a time (`eq_zero_of_embedding`).

Reference: C. Procesi, *The invariant theory of `n × n` matrices*, Adv. Math. 19 (1976), 306–381.
-/

set_option autoImplicit false

namespace LieCohomology

open Function Equiv

-- Lean v4.35 port: Mathlib made the commutator Lie ring on an associative ring a local instance.
attribute [local instance 100] LieRing.ofAssociativeRing

variable {R V M ι α : Type*} [CommRing R] [AddCommGroup V] [Module R V]
variable [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι] [Fintype α] [DecidableEq α]

/-! ## Invariance on a basis -/

/-- Invariance of a multilinear map in endomorphisms under the Lie algebra `End(V)`. -/
def IsInvariant (f : MultilinearMap R (fun _ : α => Module.End R V) M) : Prop :=
  ∀ (Y : Module.End R V) (X : α → Module.End R V), ∑ a, f (update X a ⁅Y, X a⁆) = 0

/-- The combinatorial form of invariance, for a function of the indices of `b_{p a} ⊗ b*_{q a}`. -/
def IsInvariantFun (F : (α → ι) → (α → ι) → M) : Prop :=
  ∀ (k l : ι) (p q : α → ι), (∑ a, if p a = l then F (update p a k) q else 0) =
    ∑ a, if q a = k then F p (update q a l) else 0

omit [Fintype ι] in
/-- An invariant function that vanishes at `(e, e ∘ σ)` for all permutations `σ`, where `e` is one
fixed embedding, is zero. -/
theorem eq_zero_of_embedding {F : (α → ι) → (α → ι) → M} (hF : IsInvariantFun F) (e : α ↪ ι)
    (h : ∀ σ : Perm α, F e (e ∘ σ) = 0) : F = 0 := by
  -- the row of `e` vanishes, by weights
  have row : ∀ q, F e q = 0 := by
    intro q
    by_cases hq : ∀ a, ∃ c, q c = e a
    · choose s hs using hq
      have inj : Injective s := fun a a' haa => e.injective (by rw [← hs a, ← hs a', haa])
      have bij := Finite.injective_iff_bijective.mp inj
      have : q = e ∘ (Equiv.ofBijective s bij).symm := by
        funext c
        obtain ⟨a, rfl⟩ := bij.2 c
        rw [hs, comp_apply]
        exact congrArg e ((Equiv.ofBijective s bij).symm_apply_apply a).symm
      rw [this]; exact h _
    · push_neg at hq
      obtain ⟨a, ha⟩ := hq
      have := hF (e a) (e a) e q
      rw [Finset.sum_eq_single a, Finset.sum_eq_zero] at this
      · simpa using this
      · intro c _; rw [if_neg (ha c)]
      · intro c _ hc; rw [if_neg fun hh => hc (e.injective hh)]
      · simp
  -- the entries of `e` can be replaced one at a time
  have key : ∀ (s : Finset α) (p q : α → ι), F (s.piecewise p e) q = 0 := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro p q; rw [Finset.piecewise_empty]; exact row q
    | insert a s ha ih =>
      intro p q
      have := hF (p a) (e a) (s.piecewise p e) q
      rw [Finset.sum_eq_single a] at this
      · rw [if_pos (Finset.piecewise_eq_of_notMem _ _ _ ha), ← Finset.piecewise_insert] at this
        rw [this]
        exact Finset.sum_eq_zero fun c _ => by rw [ih]; simp
      · intro c _ hc
        by_cases hcs : c ∈ s
        · rw [Finset.update_piecewise_of_mem _ _ _ hcs, ih, ite_self]
        · rw [Finset.piecewise_eq_of_notMem _ _ _ hcs, if_neg fun hh => hc (e.injective hh)]
      · simp
  funext p q
  simpa using key Finset.univ p q

/-! ## From the basis to all endomorphisms -/

variable (b : Module.Basis ι R V)

/-- The rank one endomorphism `b_i ⊗ b*_j`. -/
noncomputable def rankOne (i j : ι) : Module.End R V := (b.coord j).smulRight (b i)

omit [Fintype ι] in
theorem rankOne_apply_basis (i j k : ι) : rankOne b i j (b k) = if k = j then b i else 0 := by
  simp [rankOne, Finsupp.single_apply]

omit [Fintype ι] in
theorem lie_rankOne (k l i j : ι) : ⁅rankOne b k l, rankOne b i j⁆ =
    (if i = l then rankOne b k j else 0) - if j = k then rankOne b i l else 0 := by
  refine b.ext fun m => ?_
  rw [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply,
    LinearMap.sub_apply]
  simp only [rankOne_apply_basis]
  split_ifs <;> simp_all [rankOne_apply_basis] <;>
    exact fun h => absurd h.symm (by assumption)

/-- The rank one endomorphisms are a basis. -/
noncomputable def endBasis : Module.Basis (ι × ι) R (Module.End R V) := b.linearMap b

theorem endBasis_apply (ij : ι × ι) : endBasis b ij = rankOne b ij.1 ij.2 := by
  refine b.ext fun k => ?_
  rw [endBasis, rankOne_apply_basis, Module.Basis.linearMap_apply_apply]
  simp [eq_comm]

omit [DecidableEq α] in
variable {b} in
/-- A multilinear map in endomorphisms is determined by its values on the `b_i ⊗ b*_j`. -/
theorem ext_rankOne {f g : MultilinearMap R (fun _ : α => Module.End R V) M}
    (h : ∀ p q : α → ι, f (fun a => rankOne b (p a) (q a)) = g fun a => rankOne b (p a) (q a)) :
    f = g := by
  refine Module.Basis.ext_multilinear (fun _ => endBasis b) fun v => ?_
  simp only [endBasis_apply]
  exact h (fun a => (v a).1) fun a => (v a).2

/-- The values of `f` on the `b_i ⊗ b*_j`. -/
noncomputable def coeffFun (f : MultilinearMap R (fun _ : α => Module.End R V) M)
    (p q : α → ι) : M := f fun a => rankOne b (p a) (q a)

/-- The left side of the invariance equation, as a map linear in `Y` and multilinear in `X`. -/
def lieSum (f : MultilinearMap R (fun _ : α => Module.End R V) M) (Y : Module.End R V) :
    MultilinearMap R (fun _ : α => Module.End R V) M :=
  ∑ a, f.compLinearMap (update (fun _ => LinearMap.id) a (LieAlgebra.ad R _ Y))

omit [Fintype ι] [DecidableEq ι] in
theorem lieSum_apply (f : MultilinearMap R (fun _ : α => Module.End R V) M) (Y : Module.End R V)
    (X : α → Module.End R V) : lieSum f Y X = ∑ a, f (update X a ⁅Y, X a⁆) := by
  rw [lieSum, MultilinearMap.sum_apply]
  refine Finset.sum_congr rfl fun a _ => congrArg f ?_
  ext1 c
  rcases eq_or_ne c a with rfl | h <;> simp [*]

omit [Fintype ι] in
theorem lieSum_rankOne (f : MultilinearMap R (fun _ : α => Module.End R V) M) (k l : ι)
    (p q : α → ι) : lieSum f (rankOne b k l) (fun a => rankOne b (p a) (q a)) =
      (∑ a, if p a = l then coeffFun b f (update p a k) q else 0) -
        ∑ a, if q a = k then coeffFun b f p (update q a l) else 0 := by
  rw [lieSum_apply, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  have e₁ : (fun c => rankOne b (update p a k c) (q c)) =
      update (fun c => rankOne b (p c) (q c)) a (rankOne b k (q a)) := by
    ext1 c; rcases eq_or_ne c a with rfl | h <;> simp [*]
  have e₂ : (fun c => rankOne b (p c) (update q a l c)) =
      update (fun c => rankOne b (p c) (q c)) a (rankOne b (p a) l) := by
    ext1 c; rcases eq_or_ne c a with rfl | h <;> simp [*]
  rw [lie_rankOne, MultilinearMap.map_update_sub, coeffFun, coeffFun, e₁, e₂]
  congr 1 <;> split_ifs <;> simp

/-- Invariance can be checked on the `b_i ⊗ b*_j`. -/
theorem isInvariant_iff (f : MultilinearMap R (fun _ : α => Module.End R V) M) :
    IsInvariant f ↔ IsInvariantFun (coeffFun b f) := by
  constructor
  · intro h k l p q
    have := lieSum_rankOne b f k l p q
    rw [lieSum_apply, h] at this
    exact (sub_eq_zero.mp this.symm)
  · intro h Y X
    rw [← lieSum_apply]
    have lin : ∃ T : Module.End R V →ₗ[R] M, ∀ Y, T Y = lieSum f Y X :=
      ⟨{ toFun := fun Y => lieSum f Y X
         map_add' := fun Y Y' => by simp [lieSum_apply, Finset.sum_add_distrib]
         map_smul' := fun c Y => by simp [lieSum_apply, Finset.smul_sum] }, fun _ => rfl⟩
    obtain ⟨T, hT⟩ := lin
    have : T = 0 := by
      refine (endBasis b).ext fun kl => ?_
      have : lieSum f (rankOne b kl.1 kl.2) = 0 := ext_rankOne (b := b) fun p q => by
        rw [lieSum_rankOne, h, sub_self]; rfl
      rw [hT, endBasis_apply, this]; rfl
    rw [← hT, this]; rfl

/-! ## The trace monomials -/

/-- `permTrace b σ (X) = ∑_g ∏ₐ ⟨b*_{g a}, Xₐ b_{g (σ a)}⟩`. -/
noncomputable def permTrace (σ : Perm α) : MultilinearMap R (fun _ : α => Module.End R V) R :=
  ∑ g : α → ι, (MultilinearMap.mkPiAlgebra R α R).compLinearMap fun a =>
    (b.coord (g a)).comp (LinearMap.applyₗ (b (g (σ a))))

omit [DecidableEq ι] in
theorem permTrace_apply (σ : Perm α) (X : α → Module.End R V) :
    permTrace b σ X = ∑ g : α → ι, ∏ a, b.repr (X a (b (g (σ a)))) (g a) := by
  simp [permTrace, MultilinearMap.sum_apply]

theorem permTrace_rankOne (σ : Perm α) (p q : α → ι) :
    permTrace b σ (fun a => rankOne b (p a) (q a)) = if q = p ∘ σ then 1 else 0 := by
  rw [permTrace_apply, Finset.sum_eq_single p]
  · simp only [rankOne_apply_basis]
    split_ifs with h
    · exact Finset.prod_eq_one fun a _ => by rw [h]; simp
    · obtain ⟨a, ha⟩ := Function.ne_iff.mp h
      refine Finset.prod_eq_zero (Finset.mem_univ a) ?_
      rw [if_neg fun hh => ha hh.symm]; simp
  · intro g _ hg
    obtain ⟨a, ha⟩ := Function.ne_iff.mp hg
    refine Finset.prod_eq_zero (Finset.mem_univ a) ?_
    rw [rankOne_apply_basis]
    split_ifs <;> simp [ha.symm]
  · simp

theorem isInvariant_permTrace (σ : Perm α) : IsInvariant (permTrace b σ) := by
  rw [isInvariant_iff b]
  intro k l p q
  simp only [coeffFun, permTrace_rankOne]
  rw [← Equiv.sum_comp σ]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [← ite_and, ← ite_and]
  refine if_congr ?_ rfl rfl
  constructor
  · rintro ⟨h₁, rfl⟩
    refine ⟨by simp, ?_⟩
    ext1 x
    rcases eq_or_ne x c with rfl | hx
    · simp [h₁]
    · simp [hx]
  · rintro ⟨h₁, h₂⟩
    have hx := fun x => congrFun h₂ x
    refine ⟨by simpa using (hx c).symm, ?_⟩
    ext1 x
    rcases eq_or_ne x c with rfl | hxc
    · simp [h₁]
    · have := hx x
      simpa [hxc] using this

omit [DecidableEq ι] in
/-- **The basis-free value of a trace monomial**: on rank one endomorphisms `φₐ(·) vₐ` it is
`∏ₐ φₐ(v_{σ a})`. -/
theorem permTrace_smulRight (σ : Perm α) (φ : α → V →ₗ[R] R) (v : α → V) :
    permTrace b σ (fun a => (φ a).smulRight (v a)) = ∏ a, φ a (v (σ a)) := by
  have h₁ : ∀ a, φ a (v (σ a)) = ∑ k, φ a (b k) * b.repr (v (σ a)) k := fun a => by
    conv_lhs => rw [← b.sum_repr (v (σ a)), map_sum]
    simp [mul_comm]
  simp only [h₁, Finset.prod_univ_sum, Fintype.piFinset_univ]
  rw [permTrace_apply]
  refine Fintype.sum_equiv (Equiv.arrowCongr σ.symm (Equiv.refl ι)) _ _ fun g => ?_
  simp only [LinearMap.smulRight_apply, map_smul, Finsupp.smul_apply, smul_eq_mul,
    Finset.prod_mul_distrib]
  congr 1
  rw [← Equiv.prod_comp σ]
  simp [Equiv.arrowCongr]

/-- The trace monomials do not depend on the basis. -/
theorem permTrace_eq_of_basis {ι' : Type*} [Fintype ι'] [DecidableEq ι']
    (b' : Module.Basis ι' R V) (σ : Perm α) : permTrace b σ = permTrace b' σ :=
  ext_rankOne (b := b) fun p q => by
    simp only [rankOne, permTrace_smulRight]

/-- The trace monomials are invariant under conjugation by `GL(V)`. -/
theorem permTrace_conj (σ : Perm α) (u : (Module.End R V)ˣ) (X : α → Module.End R V) :
    permTrace b σ (fun a => u * X a * (u⁻¹ : (Module.End R V)ˣ)) = permTrace b σ X := by
  have e : (permTrace b σ).compLinearMap (fun _ => (LinearMap.mulLeft R (u : Module.End R V)) ∘ₗ
      LinearMap.mulRight R ((u⁻¹ : (Module.End R V)ˣ) : Module.End R V)) = permTrace b σ := by
    refine ext_rankOne (b := b) fun p q => ?_
    have h : ∀ i j, (u : Module.End R V) * (rankOne b i j * (u⁻¹ : (Module.End R V)ˣ)) =
        ((b.coord j) ∘ₗ ((u⁻¹ : (Module.End R V)ˣ) : Module.End R V)).smulRight
          ((u : Module.End R V) (b i)) := fun i j => by
      ext x; simp [rankOne]
    have hu : ∀ x, ((u⁻¹ : (Module.End R V)ˣ) : Module.End R V) ((u : Module.End R V) x) = x :=
      fun x => by rw [← Module.End.mul_apply, Units.inv_mul]; rfl
    simp only [MultilinearMap.compLinearMap_apply, LinearMap.comp_apply,
      LinearMap.mulLeft_apply, LinearMap.mulRight_apply, h, permTrace_smulRight, hu]
    simp only [rankOne, permTrace_smulRight]
  have := DFunLike.congr_fun e X
  simpa [mul_assoc] using this

/-! ## The theorem -/

variable (R V M α) in
/-- The module of invariant multilinear maps `End(V)^α → M`. -/
def invariantMaps : Submodule R (MultilinearMap R (fun _ : α => Module.End R V) M) where
  carrier := {f | IsInvariant f}
  add_mem' h h' Y X := by simp [Finset.sum_add_distrib, h Y X, h' Y X]
  zero_mem' Y X := by simp
  smul_mem' c f h Y X := by simp [← Finset.smul_sum, h Y X]

/-- `∑_σ m_σ · permTrace b σ`. -/
noncomputable def ofCoeffs (m : Perm α → M) : MultilinearMap R (fun _ : α => Module.End R V) M :=
  ∑ σ, (LinearMap.toSpanSingleton R M (m σ)).compMultilinearMap (permTrace b σ)

omit [DecidableEq ι] in
theorem ofCoeffs_apply (m : Perm α → M) (X : α → Module.End R V) :
    ofCoeffs b m X = ∑ σ, permTrace b σ X • m σ := by
  simp [ofCoeffs, MultilinearMap.sum_apply]

theorem isInvariant_ofCoeffs (m : Perm α → M) : IsInvariant (ofCoeffs b m) := by
  intro Y X
  simp only [ofCoeffs_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun σ _ => ?_
  rw [← Finset.sum_smul, isInvariant_permTrace b σ Y X, zero_smul]

theorem ofCoeffs_embedding (m : Perm α → M) (e : α ↪ ι) (σ : Perm α) :
    ofCoeffs b m (fun a => rankOne b (e a) (e (σ a))) = m σ := by
  rw [ofCoeffs_apply, Finset.sum_eq_single σ]
  · rw [permTrace_rankOne b σ e fun a => e (σ a), if_pos (by rfl), one_smul]
  · intro τ _ hτ
    rw [permTrace_rankOne b τ e fun a => e (σ a), if_neg, zero_smul]
    exact fun h => hτ (Equiv.ext fun a => (e.injective (congrFun h a)).symm)
  · simp

/-- **Invariants of several endomorphisms in the stable range.** If `α` embeds in the index set of
a basis of `V`, then `m ↦ ∑_σ m_σ · permTrace b σ` is an isomorphism from the families
`m : Perm α → M` to the invariant multilinear maps `End(V)^α → M`. The inverse reads `m_σ` off as
`f((b_{e a} ⊗ b*_{e (σ a)})ₐ)`, for any embedding `e`. -/
noncomputable def invariantEquiv (e : α ↪ ι) : (Perm α → M) ≃ₗ[R] invariantMaps R V M α where
  toFun m := ⟨ofCoeffs b m, isInvariant_ofCoeffs b m⟩
  map_add' m m' := Subtype.ext <| MultilinearMap.ext fun X => by
    simp [ofCoeffs_apply, Finset.sum_add_distrib]
  map_smul' c m := Subtype.ext <| MultilinearMap.ext fun X => by
    simp [ofCoeffs_apply, Finset.smul_sum, smul_comm c]
  invFun f σ := (f : MultilinearMap R (fun _ : α => Module.End R V) M)
    fun a => rankOne b (e a) (e (σ a))
  left_inv m := funext fun σ => ofCoeffs_embedding b m e σ
  right_inv f := by
    obtain ⟨f, hf⟩ := f
    refine Subtype.ext (sub_eq_zero.mp ?_)
    set m : Perm α → M := fun σ => f fun a => rankOne b (e a) (e (σ a)) with hm
    have hg : ofCoeffs b m - f ∈ invariantMaps R V M α :=
      sub_mem (isInvariant_ofCoeffs b m) hf
    have h0 := eq_zero_of_embedding ((isInvariant_iff b _).mp hg) e fun σ => by
      change ofCoeffs b m (fun a => rankOne b (e a) (e (σ a))) - m σ = 0
      rw [ofCoeffs_embedding, sub_self]
    exact ext_rankOne (b := b) fun p q => congrFun (congrFun h0 p) q

@[simp]
theorem coe_invariantEquiv (e : α ↪ ι) (m : Perm α → M) :
    (invariantEquiv b e m : MultilinearMap R (fun _ : α => Module.End R V) M) = ofCoeffs b m := rfl

include b in
/-- An invariant map in the stable range is also invariant under conjugation by `GL(V)`. -/
theorem IsInvariant.conj (e : α ↪ ι) {f : MultilinearMap R (fun _ : α => Module.End R V) M}
    (hf : IsInvariant f) (u : (Module.End R V)ˣ) (X : α → Module.End R V) :
    f (fun a => u * X a * (u⁻¹ : (Module.End R V)ˣ)) = f X := by
  obtain ⟨m, hm⟩ := (invariantEquiv b e).surjective (⟨f, hf⟩ : invariantMaps R V M α)
  have : ofCoeffs b m = f := congrArg Subtype.val hm
  simp only [← this, ofCoeffs_apply, permTrace_conj]

end LieCohomology
