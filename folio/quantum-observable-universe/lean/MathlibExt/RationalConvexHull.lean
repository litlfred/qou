/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LatticeConeCount
import Mathlib.Analysis.Convex.Caratheodory
import Mathlib.Data.Real.Basic

/-!
# Rational points of the real convex hull of integral points

A rational point of the real convex hull of integral points is a rational convex combination of
them. By Carathéodory's theorem the point is a combination of affinely independent vertices; its
weights are then unique, so they are fixed by any `ℚ`-linear retraction `ℝ → ℚ`, hence rational.
-/

set_option autoImplicit false

namespace MathlibExt.RationalConvexHull

open Finset LexMinimalCone GenericConeDecomposition LatticeConeCount
open scoped Pointwise

variable {n d : ℕ}

/-- A `ℚ`-linear retraction of the reals onto the rationals. -/
theorem exists_retraction : ∃ ρ : ℝ →ₗ[ℚ] ℚ, ∀ q : ℚ, ρ (q : ℝ) = q := by
  obtain ⟨ρ, hρ⟩ := LinearMap.exists_leftInverse_of_injective (Algebra.linearMap ℚ ℝ)
    (LinearMap.ker_eq_bot.2 (algebraMap ℚ ℝ).injective)
  exact ⟨ρ, fun q => by simpa using LinearMap.congr_fun hρ q⟩

/-- The real points with integral coordinates `s i`. -/
def realPt (s : Fin n → Fin d → ℤ) (i : Fin n) : Fin d → ℝ := fun j => (s i j : ℝ)

/-- **Rational membership.** For rational `x` and `τ > 0`, the point `x` lies in the dilate `τ • P`
of the real convex hull `P` of the integral points exactly when `(x, τ)` lies in the rational cone
over them. -/
theorem mem_smul_convexHull_iff (s : Fin n → Fin d → ℤ) (x : Fin d → ℚ) {τ : ℚ} (hτ : 0 < τ) :
    (fun j => (x j : ℝ)) ∈ (τ : ℝ) • convexHull ℝ (Set.range (realPt s)) ↔
      InCone (vec s) (x, τ) := by
  have hτ' : (0 : ℝ) < τ := by exact_mod_cast hτ
  constructor
  · intro hx
    obtain ⟨y, hy, hyx⟩ := Set.mem_smul_set.1 hx
    obtain ⟨ι, _, z, w, hz, hind, hw, hw1, hwy⟩ := eq_pos_convex_span_of_mem_convexHull hy
    choose f hf using fun k => hz ⟨k, rfl⟩
    obtain ⟨ρ, hρ⟩ := exists_retraction
    have hcoord : ∀ j, ∑ k, w k * (s (f k) j : ℝ) = (x j : ℝ) / τ := fun j => by
      have h1 := congrFun hwy j
      have h2 := congrFun hyx j
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at h1 h2
      rw [eq_div_iff hτ'.ne', ← h2, ← h1, mul_comm]
      exact congrArg _ (sum_congr rfl fun k _ => by rw [← hf k]; rfl)
    have hmul : ∀ (r : ℝ) (m : ℤ), ρ (r * m) = ρ r * m := fun r m => by
      rw [mul_comm, mul_comm (ρ r), ← zsmul_eq_mul, map_zsmul, zsmul_eq_mul]
    have hρ1 : ∑ k, ρ (w k) = 1 := by
      rw [← map_sum, hw1]; simpa using hρ 1
    have hρc : ∀ j, ∑ k, ρ (w k) * (s (f k) j : ℚ) = x j / τ := fun j => by
      have := congrArg ρ (hcoord j)
      rw [map_sum] at this
      simp only [hmul] at this
      rw [this, ← hρ (x j / τ)]; push_cast; rfl
    have hrat : ∀ k, w k = (ρ (w k) : ℝ) := fun k => by
      have := (affineIndependent_iff.1 hind) univ (fun k => w k - (ρ (w k) : ℝ)) (by
        rw [sum_sub_distrib, hw1, ← Rat.cast_sum, hρ1]; simp) (by
        funext j
        simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, sub_mul, sum_sub_distrib,
          Pi.zero_apply]
        have h1 : ∑ k, w k * z k j = (x j : ℝ) / τ := by
          rw [← hcoord j]; exact sum_congr rfl fun k _ => by rw [← hf k]; rfl
        have h2 : ∑ k, (ρ (w k) : ℝ) * z k j = (x j : ℝ) / τ := by
          have := congrArg (fun q : ℚ => (q : ℝ)) (hρc j)
          push_cast at this
          rw [← this]; exact sum_congr rfl fun k _ => by rw [← hf k]; rfl
        rw [h1, h2, sub_self]) k (mem_univ k)
      exact sub_eq_zero.1 this
    have hpos : ∀ k, 0 ≤ ρ (w k) := fun k => by
      have := (hw k).le
      rw [hrat k] at this
      exact_mod_cast this
    refine ⟨fun i => τ * ∑ k ∈ univ.filter (fun k => f k = i), ρ (w k),
      fun i => mul_nonneg hτ.le (sum_nonneg fun k _ => hpos k), ?_⟩
    rw [comb_vec]
    ext j
    · simp only [mul_assoc, ← mul_sum, sum_mul]
      have : ∑ i, ∑ k ∈ univ.filter (fun k => f k = i), ρ (w k) * (s i j : ℚ) =
          ∑ k, ρ (w k) * (s (f k) j : ℚ) := by
        rw [← sum_fiberwise univ f]
        refine sum_congr rfl fun i _ => sum_congr rfl fun k hk => ?_
        rw [(mem_filter.1 hk).2]
      rw [this, hρc j]
      rw [mul_comm, div_mul_cancel₀ _ hτ.ne']
    · simp only [← mul_sum]
      rw [sum_fiberwise univ f, hρ1, mul_one]
  · rintro ⟨a, ha, hax⟩
    rw [comb_vec] at hax
    have h1 : ∀ j, ∑ i, a i * (s i j : ℚ) = x j := fun j => congrFun (congrArg Prod.fst hax) j
    have h2 : ∑ i, a i = τ := congrArg Prod.snd hax
    refine Set.mem_smul_set.2 ⟨∑ i, ((a i / τ : ℚ) : ℝ) • realPt s i, ?_, ?_⟩
    · refine (convex_convexHull ℝ _).sum_mem (fun i _ => ?_) ?_
        fun i _ => subset_convexHull ℝ _ ⟨i, rfl⟩
      · exact_mod_cast div_nonneg (ha i) hτ.le
      · rw [← Rat.cast_sum, ← sum_div, h2, div_self hτ.ne', Rat.cast_one]
    · funext j
      simp only [Pi.smul_apply, Finset.sum_apply, smul_eq_mul, realPt, mul_sum]
      rw [← h1 j, Rat.cast_sum]
      refine sum_congr rfl fun i _ => ?_
      push_cast
      rw [← mul_assoc, mul_comm (τ : ℝ), div_mul_cancel₀ _ hτ'.ne']

end MathlibExt.RationalConvexHull
