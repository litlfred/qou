/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.FunctionPoints.Basic
import QOU.MathlibExt.BringGenus.WeierstrassPoints

set_option autoImplicit false

/-!
# A field of functions that separates the points is the whole field

Let `K ⊆ F` be function fields on the same points, such that the order at each point, restricted to `K`, is a normalised valuation, and
different points give different valuations of `K`.

* `surjective_of_separates`: `K = F`. If `g ∈ F` is not in `K`, then `K` and `g K` meet in `0`. By Riemann's inequality for `K` the
  functions with a pole of order at most `N` at one point give `2 (N - c)` dimensions in a space of dimension at most `N + c'`.
* `range_eq_curvePoints`: every normalised valuation of `K` comes from a point. Otherwise Riemann's inequality gives a nonconstant
  function with its only pole at the missing place, so without poles on the curve.
-/
set_option linter.unusedSectionVars false

open Polynomial RiemannRoch

namespace FunctionPoints

section lower

variable {k K : Type*} [Field k] [Field K] [Algebra k K] [Algebra k[X] K] [Algebra (RatFunc k) K]
  [IsScalarTower k[X] (RatFunc k) K] [IsScalarTower k k[X] K] [IsScalarTower k (RatFunc k) K]
  [FiniteDimensional (RatFunc k) K] [Algebra.IsSeparable (RatFunc k) K]

/-- **Riemann's inequality at one point:** the functions with a pole of order at most `N` at `ν₀` and no other pole contain a space
of dimension at least `N - c`, with `c` independent of `N`. -/
theorem exists_riemann {ν₀ : K → ℤ} (h0 : ν₀ ∈ curvePoints k K) : ∃ c : ℕ, ∀ N : ℕ, ∃ V : Submodule k K,
    Module.Finite k V ∧ N ≤ Module.finrank k V + c ∧
      ∀ f ∈ V, f ≠ 0 → -(N : ℤ) ≤ ν₀ f ∧ ∀ ν' ∈ curvePoints k K, ν' ≠ ν₀ → 0 ≤ ν' f := by
  obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 h0
  refine ⟨((Module.finrank k (L k K (0 : Divisor (chart₁ k K) (chart₂ k K))) : ℤ) -
      Module.finrank k (H1 k K (0 : Divisor (chart₁ k K) (chart₂ k K)))).natAbs, fun N => ⟨L k K (pointDiv k K p N), ?_⟩⟩
  obtain ⟨h1, h2, h3⟩ := riemann k K (pointDiv k K p N)
  refine ⟨h1, ?_, fun f hf f0 => ?_⟩
  · rw [deg_pointDiv] at h3
    have hd : 1 ≤ placeDeg k (chart₁ k K) (chart₂ k K) p := by
      rcases p with v | v <;> exact one_le_primeDeg k v
    have h4 : (N : ℤ) ≤ N * placeDeg k (chart₁ k K) (chart₂ k K) p := by
      have : N * 1 ≤ N * placeDeg k (chart₁ k K) (chart₂ k K) p := Nat.mul_le_mul_left _ hd
      rw [mul_one] at this
      exact_mod_cast this
    omega
  · have h4 := (mem_L_iff_pord f0).1 hf
    constructor
    · have := h4 p
      rwa [pointDiv, dcoeff_divEquiv, Finsupp.single_eq_same] at this
    · intro ν' hν' hne
      obtain ⟨q, rfl⟩ := mem_curvePoints_iff.1 hν'
      have := h4 q
      rwa [pointDiv, dcoeff_divEquiv, Finsupp.single_eq_of_ne (fun e => hne (by rw [e])), neg_zero] at this

namespace IsCurveOn

variable {F X : Type*} [Field F] [Algebra k F] {ν : X → F → ℤ} (h : IsCurveOn k ν) [Algebra K F] [IsScalarTower k K F]
  (hp : ∀ p, (fun f => ν p (algebraMap K F f)) ∈ curvePoints k K)
  (hinj : Function.Injective fun p f => ν p (algebraMap K F f))

include h hp hinj

/-- **A field of functions that separates the points and has local coordinates is the whole field.** -/
theorem surjective_of_separates [Nonempty X] : Function.Surjective (algebraMap K F) := by
  intro g
  by_contra hg
  obtain ⟨p⟩ := ‹Nonempty X›
  obtain ⟨c, hc⟩ := exists_riemann (hp p)
  obtain ⟨E, hE⟩ := h.exists_mem_space g
  obtain ⟨V, hV, hV1, hV2⟩ := hc (2 * c + E.degree + 2)
  set N := 2 * c + E.degree + 2
  have hmem : ∀ f ∈ V, algebraMap K F f ∈ h.space (Finsupp.single p N) := fun f hf => by
    by_cases f0 : f = 0
    · rw [f0, map_zero]; exact zero_mem _
    obtain ⟨h1, h2⟩ := hV2 f hf f0
    refine .inr fun q => ?_
    by_cases hq : q = p
    · rw [hq, Finsupp.single_eq_same]; exact h1
    · rw [Finsupp.single_eq_of_ne hq, Nat.cast_zero, neg_zero]
      exact h2 _ (hp q) (hinj.ne hq)
  let φ : V × V →ₗ[k] F := (((Algebra.linearMap K F).restrictScalars k) ∘ₗ V.subtype).coprod
    ((LinearMap.mulLeft k g) ∘ₗ ((Algebra.linearMap K F).restrictScalars k) ∘ₗ V.subtype)
  have hφ : ∀ a b : V, φ (a, b) = algebraMap K F a + g * algebraMap K F b := fun a b => rfl
  have hφi : Function.Injective φ := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨a, b⟩ hab
    rw [hφ] at hab
    by_cases b0 : (b : K) = 0
    · rw [b0, map_zero, mul_zero, add_zero] at hab
      exact Prod.ext (Subtype.ext ((map_eq_zero _).1 hab)) (Subtype.ext b0)
    · refine absurd ⟨-(a : K) / b, ?_⟩ hg
      have hb : algebraMap K F b ≠ 0 := (_root_.map_ne_zero _).2 b0
      rw [map_div₀, map_neg, div_eq_iff hb]
      linear_combination -hab
  have hφm : ∀ x, φ x ∈ h.space (Finsupp.single p N + E) := fun ⟨a, b⟩ => by
    rw [hφ]
    refine add_mem (h.space_mono (le_self_add) (hmem a a.2)) ?_
    rw [mul_comm]
    exact h.mul_mem_space (hmem b b.2) hE
  obtain ⟨h1, h2⟩ := h.finrank_space_le (Finsupp.single p N + E)
  have h3 := LinearMap.finrank_le_finrank_of_injective (f := φ.codRestrict _ hφm)
    (fun x y e => hφi (congrArg Subtype.val e))
  rw [Module.finrank_prod] at h3
  rw [map_add Finsupp.degree, Finsupp.degree_single] at h2
  omega

/-- **Every point of the curve is a point of `X`.** -/
theorem range_eq_curvePoints : Set.range (fun p f => ν p (algebraMap K F f)) = curvePoints k K := by
  refine Set.Subset.antisymm (Set.range_subset_iff.2 hp) fun μ hμ => ?_
  by_contra hne
  obtain ⟨c, hc⟩ := exists_riemann hμ
  obtain ⟨V, hV, hV1, hV2⟩ := hc (c + 2)
  have hle : V ≤ k ∙ (1 : K) := fun f hf => by
    by_cases f0 : f = 0
    · rw [f0]; exact zero_mem _
    have h1 := h.regular (algebraMap K F f) ((_root_.map_ne_zero _).2 f0) fun p =>
      (hV2 f hf f0).2 _ (hp p) fun e => hne ⟨p, e⟩
    obtain ⟨a, ha⟩ := h1
    rw [IsScalarTower.algebraMap_apply k K F] at ha
    rw [← (algebraMap K F).injective ha]
    exact Submodule.mem_span_singleton.2 ⟨a, by rw [Algebra.smul_def, mul_one]⟩
  have := (Submodule.finrank_mono hle).trans ((finrank_span_le_card _).trans (by simp : _ ≤ 1))
  omega

end IsCurveOn

end lower

end FunctionPoints
