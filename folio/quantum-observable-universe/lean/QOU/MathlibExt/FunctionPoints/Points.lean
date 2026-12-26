/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.FunctionPoints.Finite
import QOU.MathlibExt.FunctionPoints.Separates
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.FieldTheory.Perfect

set_option autoImplicit false

/-!
# The function field of a curve and its points

`eq_top_and_points`: let `F` be a field of functions on `X` over a field `k` of characteristic `0`, and `K` a field between `k` and `F`
that has a local coordinate at every point and separates the points. Then `K = F`, and the points of `X` are the normalised discrete
valuations of `F` that are trivial on `k`. No hypothesis says that `F` is finitely generated; this is part of the conclusion.

Characteristic `0` is used only to have `K` separable over `k(x)`. The theorems in `FunctionPoints/Separates.lean` have separability as a
hypothesis instead.
-/

open Polynomial RiemannRoch

namespace FunctionPoints.IsCurveOn

variable {k F X : Type*} [Field k] [Field F] [Algebra k F] {ν : X → F → ℤ}

/-- A field between `k` and `F` is again a field of functions on `X`. -/
theorem restrict (h : IsCurveOn k ν) (K : Type*) [Field K] [Algebra k K] [Algebra K F] [IsScalarTower k K F] :
    IsCurveOn k fun p (f : K) => ν p (algebraMap K F f) where
  mul p x y hx hy := by
    rw [map_mul]
    exact h.mul p _ _ ((_root_.map_ne_zero _).2 hx) ((_root_.map_ne_zero _).2 hy)
  add p x y hx hy hxy := by
    rw [map_add]
    exact h.add p _ _ ((_root_.map_ne_zero _).2 hx) ((_root_.map_ne_zero _).2 hy) (by rwa [← map_add, _root_.map_ne_zero])
  const p c hc := by
    rw [← IsScalarTower.algebraMap_apply]
    exact h.const p c hc
  finite f hf := h.finite _ ((_root_.map_ne_zero _).2 hf)
  regular f hf h0 := by
    obtain ⟨c, hc⟩ := h.regular _ ((_root_.map_ne_zero _).2 hf) h0
    rw [IsScalarTower.algebraMap_apply k K F] at hc
    exact ⟨c, (algebraMap K F).injective hc⟩
  value p f hf h0 := by
    obtain ⟨c, hc⟩ := h.value p _ ((_root_.map_ne_zero _).2 hf) h0
    rw [IsScalarTower.algebraMap_apply k K F, ← map_sub, map_eq_zero] at hc
    exact ⟨c, hc⟩

/-- A function that is algebraic over `k` has order `0` at every point. -/
theorem transcendental {ν₀ : F → ℤ} (h : ν₀ ∈ curvePoints k F) {x : F} (hx : ν₀ x ≠ 0) : Transcendental k x := fun hal => by
  have hx0 : x ≠ 0 := fun e => hx (by rw [e]; exact h.2.1)
  have hA : ∀ a : k, algebraMap k F a ∈ h.1.valRing := fun a => by
    by_cases a0 : a = 0
    · exact .inl (by rw [a0, map_zero])
    · exact .inr (h.2.2 a a0).ge
  have h1 := (h.1.nonneg_of_isIntegral hA hal.isIntegral).resolve_left hx0
  have h2 := (h.1.nonneg_of_isIntegral hA hal.inv.isIntegral).resolve_left (inv_ne_zero hx0)
  rw [h.1.inv hx0] at h2
  omega

/-- **A field of functions with local coordinates that separates the points of a complete curve is the whole function field, and the
points of the curve are the normalised discrete valuations of the field.** -/
theorem eq_top_and_points [CharZero k] [Nonempty X] (h : IsCurveOn k ν) (h0 : ∀ p, ν p 0 = 0) (K : IntermediateField k F)
    (hloc : ∀ p, ∃ x ∈ K, x ≠ 0 ∧ ν p x = 1) (hsep : ∀ p q, (∀ x ∈ K, ν p x = ν q x) → p = q) :
    K = ⊤ ∧ Function.Injective ν ∧ Set.range ν = curvePoints k F := by
  have hK := h.restrict K
  have hp : ∀ p, (fun f : K => ν p (algebraMap K F f)) ∈ curvePoints k K := fun p => by
    refine ⟨⟨hK.mul p, hK.add p, ?_⟩, ?_, hK.const p⟩
    · obtain ⟨x, hx, hx0, h1⟩ := hloc p
      exact ⟨⟨x, hx⟩, fun e => hx0 (congrArg Subtype.val e), h1⟩
    · beta_reduce
      rw [map_zero, h0]
  have hinj : Function.Injective fun p (f : K) => ν p (algebraMap K F f) := fun p q e =>
    hsep p q fun x hx => congrFun e ⟨x, hx⟩
  obtain ⟨p⟩ := ‹Nonempty X›
  obtain ⟨x, hx, hx0, h1⟩ := hloc p
  have ht : Transcendental k (⟨x, hx⟩ : K) := transcendental (hp p) (by
    change ν p x ≠ 0
    omega)
  letI : Algebra k[X] K := (aeval (⟨x, hx⟩ : K)).toAlgebra
  have hi : Function.Injective (algebraMap k[X] K) := transcendental_iff_injective.1 ht
  letI : Algebra (RatFunc k) K := (IsFractionRing.lift (K := RatFunc k) hi).toAlgebra
  haveI : IsScalarTower k[X] (RatFunc k) K := IsScalarTower.of_algebraMap_eq fun f =>
    (IsFractionRing.lift_algebraMap (K := RatFunc k) hi f).symm
  haveI : IsScalarTower k k[X] K := IsScalarTower.of_algebraMap_eq fun c => (aeval_C _ c).symm
  haveI : IsScalarTower k (RatFunc k) K := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k k[X] K, IsScalarTower.algebraMap_apply k[X] (RatFunc k) K,
      ← IsScalarTower.algebraMap_apply k k[X] (RatFunc k)]
  haveI := hK.finite_ratFunc
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k (RatFunc k)).injective
  haveI : Algebra.IsSeparable (RatFunc k) K := Algebra.IsAlgebraic.isSeparable_of_perfectField
  have htop : K = ⊤ := by
    refine eq_top_iff.2 fun y _ => ?_
    haveI : Nonempty X := ⟨p⟩
    obtain ⟨y, rfl⟩ := h.surjective_of_separates (K := K) hp hinj y
    exact y.2
  have hr := h.range_eq_curvePoints (K := K) hp hinj
  refine ⟨htop, fun p q e => hsep p q fun x _ => congrFun e x, ?_⟩
  subst htop
  refine Set.Subset.antisymm ?_ fun μ hμ => ?_
  · rintro _ ⟨p, rfl⟩
    refine ⟨⟨h.mul p, h.add p, ?_⟩, h0 p, h.const p⟩
    obtain ⟨x, -, hx⟩ := hloc p
    exact ⟨x, hx⟩
  · have h2 : (fun f : (⊤ : IntermediateField k F) => μ f) ∈ curvePoints k (⊤ : IntermediateField k F) := by
      refine ⟨⟨fun x y a b => ?_, fun x y a b c => ?_, ?_⟩, hμ.2.1, fun c hc => hμ.2.2 c hc⟩
      · exact hμ.1.mul x y (fun e => a (Subtype.ext e)) fun e => b (Subtype.ext e)
      · exact hμ.1.add x y (fun e => a (Subtype.ext e)) (fun e => b (Subtype.ext e)) fun e => c (Subtype.ext e)
      · obtain ⟨x, hx, h1⟩ := hμ.1.surj
        exact ⟨⟨x, trivial⟩, fun e => hx (congrArg Subtype.val e), h1⟩
    rw [← hr] at h2
    obtain ⟨q, hq⟩ := h2
    exact ⟨q, funext fun x => congrFun hq ⟨x, trivial⟩⟩

end FunctionPoints.IsCurveOn
