import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Basis

/-!
# The production chart `E_Z` against the Markov trace: the exact gap

Pure algebra over a commutative ring (an ordered field only for the last statement); no measured
value. Owner, 2026-12-07: "derive, dont assume"; card "Yes, compare E_Z to the trace".

**Setting.** A semisimple tower level is a sum of matrix blocks `J` of dimension `d_J`. A Markov
trace gives block `J` the weight `w_J` per unit block trace, so `tr(A) = Σ_J w_J t_J` with
`t_J = tr_J(A_J)`. The centre projection is `E_Z(A) = Σ_J (t_J/d_J) 1_J`
(`CentreAveraging.avg` per block; `CentreAveragingRing.tracial_state_eq` shows it is forced).
Write `c_J = w_J d_J = tr(1_J)` (the Plancherel mass of the block) and `u_J = t_J/d_J` (the value of
`E_Z(A)` on the block). Then

* `tr(A) = tr(E_Z A) = Σ c u` (`CentreAveraging.trace_avg` per block), `tr(1) = Σ c`,
  `tr((E_Z A)²) = Σ c u²`;
* the production chart (`CentreAveragingRing.chart_cleared`) is
  `x(A) = (Σ w t)² / (Σ w d · Σ w t² d⁻¹) = tr(E_Z A)² / (tr 1 · tr((E_Z A)²))`.

So the linear trace and `E_Z` agree (`tr = tr ∘ E_Z`), and the cut laws of the cabled trace
(`CableSymmetriser.colour_cable_cut`) hold for `tr ∘ E_Z` verbatim. The chart differs from the
trace only through its quadratic denominator.

**Results.**

* `chart_gap_lagrange`: `2 (tr 1 · tr((E_Z A)²) − tr(A)²) = Σ_{I,J} c_I c_J (u_I − u_J)²`.
  The chart's deficit from `1` is **exactly** the Plancherel variance of `E_Z(A)` over the blocks.
* `chart_eq_one_iff`: with positive masses (ordered field), `x(A) = 1` iff `E_Z(A)` is a scalar
  on the blocks in play.
* `chart_minimal`: for a minimal idempotent `P` of block `λ` (`t_J = δ_{Jλ}`), `tr P = w_λ` and
  `tr(P)² = c_λ · tr((E_Z P)²)`, so `x(P) · tr 1 = c_λ = d_λ · tr P`. The chart reads the
  Plancherel mass of the block, and equals the cabled trace weight exactly when `d_λ = 1`: the
  one-row and one-column shapes, i.e. the colour cables `P_k` and the antisymmetriser. For a
  mixed shape such as `(2,1)` (`d = 2`) the chart is `2 tr P`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CentreChartVsTrace

open Finset

variable {R : Type*} [CommRing R] {ι : Type*}

/-- **The chart's exact deficit is a Plancherel variance** (Lagrange identity). -/
theorem chart_gap_lagrange (s : Finset ι) (c u : ι → R) :
    2 * ((∑ i ∈ s, c i) * (∑ i ∈ s, c i * u i ^ 2) - (∑ i ∈ s, c i * u i) ^ 2)
      = ∑ i ∈ s, ∑ j ∈ s, c i * c j * (u i - u j) ^ 2 := by
  have h : ∀ i j, c i * c j * (u i - u j) ^ 2
      = c j * (c i * u i ^ 2) + c i * (c j * u j ^ 2) - 2 * ((c i * u i) * (c j * u j)) := by
    intro i j; ring
  simp_rw [h, sum_sub_distrib, sum_add_distrib, ← mul_sum, ← sum_mul, ← mul_sum]
  rw [sq, sum_mul_sum]
  ring

/-- **The chart is `1` exactly when `E_Z(A)` is a scalar** (positive Plancherel masses). -/
theorem chart_eq_one_iff {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (s : Finset ι) (c u : ι → F) (hc : ∀ i ∈ s, 0 < c i) :
    (∑ i ∈ s, c i * u i) ^ 2 = (∑ i ∈ s, c i) * (∑ i ∈ s, c i * u i ^ 2)
      ↔ ∀ i ∈ s, ∀ j ∈ s, u i = u j := by
  have hL := chart_gap_lagrange s c u
  have hnn : ∀ i ∈ s, 0 ≤ ∑ j ∈ s, c i * c j * (u i - u j) ^ 2 := fun i hi =>
    sum_nonneg fun j hj => by have := hc i hi; have := hc j hj; positivity
  constructor
  · intro heq i hi j hj
    have h0 : ∑ i ∈ s, ∑ j ∈ s, c i * c j * (u i - u j) ^ 2 = 0 := by
      rw [← hL, heq, sub_self, mul_zero]
    have hi0 := (sum_eq_zero_iff_of_nonneg hnn).1 h0 i hi
    have hij := (sum_eq_zero_iff_of_nonneg fun j hj => by
      have := hc i hi; have := hc j hj; positivity).1 hi0 j hj
    have hcc : c i * c j ≠ 0 := (mul_pos (hc i hi) (hc j hj)).ne'
    have := (mul_eq_zero.1 hij).resolve_left hcc
    linear_combination (pow_eq_zero_iff (n := 2) (by norm_num)).1 this
  · intro hu
    have h0 : ∑ i ∈ s, ∑ j ∈ s, c i * c j * (u i - u j) ^ 2 = 0 :=
      sum_eq_zero fun i hi => sum_eq_zero fun j hj => by rw [hu i hi j hj]; ring
    have : (2 : F) * ((∑ i ∈ s, c i) * (∑ i ∈ s, c i * u i ^ 2) - (∑ i ∈ s, c i * u i) ^ 2) = 0 :=
      hL.trans h0
    have h2 : (2 : F) ≠ 0 := two_ne_zero
    linear_combination -((mul_eq_zero.1 this).resolve_left h2)

/-- **The chart of a minimal idempotent reads its block's Plancherel mass.** Block `λ` has weight
`w`, dimension `d` with `d · dinv = 1`; `E_Z(P) = dinv · 1_λ`. Then `tr P = Σ c u = w` and
`tr(P)² = (w d) · tr((E_Z P)²)`. -/
theorem chart_minimal [DecidableEq ι] (s : Finset ι) (l : ι) (hl : l ∈ s) (w d dinv : ι → R)
    (hd : d l * dinv l = 1) :
    let c := fun i => w i * d i
    let u := fun i => if i = l then dinv l else 0
    (∑ i ∈ s, c i * u i = w l) ∧
      (∑ i ∈ s, c i * u i) ^ 2 = c l * ∑ i ∈ s, c i * u i ^ 2 := by
  intro c u
  have h1 : ∑ i ∈ s, c i * u i = w l := by
    rw [sum_eq_single_of_mem l hl fun i _ hi => by simp [u, hi]]
    simp only [c, u, if_pos rfl]
    linear_combination w l * hd
  have h2 : ∑ i ∈ s, c i * u i ^ 2 = w l * dinv l := by
    rw [sum_eq_single_of_mem l hl fun i _ hi => by simp [u, hi]]
    simp only [c, u, if_pos rfl]
    linear_combination w l * dinv l * hd
  refine ⟨h1, ?_⟩
  rw [h1, h2]
  simp only [c]
  linear_combination -(w l * w l) * hd


/-- **The scalar cut fails for a mixed shape.** In a block of dimension `2` (the shape `(2,1)`), a
minimal idempotent `P = E₁₁` does not satisfy `tr(a P b) tr(P) = tr(a P) tr(P b)`: take
`a = E₂₁`, `b = E₁₂`. So the colour cut extends to a mixed shape only as a `d_λ × d_λ`
transfer-matrix law, not as the scalar law of the one-row and one-column cables. -/
theorem scalar_cut_fails_mixed :
    let P : Matrix (Fin 2) (Fin 2) ℚ := Matrix.single 0 0 1
    let a : Matrix (Fin 2) (Fin 2) ℚ := Matrix.single 1 0 1
    let b : Matrix (Fin 2) (Fin 2) ℚ := Matrix.single 0 1 1
    (a * P * b).trace * P.trace ≠ (a * P).trace * (P * b).trace := by
  intro P a b
  simp only [P, a, b, Matrix.single_mul_single_same, Matrix.trace_single_eq_same,
    Matrix.trace_single_eq_of_ne _ _ _ (by decide : (1 : Fin 2) ≠ 0),
    Matrix.trace_single_eq_of_ne _ _ _ (by decide : (0 : Fin 2) ≠ 1), mul_one]
  norm_num

end QOU.MassTheory.MTower.CentreChartVsTrace
