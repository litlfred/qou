import QOU.Transcendental.MassTheory.FormCTwoLoopStructure
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.Prod

/-!
# Form C: which dimension count fixes the Mellin order `k` of the two-loop kernel

Bean `qou-l4t2`. Audit `docs/audits/2026-12-04-formc-mellin-order.md`. Follows
`FormCTwoLoopStructure` (§4: `Δ_{B₃}` is the Mellin-order-2 proper-time transform of the
one-oscillator KMS free-energy shift) and asks why the order is `k = 2` (hypothesis
`H-mellin`). This file does not prove Form C, adds no instance and no axiom, and wires
nothing. No measured value enters.

## The rule (§1, §2)

* `mellin_moment`, `mellin_term`: weight `s^{k−1} ds / Γ(k)` on the `n`-th Bose term of
  `log Z_KMS` gives `(1 − e^{−nx}) / n^{k+1}`. So the Mellin order is read off the power of
  the Bose index `n`, and `mellinOrder_unique`: the power `n^{−3}` fixes `k = 2`.
* **Dimension count in the plane (`d = 2`).** `plane_radial`: `∫_{ℝ²} g(|p|) = 2π ∫₀^∞ r g(r) dr`
  (the density of states of the plane is linear in `|p|`). Hence
  `plane_quadratic`: `∫_{ℝ²} e^{−n|p|²} = π/n` (energy quadratic in momentum, the heat-kernel
  Laplacian of Clause A: `n^{−d/2}`, Mellin shift `1`), and
  `plane_linear`: `∫_{ℝ²} e^{−n|p|} = 2π/n²` (energy linear in momentum: `n^{−d}`, shift `2`).
  The shift is `d / (order of the energy in the momentum)`.

## The three candidates

* **Corpus default (one thermal plane, Clause-A Laplacian).** `bosePlane_quadratic_term`,
  `plane_quadratic_sum`: the shift of `log Z_KMS` integrated over one per-loop plane with
  quadratic energy is `π · Σ (1 − u^n)/n²`: Mellin order `k = 1` (`Li₂`), not `2`.
* **(b) linear energy in the plane.** `bosePlane_linear_term`, `deltaB3_eq_plane_linear`:
  with energy `|p|` (first order) the same integral is `2π · Δ_{B₃}`: `k = d = 2`.
* **(a) thermal heat kernel on `S¹ × ℝ^{D−1}`.** `thermalWinding`: the winding-`n` term
  `∫₀^∞ (4πs)^{−D/2} e^{−a/(4s)} ds/s = Γ(D/2)/(πa)^{D/2}`, and `thermalWinding_power`: with
  `a = (nβ)²` it is `∝ n^{−D}`. Polylog order `D`, i.e. `k = D − 1`. `D = 3` gives `k = 2`;
  `D = 2` (the Reeb circle already inside the plane) gives `k = 1`.
* **(c) all loop planes under one thermal weight.** `oneLoop_scaling`, `twoLoop_scaling`:
  with the Bose index scaling the whole Schwinger form, `L` loops in `d = 2` give
  `n^{−dL/2} = n^{−L}`; at `L = 2`, `k = 2`, and at `L = 1`, `k = 1`.

Which extra assumption each candidate needs is in the audit.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-! ## §1 Mellin order ↔ power of the Bose index -/

/-- `∫₀^∞ s^{k−1} e^{−rs} ds = Γ(k) / r^k`. -/
theorem mellin_moment {k r : ℝ} (hk : 0 < k) (hr : 0 < r) :
    ∫ s in Ioi (0 : ℝ), s ^ (k - 1) * exp (-(r * s)) = Real.Gamma k / r ^ k := by
  rw [Real.integral_rpow_mul_exp_neg_mul_Ioi hk hr, div_rpow zero_le_one hr.le, one_rpow]
  ring

/-- **Mellin order `k` on the `n`-th Bose term.** For `k > 0`, `r > 0`,
`(1/r) ∫₀^∞ (s^{k−1}/Γ(k)) (e^{−rs} − e^{−r(s+x)}) ds = (1 − e^{−rx}) / r^{k+1}`. -/
theorem mellin_term {k r : ℝ} (hk : 0 < k) (hr : 0 < r) (x : ℝ) :
    (1 / r) * ∫ s in Ioi (0 : ℝ),
        s ^ (k - 1) / Real.Gamma k * (exp (-(r * s)) - exp (-(r * (s + x)))) =
      (1 - exp (-(r * x))) / r ^ (k + 1) := by
  have hpt : ∀ s : ℝ, s ^ (k - 1) / Real.Gamma k * (exp (-(r * s)) - exp (-(r * (s + x)))) =
      ((1 - exp (-(r * x))) / Real.Gamma k) * (s ^ (k - 1) * exp (-(r * s))) := by
    intro s
    rw [show -(r * (s + x)) = -(r * s) + -(r * x) by ring, Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, mellin_moment hk hr, rpow_add hr, rpow_one]
  have hG : Real.Gamma k ≠ 0 := (Real.Gamma_pos_of_pos hk).ne'
  have hrk : r ^ k ≠ 0 := (rpow_pos_of_pos hr k).ne'
  field_simp

/-- **The power of `n` fixes the order.** If the `n = 2` Bose term carries `n^{−(k+1)} = n^{−3}`,
then `k = 2`. -/
theorem mellinOrder_unique {k : ℝ} (h : (2 : ℝ) ^ (k + 1) = (2 : ℝ) ^ (3 : ℝ)) : k = 2 := by
  have h1 := (Real.rpow_le_rpow_left_iff (x := 2) (by norm_num)).1 h.le
  have h2 := (Real.rpow_le_rpow_left_iff (x := 2) (by norm_num)).1 h.ge
  linarith

/-! ## §2 The dimension count in the per-loop plane (`d = 2`) -/

/-- The Euclidean norm on `ℝ²`, written out. -/
noncomputable def planeNorm (p : ℝ × ℝ) : ℝ := √(p.1 ^ 2 + p.2 ^ 2)

/-- **Radial reduction.** `∫_{ℝ²} g(|p|) dp = 2π ∫₀^∞ r g(r) dr`: the density of states of the
plane is `2π r dr`, linear in `|p|`. -/
theorem plane_radial (g : ℝ → ℝ) :
    ∫ p : ℝ × ℝ, g (planeNorm p) = 2 * π * ∫ r in Ioi (0 : ℝ), r * g r := by
  rw [← integral_comp_polarCoord_symm]
  have hcongr : ∫ p in polarCoord.target, p.1 • g (planeNorm (polarCoord.symm p)) =
      ∫ p in polarCoord.target, p.1 * g p.1 := by
    refine setIntegral_congr_fun polarCoord.open_target.measurableSet fun p hp => ?_
    have hp1 : 0 < p.1 := by
      rw [polarCoord_target] at hp
      exact hp.1
    simp only [polarCoord_symm_apply, smul_eq_mul, planeNorm]
    congr 2
    have h : (p.1 * cos p.2) ^ 2 + (p.1 * sin p.2) ^ 2 = p.1 ^ 2 := by
      have := Real.cos_sq_add_sin_sq p.2
      linear_combination p.1 ^ 2 * this
    rw [h, Real.sqrt_sq hp1.le]
  rw [hcongr, polarCoord_target]
  have := setIntegral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun r : ℝ => r * g r) (fun _ : ℝ => (1 : ℝ)) (Ioi (0 : ℝ)) (Ioo (-π) π)
  simp only [mul_one] at this
  rw [Measure.volume_eq_prod, this, setIntegral_const, smul_eq_mul, mul_one,
    Real.volume_real_Ioo_of_le (by linarith [pi_pos])]
  ring

/-- **Linear energy: `n^{−d}`.** `∫_{ℝ²} e^{−n|p|} dp = 2π/n²`. -/
theorem plane_linear {n : ℝ} (hn : 0 < n) :
    ∫ p : ℝ × ℝ, exp (-(n * planeNorm p)) = 2 * π / n ^ 2 := by
  rw [plane_radial (fun r => exp (-(n * r))), properTime_moment hn]
  ring

/-- **Quadratic energy (heat-kernel Laplacian): `n^{−d/2}`.** `∫_{ℝ²} e^{−n|p|²} dp = π/n`. -/
theorem plane_quadratic {n : ℝ} (hn : 0 < n) :
    ∫ p : ℝ × ℝ, exp (-(n * planeNorm p ^ 2)) = π / n := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(n * planeNorm p ^ 2)) =
      exp (-n * p.1 ^ 2) * exp (-n * p.2 ^ 2) := by
    intro p
    rw [planeNorm, Real.sq_sqrt (by positivity), ← Real.exp_add]
    congr 1
    ring
  simp_rw [hpt]
  have hp := integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun x : ℝ => exp (-n * x ^ 2)) (fun y : ℝ => exp (-n * y ^ 2))
  rw [Measure.volume_eq_prod, hp, integral_gaussian, ← sq, Real.sq_sqrt (by positivity)]

/-! ## §3 The Bose term integrated over one plane -/

/-- **Corpus default: one plane, quadratic energy.** For `N > 0`,
`(1/N) ∫_{ℝ²} (e^{−N|p|²} − e^{−N(|p|² + x)}) dp = π (1 − e^{−Nx}) / N²`: order `k = 1`. -/
theorem bosePlane_quadratic_term {N : ℝ} (hN : 0 < N) (x : ℝ) :
    (1 / N) * ∫ p : ℝ × ℝ,
        (exp (-(N * planeNorm p ^ 2)) - exp (-(N * (planeNorm p ^ 2 + x)))) =
      π * (1 - exp (-(N * x))) / N ^ 2 := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(N * planeNorm p ^ 2)) - exp (-(N * (planeNorm p ^ 2 + x))) =
      (1 - exp (-(N * x))) * exp (-(N * planeNorm p ^ 2)) := by
    intro p
    rw [show -(N * (planeNorm p ^ 2 + x)) = -(N * planeNorm p ^ 2) + -(N * x) by ring,
      Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, plane_quadratic hN]
  field_simp

/-- **(b): one plane, linear energy.** For `N > 0`,
`(1/N) ∫_{ℝ²} (e^{−N|p|} − e^{−N(|p| + x)}) dp = 2π (1 − e^{−Nx}) / N³`: order `k = 2`. -/
theorem bosePlane_linear_term {N : ℝ} (hN : 0 < N) (x : ℝ) :
    (1 / N) * ∫ p : ℝ × ℝ,
        (exp (-(N * planeNorm p)) - exp (-(N * (planeNorm p + x)))) =
      2 * π * (1 - exp (-(N * x))) / N ^ 3 := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(N * planeNorm p)) - exp (-(N * (planeNorm p + x))) =
      (1 - exp (-(N * x))) * exp (-(N * planeNorm p)) := by
    intro p
    rw [show -(N * (planeNorm p + x)) = -(N * planeNorm p) + -(N * x) by ring, Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, plane_linear hN]
  field_simp

/-- The order-2 analogue of `Δ_{B₃}`: `Δ_{B₂}(q) = Σ_{n≥1} (1 − q^{−2n}) / n² = ζ(2) − Li₂(q⁻²)`. -/
noncomputable def deltaB2 (q : ℝ) : ℝ :=
  ∑' n : ℕ, (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 2

/-- **Corpus default, summed.** For `q > 0`, `x = 2 log q`, the Bose terms of the KMS shift,
each integrated over one per-loop plane with the quadratic (heat-kernel) energy, sum to
`π · Δ_{B₂}(q)` (order `k = 1`). -/
theorem plane_quadratic_sum {q : ℝ} (hq : 0 < q) :
    ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p ^ 2)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p ^ 2 + 2 * Real.log q)))) =
      π * deltaB2 q := by
  unfold deltaB2
  rw [← tsum_mul_left]
  congr 1
  funext n
  rw [bosePlane_quadratic_term (by positivity), exp_two_log hq]
  ring

/-- **(b), summed.** For `q > 0`, `x = 2 log q`, the same with linear energy gives
`2π · Δ_{B₃}(q)` (order `k = 2`). -/
theorem deltaB3_eq_plane_linear {q : ℝ} (hq : 0 < q) :
    ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q)))) =
      2 * π * deltaB3 q := by
  unfold deltaB3
  rw [← tsum_mul_left]
  congr 1
  funext n
  rw [bosePlane_linear_term (by positivity), exp_two_log hq]
  ring

/-! ## §4 (a) The thermal heat kernel on `S¹_β × ℝ^{D−1}` -/

/-- **Winding term of the thermal heat kernel.** For `D > 0`, `a > 0`,
`∫₀^∞ (4πs)^{−D/2} e^{−a/(4s)} ds/s = Γ(D/2) / (πa)^{D/2}`. -/
theorem thermalWinding {D a : ℝ} (hD : 0 < D) (ha : 0 < a) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-(D / 2)) * exp (-(a / (4 * s))) / s =
      Real.Gamma (D / 2) / (π * a) ^ (D / 2) := by
  set g : ℝ → ℝ := fun s => (4 * π * s) ^ (-(D / 2)) * exp (-(a / (4 * s))) / s with hg
  have hsub := integral_comp_rpow_Ioi g (p := -1) (by norm_num)
  rw [← hsub]
  have hcongr : ∫ x in Ioi (0 : ℝ), (|(-1 : ℝ)| * x ^ ((-1 : ℝ) - 1)) • g (x ^ (-1 : ℝ)) =
      ∫ x in Ioi (0 : ℝ), (4 * π) ^ (-(D / 2)) * (x ^ (D / 2 - 1) * exp (-((a / 4) * x))) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    have hx0 : 0 < x := hx
    simp only [hg, smul_eq_mul, abs_neg, abs_one, one_mul]
    rw [rpow_neg_one, Real.mul_rpow (by positivity) (by positivity),
      Real.inv_rpow hx0.le, ← Real.rpow_neg hx0.le, neg_neg]
    have e1 : -(a / (4 * x⁻¹)) = -((a / 4) * x) := by field_simp
    rw [e1]
    have e2 : x ^ ((-1 : ℝ) - 1) = x⁻¹ * x⁻¹ := by
      rw [show (-1 : ℝ) - 1 = -1 + -1 by ring, rpow_add hx0, rpow_neg_one]
    have e3 : x ^ (D / 2 - 1) = x ^ (D / 2) * x⁻¹ := by
      rw [rpow_sub hx0, rpow_one, div_eq_mul_inv]
    rw [e2, e3]
    field_simp
  rw [hcongr, integral_const_mul, mellin_moment (by positivity) (by positivity)]
  rw [Real.div_rpow (by positivity) (by norm_num), Real.mul_rpow (by positivity) ha.le,
    Real.mul_rpow (by norm_num) pi_pos.le, Real.rpow_neg (by positivity),
    Real.rpow_neg pi_pos.le]
  have h4 : (4 : ℝ) ^ (D / 2) ≠ 0 := (rpow_pos_of_pos (by norm_num) _).ne'
  have hp : π ^ (D / 2) ≠ 0 := (rpow_pos_of_pos pi_pos _).ne'
  have hA : a ^ (D / 2) ≠ 0 := (rpow_pos_of_pos ha _).ne'
  field_simp

/-- **Polylog order = total dimension `D`.** At winding `n ≥ 1` on a circle of length `β > 0`
(`a = (nβ)²`), the term is `Γ(D/2) / ((πβ²)^{D/2} n^D)`. -/
theorem thermalWinding_power {D β n : ℝ} (hD : 0 < D) (hβ : 0 < β) (hn : 0 < n) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-(D / 2)) * exp (-((n * β) ^ 2 / (4 * s))) / s =
      Real.Gamma (D / 2) / ((π * β ^ 2) ^ (D / 2) * n ^ D) := by
  rw [thermalWinding hD (by positivity)]
  congr 1
  rw [show π * (n * β) ^ 2 = (π * β ^ 2) * n ^ (2 : ℝ) by
      rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, rpow_natCast]; ring,
    Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul hn.le]
  congr 2
  ring

/-! ## §5 (c) The Bose index on the whole Schwinger form: `n^{−dL/2}` -/

/-- **One loop, `d = 2`.** `(∫ e^{−n a x²} dx)² = π/(n a)`: one power of `n`. -/
theorem oneLoop_scaling {n a : ℝ} (hn : 0 < n) (ha : 0 < a) :
    (∫ x : ℝ, exp (-(n * a) * x ^ 2)) ^ 2 = π / (n * a) := by
  rw [integral_gaussian, Real.sq_sqrt (div_pos pi_pos (by positivity)).le]

/-- **Two loops, `d = 2`.** With the Schwinger form scaled by `n`,
`(∫∫ e^{−n(a x² + 2bxy + c y²)})² = π² / (n² (ac − b²))`: two powers of `n`, `n^{−dL/2}`. -/
theorem twoLoop_scaling {n a b c : ℝ} (hn : 0 < n) (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    (∫ y : ℝ, ∫ x : ℝ, exp (-(n * a * x ^ 2 + 2 * (n * b) * x * y + n * c * y ^ 2))) ^ 2 =
      π ^ 2 / (n ^ 2 * (a * c - b ^ 2)) := by
  have hD' : 0 < (n * a) * (n * c) - (n * b) ^ 2 := by
    have : (n * a) * (n * c) - (n * b) ^ 2 = n ^ 2 * (a * c - b ^ 2) := by ring
    rw [this]; positivity
  rw [twoLoopGaussian (by positivity) hD', div_pow, Real.sq_sqrt hD'.le]
  congr 1
  ring

end FormCMellinOrder
end QOU.Archimedean
