import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Data.Real.Sqrt

/-!
# The first Habiro coefficient of `8₁₈` is negative at the Kashaev point

`8₁₈` is the closure of `V₀⁴ = (σ₀σ₁⁻¹)⁴ ∈ B₃`. The volume conjecture is proved in
this repository for `V₀²` (`4₁`, `FigureEightVolumeSqueeze.lean`) and `V₀³`
(Borromean rings, `BorromeanVolume.lean`) by a squeeze that needs every term of the
Habiro cyclotomic expansion
`J_N(K; q) = Σ_{k<N} c_k(K; q) · Π_{j=1}^{k} {N+j}{N−j}`
to be non-negative at `q = e^{2πi/N}`, where the product equals `Π 4 sin²(πj/N) ≥ 0`.

**Computed input (not proved here).** The probe
`computations/probes/weaving_kashaev_root_of_unity/weaving_habiro_coefficients.py`
computes the coefficients of `8₁₈` exactly, as integer Laurent polynomials, from the
coloured Jones state model of [arxiv-2209.06973v1] §5. Every division in the
triangular solve is an exact integer division, which checks Habiro's integrality
theorem along the way. It finds
`c₁(8₁₈; q) = q² − 3q + 3 − 3q⁻¹ + q⁻²`.
This file takes that Laurent polynomial as its definition `c1EightEighteen` and does
**not** prove that it is the Habiro coefficient. The identification is computed data,
cited from the probe.

**Proved here, sorry-free.** At `q = e^{iθ}` the polynomial equals
`x² − 3x + 1` with `x = 2 cos θ`, and it is negative at every Kashaev point
`θ = 2π/N`, `N ≥ 5`. So the `k = 1` term of the Habiro sum of `8₁₈` is negative
there, and the positive-sum squeeze used for `4₁` and the Borromean rings does not
apply to `8₁₈` through its Habiro expansion. The roots of `x² − 3x + 1` are
`(3 ± √5)/2`, the squares of the golden ratio and of its inverse.

Audit: `docs/audits/2026-11-27-knot-volume-conjecture.md` §4 (Q4).

-- Ref: [habiro2008] Habiro, "A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres", Invent. Math. 171 (2008), Section 6.2, formula (6.5) (cyclotomic expansion of the coloured Jones polynomial)
-- Ref: [arxiv-2209.06973v1] §5, R-matrix state model of the coloured Jones polynomial

Archimedean step: T3 `c1EightEighteen_exp`. The remaining 3 statement(s) of this file are one per module in the `EightEighteenHabiroSign/` chain; import `QOU.Transcendental.EightEighteenHabiroSign.C1EightEighteenNegAtKashaev` for all of them.

-/

namespace QOU.Knot.EightEighteen

open Real

/-- The Laurent polynomial `q² − 3q + 3 − 3q⁻¹ + q⁻²`, computed (not proved here) to be
the first Habiro coefficient `c₁(8₁₈; q)`. -/
noncomputable def c1EightEighteen (q : ℂ) : ℂ :=
  q ^ 2 - 3 * q + 3 - 3 * q⁻¹ + (q⁻¹) ^ 2

/-- On the unit circle, `c₁(8₁₈; e^{iθ}) = (2 cos θ)² − 3·(2 cos θ) + 1`, a real number. -/
theorem c1EightEighteen_exp (θ : ℝ) :
    c1EightEighteen (Complex.exp (θ * Complex.I)) =
      (((2 * Real.cos θ) ^ 2 - 3 * (2 * Real.cos θ) + 1 : ℝ) : ℂ) := by
  have hinv : (Complex.exp (θ * Complex.I))⁻¹ = Complex.exp (-(θ * Complex.I)) :=
    (Complex.exp_neg _).symm
  have hcos : 2 * Complex.cos (θ : ℂ) =
      Complex.exp (θ * Complex.I) + Complex.exp (-(θ * Complex.I)) := by
    rw [Complex.cos, neg_mul]
    ring
  have hprod : Complex.exp (θ * Complex.I) * Complex.exp (-(θ * Complex.I)) = 1 := by
    rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
  unfold c1EightEighteen
  rw [hinv]
  push_cast
  rw [hcos]
  set a := Complex.exp (θ * Complex.I)
  set b := Complex.exp (-(θ * Complex.I))
  have : (a + b) ^ 2 - 3 * (a + b) + 1 = a ^ 2 - 3 * a + 3 - 3 * b + b ^ 2 + 2 * (a * b - 1) := by
    ring
  rw [this, hprod]
  ring


end QOU.Knot.EightEighteen
