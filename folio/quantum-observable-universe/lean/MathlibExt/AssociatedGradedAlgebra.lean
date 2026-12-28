import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The associated graded algebra of a filtered algebra

`A` is an algebra over a commutative ring `R`, not assumed commutative, with a filtration `F 0 ⊆ F 1 ⊆ …` by submodules with
`1 ∈ F 0` and `F i · F j ⊆ F (i + j)` (`Filtration`).

* `Filtration.Rees` is the algebra of the polynomials `∑ aₖ Xᵏ` with `aₖ ∈ F k`, and `Filtration.Gr` its quotient by the two-sided
  ideal of those with `aₖ ∈ F (k - 1)`. This is the associated graded algebra `⨁ F k / F (k - 1)`: the symbol map
  `Filtration.symb k : F k → Gr` has the kernel `F (k - 1)` (`symb_eq_zero`), the symbols multiply by
  `symb i a * symb j b = symb (i + j) (a b)` (`symb_mul`), and every element is a sum of symbols (`exists_eq_sum`).
* `Filtration.basis`: if `A` has a basis `b` with a length `ℓ` such that `F k` is the span of the `b w` with `ℓ w ≤ k`, then the
  symbols of the `b w` in degree `ℓ w` are a basis of `Gr`. The part of degree `k` is the span of those with `ℓ w = k`
  (`mem_range_symb`).
-/

open Polynomial

namespace MathlibExt

variable (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A]

/-- An increasing filtration of an algebra, compatible with the product. -/
structure Filtration where
  /-- The parts of the filtration. -/
  F : ℕ → Submodule R A
  mono : ∀ k, F k ≤ F (k + 1)
  one_mem : (1 : A) ∈ F 0
  mul_mem : ∀ {i j a b}, a ∈ F i → b ∈ F j → a * b ∈ F (i + j)

namespace Filtration

variable {R A} (𝓕 : Filtration R A)

/-- `F (k - 1)`, with `F (-1) = 0`. -/
def lower : ℕ → Submodule R A
  | 0 => ⊥
  | k + 1 => 𝓕.F k

lemma lower_le : ∀ k, 𝓕.lower k ≤ 𝓕.F k
  | 0 => bot_le
  | k + 1 => 𝓕.mono k

lemma mul_lower {i j : ℕ} {a b : A} (ha : a ∈ 𝓕.F i) (hb : b ∈ 𝓕.lower j) : a * b ∈ 𝓕.lower (i + j) := by
  cases j with
  | zero => rw [(Submodule.mem_bot R).1 hb, mul_zero]; exact zero_mem _
  | succ j => exact 𝓕.mul_mem ha hb

lemma lower_mul {i j : ℕ} {a b : A} (ha : a ∈ 𝓕.lower i) (hb : b ∈ 𝓕.F j) : a * b ∈ 𝓕.lower (i + j) := by
  cases i with
  | zero => rw [(Submodule.mem_bot R).1 ha, zero_mul]; exact zero_mem _
  | succ i => rw [Nat.succ_add]; exact 𝓕.mul_mem ha hb

/-- The polynomials `∑ aₖ Xᵏ` with `aₖ ∈ F k`. -/
def Rees : Subalgebra R A[X] where
  carrier := {p | ∀ k, p.coeff k ∈ 𝓕.F k}
  mul_mem' {p q} hp hq k := by
    rw [coeff_mul]
    exact Submodule.sum_mem _ fun x hx => Finset.mem_antidiagonal.1 hx ▸ 𝓕.mul_mem (hp _) (hq _)
  add_mem' {p q} hp hq k := by rw [coeff_add]; exact Submodule.add_mem _ (hp k) (hq k)
  algebraMap_mem' r k := by
    rw [algebraMap_apply, coeff_C]
    split_ifs with h
    · rw [h, Algebra.algebraMap_eq_smul_one]; exact Submodule.smul_mem _ _ 𝓕.one_mem
    · exact zero_mem _

/-- The polynomials `∑ aₖ Xᵏ` with `aₖ ∈ F (k - 1)`. -/
def lowIdeal : Ideal 𝓕.Rees where
  carrier := {p | ∀ k, p.1.coeff k ∈ 𝓕.lower k}
  zero_mem' k := by simp
  add_mem' {p q} hp hq k := by
    change (p.1 + q.1).coeff k ∈ _
    rw [coeff_add]; exact Submodule.add_mem _ (hp k) (hq k)
  smul_mem' p q hq k := by
    change (p.1 * q.1).coeff k ∈ _
    rw [coeff_mul]
    exact Submodule.sum_mem _ fun x hx => Finset.mem_antidiagonal.1 hx ▸ 𝓕.mul_lower (p.2 _) (hq _)

instance : 𝓕.lowIdeal.IsTwoSided where
  mul_mem_of_left {p} q hp k := by
    change (p.1 * q.1).coeff k ∈ _
    rw [coeff_mul]
    exact Submodule.sum_mem _ fun x hx => Finset.mem_antidiagonal.1 hx ▸ 𝓕.lower_mul (hp _) (q.2 _)

/-- **The associated graded algebra** `⨁ F k / F (k - 1)`. -/
abbrev Gr : Type _ := 𝓕.Rees ⧸ 𝓕.lowIdeal

/-- `a ↦ a Xᵏ`. -/
noncomputable def mono' (k : ℕ) : 𝓕.F k →ₗ[R] 𝓕.Rees where
  toFun a := ⟨monomial k a.1, fun j => by rw [coeff_monomial]; split_ifs with h; exacts [h ▸ a.2, zero_mem _]⟩
  map_add' a b := Subtype.ext (map_add _ _ _)
  map_smul' r a := Subtype.ext (smul_monomial r k a.1).symm

/-- **The symbol** in degree `k` of an element of `F k`. -/
noncomputable def symb (k : ℕ) : 𝓕.F k →ₗ[R] 𝓕.Gr := (Ideal.Quotient.mkₐ R 𝓕.lowIdeal).toLinearMap ∘ₗ 𝓕.mono' k

/-- The kernel of the symbol map in degree `k` is `F (k - 1)`. -/
theorem symb_eq_zero {k : ℕ} {a : 𝓕.F k} : 𝓕.symb k a = 0 ↔ a.1 ∈ 𝓕.lower k := by
  refine Ideal.Quotient.eq_zero_iff_mem.trans ⟨fun h => ?_, fun h j => ?_⟩
  · have := h k
    rwa [show (𝓕.mono' k a).1 = monomial k a.1 from rfl, coeff_monomial, if_pos rfl] at this
  · rw [show (𝓕.mono' k a).1 = monomial k a.1 from rfl, coeff_monomial]
    split_ifs with e
    exacts [e ▸ h, zero_mem _]

theorem symb_mul {i j : ℕ} (a : 𝓕.F i) (b : 𝓕.F j) :
    𝓕.symb i a * 𝓕.symb j b = 𝓕.symb (i + j) ⟨a.1 * b.1, 𝓕.mul_mem a.2 b.2⟩ :=
  (map_mul (Ideal.Quotient.mk 𝓕.lowIdeal) _ _).symm.trans
    (congrArg (Ideal.Quotient.mk 𝓕.lowIdeal) (Subtype.ext (monomial_mul_monomial i j a.1 b.1)))

theorem symb_one : 𝓕.symb 0 ⟨1, 𝓕.one_mem⟩ = 1 :=
  congrArg (Ideal.Quotient.mk 𝓕.lowIdeal) (Subtype.ext rfl)

/-- Every element is a finite sum of symbols. -/
theorem exists_eq_sum (x : 𝓕.Gr) : ∃ (s : Finset ℕ) (a : ∀ k, 𝓕.F k), x = ∑ k ∈ s, 𝓕.symb k (a k) := by
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective x
  refine ⟨p.1.support, fun k => ⟨p.1.coeff k, p.2 k⟩, ?_⟩
  have h : p = ∑ k ∈ p.1.support, 𝓕.mono' k ⟨p.1.coeff k, p.2 k⟩ := by
    refine Subtype.ext ?_
    rw [AddSubmonoidClass.coe_finset_sum]
    exact p.1.as_sum_support
  exact (congrArg (Ideal.Quotient.mk 𝓕.lowIdeal) h).trans (map_sum _ _ _)

section Basis

variable {W : Type*} (b : Module.Basis W R A) (ℓ : W → ℕ) (hF : ∀ k, 𝓕.F k = Submodule.span R (b '' {w | ℓ w ≤ k}))
include hF

lemma basis_mem (w : W) : b w ∈ 𝓕.F (ℓ w) := by
  rw [hF]; exact Submodule.subset_span ⟨w, le_refl (ℓ w), rfl⟩

lemma mem_F {k : ℕ} {a : A} : a ∈ 𝓕.F k ↔ ∀ w, b.repr a w ≠ 0 → ℓ w ≤ k := by
  rw [hF, b.mem_span_image]
  exact ⟨fun h w hw => h (Finsupp.mem_support_iff.2 hw), fun h w hw => h w (Finsupp.mem_support_iff.1 hw)⟩

lemma mem_lower {k : ℕ} {a : A} : a ∈ 𝓕.lower k ↔ ∀ w, b.repr a w ≠ 0 → ℓ w < k := by
  cases k with
  | zero =>
    refine (Submodule.mem_bot R).trans ⟨fun h w hw => absurd (by rw [h]; simp) hw, fun h => ?_⟩
    refine b.repr.map_eq_zero_iff.1 (Finsupp.ext fun w => ?_)
    by_contra hw
    exact absurd (h w hw) (Nat.not_lt_zero _)
  | succ k => exact (𝓕.mem_F b ℓ hF).trans (forall₂_congr fun _ _ => Nat.lt_succ_iff.symm)

/-- The symbol of a basis element. -/
noncomputable def basisSymb (w : W) : 𝓕.Gr := 𝓕.symb (ℓ w) ⟨b w, 𝓕.basis_mem b ℓ hF w⟩

lemma symb_basis {k : ℕ} {w : W} (h : ℓ w = k) (hm : b w ∈ 𝓕.F k) : 𝓕.symb k ⟨b w, hm⟩ = 𝓕.basisSymb b ℓ hF w := by
  subst h; rfl

/-- The symbol in degree `k` keeps the basis elements of length `k`. -/
theorem symb_eq_sum {k : ℕ} (a : 𝓕.F k) :
    𝓕.symb k a = ∑ w ∈ (b.repr a.1).support with ℓ w = k, b.repr a.1 w • 𝓕.basisSymb b ℓ hF w := by
  have h1 : ∀ w ∈ (b.repr a.1).support.filter (ℓ · = k), b w ∈ 𝓕.F k := fun w hw =>
    (Finset.mem_filter.1 hw).2 ▸ 𝓕.basis_mem b ℓ hF w
  have h2 : ∑ w ∈ (b.repr a.1).support with ℓ w = k, b.repr a.1 w • b w ∈ 𝓕.F k :=
    Submodule.sum_mem _ fun w hw => Submodule.smul_mem _ _ (h1 w hw)
  have h3 : 𝓕.symb k ⟨_, h2⟩ = ∑ w ∈ (b.repr a.1).support with ℓ w = k, b.repr a.1 w • 𝓕.basisSymb b ℓ hF w := by
    have : (⟨_, h2⟩ : 𝓕.F k) = ∑ w ∈ ((b.repr a.1).support.filter (ℓ · = k)).attach, b.repr a.1 w.1 • ⟨b w.1, h1 w.1 w.2⟩ := by
      refine Subtype.ext ?_
      rw [AddSubmonoidClass.coe_finset_sum]
      exact (Finset.sum_attach _ fun w => b.repr a.1 w • b w).symm
    rw [this, map_sum, ← Finset.sum_attach _ fun w => b.repr a.1 w • 𝓕.basisSymb b ℓ hF w]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [map_smul]
    exact congrArg _ (𝓕.symb_basis b ℓ hF (Finset.mem_filter.1 w.2).2 _)
  rw [← h3, ← sub_eq_zero, ← map_sub, symb_eq_zero, 𝓕.mem_lower b ℓ hF]
  intro w hw
  have h4 : ℓ w ≤ k := (𝓕.mem_F b ℓ hF).1 (a - ⟨_, h2⟩ : 𝓕.F k).2 w hw
  refine lt_of_le_of_ne h4 fun h => hw ?_
  change b.repr (a.1 - _) w = 0
  rw [map_sub, Finsupp.sub_apply, map_sum, Finsupp.finset_sum_apply]
  simp only [map_smul, Finsupp.smul_apply, Module.Basis.repr_self, smul_eq_mul]
  by_cases hs : w ∈ (b.repr a.1).support
  · rw [Finset.sum_eq_single w]
    · simp
    · intro v _ hv; rw [Finsupp.single_eq_of_ne (by tauto), mul_zero]
    · exact fun h' => absurd (Finset.mem_filter.2 ⟨hs, h⟩) h'
  · rw [Finsupp.notMem_support_iff.1 hs, Finset.sum_eq_zero, sub_zero]
    intro v hv
    have : v ≠ w := by rintro rfl; exact hs (Finset.mem_filter.1 hv).1
    rw [Finsupp.single_eq_of_ne (by tauto), mul_zero]

theorem linearIndependent_basisSymb : LinearIndependent R (𝓕.basisSymb b ℓ hF) := by
  rw [linearIndependent_iff']
  intro s g hg w hw
  let p : 𝓕.Rees := ∑ v ∈ s, g v • 𝓕.mono' (ℓ v) ⟨b v, 𝓕.basis_mem b ℓ hF v⟩
  have hp : Ideal.Quotient.mk 𝓕.lowIdeal p = 0 := by
    rw [← hg]
    exact map_sum (Ideal.Quotient.mkₐ R 𝓕.lowIdeal) _ _ |>.trans (Finset.sum_congr rfl fun v _ => map_smul _ _ _)
  have h1 := Ideal.Quotient.eq_zero_iff_mem.1 hp (ℓ w)
  have h2 : p.1.coeff (ℓ w) = ∑ v ∈ s, if ℓ v = ℓ w then g v • b v else 0 := by
    change (Subalgebra.val _ p).coeff _ = _
    rw [map_sum, finset_sum_coeff]
    refine Finset.sum_congr rfl fun v _ => ?_
    change (g v • monomial (ℓ v) (b v)).coeff _ = _
    rw [coeff_smul, coeff_monomial, smul_ite, smul_zero]
  rw [h2, 𝓕.mem_lower b ℓ hF] at h1
  by_contra h3
  refine lt_irrefl _ (h1 w ?_)
  rw [map_sum, Finsupp.finset_sum_apply, Finset.sum_eq_single w]
  · simpa using h3
  · intro v _ hv
    split_ifs
    · rw [map_smul, Finsupp.smul_apply, Module.Basis.repr_self, Finsupp.single_eq_of_ne (by tauto), smul_zero]
    · simp
  · exact fun h => absurd hw h

/-- **The symbols of the basis elements are a basis of the associated graded algebra.** -/
noncomputable def basis : Module.Basis W R 𝓕.Gr :=
  .mk (𝓕.linearIndependent_basisSymb b ℓ hF) fun x _ => by
    obtain ⟨s, a, rfl⟩ := 𝓕.exists_eq_sum x
    refine Submodule.sum_mem _ fun k _ => ?_
    rw [𝓕.symb_eq_sum b ℓ hF]
    exact Submodule.sum_mem _ fun w _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨w, rfl⟩)

@[simp] lemma basis_apply (w : W) : 𝓕.basis b ℓ hF w = 𝓕.basisSymb b ℓ hF w := by
  rw [basis, Module.Basis.mk_apply]

/-- The part of degree `k` is the span of the symbols of the basis elements of length `k`. -/
theorem range_symb (k : ℕ) : LinearMap.range (𝓕.symb k) = Submodule.span R (𝓕.basis b ℓ hF '' {w | ℓ w = k}) := by
  apply le_antisymm
  · rintro _ ⟨a, rfl⟩
    rw [𝓕.symb_eq_sum b ℓ hF]
    exact Submodule.sum_mem _ fun w hw => Submodule.smul_mem _ _
      (Submodule.subset_span ⟨w, (Finset.mem_filter.1 hw).2, 𝓕.basis_apply b ℓ hF w⟩)
  · rw [Submodule.span_le]
    rintro _ ⟨w, rfl, rfl⟩
    rw [basis_apply]
    exact ⟨_, rfl⟩

end Basis

end Filtration

end MathlibExt
