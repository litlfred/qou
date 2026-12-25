import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Quotient.Basic

set_option autoImplicit false

/-!
# Duality between a quotient and an intersection

Let `M` and `N` be modules over a commutative ring `k`, with a bilinear form and families `x i` in
`M`, `y i` in `N` that span and are dual to each other. For two sets `P`, `Q` of indices, the
quotient of `M` by the spans of `x i`, `i ∈ P` and of `x i`, `i ∈ Q` is dual to the intersection of
the spans of `y i`, `i ∉ P` and of `y i`, `i ∉ Q`, if only finitely many `i` are outside `P ∪ Q`.

This is the linear algebra of Serre duality on a curve covered by two affine charts: the quotient
is the first cohomology of a line bundle, and the intersection is the space of global sections of
the dual bundle twisted by the canonical one.
-/

namespace MathlibExt.CechDuality

variable {k M N I : Type*} [CommRing k] [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]
  [DecidableEq I] (B : M →ₗ[k] N →ₗ[k] k) {x : I → M} {y : I → N}

section
variable (h : ∀ i j, B (x i) (y j) = if i = j then 1 else 0)
include h

theorem form_left (c : I →₀ k) (j : I) : B (Finsupp.linearCombination k x c) (y j) = c j := by
  rw [Finsupp.linearCombination_apply, Finsupp.sum, map_sum, LinearMap.sum_apply]
  simp only [map_smul, LinearMap.smul_apply, h, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq']
  split_ifs with hj
  · rfl
  · exact (Finsupp.notMem_support_iff.1 hj).symm

theorem form_right (c : I →₀ k) (i : I) : B (x i) (Finsupp.linearCombination k y c) = c i := by
  rw [Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
  simp only [map_smul, h, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq]
  split_ifs with hj
  · rfl
  · exact (Finsupp.notMem_support_iff.1 hj).symm

theorem form_eq_zero {P : Set I} {m : M} (hm : m ∈ Submodule.span k (x '' P)) {v : N}
    (hv : v ∈ Submodule.span k (y '' Pᶜ)) : B m v = 0 := by
  induction hm using Submodule.span_induction with
  | mem m hm =>
    obtain ⟨i, hi, rfl⟩ := hm
    induction hv using Submodule.span_induction with
    | mem v hv =>
      obtain ⟨j, hj, rfl⟩ := hv
      rw [h, if_neg]
      rintro rfl
      exact hj hi
    | zero => exact map_zero _
    | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
    | smul a b _ hb => rw [map_smul, hb, smul_zero]
  | zero => rw [map_zero, LinearMap.zero_apply]
  | add a b _ _ ha hb => rw [map_add, LinearMap.add_apply, ha, hb, add_zero]
  | smul a b _ hb => rw [map_smul, LinearMap.smul_apply, hb, smul_zero]

/-- **Duality between a quotient and an intersection.** -/
theorem exists_equiv (hx : Submodule.span k (Set.range x) = ⊤)
    (hy : Submodule.span k (Set.range y) = ⊤) {P Q : Set I} (hfin : (P ∪ Q)ᶜ.Finite)
    {U₁ U₂ : Submodule k M} {V₁ V₂ : Submodule k N} (hU₁ : U₁ = Submodule.span k (x '' P))
    (hU₂ : U₂ = Submodule.span k (x '' Q)) (hV₁ : V₁ = Submodule.span k (y '' Pᶜ))
    (hV₂ : V₂ = Submodule.span k (y '' Qᶜ)) :
    ∃ e : (M ⧸ (U₁ ⊔ U₂)) ≃ₗ[k] Module.Dual k ↥(V₁ ⊓ V₂),
      ∀ m v, e (Submodule.Quotient.mk m) v = B m v := by
  subst hU₁ hU₂ hV₁ hV₂
  let f : M →ₗ[k] Module.Dual k
      ↥(Submodule.span k (y '' Pᶜ) ⊓ Submodule.span k (y '' Qᶜ)) :=
    (Submodule.subtype _).dualMap.comp B
  have hf : Submodule.span k (x '' P) ⊔ Submodule.span k (x '' Q) ≤ LinearMap.ker f :=
    sup_le (fun m hm => LinearMap.ext fun v => form_eq_zero B h hm v.2.1)
      (fun m hm => LinearMap.ext fun v => form_eq_zero B h hm v.2.2)
  have memV : ∀ i, i ∉ P ∪ Q →
      y i ∈ Submodule.span k (y '' Pᶜ) ⊓ Submodule.span k (y '' Qᶜ) := fun i hi =>
    ⟨Submodule.subset_span ⟨i, fun hp => hi (Or.inl hp), rfl⟩,
      Submodule.subset_span ⟨i, fun hq => hi (Or.inr hq), rfl⟩⟩
  refine ⟨LinearEquiv.ofBijective (Submodule.liftQ _ f hf) ⟨?_, ?_⟩, fun m v => rfl⟩
  · rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨m, rfl⟩ := Submodule.Quotient.mk_surjective _ z
    obtain ⟨c, rfl⟩ := (Finsupp.mem_span_range_iff_exists_finsupp (R := k) (v := x)).1
      (hx ▸ Submodule.mem_top (x := m))
    rw [Submodule.Quotient.mk_eq_zero]
    refine Submodule.sum_mem _ fun i hi => Submodule.smul_mem _ _ ?_
    by_contra hn
    have hi' : i ∉ P ∪ Q := by
      rintro (hp | hq)
      · exact hn (Submodule.mem_sup_left (Submodule.subset_span ⟨i, hp, rfl⟩))
      · exact hn (Submodule.mem_sup_right (Submodule.subset_span ⟨i, hq, rfl⟩))
    have := LinearMap.congr_fun hz ⟨y i, memV i hi'⟩
    have e : B (Finsupp.linearCombination k x c) (y i) = 0 := this
    rw [form_left B h] at e
    exact Finsupp.mem_support_iff.1 hi e
  · intro φ
    have mem : ∀ i : hfin.toFinset, (i : I) ∉ P ∪ Q := fun i =>
      (Set.Finite.mem_toFinset hfin).1 i.2
    refine ⟨Submodule.Quotient.mk (∑ i ∈ hfin.toFinset.attach, φ ⟨y i, memV i (mem i)⟩ • x i),
      LinearMap.ext fun v => ?_⟩
    change B (∑ i ∈ hfin.toFinset.attach, φ ⟨y i, memV i (mem i)⟩ • x i) v = φ v
    obtain ⟨v, hv⟩ := v
    obtain ⟨c, rfl⟩ := (Finsupp.mem_span_range_iff_exists_finsupp (R := k) (v := y)).1
      (hy ▸ Submodule.mem_top (x := v))
    have hc : ∀ i ∈ P ∪ Q, c i = 0 := by
      intro i hi
      have : B (x i) (Finsupp.linearCombination k y c) = 0 := by
        rcases hi with hp | hq
        · exact form_eq_zero B h (Submodule.subset_span ⟨i, hp, rfl⟩) hv.1
        · exact form_eq_zero B h (Submodule.subset_span ⟨i, hq, rfl⟩) hv.2
      rwa [form_right B h] at this
    have hs : c.support ⊆ hfin.toFinset := fun i hi => by
      rw [Set.Finite.mem_toFinset]
      exact fun hi' => Finsupp.mem_support_iff.1 hi (hc i hi')
    have e : (⟨c.sum fun i a => a • y i, hv⟩ :
        ↥(Submodule.span k (y '' Pᶜ) ⊓ Submodule.span k (y '' Qᶜ))) =
        ∑ i ∈ hfin.toFinset.attach, c i •
          ⟨y i, memV i (mem i)⟩ := by
      apply Subtype.ext
      rw [Submodule.coe_sum]
      change c.sum (fun i a => a • y i) = ∑ i ∈ hfin.toFinset.attach, c i • y i
      rw [Finset.sum_attach hfin.toFinset fun i => c i • y i]
      exact Finsupp.sum_of_support_subset _ hs _ fun i _ => zero_smul _ _
    refine Eq.trans ?_ (congrArg φ e).symm
    rw [map_sum, map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, mul_comm]
    exact congrArg (· * _) (form_right B h c i)

end

end MathlibExt.CechDuality
