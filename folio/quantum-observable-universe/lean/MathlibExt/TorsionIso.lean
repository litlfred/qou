import Mathlib.Algebra.Module.LocalizedModule.Basic
import Mathlib.Algebra.Module.Projective
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.TensorProduct.RightExactness
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.Flat.Stability
import Mathlib.RingTheory.Flat.Localization
import Mathlib.RingTheory.Localization.BaseChange

/-!
# Homomorphisms with torsion kernel and torsion cokernel

`MonoidHom.IsTorsionIso f`: every element of the kernel of `f` has finite order, and a power of every
element of the target is in the image. For commutative groups and a nontrivial `ℚ`-algebra `k` this holds
if and only if `f` is an isomorphism after the tensor product with `k`
(`MonoidHom.isTorsionIso_of_bijective`, `MonoidHom.IsTorsionIso.bijective`).
-/

set_option autoImplicit false

open TensorProduct

universe u v w

/-- The kernel and the cokernel are torsion. -/
structure MonoidHom.IsTorsionIso {G : Type u} {H : Type v} [Group G] [Group H] (f : G →* H) : Prop where
  ker (a : G) (h : f a = 1) : IsOfFinOrder a
  coker (b : H) : ∃ n > 0, ∃ a, f a = b ^ n

namespace TorsionIso

variable {k : Type u} [CommRing k] [Algebra ℚ k] {M : Type v} [AddCommGroup M]

variable (k) in
theorem tmul_eq_zero {m : M} (h : IsOfFinAddOrder m) (r : k) : r ⊗ₜ[ℤ] m = 0 := by
  obtain ⟨n, hn, h⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp h
  have e : r = (n : ℤ) • (algebraMap ℚ k (n : ℚ)⁻¹ * r) := by
    rw [zsmul_eq_mul, Int.cast_natCast, ← mul_assoc, ← map_natCast (algebraMap ℚ k), ← map_mul,
      mul_inv_cancel₀ (Nat.cast_ne_zero.mpr hn.ne'), map_one, one_mul]
  rw [e, smul_tmul, natCast_zsmul, h, tmul_zero]

/-- An element that vanishes after the tensor product has finite order. -/
theorem isOfFinAddOrder [Nontrivial k] {m : M} (h : (1 : k) ⊗ₜ[ℤ] m = 0) : IsOfFinAddOrder m := by
  obtain ⟨r, hr⟩ : ∃ r : k →ₗ[ℚ] ℚ, r 1 = 1 := by
    obtain ⟨r, hr⟩ := (Algebra.linearMap ℚ k).exists_leftInverse_of_injective
      (LinearMap.ker_eq_bot.mpr (algebraMap ℚ k).injective)
    exact ⟨r, by simpa using LinearMap.congr_fun hr 1⟩
  have h₁ : (1 : ℚ) ⊗ₜ[ℤ] m = 0 := by
    have := congrArg ((r.restrictScalars ℤ).rTensor M) h
    rwa [LinearMap.rTensor_tmul, map_zero, LinearMap.restrictScalars_apply, hr] at this
  have h₂ := (IsLocalizedModule.eq_zero_iff (nonZeroDivisors ℤ) (TensorProduct.mk ℤ ℚ M 1)).mp h₁
  obtain ⟨c, hc⟩ := h₂
  exact isOfFinAddOrder_iff_zsmul_eq_zero.mpr ⟨c, nonZeroDivisors.coe_ne_zero c, hc⟩

theorem eq_zero (hM : ∀ m : M, IsOfFinAddOrder m) (t : k ⊗[ℤ] M) : t = 0 := by
  induction t using TensorProduct.induction_on with
  | zero => rfl
  | tmul r m => exact tmul_eq_zero k (hM m) r
  | add a b ha hb => rw [ha, hb, add_zero]

end TorsionIso

namespace MonoidHom

section Square

variable {G G' : Type u} {H H' : Type v} [Group G] [Group H] [Group G'] [Group H']

/-- The property passes along a commutative square with two isomorphisms. -/
theorem IsTorsionIso.of_square {f : G →* H} {f' : G' →* H'} (hf : f.IsTorsionIso) {α : G →* G'}
    {β : H →* H'} (hα : Function.Bijective α) (hβ : Function.Bijective β)
    (h : ∀ a, β (f a) = f' (α a)) : f'.IsTorsionIso where
  ker a ha := by
    obtain ⟨a, rfl⟩ := hα.2 a
    exact α.isOfFinOrder (hf.ker a (hβ.1 ((h a).trans (ha.trans β.map_one.symm))))
  coker b := by
    obtain ⟨b, rfl⟩ := hβ.2 b
    obtain ⟨n, hn, a, ha⟩ := hf.coker b
    exact ⟨n, hn, α a, by rw [← h, ha, map_pow]⟩

theorem isTorsionIso_of_subsingleton [Subsingleton G] [Subsingleton H] (f : G →* H) :
    f.IsTorsionIso where
  ker a _ := Subsingleton.elim 1 a ▸ IsOfFinOrder.one
  coker _ := ⟨1, one_pos, 1, Subsingleton.elim _ _⟩

end Square

variable {k : Type u} [CommRing k] [Algebra ℚ k] {A : Type v} {B : Type w} [CommGroup A] [CommGroup B]
  {f : A →* B}

theorem isTorsionIso_of_bijective [Nontrivial k]
    (h : Function.Bijective (f.toAdditive.toIntLinearMap.lTensor k)) : f.IsTorsionIso where
  ker a ha := by
    refine isOfFinAddOrder_ofMul_iff.mp (TorsionIso.isOfFinAddOrder (k := k) (h.1 ?_))
    rw [LinearMap.lTensor_tmul, map_zero]
    exact (congrArg ((1 : k) ⊗ₜ[ℤ] ·) (congrArg Additive.ofMul ha)).trans (tmul_zero _ _)
  coker b := by
    let q := (QuotientGroup.mk' f.range).toAdditive.toIntLinearMap
    obtain ⟨t, ht⟩ := h.2 ((1 : k) ⊗ₜ[ℤ] Additive.ofMul b)
    have h₁ : q ∘ₗ f.toAdditive.toIntLinearMap = 0 := LinearMap.ext fun a =>
      congrArg Additive.ofMul ((QuotientGroup.eq_one_iff _).mpr ⟨a.toMul, rfl⟩)
    have h₂ : (1 : k) ⊗ₜ[ℤ] q (Additive.ofMul b) = 0 := by
      rw [← LinearMap.lTensor_tmul, ← ht, ← LinearMap.lTensor_comp_apply, h₁, LinearMap.lTensor_zero,
        LinearMap.zero_apply]
    have h₃ : IsOfFinAddOrder (Additive.ofMul (b : B ⧸ f.range)) := TorsionIso.isOfFinAddOrder h₂
    obtain ⟨n, hn, h₃⟩ := isOfFinOrder_iff_pow_eq_one.mp (isOfFinAddOrder_ofMul_iff.mp h₃)
    exact ⟨n, hn, (QuotientGroup.eq_one_iff (N := f.range) (b ^ n)).mp h₃⟩

variable (k) in
theorem IsTorsionIso.bijective (h : f.IsTorsionIso) :
    Function.Bijective (f.toAdditive.toIntLinearMap.lTensor k) := by
  have flat : Module.Flat ℤ k := 
    have := IsLocalization.flat ℚ (nonZeroDivisors ℤ)
    Module.Flat.trans ℤ ℚ k
  let F := f.toAdditive.toIntLinearMap
  constructor
  · have e : F = (LinearMap.range F).subtype ∘ₗ F.rangeRestrict := rfl
    change Function.Injective (F.lTensor k)
    rw [e, LinearMap.lTensor_comp, LinearMap.coe_comp]
    refine (Module.Flat.lTensor_preserves_injective_linearMap _ Subtype.val_injective).comp ?_
    refine (injective_iff_map_eq_zero _).mpr fun t ht => ?_
    have h₁ : Function.Exact (LinearMap.ker F.rangeRestrict).subtype F.rangeRestrict :=
      LinearMap.exact_subtype_ker_map _
    obtain ⟨t, rfl⟩ := (lTensor_exact k h₁ F.surjective_rangeRestrict t).mp ht
    rw [TorsionIso.eq_zero (fun m => ?_) t, map_zero]
    have h₂ : IsOfFinAddOrder m.1 := (isOfFinAddOrder_ofMul_iff (x := Additive.toMul m.1)).mpr
      (h.ker (Additive.toMul m.1) (congrArg Subtype.val m.2))
    exact (AddSubmonoid.isOfFinAddOrder_coe (H := (LinearMap.ker F.rangeRestrict).toAddSubmonoid)).mp h₂
  · intro t
    have h₁ : Function.Exact F (LinearMap.range F).mkQ := LinearMap.exact_map_mkQ_range F
    refine (lTensor_exact k h₁ (Submodule.mkQ_surjective _) t).mp (TorsionIso.eq_zero (fun m => ?_) _)
    obtain ⟨b, rfl⟩ := Submodule.mkQ_surjective _ m
    obtain ⟨n, hn, a, ha⟩ := h.coker b.toMul
    refine isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨n, hn, ?_⟩
    rw [← map_nsmul]
    exact (Submodule.Quotient.mk_eq_zero _).mpr ⟨Additive.ofMul a, congrArg Additive.ofMul ha⟩

end MonoidHom
