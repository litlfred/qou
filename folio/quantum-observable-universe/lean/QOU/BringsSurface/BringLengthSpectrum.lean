/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Bring's length spectrum: the exact trace conditions

Beans `qou-u81q`, `qou-sscx`; probe `computations/probes/bring_length_spectrum/`
(preregistration `PREREG.md` there).

**Setting (cited, not proved here).** Takeuchi (1977): the triangle group `Δ(2,4,5)` is
arithmetic. Clark–Voight (Trans. AMS 371, 2019), as used in arXiv:2503.23780 §3: its even
subgroup is the norm-one group `O¹/{±1}` of a maximal order `O` in the quaternion algebra
`A = (−1, φ / ℚ(√5))`, `φ = (1 + √5)/2`, and Bring's surface group is the principal congruence
subgroup `Γ = O¹(√5) = {γ ∈ O¹ : γ ≡ ±1 mod √5·O}`. The order used here is
`O = ℤ[φ]⟨e, i, j, k⟩` with `i² = −1`, `j² = φ`, `k = ij` and `e = (1 + i + φ j + φ k)/2`
(the probe checks it is closed under multiplication and has reduced discriminant `(2)`).

A closed geodesic of Bring's surface is the axis of a hyperbolic `γ ∈ Γ`; its length is
`2 arccosh(|tr γ| / 2)`. This file proves the finite algebra that pins the possible traces.

* (T) `takeuchi_lambda`: Takeuchi's quantity for `(2,4,5)` is `(√5 − 1)/8`; it is positive and
  its Galois conjugate `(−√5 − 1)/8` is negative (`takeuchi_lambda_pos`,
  `takeuchi_lambda_conj_neg`), which is Takeuchi's arithmeticity criterion.
* (C5) `trace_congr_five`: if `s² = 1`, `r² = 5` and `nrd(s + r·μ) = 1`, then
  `tr(s + r·μ) = 2s − 5·s·nrd μ`. With `r = √5` and `μ ∈ O` this is `t ≡ ±2 (mod 5)`.
* (C2) `trace_ne_one_mod_two`: in the coordinates of `O`, a norm-one element never has trace
  `≡ 1 (mod 2)` (the prime `2` is where `A` ramifies).
* (S) `systole_trace_min`: an element `t = m + nφ` of `ℤ[φ]` with `t > 2`, `|t'| < 2`,
  `n ≡ 0`, `m ≡ ±2 (mod 5)` is `2 + 5φ`, `3 + 5φ`, or larger than `20`.
* (W) `systole_witness_nrd`, `second_witness_nrd`, `systole_witness_congr`: explicit elements of
  `Γ` of traces `2 + 5φ` and `−(3 + 5φ)`.

So, given the cited identification, the systole of Bring's surface is
`2 arccosh((2 + 5φ)/2) = 2 arccosh((9 + 5√5)/4)`, and the next length is
`2 arccosh((3 + 5φ)/2)`. The probe counts 20 and 30 closed geodesics of these two lengths
(floating-point geometry around exact traces; not part of this file).

No measured value enters. Laplace eigenvalues are not claimed: this is the length side of
Selberg's trace formula, which determines the spectrum but does not give it in closed form.
-/

namespace QOU.BringLengthSpectrum

/-! ### (T) Takeuchi's arithmeticity quantity for `(2,4,5)` -/

open Real in
/-- Takeuchi's quantity `cos²(π/2) + cos²(π/4) + cos²(π/5) + 2cos(π/2)cos(π/4)cos(π/5) − 1`
for the triangle group `(2,4,5)` equals `(√5 − 1)/8`. -/
theorem takeuchi_lambda :
    cos (π / 2) ^ 2 + cos (π / 4) ^ 2 + cos (π / 5) ^ 2
      + 2 * cos (π / 2) * cos (π / 4) * cos (π / 5) - 1 = (√5 - 1) / 8 := by
  rw [cos_pi_div_two, cos_pi_div_four, cos_pi_div_five]
  have h2 : (√2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h5 : (√5) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  linear_combination (1 / 4 : ℝ) * h2 + (1 / 16 : ℝ) * h5

/-- The quantity is positive: `Δ(2,4,5)` is hyperbolic. -/
theorem takeuchi_lambda_pos : 0 < (√5 - 1) / 8 := by
  have : (1 : ℝ) < √5 := by
    rw [show (1 : ℝ) = √1 by simp]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  linarith

/-- Its Galois conjugate (`√5 ↦ −√5`) is negative: Takeuchi's criterion for arithmeticity. -/
theorem takeuchi_lambda_conj_neg : (-√5 - 1) / 8 < 0 := by
  have : 0 ≤ √5 := Real.sqrt_nonneg 5
  linarith

/-! ### The norm form of `A = (−1, φ)` -/

section Ring

variable {R : Type*} [CommRing R]

/-- Reduced norm of `a + b i + c j + d k` in `(−1, φ)`. -/
def nrd (φ a b c d : R) : R := a ^ 2 + b ^ 2 - φ * c ^ 2 - φ * d ^ 2

/-- **(C5)** If `s² = 1`, `r² = 5` and `γ = s + r·μ` has reduced norm `1`, then
`tr γ = 2 (s + r μ₀) = 2s − 5·s·nrd μ`. -/
theorem trace_congr_five (φ s r m0 m1 m2 m3 : R) (hs : s ^ 2 = 1) (hr : r ^ 2 = 5)
    (h : nrd φ (s + r * m0) (r * m1) (r * m2) (r * m3) = 1) :
    2 * (s + r * m0) = 2 * s - 5 * s * nrd φ m0 m1 m2 m3 := by
  unfold nrd at *
  linear_combination s * h - (2 * r * m0 + s) * hs
    - s * (m0 ^ 2 + m1 ^ 2 - φ * m2 ^ 2 - φ * m3 ^ 2) * hr

/-- **(W)** The systole witness: `2γ = (2 + 5φ) + (−2 − φ) i + (−1 − 3φ) j + (1 + 3φ) k` has
`nrd (2γ) = 4`, i.e. `nrd γ = 1`; its trace is `2 + 5φ`. -/
theorem systole_witness_nrd (φ : R) (hφ : φ ^ 2 = φ + 1) :
    nrd φ (2 + 5 * φ) (-2 - φ) (-1 - 3 * φ) (1 + 3 * φ) = 4 := by
  unfold nrd
  linear_combination (-18 * φ - 4) * hφ

/-- **(W)** The second witness: `2γ' = (−3 − 5φ) + (−1 − 3φ) i + (−3 − 4φ) j + (−1 + 2φ) k`
has `nrd (2γ') = 4`; its trace is `−(3 + 5φ)`. -/
theorem second_witness_nrd (φ : R) (hφ : φ ^ 2 = φ + 1) :
    nrd φ (-3 - 5 * φ) (-1 - 3 * φ) (-3 - 4 * φ) (-1 + 2 * φ) = 4 := by
  unfold nrd
  linear_combination (-20 * φ - 6) * hφ

/-- Doubled quaternion coordinates `(2a, 2b, 2c, 2d)` of `x_e e + x_i i + x_j j + x_k k`,
`e = (1 + i + φ j + φ k)/2`. -/
def twiceCoords (φ xe xi xj xk : R) : R × R × R × R :=
  (xe, xe + 2 * xi, φ * xe + 2 * xj, φ * xe + 2 * xk)

/-- **(W)** Both witnesses are `≡ ±1 (mod √5·O)`: `2γ = 2·(±1) + r·twiceCoords μ` with
`r = 2φ − 1` (so `r² = 5`) and `μ` with coordinates in `ℤ[φ]`. Systole:
`γ = 1 + √5·((2 + φ) e + (−1 − φ) i + (−1 − 2φ) j − φ k)`. -/
theorem systole_witness_congr (φ : R) (hφ : φ ^ 2 = φ + 1) :
    let r := 2 * φ - 1
    let μ := twiceCoords φ (2 + φ) (-1 - φ) (-1 - 2 * φ) (-φ)
    ((2 : R) + r * μ.1, r * μ.2.1, r * μ.2.2.1, r * μ.2.2.2)
      = (2 + 5 * φ, -2 - φ, -1 - 3 * φ, 1 + 3 * φ) := by
  simp only [twiceCoords, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination 2 * hφ
  · linear_combination (-2) * hφ
  · linear_combination (2 * φ - 3) * hφ
  · linear_combination (2 * φ + 1) * hφ

/-- **(W)** Second witness: `γ' = 1 + √5·((−1 − 3φ) e + φ i + (1 + φ) j + (2 + 2φ) k)`. -/
theorem second_witness_congr (φ : R) (hφ : φ ^ 2 = φ + 1) :
    let r := 2 * φ - 1
    let μ := twiceCoords φ (-1 - 3 * φ) φ (1 + φ) (2 + 2 * φ)
    ((2 : R) + r * μ.1, r * μ.2.1, r * μ.2.2.1, r * μ.2.2.2)
      = (-3 - 5 * φ, -1 - 3 * φ, -3 - 4 * φ, -1 + 2 * φ) := by
  simp only [twiceCoords, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (-6) * hφ
  · linear_combination (-2) * hφ
  · linear_combination (-6 * φ - 1) * hφ
  · linear_combination (3 - 6 * φ) * hφ

theorem r_sq (φ : R) (hφ : φ ^ 2 = φ + 1) : (2 * φ - 1) ^ 2 = 5 := by
  linear_combination 4 * hφ

end Ring

/-! ### (C2) No norm-one element of `O` has trace `≡ 1 (mod 2)` -/

/-- Coefficient of `1` in `nrd` of `Σ (mₐ + nₐ φ) bₐ`, basis `(e, i, j, k)` of `O`. -/
def nrdA {R : Type*} [CommRing R] (m0 m1 m2 m3 n0 n1 n2 n3 : R) : R :=
  m0*m1 - m0*m2 - m0*m3 - 2*m0*n0 - m0*n2 - m0*n3 + m1^2 - m2*n0 - 2*m2*n2 - m3*n0
    - 2*m3*n3 - n0^2 + n0*n1 - 2*n0*n2 - 2*n0*n3 + n1^2 - n2^2 - n3^2

/-- Coefficient of `φ` in the same norm. -/
def nrdB {R : Type*} [CommRing R] (m0 m1 m2 m3 n0 n1 n2 n3 : R) : R :=
  -m0^2 - m0*m2 - m0*m3 - 2*m0*n0 + m0*n1 - 2*m0*n2 - 2*m0*n3 + m1*n0 + 2*m1*n1 - m2^2
    - 2*m2*n0 - 2*m2*n2 - m3^2 - 2*m3*n0 - 2*m3*n3 - 2*n0^2 + n0*n1 - 3*n0*n2 - 3*n0*n3
    + n1^2 - 2*n2^2 - 2*n3^2

/-- The two coefficients really are the norm: with doubled coordinates (so no `1/2` is
needed), over any commutative ring with `φ² = φ + 1`,
`nrd(2·(x_e e + x_i i + x_j j + x_k k)) = 4·(nrdA + nrdB·φ)`. -/
theorem nrd_eq_coeffs {R : Type*} [CommRing R] (φ : R) (hφ : φ ^ 2 = φ + 1)
    (m0 m1 m2 m3 n0 n1 n2 n3 : R) :
    let x0 := m0 + n0 * φ
    let x1 := m1 + n1 * φ
    let x2 := m2 + n2 * φ
    let x3 := m3 + n3 * φ
    nrd φ x0 (x0 + 2 * x1) (φ * x0 + 2 * x2) (φ * x0 + 2 * x3)
      = 4 * (nrdA m0 m1 m2 m3 n0 n1 n2 n3 + nrdB m0 m1 m2 m3 n0 n1 n2 n3 * φ) := by
  intro x0 x1 x2 x3
  simp only [nrd, nrdA, nrdB, x0, x1, x2, x3]
  linear_combination (-2*m0^2*φ - 2*m0^2 - 4*m0*m2 - 4*m0*m3 - 4*m0*n0*φ^2 - 4*m0*n0*φ - 8*m0*n0 - 4*m0*n2*φ - 4*m0*n2 - 4*m0*n3*φ - 4*m0*n3 - 4*m2*n0*φ - 4*m2*n0 - 8*m2*n2 - 4*m3*n0*φ - 4*m3*n0 - 8*m3*n3 - 2*n0^2*φ^3 - 2*n0^2*φ^2 - 4*n0^2*φ - 4*n0^2 + 4*n0*n1 - 4*n0*n2*φ^2 - 4*n0*n2*φ - 8*n0*n2 - 4*n0*n3*φ^2 - 4*n0*n3*φ - 8*n0*n3 + 4*n1^2 - 4*n2^2*φ - 4*n2^2 - 4*n3^2*φ - 4*n3^2) * hφ

/-- Finite check over `ZMod 2`: whenever the norm is `≡ 1`, the trace coordinate
`x_e = m₀ + n₀ φ` is not `≡ 1`. -/
theorem trace_ne_one_mod_two_zmod :
    ∀ m0 m1 m2 m3 n0 n1 n2 n3 : ZMod 2,
      nrdA m0 m1 m2 m3 n0 n1 n2 n3 = 1 → nrdB m0 m1 m2 m3 n0 n1 n2 n3 = 0 →
        ¬ (m0 = 1 ∧ n0 = 0) := by
  decide

/-- **(C2)** In integer coordinates: a norm-one element of `O` has reduced trace
`x_e = m₀ + n₀ φ` with `x_e ≢ 1 (mod 2)`. -/
theorem trace_ne_one_mod_two (m0 m1 m2 m3 n0 n1 n2 n3 : ℤ)
    (hA : nrdA m0 m1 m2 m3 n0 n1 n2 n3 = 1) (hB : nrdB m0 m1 m2 m3 n0 n1 n2 n3 = 0) :
    ¬ ((m0 : ZMod 2) = 1 ∧ (n0 : ZMod 2) = 0) := by
  have hA' : nrdA (m0 : ZMod 2) m1 m2 m3 n0 n1 n2 n3 = 1 := by
    have := congrArg (Int.cast : ℤ → ZMod 2) hA
    simpa [nrdA] using this
  have hB' : nrdB (m0 : ZMod 2) m1 m2 m3 n0 n1 n2 n3 = 0 := by
    have := congrArg (Int.cast : ℤ → ZMod 2) hB
    simpa [nrdB] using this
  exact trace_ne_one_mod_two_zmod _ _ _ _ _ _ _ _ hA' hB'

/-! ### (S) The two smallest admissible traces -/

/-- **(S)** Let `φ = (1 + √5)/2`, `t = m + nφ`, `t' = m + n(1 − φ)`. If `t > 2`, `|t'| < 2`,
`5 ∣ n` and `m ≡ ±2 (mod 5)`, then `t = 2 + 5φ`, or `t = 3 + 5φ`, or `t > 20`. -/
theorem systole_trace_min (m n : ℤ) (hn : 5 ∣ n) (hm : m % 5 = 2 ∨ m % 5 = 3)
    (ht : 2 < (m : ℝ) + n * ((1 + √5) / 2))
    (ht'lo : -2 < (m : ℝ) + n * (1 - (1 + √5) / 2))
    (ht'hi : (m : ℝ) + n * (1 - (1 + √5) / 2) < 2) :
    (m = 2 ∧ n = 5) ∨ (m = 3 ∧ n = 5) ∨ 20 < (m : ℝ) + n * ((1 + √5) / 2) := by
  have h5 : (√5) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 ≤ √5 := Real.sqrt_nonneg 5
  have hslo : (2.236 : ℝ) < √5 := by nlinarith
  have hshi : √5 < (2.2361 : ℝ) := by nlinarith
  -- t - t' = n √5 > 0, so n > 0, so n ≥ 5
  have hnpos : (0 : ℝ) < n := by nlinarith
  have hn5 : (5 : ℤ) ≤ n := by
    obtain ⟨k, rfl⟩ := hn
    have : (0 : ℤ) < 5 * k := by exact_mod_cast hnpos
    omega
  rcases eq_or_lt_of_le hn5 with h | h
  · subst h
    have hmlo : (1 : ℝ) < m := by push_cast at *; nlinarith
    have hmhi : (m : ℝ) < 6 := by push_cast at *; nlinarith
    have : (1 : ℤ) < m := by exact_mod_cast hmlo
    have : m < (6 : ℤ) := by exact_mod_cast hmhi
    rcases hm with hm | hm
    · left; constructor <;> omega
    · right; left; constructor <;> omega
  · right; right
    have hn10 : (10 : ℤ) ≤ n := by
      obtain ⟨k, rfl⟩ := hn
      omega
    have : (10 : ℝ) ≤ n := by exact_mod_cast hn10
    nlinarith

end QOU.BringLengthSpectrum
