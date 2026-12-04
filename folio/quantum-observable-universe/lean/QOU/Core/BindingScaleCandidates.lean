import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
import QOU.Core.QStep

/-!
# The binding scale candidates: the algebraic half

Algebraic half of `QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates` (per-theorem
strangler, shard S1-nuclear). Same namespace, so every old name still resolves.

Base ring (§7c): a commutative ring `R`. Every division of the field statement is a
multiplication by `Ring.inverse`, and every `x ≠ 0` hypothesis is `IsUnit x`. Over a field
`Ring.inverse = (·)⁻¹` (`Ring.inverse_eq_inv'`), so the field statements are the special case.

## What is proved

**The scale candidates are identities in the substrate constants.**
`E₀ = m·c_q²·ℏ_q` (`E0_eq_planck`), `1 − ℏ_q² = (2q−1)/q²` (`one_sub_hbarQ_sq`), the
tower-summed scale `E₀^full = m·q / ((q−1)(2q−1))` (`E0full_closed`) and the ratio of the two
derived forms `q²/(2q−1)` (`E0full_div_E0`), independent of the anchor `m`.

**The bond-level factors already live inside `S`.** `b_pp · b_nn = 1/[2]_q²`
(`fPP_mul_fNN`), `b_pp = q²/[2]_q`, `b_nn = q⁻²/[2]_q`. So `[2]_q`, `z_D` and `1/(q²+1)` are
bond-factor content, not scale candidates.

**Rescaling cannot touch the residual's `(Z,N)`-dependence** (`residual_ratio_scale_invariant`,
`candidate_ratio_indep_of_anchor`).

The tower sum `Σ_N ℏ_q^{2N}`, the bond energies `−ln b` and the fitted geometric-mean scale stay
in the transcendental file.
-/

namespace QOU.Hecke.BindingScaleCandidates

/-! ## Unit bookkeeping for `Ring.inverse` -/

section Inverse

variable {R : Type*} [CommRing R]

theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have hu : IsUnit a := isUnit_of_mul_eq_one a b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = (Ring.inverse a * a) * b := by ring
    _ = b := by rw [Ring.inverse_mul_cancel a hu, one_mul]

theorem inverse_mul_of_isUnit {a b : R} (ha : IsUnit a) (hb : IsUnit b) :
    Ring.inverse (a * b) = Ring.inverse a * Ring.inverse b := by
  apply inverse_eq_of_mul_eq_one
  have e1 := Ring.mul_inverse_cancel a ha
  have e2 := Ring.mul_inverse_cancel b hb
  linear_combination (b * Ring.inverse b) * e1 + e2

theorem inverse_inverse_of_isUnit {a : R} (ha : IsUnit a) : Ring.inverse (Ring.inverse a) = a := by
  apply inverse_eq_of_mul_eq_one
  rw [mul_comm]; exact Ring.mul_inverse_cancel a ha

end Inverse

/-! ## §1. The scale candidates as identities in the substrate constants -/

section Generic

variable {R : Type*} [CommRing R]

/-- `c_q = 1/(q−1)`, the substrate speed of information (`rem:energy-scale-planck`). -/
noncomputable def cQ (q : R) : R := Ring.inverse (q - 1)

/-- `ℏ_q = 1 − q⁻¹`, the substrate Planck parameter (`qou-6bla`). -/
noncomputable def hbarQ (q : R) : R := QOU.Core.QStep.stepBwd (Ring.inverse q)

/-- Quantum integer `[2]_q = q + q⁻¹`. -/
noncomputable def quantumTwo (q : R) : R := q + Ring.inverse q

/-- Markov parameter, convention D: `z_D = q³/(q²+1)`. -/
noncomputable def markovZ (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Hecke skein parameter `h = q − q⁻¹`. -/
noncomputable def heckeH (q : R) : R := QOU.Core.QStep.stepTwo q (Ring.inverse q)

/-- p–p interface factor `b_pp = z_D` (a positive crossing is one Markov reduction). -/
noncomputable def fPP (q : R) : R := markovZ q

/-- n–n interface factor `b_nn = 1/(q³+q)` (the closed form of
`qbeta_bond_factors_derived_probe.py`). -/
noncomputable def fNN (q : R) : R := Ring.inverse (q ^ 3 + q)

/-- The single-tick scale `E₀ = m / (q(q−1))`. -/
noncomputable def E0 (m q : R) : R := m * Ring.inverse (q * (q - 1))

/-- The tower-summed scale `E₀^full = E₀ / (1 − ℏ_q²)` (owner ruling 2026-09-05). -/
noncomputable def E0full (m q : R) : R := E0 m q * Ring.inverse (1 - hbarQ q ^ 2)

/-- `q³ + q = q (q² + 1)` is a unit when `q` and `q² + 1` are. -/
theorem isUnit_cube_add (q : R) (hq : IsUnit q) (h21 : IsUnit (q ^ 2 + 1)) :
    IsUnit (q ^ 3 + q) := by
  have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
  rw [this]; exact hq.mul h21

/-- `E₀ = m·c_q²·ℏ_q`: the closed form of `rem:energy-scale-planck` is the
Planck-unit product, identically in `q`. -/
theorem E0_eq_planck (m q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    E0 m q = m * cQ q ^ 2 * hbarQ q := by
  unfold E0 cQ hbarQ QOU.Core.QStep.stepBwd
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q - 1) hq1
  have e3 := Ring.mul_inverse_cancel (q * (q - 1)) (hq.mul hq1)
  · linear_combination (m*(q^2*Ring.inverse q*Ring.inverse (q - 1)^2*Ring.inverse (q * (q - 1))
      - q*Ring.inverse q*Ring.inverse (q - 1)^2*Ring.inverse (q * (q - 1))
      - Ring.inverse q*Ring.inverse (q - 1)^2
      + Ring.inverse (q - 1)^2 - Ring.inverse (q * (q - 1)))) * e1
      + (q*m*Ring.inverse q*(q*Ring.inverse (q - 1) - Ring.inverse (q - 1)
      + 1)*(q^2*Ring.inverse q*Ring.inverse (q - 1)^2*Ring.inverse (q * (q - 1))
      - q^2*Ring.inverse (q - 1)^2*Ring.inverse (q * (q - 1)) - q*Ring.inverse q*Ring.inverse (q
      - 1)^2*Ring.inverse (q * (q - 1))
      + q*Ring.inverse (q - 1)^2*Ring.inverse (q * (q - 1)) - Ring.inverse q*Ring.inverse (q
      - 1)^2 + Ring.inverse (q - 1)^2 - Ring.inverse (q * (q - 1)))) * e2
      + (-q*m*Ring.inverse q*Ring.inverse (q - 1)^4*(q - 1)^2*(Ring.inverse q - 1)) * e3

/-- `1 − ℏ_q² = (2q − 1)/q²`. -/
theorem one_sub_hbarQ_sq (q : R) (hq : IsUnit q) :
    1 - hbarQ q ^ 2 = (2 * q - 1) * Ring.inverse q ^ 2 := by
  unfold hbarQ QOU.Core.QStep.stepBwd
  have e1 := Ring.mul_inverse_cancel q hq
  · linear_combination (-2*Ring.inverse q) * e1

/-- The tower-summed scale in closed form: `E₀^full = m·q / ((q−1)(2q−1))`, when `2q − 1` is a
unit (over a field: `2q − 1 ≠ 0`, i.e. `ℏ_q² ≠ 1`). -/
theorem E0full_closed (m q : R) (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (h2 : IsUnit (2 * q - 1)) :
    E0full m q = m * q * Ring.inverse ((q - 1) * (2 * q - 1)) := by
  unfold E0full E0
  rw [one_sub_hbarQ_sq q hq]
  have hu : IsUnit ((2 * q - 1) * Ring.inverse q ^ 2) :=
    h2.mul (hq.ringInverse.pow 2)
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q - 1) hq1
  have e3 := Ring.mul_inverse_cancel (q * (q - 1)) (hq.mul hq1)
  have e4 := Ring.mul_inverse_cancel ((2 * q - 1) * Ring.inverse q ^ 2) hu
  have e5 := Ring.mul_inverse_cancel ((q - 1) * (2 * q - 1)) (hq1.mul h2)
  have e6 := Ring.mul_inverse_cancel (2 * q - 1) h2
  · linear_combination (-m*Ring.inverse (q * (q - 1))*Ring.inverse ((2 * q
      - 1) * Ring.inverse q ^ 2)*Ring.inverse ((q - 1) * (2 * q - 1))*(q - 1)*(2*q
      - 1)*(q*Ring.inverse q + 1)) * e1
      + (m*(2*q^2*Ring.inverse (q * (q - 1))*Ring.inverse ((2 * q
      - 1) * Ring.inverse q ^ 2)*Ring.inverse ((q - 1) * (2 * q - 1)) - 3*q*Ring.inverse (q * (q
      - 1))*Ring.inverse ((2 * q - 1) * Ring.inverse q ^ 2)*Ring.inverse ((q - 1) * (2 * q - 1))
      + q*Ring.inverse ((q - 1) * (2 * q - 1))
      + Ring.inverse (q * (q - 1))*Ring.inverse ((2 * q
      - 1) * Ring.inverse q ^ 2)*Ring.inverse ((q - 1) * (2 * q - 1)) - Ring.inverse (q * (q
      - 1))*Ring.inverse ((2 * q - 1) * Ring.inverse q ^ 2))) * e3
      + (q*m*Ring.inverse (q * (q - 1))*(q - 1)*(2*q^2*Ring.inverse (q * (q
      - 1))*Ring.inverse ((2 * q - 1) * Ring.inverse q ^ 2)*Ring.inverse ((q - 1) * (2 * q - 1))
      - 3*q*Ring.inverse (q * (q - 1))*Ring.inverse ((2 * q
      - 1) * Ring.inverse q ^ 2)*Ring.inverse ((q - 1) * (2 * q - 1))
      + q*Ring.inverse ((q - 1) * (2 * q - 1))
      + Ring.inverse (q * (q - 1))*Ring.inverse ((2 * q
      - 1) * Ring.inverse q ^ 2)*Ring.inverse ((q - 1) * (2 * q - 1)) - Ring.inverse (q * (q
      - 1))*Ring.inverse ((2 * q - 1) * Ring.inverse q ^ 2))) * e4
      + (-q*m*Ring.inverse q^2*Ring.inverse (q * (q - 1))^2*Ring.inverse ((2 * q
      - 1) * Ring.inverse q ^ 2)^2*(q - 1)*(2*q - 1)) * e5

/-- The ratio of the two derived forms is `q²/(2q−1)`: it does not see the anchor `m` at all.
At the proton pin this is the `1.00991` of `qou-qkbp`. -/
theorem E0full_div_E0 (m q : R) (hm : IsUnit m) (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (h2 : IsUnit (2 * q - 1)) :
    E0full m q * Ring.inverse (E0 m q) = q ^ 2 * Ring.inverse (2 * q - 1) := by
  rw [E0full_closed m q hq hq1 h2]
  unfold E0
  have hE : IsUnit (m * Ring.inverse (q * (q - 1))) :=
    hm.mul (hq.mul hq1).ringInverse
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q - 1) hq1
  have e3 := Ring.mul_inverse_cancel (q * (q - 1)) (hq.mul hq1)
  have e4 := Ring.mul_inverse_cancel (m * Ring.inverse (q * (q - 1))) hE
  have e5 := Ring.mul_inverse_cancel ((q - 1) * (2 * q - 1)) (hq1.mul h2)
  have e6 := Ring.mul_inverse_cancel (2 * q - 1) h2
  have e7 := Ring.mul_inverse_cancel m hm
  · linear_combination (-q*m*Ring.inverse (m * Ring.inverse (q * (q - 1)))*Ring.inverse ((q
      - 1) * (2 * q - 1))*Ring.inverse (2 * q - 1)*(2*q - 1)) * e3
      + (q*(2*q*m*Ring.inverse (m * Ring.inverse (q * (q - 1)))*Ring.inverse ((q - 1) * (2 * q
      - 1))*Ring.inverse (2 * q - 1)
      + q*Ring.inverse (2 * q - 1) - m*Ring.inverse (m * Ring.inverse (q * (q
      - 1)))*Ring.inverse ((q - 1) * (2 * q - 1))*Ring.inverse (2 * q - 1)
      - m*Ring.inverse (m * Ring.inverse (q * (q - 1)))*Ring.inverse ((q - 1) * (2 * q
      - 1)))) * e4
      + (q*m*Ring.inverse (q * (q - 1))*Ring.inverse (m * Ring.inverse (q * (q
      - 1)))*(2*q*m*Ring.inverse (m * Ring.inverse (q * (q - 1)))*Ring.inverse ((q - 1) * (2 * q
      - 1))*Ring.inverse (2 * q - 1)
      + q*Ring.inverse (2 * q - 1) - m*Ring.inverse (m * Ring.inverse (q * (q
      - 1)))*Ring.inverse ((q - 1) * (2 * q - 1))*Ring.inverse (2 * q - 1)
      - m*Ring.inverse (m * Ring.inverse (q * (q - 1)))*Ring.inverse ((q - 1) * (2 * q
      - 1)))) * e5
      + (-q*m^2*Ring.inverse (q * (q - 1))*Ring.inverse (m * Ring.inverse (q * (q
      - 1)))^2*Ring.inverse ((q - 1) * (2 * q - 1))^2*(q - 1)*(2*q - 1)) * e6

/-- The n–n factor is the Markov parameter minus the skein parameter, `z_D − h`: the form
`QOU.Hecke.ClosedFormInterfaceFactors.fNN` carries in the square-root variable. -/
theorem fNN_eq_markovZ_sub_heckeH (q : R) (hq : IsUnit q) (h21 : IsUnit (q ^ 2 + 1)) :
    fNN q = markovZ q - heckeH q := by
  unfold fNN markovZ heckeH QOU.Core.QStep.stepTwo
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q ^ 2 + 1) h21
  have e3 := Ring.mul_inverse_cancel (q ^ 3 + q) (isUnit_cube_add q hq h21)
  · linear_combination (-q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3
      + q) - 2*q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3 + q)
      + q^3*Ring.inverse (q ^ 2 + 1) - q*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 3 + q) - q + Ring.inverse q - Ring.inverse (q ^ 3 + q)) * e1
      + (-q*Ring.inverse q*(q^6*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3 + q)
      + q^4*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3 + q) - q^3*Ring.inverse (q ^ 2 + 1)
      + q - Ring.inverse q + Ring.inverse (q ^ 3 + q))) * e2
      + (q*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*(q^2 + 1)*(q^3*Ring.inverse (q ^ 2 + 1) - q
      + Ring.inverse q)) * e3

end Generic

/-! ## §2. The bond-level factors are inside `S`, not candidates for `E` -/

section BondLevel

variable {R : Type*} [CommRing R]

/-- `[2]_q` is a unit when `q` and `q² + 1` are: `[2]_q = (q² + 1) q⁻¹`. -/
theorem isUnit_quantumTwo (q : R) (hq : IsUnit q) (h21 : IsUnit (q ^ 2 + 1)) :
    IsUnit (quantumTwo q) := by
  have e1 := Ring.mul_inverse_cancel q hq
  have : quantumTwo q = (q ^ 2 + 1) * Ring.inverse q := by
    unfold quantumTwo
    linear_combination (-q) * e1
  rw [this]; exact h21.mul hq.ringInverse

/-- `b_pp · b_nn = 1/[2]_q²`, identically in `q`. The geometric mean of the two pure-crossing
bonds is the inverse loop value (`qou-xf14`). -/
theorem fPP_mul_fNN (q : R) (hq : IsUnit q) (h21 : IsUnit (q ^ 2 + 1)) :
    fPP q * fNN q = Ring.inverse (quantumTwo q) ^ 2 := by
  have e4 := Ring.mul_inverse_cancel (quantumTwo q) (isUnit_quantumTwo q hq h21)
  unfold fPP fNN markovZ quantumTwo at *
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q ^ 2 + 1) h21
  have e3 := Ring.mul_inverse_cancel (q ^ 3 + q) (isUnit_cube_add q hq h21)
  · linear_combination (-(q*Ring.inverse (q + Ring.inverse q) + Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1)*(q^5*Ring.inverse (q + Ring.inverse q)^2*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 3 + q) + 2*q^3*Ring.inverse (q
      + Ring.inverse q)^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3 + q)
      + q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3 + q) + q*Ring.inverse (q
      + Ring.inverse q)^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 3 + q) - Ring.inverse (q
      + Ring.inverse q)^2)) * e4 + (q*Ring.inverse (q + Ring.inverse q)^2*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 3 + q)*(2*q^2 + q*Ring.inverse q + 1)) * e1 + (Ring.inverse (q
      + Ring.inverse q)^4*(q + Ring.inverse q)^2) * e2 + (Ring.inverse (q
      + Ring.inverse q)^4*Ring.inverse (q ^ 2 + 1)*(q + Ring.inverse q)^2*(q^2 + 1)) * e3

/-- `b_pp = q² / [2]_q`. -/
theorem fPP_eq_sq_div_quantumTwo (q : R) (hq : IsUnit q) (h21 : IsUnit (q ^ 2 + 1)) :
    fPP q = q ^ 2 * Ring.inverse (quantumTwo q) := by
  have e4 := Ring.mul_inverse_cancel (quantumTwo q) (isUnit_quantumTwo q hq h21)
  unfold fPP markovZ quantumTwo at *
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q ^ 2 + 1) h21
  · linear_combination (-q^2*(q^2*Ring.inverse (q + Ring.inverse q)*Ring.inverse (q ^ 2 + 1)
      + q*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q + Ring.inverse q)*Ring.inverse (q ^ 2
      + 1) - Ring.inverse (q + Ring.inverse q))) * e4 + (q^2*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 2 + 1)) * e1 + (q^2*Ring.inverse (q
      + Ring.inverse q)^2*(q + Ring.inverse q)) * e2

/-- `b_nn = q⁻² / [2]_q`. -/
theorem fNN_eq_inv_sq_div_quantumTwo (q : R) (hq : IsUnit q) (h21 : IsUnit (q ^ 2 + 1)) :
    fNN q = Ring.inverse q ^ 2 * Ring.inverse (quantumTwo q) := by
  have e4 := Ring.mul_inverse_cancel (quantumTwo q) (isUnit_quantumTwo q hq h21)
  unfold fNN quantumTwo at *
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q ^ 2 + 1) h21
  have e3 := Ring.mul_inverse_cancel (q ^ 3 + q) (isUnit_cube_add q hq h21)
  · linear_combination (-q^3*Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) - q*Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) + Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q) - Ring.inverse (q ^ 3 + q)) * e4 + (-Ring.inverse (q
      + Ring.inverse q)*(q^5*Ring.inverse q^3*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) + q^4*Ring.inverse q^4*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) + q^4*Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) + 2*q^3*Ring.inverse q^3*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) + q^2*Ring.inverse q^4*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) - q^2*Ring.inverse q^3*Ring.inverse (q
      + Ring.inverse q) + q^2*Ring.inverse q^2*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 3 + q) + q^2*Ring.inverse q*Ring.inverse (q ^ 3
      + q) - q*Ring.inverse q^4*Ring.inverse (q + Ring.inverse q)
      + q*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)*Ring.inverse (q ^ 3
      + q) - q*Ring.inverse q^2*Ring.inverse (q + Ring.inverse q) + q*Ring.inverse (q ^ 3
      + q) - Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)
      + Ring.inverse q*Ring.inverse (q ^ 3 + q))) * e1 + (q^2*Ring.inverse q^4*Ring.inverse (q
      + Ring.inverse q)^2*(q + Ring.inverse q)) * e3

end BondLevel

/-! ## §3. The sum-of-squares split behind a fitted "best scale" -/

section BestScale

open Finset

variable {ι K : Type*} [CommRing K]

/-- **Sum-of-squares decomposition.** If `n · μ = Σ a_i` (`n = #s`, `μ` the sample mean),
then for any `x`, `Σ (a_i − x)² = Σ (a_i − μ)² + n·(x − μ)²`. -/
theorem sum_sq_sub_decomp_of_card_mul (s : Finset ι) (a : ι → K) (μ x : K)
    (hμ : ∑ i ∈ s, a i = s.card * μ) :
    ∑ i ∈ s, (a i - x) ^ 2 = ∑ i ∈ s, (a i - μ) ^ 2 + s.card * (x - μ) ^ 2 := by
  have e1 : ∀ i, (a i - x) ^ 2 = (a i - μ) ^ 2 + 2 * (μ - x) * a i + (x ^ 2 - μ ^ 2) := by
    intro i; ring
  simp_rw [e1]
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    Finset.sum_const, nsmul_eq_mul, hμ]
  ring

/-- The sample mean minimises the sum of squared deviations. -/
theorem mean_minimises_of_card_mul [LinearOrder K] [IsStrictOrderedRing K] (s : Finset ι)
    (a : ι → K) (μ x : K) (hμ : ∑ i ∈ s, a i = s.card * μ) :
    ∑ i ∈ s, (a i - μ) ^ 2 ≤ ∑ i ∈ s, (a i - x) ^ 2 := by
  rw [sum_sq_sub_decomp_of_card_mul s a μ x hμ]
  have h0 : (0 : K) ≤ s.card := by exact_mod_cast Nat.zero_le _
  have : (0 : K) ≤ s.card * (x - μ) ^ 2 := mul_nonneg h0 (sq_nonneg _)
  linarith

/-- Sample mean of `a` over `s`, `(Σ a_i) · #s⁻¹`. -/
noncomputable def mean (s : Finset ι) (a : ι → K) : K := (∑ i ∈ s, a i) * Ring.inverse (s.card : K)

theorem sum_eq_card_mul_mean (s : Finset ι) (hn : IsUnit (s.card : K)) (a : ι → K) :
    ∑ i ∈ s, a i = s.card * mean s a := by
  unfold mean
  have e := Ring.mul_inverse_cancel (s.card : K) hn
  linear_combination (-(∑ i ∈ s, a i)) * e

/-- **Sum-of-squares decomposition.** For any `x`,
`Σ (a_i − x)² = Σ (a_i − μ)² + n·(x − μ)²` with `μ` the sample mean (`n = #s` a unit). -/
theorem sum_sq_sub_decomp (s : Finset ι) (hn : IsUnit (s.card : K)) (a : ι → K) (x : K) :
    ∑ i ∈ s, (a i - x) ^ 2
      = ∑ i ∈ s, (a i - mean s a) ^ 2 + s.card * (x - mean s a) ^ 2 :=
  sum_sq_sub_decomp_of_card_mul s a _ x (sum_eq_card_mul_mean s hn a)

/-- The sample mean minimises the sum of squared deviations. -/
theorem mean_minimises [LinearOrder K] [IsStrictOrderedRing K] (s : Finset ι)
    (hn : IsUnit (s.card : K)) (a : ι → K) (x : K) :
    ∑ i ∈ s, (a i - mean s a) ^ 2 ≤ ∑ i ∈ s, (a i - x) ^ 2 :=
  mean_minimises_of_card_mul s a _ x (sum_eq_card_mul_mean s hn a)

/-- **Constant-plus-shape split of the log-residual.** With `a_i = ln r_i`,
`Σ a_i² = n·μ² + Σ (a_i − μ)²`: the first term is everything a scale can absorb,
the second is what it cannot. This is what the probe's "shape share" measures. -/
theorem sum_sq_eq_const_add_shape (s : Finset ι) (hn : IsUnit (s.card : K)) (a : ι → K) :
    ∑ i ∈ s, (a i) ^ 2 = s.card * (mean s a) ^ 2 + ∑ i ∈ s, (a i - mean s a) ^ 2 := by
  have h := sum_sq_sub_decomp s hn a 0
  simp only [sub_zero, zero_sub, neg_sq] at h
  rw [h]; ring

end BestScale

/-! ## §4. Rescaling cannot touch the residual's `(Z,N)`-dependence -/

section Separation

variable {R : Type*} [CommRing R]

/-- The ratio of the residuals `B/(E·S)` at two nuclides is the same at every scale `E`.
Whatever varies across the chart is not a scale defect. -/
theorem residual_ratio_scale_invariant (Bx By Sx Sy E E' : R)
    (hE : IsUnit E) (hE' : IsUnit E') (hSx : IsUnit Sx) (hSy : IsUnit Sy) (hBy : IsUnit By) :
    Bx * Ring.inverse (E * Sx) * Ring.inverse (By * Ring.inverse (E * Sy))
      = Bx * Ring.inverse (E' * Sx) * Ring.inverse (By * Ring.inverse (E' * Sy)) := by
  rw [inverse_mul_of_isUnit hBy (hE.mul hSy).ringInverse,
    inverse_mul_of_isUnit hBy (hE'.mul hSy).ringInverse,
    inverse_inverse_of_isUnit (hE.mul hSy), inverse_inverse_of_isUnit (hE'.mul hSy),
    inverse_mul_of_isUnit hE hSx, inverse_mul_of_isUnit hE' hSx]
  have e1 := Ring.mul_inverse_cancel E hE
  have e2 := Ring.mul_inverse_cancel E' hE'
  · linear_combination (Bx*Sy*Ring.inverse Sx*Ring.inverse By*(E*E'*Ring.inverse E*
      Ring.inverse E' - E*Ring.inverse E + E'*Ring.inverse E')) * e1
      + (-E^2*Bx*Sy*Ring.inverse E^2*Ring.inverse Sx*Ring.inverse By) * e2

/-- Every candidate scale has the shape `m · f(q)` with one dimensionful anchor `m`, so the
ratio of two candidates is a pure function of `q`. A measurement of `m` alone cannot separate
them. -/
theorem candidate_ratio_indep_of_anchor (m f g : R) (hm : IsUnit m) (hg : IsUnit g) :
    (m * f) * Ring.inverse (m * g) = f * Ring.inverse g := by
  have e1 := Ring.mul_inverse_cancel m hm
  have e2 := Ring.mul_inverse_cancel (m * g) (hm.mul hg)
  have e3 := Ring.mul_inverse_cancel g hg
  · linear_combination (f*(m*g*Ring.inverse (m * g)*Ring.inverse g - m*Ring.inverse (m * g)
      + Ring.inverse g)) * e2 + (-m^2*g*f*Ring.inverse (m * g)^2) * e3

end Separation

end QOU.Hecke.BindingScaleCandidates
