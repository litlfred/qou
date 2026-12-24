/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.SimplePolePolar

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `not_cone_punctured`

Simple poles and their residues.

Archimedean step: T3 `not_cone_punctured`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the points of the cone are isolated -/
theorem not_cone_punctured {τ : ℂ} (h : τ.im ≠ 0) (w : ℂ) : ∀ᶠ y in 𝓝[≠] w, ¬ LatCone τ y := by
  have hs : τ ∈ slitPlane := Or.inr h
  by_cases hw : LatCone τ w
  · obtain ⟨m, n, rfl⟩ := hw
    have hr : 0 < min |τ.im| 1 := lt_min (abs_pos.2 h) one_pos
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ hr)] with y hy hb
    rintro ⟨m', n', rfl⟩
    rw [mem_ball, dist_eq_norm] at hb
    have e1 : ((m' : ℂ) + n' * τ - (m + n * τ)).im = ((n' : ℤ) - n : ℤ) * τ.im := by simp; ring
    have h1 := (abs_im_le_norm _).trans_lt (hb.trans_le (min_le_left _ _))
    rw [e1, abs_mul] at h1
    have h2 : |((n' : ℤ) - n : ℤ)| < 1 := by
      have : ((|((n' : ℤ) - n : ℤ)| : ℤ) : ℝ) < 1 := by
        rw [Int.cast_abs]; by_contra hc; have := mul_le_mul_of_nonneg_right (not_lt.1 hc) (abs_nonneg τ.im); linarith
      exact_mod_cast this
    have hn : n' = n := by have := Int.abs_lt_one_iff.1 h2; omega
    subst hn
    have h3 := (hb.trans_le (min_le_right _ _))
    rw [add_sub_add_right_eq_sub] at h3
    have h4 : |((m' : ℤ) - m : ℤ)| < 1 := by
      have : ((|((m' : ℤ) - m : ℤ)| : ℤ) : ℝ) < 1 := by
        rw [Int.cast_abs, ← Real.norm_eq_abs, ← Complex.norm_real]; push_cast; exact h3
      exact_mod_cast this
    have hm : m' = m := by have := Int.abs_lt_one_iff.1 h4; omega
    subst hm
    exact hy rfl
  · have h2 : ContinuousAt (fun y : ℂ => (y, τ)) w := by fun_prop
    exact (h2.eventually (eventually_not_cone hs hw)).filter_mono nhdsWithin_le_nhds

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
