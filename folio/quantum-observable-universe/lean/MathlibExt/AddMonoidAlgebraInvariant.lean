/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Group.UniqueProds.Basic
import Mathlib.Algebra.GroupWithZero.Action.Defs
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Algebra.MonoidAlgebra.NoZeroDivisors
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Ring.Action.Basic
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic

/-!
# Invariant elements of the group ring `ℤ[A]`

A finite group `G` acts on an additive group `A`, hence on `ℤ[A]`, by `σ • β` on the exponents.

* `AddMonoidAlgebra.exists_invariant_of_polynomial_root`: let `ev` be a ring homomorphism on `ℤ[A]`,
  and suppose `ev(e^α)` is a root of an integer polynomial other than zero, with `α` of infinite order.
  Then the kernel of `ev` contains an invariant element whose coefficient at the exponent `0` is not
  zero.
* `AddMonoidAlgebra.exists_int_eq_sum_aeval`: if `A` is a ring on which `G` acts by ring
  automorphisms, all of whose integral invariants are integers, then for an invariant `E` with
  exponents `β` such that `b β` is integral, and `g` an integer polynomial of degree at most `D`, the
  element `bᴰ ∑ E(β) g(β)` is an integer.
-/

set_option autoImplicit false

open Polynomial Finset

namespace AddMonoidAlgebra

variable {G A : Type*} [Group G]

/-- The kernel of an evaluation at which `e^α` is algebraic contains an invariant element with a
non-zero constant coefficient. -/
theorem exists_invariant_of_polynomial_root [Fintype G] [AddCommGroup A] [DistribMulAction G A]
    [NoZeroDivisors (AddMonoidAlgebra ℤ A)] {R : Type*} [CommRing R] (ev : AddMonoidAlgebra ℤ A →+* R)
    {α : A} (hα : Function.Injective fun k : ℕ => k • α) {Q : ℤ[X]} (hQ : Q ≠ 0)
    (hroot : aeval (ev (single α 1)) Q = 0) :
    ∃ E : AddMonoidAlgebra ℤ A, (∀ (σ : G) (β : A), E.coeff (σ • β) = E.coeff β) ∧ E.coeff 0 ≠ 0 ∧ ev E = 0 := by
  let act : G → AddMonoidAlgebra ℤ A →+* AddMonoidAlgebra ℤ A := fun σ =>
    mapDomainRingHom ℤ (DistribSMul.toAddMonoidHom A σ)
  have act_apply : ∀ (σ : G) (E : AddMonoidAlgebra ℤ A) (β : A), (act σ E).coeff (σ • β) = E.coeff β :=
    fun σ E β => Finsupp.mapDomain_apply_of_injective (MulAction.injective σ) E.coeff β
  have act_mul : ∀ (σ τ : G) (E : AddMonoidAlgebra ℤ A), act σ (act τ E) = act (σ * τ) E := by
    intro σ τ E
    ext β
    obtain ⟨γ, rfl⟩ := MulAction.surjective σ β
    obtain ⟨δ, rfl⟩ := MulAction.surjective τ γ
    rw [act_apply, act_apply]
    simp only [← mul_smul]
    exact (act_apply (σ * τ) E δ).symm
  have act_inj : ∀ σ : G, Function.Injective (act σ) := fun σ =>
    AddMonoidAlgebra.mapDomain_injective (MulAction.injective σ)
  have inv_of : ∀ E : AddMonoidAlgebra ℤ A, (∀ σ, act σ E = E) →
      ∀ (σ : G) (β : A), E.coeff (σ • β) = E.coeff β := fun E h σ β => by
    conv_lhs => rw [← h σ]
    exact act_apply σ E β
  -- the relation as an element of the group ring
  set F₀ : AddMonoidAlgebra ℤ A := aeval (single α 1) Q with hF₀
  have hF₀0 : F₀ ≠ 0 := by
    intro h
    apply hQ
    ext k
    have := congrArg (fun E : AddMonoidAlgebra ℤ A => E.coeff (k • α)) h
    simp only [hF₀, aeval_eq_sum_range, single_pow, one_pow] at this
    rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply] at this
    rw [Polynomial.coeff_zero]
    by_cases hk : k ∈ range (Q.natDegree + 1)
    · rw [sum_eq_single_of_mem k hk] at this
      · simpa using this
      · intro j _ hj
        simp [hα.ne hj]
    · exact coeff_eq_zero_of_natDegree_lt (by simpa using hk)
  have hevF₀ : ev F₀ = 0 := by
    rw [← hroot, hF₀, aeval_def, aeval_def, hom_eval₂]
    congr 1
    exact RingHom.ext_int _ _
  -- the product of its conjugates
  set F := ∏ σ : G, act σ F₀ with hF
  have hF0 : F ≠ 0 := prod_ne_zero_iff.mpr fun σ _ =>
    (map_ne_zero_iff (act σ) (act_inj σ)).mpr hF₀0
  have hFinv : ∀ σ, act σ F = F := fun τ => by
    rw [hF, map_prod]
    simp only [act_mul]
    exact Fintype.prod_equiv (Equiv.mulLeft τ) _ _ fun _ => rfl
  have hevF : ev F = 0 := by
    rw [hF, map_prod]
    refine prod_eq_zero (mem_univ 1) ?_
    have : act 1 F₀ = F₀ := by
      ext β
      conv_lhs => rw [← one_smul G β]
      exact act_apply 1 F₀ β
    rw [this, hevF₀]
  -- multiply by the orbit of `e^{-β₀}`
  obtain ⟨β₀, hβ₀⟩ : ∃ β, F.coeff β ≠ 0 := by
    by_contra h
    push_neg at h
    exact hF0 (AddMonoidAlgebra.ext (Finsupp.ext h))
  set H : AddMonoidAlgebra ℤ A := ∑ σ : G, single (σ • -β₀) 1 with hH
  have hHinv : ∀ σ, act σ H = H := fun τ => by
    rw [hH, map_sum]
    refine Fintype.sum_equiv (Equiv.mulLeft τ) _ _ fun σ => ?_
    change mapDomain _ _ = _
    rw [mapDomain_single]
    simp [mul_smul]
  refine ⟨F * H, inv_of _ fun σ => by rw [map_mul, hFinv, hHinv], ?_, by rw [map_mul, hevF, zero_mul]⟩
  have : (F * H).coeff 0 = Fintype.card G * F.coeff β₀ := by
    rw [hH, mul_sum, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
    have : ∀ σ : G, (F * single (σ • -β₀) 1 : AddMonoidAlgebra ℤ A).coeff 0 = F.coeff β₀ := by
      intro σ
      rw [coeff_mul_single_eq_coeff_mul (m₂ := σ • β₀), mul_one]
      · exact inv_of F hFinv σ β₀
      · intro a _
        rw [smul_neg, ← sub_eq_add_neg, sub_eq_zero]
    rw [sum_congr rfl fun σ _ => this σ]
    simp
  rw [this]
  exact mul_ne_zero (by exact_mod_cast Fintype.card_ne_zero) hβ₀

/-- Symmetric sums of polynomial values at integral exponents are integers. -/
theorem exists_int_eq_sum_aeval [CommRing A] [MulSemiringAction G A]
    (hfix : ∀ x : A, IsIntegral ℤ x → (∀ σ : G, σ • x = x) → ∃ t : ℤ, (t : A) = x)
    {E : AddMonoidAlgebra ℤ A} (hE : ∀ (σ : G) (β : A), E.coeff (σ • β) = E.coeff β) {b : ℤ}
    (hb : ∀ β ∈ E.coeff.support, IsIntegral ℤ ((b : A) * β)) {g : ℤ[X]} {D : ℕ} (hD : g.natDegree ≤ D) :
    ∃ t : ℤ, (t : A) = (b : A) ^ D * ∑ β ∈ E.coeff.support, (E.coeff β : A) * aeval β g := by
  apply hfix
  · rw [mul_sum]
    refine IsIntegral.sum _ fun β hβ => ?_
    rw [aeval_eq_sum_range' (Nat.lt_succ_of_le hD), mul_sum, mul_sum]
    refine IsIntegral.sum _ fun j hj => ?_
    have hj' : j ≤ D := Nat.lt_succ_iff.mp (mem_range.mp hj)
    have : (b : A) ^ D * ((E.coeff β : A) * g.coeff j • β ^ j) =
        ((E.coeff β * g.coeff j * b ^ (D - j) : ℤ) : A) * ((b : A) * β) ^ j := by
      have hpow : (b : A) ^ D = (b : A) ^ (D - j) * (b : A) ^ j := by
        rw [← pow_add, Nat.sub_add_cancel hj']
      rw [hpow, zsmul_eq_mul]
      push_cast
      ring
    rw [this]
    exact (isIntegral_algebraMap (R := ℤ) (A := A)).mul ((hb β hβ).pow j)
  · intro σ
    have hint : ∀ z : ℤ, σ • (z : A) = z := fun z => map_intCast (MulSemiringAction.toRingHom G A σ) z
    have hg : ∀ β : A, σ • aeval β g = aeval (σ • β) g := by
      intro β
      rw [aeval_eq_sum_range, aeval_eq_sum_range, smul_sum]
      refine sum_congr rfl fun j _ => ?_
      rw [zsmul_eq_mul, zsmul_eq_mul, smul_mul', hint, smul_pow']
    rw [smul_mul', smul_pow', hint, smul_sum]
    congr 1
    refine sum_bij (fun β _ => σ • β) ?_ (fun _ _ _ _ h => MulAction.injective σ h) ?_ ?_
    · intro β hβ
      rw [Finsupp.mem_support_iff] at hβ ⊢
      rwa [hE]
    · intro β hβ
      refine ⟨σ⁻¹ • β, ?_, smul_inv_smul σ β⟩
      rw [Finsupp.mem_support_iff] at hβ ⊢
      rwa [hE]
    · intro β _
      rw [smul_mul', hint, hg, hE]

end AddMonoidAlgebra
