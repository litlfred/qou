/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Without matter the gravitational coupling drops out in contact dimension 3

`prop:gravity-trace-equation-dim3` varies the contact form with the connection `A` held fixed and finds `R = κ |f|³` for the weight `1 + |f|`. This file does the
algebra that follows when `A` varies too. In contact dimension 5 only the weight drops out. Here the weight is `1 + c |f|`, for which the trace equation
is `R = κ c |f|³`; below, `κ` stands for the whole coefficient of `|f|³`. On the contact planes `F_A = f dθ`.

In contact dimension 3 the equation of `A` reads `d_A(g θ) = 0` with `g = f (2 + 3 c |f|)`, and on the contact planes this is `g dθ = 0`, so
`g = 0`. With a matter current the right side is the charge density `ρ` along the Reeb field. That reduction is the geometric input.

* `curvature_eq_zero_iff`: `f (2 + 3 c |f|) = ρ` has `f = 0` exactly when `ρ = 0`.
* `coupling_drops_out`: with no charge the trace equation says `R = 0`, for every `κ`.
* `levi_overlap_eq_zero`: in contact dimension 5 the same argument makes the overlap `w = |⟨L, F⁺⟩|` vanish, so the weight `1 + c w` is 1.
* `trace_dim5_rescale_iff`: the trace equation `2 R = -κ |F⁺|²` of contact dimension 5 is kept by `θ ↦ μ θ` with `κ ↦ μ κ`.
* `bundle_coupling_iff`: on a circle bundle over a surface with uniform fields, the coupling is fixed by the Euler characteristic, the Euler
  number, the flux and the length `ℓ` of the Reeb circle, and it changes with `ℓ²`.

No measured value enters.
-/

namespace QOU.Gravity.VacuumCouplingDropsOut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The `A`-equation in contact dimension 3: the horizontal curvature vanishes exactly where the charge along the Reeb field does. -/
theorem curvature_eq_zero_iff {c f ρ : K} (hc : 0 ≤ c) (hA : f * (2 + 3 * c * |f|) = ρ) : f = 0 ↔ ρ = 0 := by
  have hpos : 0 < 2 + 3 * c * |f| := by positivity
  rw [← hA, mul_eq_zero]
  exact ⟨Or.inl, fun h => h.resolve_right hpos.ne'⟩

/-- **The coupling drops out.** With no charge, `(A, θ)` solves both equations exactly when `f = 0` and `R = 0`, whatever `κ` is. -/
theorem coupling_drops_out {M : Type*} {c : K} (hc : 0 ≤ c) (R f : M → K) (κ : K) :
    (∀ p, f p * (2 + 3 * c * |f p|) = 0 ∧ R p = κ * |f p| ^ 3) ↔ ∀ p, f p = 0 ∧ R p = 0 := by
  refine forall_congr' fun p => ⟨fun ⟨hA, hR⟩ => ?_, fun ⟨hf, hR⟩ => ?_⟩
  · have hf := (curvature_eq_zero_iff hc hA).mpr rfl
    exact ⟨hf, by rw [hR, hf]; simp⟩
  · simp [hf, hR]

/-- Contact dimension 5. Let `w = |⟨L, F⁺⟩|` and `N = |F⁺|²`. Where `w > 0`, pairing the `A`-equation on the contact planes with the
component of `F⁺` along `L` gives `2 (1 + c w) w² + c l N w = 0`, with `l > 0` the squared length of `L`. This is impossible, so `w = 0`. -/
theorem levi_overlap_eq_zero {c l w N : K} (hc : 0 ≤ c) (hl : 0 < l) (hw : 0 ≤ w) (hN : 0 ≤ N)
    (hA : 0 < w → 2 * (1 + c * w) * w ^ 2 + c * l * N * w = 0) : w = 0 := by
  by_contra h
  have hw' : 0 < w := lt_of_le_of_ne hw (Ne.symm h)
  have h1 : 0 < 2 * (1 + c * w) * w ^ 2 := by positivity
  have h2 : 0 ≤ c * l * N * w := by positivity
  linarith [hA hw']

/-- Contact dimension 5, trace equation `2 R = -κ N` with `N = |F⁺|²`. Under `θ ↦ μ θ` with `μ μ' = 1`, `R` scales by `μ'` and `N` by `μ'²`, so a
solution for `κ` becomes a solution for `μ κ`. -/
theorem trace_dim5_rescale_iff {A : Type*} [CommRing A] {R N κ μ μ' : A} (hμ : μ * μ' = 1) :
    2 * (μ' * R) = -((μ * κ) * (μ' ^ 2 * N)) ↔ 2 * R = -(κ * N) := by
  constructor
  · intro h
    linear_combination μ * h - (2 * R + κ * N * (μ * μ' + 1)) * hμ
  · intro h
    linear_combination μ' * h + μ' * κ * N * hμ

/-- Uniform fields on a circle bundle with Reeb circle of length `ℓ` and Euler number of size `e`: `R` and `f` are given by the Euler
characteristic `χ` and the flux `n` through `R ℓ e = P χ` and `f ℓ e = P n`, with `P` the full angle. The trace equation then holds exactly when
`κ P² |n|³ = χ (ℓ e)²`. -/
theorem bundle_coupling_iff {R f κ χ n e l P : K} (he : 0 < e) (hl : 0 < l) (hP : 0 < P) (hR : R * (l * e) = P * χ)
    (hf : f * (l * e) = P * n) : R = κ * |f| ^ 3 ↔ κ * P ^ 2 * |n| ^ 3 = χ * (l * e) ^ 2 := by
  have hle : 0 < l * e := mul_pos hl he
  have hf' : |f| * (l * e) = P * |n| := by
    rw [← abs_of_pos hle, ← abs_mul, hf, abs_mul, abs_of_pos hP]
  have hc : (κ * |f| ^ 3) * (l * e) ^ 3 = P * (κ * P ^ 2 * |n| ^ 3) := by
    linear_combination κ * ((|f| * (l * e)) ^ 2 + (|f| * (l * e)) * (P * |n|) + (P * |n|) ^ 2) * hf'
  have hd : R * (l * e) ^ 3 = P * (χ * (l * e) ^ 2) := by
    linear_combination (l * e) ^ 2 * hR
  constructor
  · intro h
    refine mul_left_cancel₀ hP.ne' ?_
    rw [← hc, ← hd, h]
  · intro h
    refine mul_right_cancel₀ (pow_pos hle 3).ne' ?_
    rw [hc, hd, h]

end QOU.Gravity.VacuumCouplingDropsOut
