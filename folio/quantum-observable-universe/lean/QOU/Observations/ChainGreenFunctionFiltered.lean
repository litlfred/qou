import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The chain Green function as a filtered sum, with no integral and no limit

`G(x) = ∫₀^{2π} dθ/(2π) e^{iθx}/(r + r⁻¹ − 2cosθ) = r^{-|x|}/(r − r⁻¹)` (analytic shadow: the integral is the
constant-term functional in `z = e^{iθ}`, since `r + r⁻¹ − z − z⁻¹ = (r − z)(1 − r⁻¹z⁻¹)`).
Here, over any commutative ring `R` (no field, no ordering, no `ℝ`), with `ri` an inverse of `r`:
* `partial_sum_closed`: the partial sum `Σ_{k<N} ri^(1+x+2k)` satisfies `(1 − ri²)·Σ = ri^(1+x)(1 − ri^(2N))`,
  i.e. the closed form holds modulo `ri^(2N+1+x)` (the `r⁻¹`-adic filtration), exactly;
* `infinite_green_equation`: with `D (r − ri) = 1`, `g x = D·ri^x` solves `(r+ri) g(x) − g(x+1) − g(x−1) = δ_x`;
* `periodic_green_equation`: the finite-ring version on `Z/N` (`N = M+2`),
  `g_N(x) = D'(ri^x + ri^(N−x))`, `D'(r − ri)(1 − ri^N) = 1`, solves the same equation with periodic
  boundary, defined without roots of unity or limits.
Different strands / vertex operators are different `r` (different fall-off); `r = q` is the chain case.
-/

set_option autoImplicit false

open Finset

namespace QOU.Observations.ChainGreenFunctionFiltered

variable {R : Type*} [CommRing R]

theorem partial_sum_closed (ri : R) (x N : ℕ) :
    (1 - ri ^ 2) * ∑ k ∈ range N, ri ^ (1 + x + 2 * k) = ri ^ (1 + x) * (1 - ri ^ (2 * N)) := by
  induction N with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    ring

/-- Infinite chain, `x ≥ 1`: homogeneous equation. -/
theorem infinite_green_equation_pos (r ri D : R) (hr : r * ri = 1) (x : ℕ) :
    (r + ri) * (D * ri ^ (x + 1)) - D * ri ^ (x + 2) - D * ri ^ x = 0 := by
  have : (r + ri) * ri ^ (x + 1) - ri ^ (x + 2) - ri ^ x = ri ^ x * (r * ri - 1) := by ring
  linear_combination D * ri ^ x * hr

/-- Infinite chain at the source, with `g(−1) = g(1)` by symmetry: `(r+ri)g(0) − 2 g(1) = 1`. -/
theorem infinite_green_equation_zero (r ri D : R) (hD : D * (r - ri) = 1) :
    (r + ri) * (D * ri ^ 0) - 2 * (D * ri ^ 1) = 1 := by
  linear_combination hD

/-- Periodic chain on `Z/(M+2)`, interior sites `1 ≤ x ≤ M` (written `x+1`): homogeneous. -/
theorem periodic_green_equation_interior (r ri D : R) (hr : r * ri = 1) (M x : ℕ) (hx : x < M) :
    (r + ri) * (D * (ri ^ (x + 1) + ri ^ (M + 2 - (x + 1))))
      - D * (ri ^ (x + 2) + ri ^ (M + 2 - (x + 2)))
      - D * (ri ^ x + ri ^ (M + 2 - x)) = 0 := by
  obtain ⟨j, rfl⟩ : ∃ j, M = x + 1 + j := ⟨M - x - 1, by omega⟩
  have e1 : x + 1 + j + 2 - (x + 1) = j + 2 := by omega
  have e2 : x + 1 + j + 2 - (x + 2) = j + 1 := by omega
  have e3 : x + 1 + j + 2 - x = j + 3 := by omega
  rw [e1, e2, e3]
  linear_combination D * (ri ^ x + ri ^ (j + 1)) * hr

/-- Periodic chain at the source `x = 0`, `N = M + 2`:
`(r+ri) g(0) − g(1) − g(N−1) = 1`. -/
theorem periodic_green_equation_zero (r ri D : R) (hr : r * ri = 1) (M : ℕ)
    (hD : D * (r - ri) * (1 - ri ^ (M + 2)) = 1) :
    (r + ri) * (D * (1 + ri ^ (M + 2)))
      - D * (ri ^ 1 + ri ^ (M + 1)) - D * (ri ^ (M + 1) + ri ^ 1) = 1 := by
  linear_combination hD + (2 * D * ri ^ (M + 1)) * hr

end QOU.Observations.ChainGreenFunctionFiltered
