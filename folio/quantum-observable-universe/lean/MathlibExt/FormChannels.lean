import MathlibExt.FibreTorsionFree
import MathlibExt.QuantumSL2.HalfTwist
import Mathlib.LinearAlgebra.Dual.Basis
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

/-!
# The kernel of a form and the image of a coform

Let `V` have a coform and a form that satisfy one snake identity, and let `F V` be free of rank `n ≥ 1` over a commutative
ring. Then the kernel of the image of the form is free of rank `n² - 1` (`exists_ker_basis`), and the image of the coform is free
of rank one (`exists_span_basis`). If an endomorphism `T` of `F V ⊗ F V` is `a + s (form ≫ coform)` with `a s = 1` and loop value
`δ`, then `T` is `a` on the kernel of the form and `a + s δ` on the image of the coform, and these two submodules are the whole
eigenspaces (`ker_sub_eq_ker`, `ker_sub_eq_span`).

No condition on the loop value is used for the ranks. The sum of the two submodules is everything exactly if the loop value is a
unit (`sup_eq_top_iff`).
-/

set_option autoImplicit false

open Module TensorProduct

namespace MathlibExt.FormChannels

universe u v

variable {R : Type u} [CommRing R]

section Kernel

variable {N : Type v} [AddCommGroup N] [Module R N] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **A basis of the kernel of a functional** that is one on a basis vector. -/
noncomputable def kerBasis (b : Basis ι R N) (φ : N →ₗ[R] R) (i₀ : ι) (h : φ (b i₀) = 1) :
    Basis {i // i ≠ i₀} R (LinearMap.ker φ) :=
  Basis.mk (v := fun i => ⟨b i - φ (b i) • b i₀, by simp [LinearMap.mem_ker, h]⟩)
    (by
      rw [Fintype.linearIndependent_iff]
      intro g hg i
      have h1 := congrArg (fun x : LinearMap.ker φ => b.repr (x : N) i) hg
      have hi : (i₀ = (i : ι)) = False := eq_false (Ne.symm i.2)
      simpa [Finsupp.single_apply, hi, Subtype.val_inj] using h1)
    (by
      rintro ⟨x, hx⟩ -
      have h1 : (⟨x, hx⟩ : LinearMap.ker φ) = ∑ i : {i // i ≠ i₀}, b.repr x i •
          (⟨b i - φ (b i) • b i₀, by simp [LinearMap.mem_ker, h]⟩ : LinearMap.ker φ) := by
        apply Subtype.ext
        have h2 : ∑ i, b.repr x i • (b i - φ (b i) • b i₀) = x := by
          simp only [smul_sub, Finset.sum_sub_distrib, b.sum_repr, smul_smul, ← Finset.sum_smul]
          have h3 : ∑ i, b.repr x i * φ (b i) = φ x := by
            have h5 := congrArg φ (b.sum_repr x)
            rw [map_sum] at h5
            simpa using h5
          rw [h3, LinearMap.mem_ker.1 hx, zero_smul, sub_zero]
        have h4 : (i₀ : ι) ∈ (Finset.univ : Finset ι) := Finset.mem_univ _
        rw [← Finset.add_sum_erase _ _ h4, h, one_smul, sub_self, smul_zero, zero_add] at h2
        simp only [Submodule.coe_sum, Submodule.coe_smul]
        refine h2.symm.trans ?_
        refine (Finset.sum_subtype (Finset.univ.erase i₀) (p := fun i => i ≠ i₀) (by simp)
          (fun i => b.repr x i • (b i - φ (b i) • b i₀)))
      rw [h1]
      exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩))

end Kernel

section Form

variable {M : Type v} [AddCommGroup M] [Module R M] {n : ℕ}

/-- The basis that is dual to `b` for a form that has an inverse `c` in coordinates. -/
theorem exists_dual_basis (b : Basis (Fin n) R M) (e : M ⊗[R] M →ₗ[R] R) (c : Fin n → Fin n → R)
    (h : ∀ i m, ∑ l, c m l * e (b l ⊗ₜ b i) = if m = i then 1 else 0) :
    ∃ b' : Basis (Fin n) R M, ∀ i j, e (b i ⊗ₜ b' j) = if i = j then 1 else 0 := by
  let S : M →ₗ[R] M := b.constr R fun j => ∑ k, e (b k ⊗ₜ b j) • b k
  let T : M →ₗ[R] M := b.constr R fun j => ∑ k, c k j • b k
  have hS : ∀ j, S (b j) = ∑ k, e (b k ⊗ₜ b j) • b k := fun j => b.constr_basis R _ j
  have hT : ∀ j, T (b j) = ∑ k, c k j • b k := fun j => b.constr_basis R _ j
  have h1 : ∀ x, T (S x) = x := fun x => by
    refine LinearMap.congr_fun (f := T ∘ₗ S) (g := LinearMap.id) (b.ext fun j => ?_) x
    simp only [LinearMap.comp_apply, hS, hT, map_sum, map_smul, Finset.smul_sum, smul_smul, LinearMap.id_apply]
    rw [Finset.sum_comm]
    simp only [← Finset.sum_smul, mul_comm (e _), h, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  haveI : Module.Finite R M := .of_basis b
  have hs : Function.Surjective T := fun x => ⟨S x, h1 x⟩
  have hi : Function.Injective T := OrzechProperty.injective_of_surjective_endomorphism _ hs
  refine ⟨b.map (LinearEquiv.ofBijective T ⟨hi, hs⟩), fun i j => ?_⟩
  have h2 : b.repr (S (T (b j))) i = b.repr (b j) i := by rw [hi (h1 (T (b j)))]
  rw [Basis.map_apply]
  change e (b i ⊗ₜ T (b j)) = _
  simp only [hT, map_sum, map_smul, hS, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, Basis.repr_self,
    Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] at h2
  simp only [hT, tmul_sum, map_sum, tmul_smul, map_smul, smul_eq_mul]
  rw [h2]
  exact if_congr eq_comm rfl rfl

/-- **The kernel of a nondegenerate form on a free module of rank `n ≥ 1` is free of rank `n² - 1`.** -/
theorem exists_ker_basis [NeZero n] (b : Basis (Fin n) R M) (e : M ⊗[R] M →ₗ[R] R) (c : Fin n → Fin n → R)
    (h : ∀ i m, ∑ l, c m l * e (b l ⊗ₜ b i) = if m = i then 1 else 0) :
    Nonempty (Basis (Fin (n ^ 2 - 1)) R (LinearMap.ker e)) := by
  obtain ⟨b', hb⟩ := exists_dual_basis b e c h
  refine ⟨(kerBasis (b.tensorProduct b') e (0, 0) (by rw [Basis.tensorProduct_apply, hb, if_pos rfl])).reindex
    (Fintype.equivFinOfCardEq ?_)⟩
  rw [Fintype.card_subtype_compl, Fintype.card_prod, Fintype.card_fin, Fintype.card_subtype_eq, sq]

/-- A nondegenerate form on a free module of rank `n ≥ 1` takes the value one. -/
theorem exists_eq_one [NeZero n] (b : Basis (Fin n) R M) (e : M ⊗[R] M →ₗ[R] R) (c : Fin n → Fin n → R)
    (h : ∀ i m, ∑ l, c m l * e (b l ⊗ₜ b i) = if m = i then 1 else 0) : ∃ x, e x = 1 :=
  let ⟨b', hb⟩ := exists_dual_basis b e c h
  ⟨b 0 ⊗ₜ b' 0, (hb 0 0).trans (if_pos rfl)⟩

/-- **The span of a coform of a nondegenerate form is free of rank one**, and a functional takes the value one on the coform. -/
theorem exists_span_basis (b : Basis (Fin n) R M) [NeZero n] (e : M ⊗[R] M →ₗ[R] R) (c : Fin n → Fin n → R)
    (h : ∀ i m, ∑ l, c m l * e (b l ⊗ₜ b i) = if m = i then 1 else 0) (w : M ⊗[R] M)
    (hw : ∀ k l, (b.tensorProduct b).repr w (k, l) = c k l) :
    (∀ r : R, r • w = 0 → r = 0) ∧ (∃ u : M ⊗[R] M →ₗ[R] R, u w = 1) ∧ Nonempty (Basis (Fin 1) R (R ∙ w)) := by
  let u : M ⊗[R] M →ₗ[R] R := ∑ l, e (b l ⊗ₜ b 0) • ((Finsupp.lapply (0, l)).comp (b.tensorProduct b).repr.toLinearMap)
  have hu : u w = 1 := by
    refine Eq.trans ?_ ((h 0 0).trans (if_pos rfl))
    simp only [u, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply]
    exact Finset.sum_congr rfl fun l _ => (congrArg (_ * ·) (hw 0 l)).trans (mul_comm _ _)
  have h0 : ∀ r : R, r • w = 0 → r = 0 := fun r hr => by
    have h1 := congrArg u hr
    rwa [map_smul, hu, map_zero, smul_eq_mul, mul_one] at h1
  let v : Fin 1 → Submodule.span R {w} := fun _ => ⟨w, Submodule.mem_span_singleton_self w⟩
  refine ⟨h0, ⟨u, hu⟩, ⟨Basis.mk (v := v) ?_ ?_⟩⟩
  · rw [Fintype.linearIndependent_iff]
    intro g hg i
    have h1 := congrArg Subtype.val hg
    simp only [Fin.sum_univ_one, Submodule.coe_smul, Submodule.coe_zero] at h1
    rw [Subsingleton.elim i 0]
    exact h0 _ h1
  · rintro ⟨x, hx⟩ -
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hx
    exact Submodule.smul_mem _ r (Submodule.subset_span (Set.mem_range_self (f := v) 0))

end Form

section Eigen

variable {N : Type v} [AddCommGroup N] [Module R N] (e : N →ₗ[R] R) (w : N) {a s : R}

/-- **The first eigenspace** of `a + s (e · w)` is the kernel of `e`. -/
theorem ker_sub_eq_ker (h : a * s = 1) (hw : ∀ r : R, r • w = 0 → r = 0) (T : N →ₗ[R] N) (hT : ∀ x, T x = a • x + (s * e x) • w) :
    LinearMap.ker (T - a • LinearMap.id) = LinearMap.ker e := by
  ext x
  rw [LinearMap.mem_ker, LinearMap.mem_ker, LinearMap.sub_apply, hT, LinearMap.smul_apply, LinearMap.id_apply, add_sub_cancel_left]
  refine ⟨fun h1 => ?_, fun h1 => by rw [h1, mul_zero, zero_smul]⟩
  have h2 := hw _ h1
  linear_combination a * h2 - e x * h

/-- **The second eigenspace** of `a + s (e · w)` is spanned by `w`, if `e w` is not a zero divisor on the module. -/
theorem ker_sub_eq_span (h : a * s = 1) (hd : ∀ x : N, e w • x = 0 → x = 0) (u : N →ₗ[R] R) (hu : u w = 1)
    (T : N →ₗ[R] N) (hT : ∀ x, T x = a • x + (s * e x) • w) :
    LinearMap.ker (T - (a + s * e w) • LinearMap.id) = R ∙ w := by
  ext x
  rw [LinearMap.mem_ker, LinearMap.sub_apply, hT, LinearMap.smul_apply, LinearMap.id_apply, Submodule.mem_span_singleton]
  constructor
  · intro h1
    have h2 : e x • w = e w • x := by
      have h3 := congrArg (a • ·) h1
      simp only [smul_zero] at h3
      have h4 : a • (a • x + (s * e x) • w - (a + s * e w) • x) = (a * s) • (e x • w - e w • x) := by module
      rw [h4, h, one_smul] at h3
      exact sub_eq_zero.1 h3
    refine ⟨u x, sub_eq_zero.1 (hd _ ?_)⟩
    have h5 := congrArg u h2
    rw [map_smul, map_smul, hu, smul_eq_mul, smul_eq_mul, mul_one] at h5
    rw [smul_sub, smul_smul, ← h5, h2, sub_self]
  · rintro ⟨r, rfl⟩
    rw [map_smul, smul_eq_mul]
    module

/-- **The two eigenspaces span the module exactly if the loop value is a unit.** -/
theorem sup_eq_top_iff (hs : ∃ x, e x = 1) : LinearMap.ker e ⊔ (R ∙ w) = ⊤ ↔ IsUnit (e w) := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := hs
    obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.1 (h ▸ Submodule.mem_top : x ∈ LinearMap.ker e ⊔ (R ∙ w))
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hz
    rw [map_add, LinearMap.mem_ker.1 hy, zero_add, map_smul, smul_eq_mul, mul_comm] at hx
    exact IsUnit.of_mul_eq_one (a := _) _ hx
  · rintro ⟨d, hd⟩
    refine eq_top_iff.2 fun x _ => Submodule.mem_sup.2 ⟨x - (((d⁻¹ : Rˣ) : R) * e x) • w, ?_, (((d⁻¹ : Rˣ) : R) * e x) • w,
      Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self w), sub_add_cancel _ _⟩
    rw [LinearMap.mem_ker, map_sub, map_smul, smul_eq_mul, ← hd]
    linear_combination -e x * d.inv_mul

/-- The two eigenspaces meet in zero if the loop value is not a zero divisor. -/
theorem inf_eq_bot (hd : ∀ r : R, r * e w = 0 → r = 0) : LinearMap.ker e ⊓ (R ∙ w) = ⊥ := by
  refine eq_bot_iff.2 fun x hx => ?_
  obtain ⟨h1, h2⟩ := Submodule.mem_inf.1 hx
  obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 h2
  rw [LinearMap.mem_ker, map_smul, smul_eq_mul] at h1
  rw [hd r h1, zero_smul]
  exact Submodule.zero_mem _

/-- **An eigenspace has a basis of eigenvectors**, if the module has a basis of eigenvectors for two eigenvalues whose difference is
not a zero divisor. -/
theorem exists_eigen_basis {ι κ : Type*} [Finite ι] [Finite κ] [DecidableEq ι] [DecidableEq κ] (c : Basis (ι ⊕ κ) R N) (T : N →ₗ[R] N) {x y : R}
    (hx : ∀ i, T (c (.inl i)) = x • c (.inl i)) (hy : ∀ j, T (c (.inr j)) = y • c (.inr j)) (hd : y - x ∈ nonZeroDivisors R) :
    Nonempty (Basis ι R (LinearMap.ker (T - x • LinearMap.id))) := by
  cases nonempty_fintype ι
  cases nonempty_fintype κ
  let v : ι → LinearMap.ker (T - x • LinearMap.id) := fun i => ⟨c (.inl i), by simp [LinearMap.mem_ker, hx]⟩
  refine ⟨Basis.mk (v := v) ?_ ?_⟩
  · refine LinearIndependent.of_comp (LinearMap.ker (T - x • LinearMap.id)).subtype ?_
    exact c.linearIndependent.comp Sum.inl Sum.inl_injective
  · rintro ⟨z, hz⟩ -
    have h1 : ∀ j, c.repr z (.inr j) = 0 := fun j => by
      have h2 : ∑ i, c.repr z (.inr i) • ((y - x) • c (.inr i)) = 0 := by
        have h3 := LinearMap.mem_ker.1 hz
        rw [← c.sum_repr z, map_sum, Fintype.sum_sum_type] at h3
        simpa [hx, hy, sub_smul, smul_sub, smul_comm x] using h3
      have h4 := congrArg (fun w => c.repr w (.inr j)) h2
      simp only [map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, Basis.repr_self, map_zero,
        Finsupp.zero_apply, smul_eq_mul, Finsupp.single_apply, Sum.inr.injEq, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
        Finset.mem_univ, if_true] at h4
      exact (mem_nonZeroDivisors_iff_right.1 hd) _ h4
    have h5 : (⟨z, hz⟩ : LinearMap.ker (T - x • LinearMap.id)) = ∑ i, c.repr z (.inl i) • v i := by
      apply Subtype.ext
      have h6 := c.sum_repr z
      rw [Fintype.sum_sum_type] at h6
      simp only [h1, zero_smul, Finset.sum_const_zero, add_zero] at h6
      simp only [Submodule.coe_sum, Submodule.coe_smul]
      exact h6.symm
    rw [h5]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_range_self i))

end Eigen

end MathlibExt.FormChannels
