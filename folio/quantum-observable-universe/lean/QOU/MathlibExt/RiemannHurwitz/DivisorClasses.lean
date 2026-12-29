import QOU.MathlibExt.RiemannHurwitz.OrbitSums
import QOU.MathlibExt.RiemannHurwitz.BringPlaneSections
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.GroupWithZero.Action.Basic

/-!
# The divisor class group of a curve, with the action of the automorphisms

* `DivCl k E`: divisors modulo the divisors of functions; `divCl D` is the class of `D`.
* The automorphisms of the function field act on `DivCl k E` by additive maps.
* `sum_smul_eq_zero`: the sum over a group with a quotient of genus 0 kills every class of finite order.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable (k : Type*) [Field k] (E : Type*) [Field E] [Algebra k E]

/-- The divisor class group. -/
abbrev DivCl : Type _ := (curvePoints k E →₀ ℤ) ⧸ principal k E

variable {k E}

/-- The class of a divisor. -/
noncomputable abbrev divCl (D : curvePoints k E →₀ ℤ) : DivCl k E := QuotientAddGroup.mk D

theorem divCl_eq_zero {D : curvePoints k E →₀ ℤ} : divCl D = 0 ↔ D ∈ principal k E := QuotientAddGroup.eq_zero_iff D

theorem divCl_eq_iff {D D' : curvePoints k E →₀ ℤ} : divCl D = divCl D' ↔ D - D' ∈ principal k E := by
  rw [← divCl_eq_zero, ← sub_eq_zero]; rfl

/-- The action of an automorphism on classes. -/
noncomputable def moveCl (σ : E ≃ₐ[k] E) : DivCl k E →+ DivCl k E :=
  QuotientAddGroup.map _ _ (move σ) fun _ h => move_mem_principal σ h

noncomputable instance : DistribMulAction (E ≃ₐ[k] E) (DivCl k E) where
  smul σ := moveCl σ
  one_smul x := by
    obtain ⟨D, rfl⟩ := QuotientAddGroup.mk_surjective x
    exact congrArg divCl (move_one D)
  mul_smul σ τ x := by
    obtain ⟨D, rfl⟩ := QuotientAddGroup.mk_surjective x
    exact congrArg divCl (move_mul σ τ D)
  smul_zero σ := map_zero (moveCl σ)
  smul_add σ := map_add (moveCl σ)

theorem smul_divCl (σ : E ≃ₐ[k] E) (D : curvePoints k E →₀ ℤ) : σ • divCl D = divCl (move σ D) := rfl

section field

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- A class of finite order has degree 0. -/
theorem degree_eq_zero {D : curvePoints k E →₀ ℤ} {n : ℤ} (hn : n ≠ 0) (h : n • D ∈ principal k E) :
    (D.sum fun _ n => n) = 0 := by
  obtain ⟨f, hf, h⟩ := h
  obtain ⟨L, hL, h0⟩ := exists_div (k := k) hf
  have e : L = n • D := Finsupp.ext fun ν => (hL ν).trans (h ν)
  rw [e, Finsupp.sum_smul_index fun _ => rfl, ← Finsupp.mul_sum] at h0
  exact (mul_eq_zero.1 h0).resolve_left hn

/-- **The sum over a group with a quotient of genus 0** kills every class of finite order. -/
theorem sum_smul_eq_zero {H : Subgroup (E ≃ₐ[k] E)} [Fintype H] {g : ℕ} (hq : IsQuotientGenus k H g 0) {x : DivCl k E}
    {n : ℤ} (hn : n ≠ 0) (hx : n • x = 0) : ∑ h : H, h.1 • x = 0 := by
  obtain ⟨D, rfl⟩ := QuotientAddGroup.mk_surjective x
  have h1 : ∑ h : H, move h.1 D ∈ principal k E :=
    invariantPrincipal_le (sum_move_mem hq (degree_eq_zero hn (divCl_eq_zero.1 hx)))
  rw [← divCl_eq_zero] at h1
  rw [← h1]
  exact (map_sum (QuotientAddGroup.mk' (principal k E)) _ _).symm

end field

end RiemannRoch
