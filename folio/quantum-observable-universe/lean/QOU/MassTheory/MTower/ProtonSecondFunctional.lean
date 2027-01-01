/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MassTheory.MTower.ProtonTowerPoleOrder
import Mathlib.RingTheory.Derivation.Basic

/-!
# Where a double pole can come from, and the proton identity as a second mass functional

Bean `qou-kpja` (gap 2). `ProtonTowerPoleOrder.identity_ne_tower_mass` shows that the proton
identity `m_p/m_e = 2 Vol(4₁) F_Bor/ħ_q² − 12` has a double pole at `q = 1` while a ruled-tower
rest mass has at most a simple one. This file asks which structures can carry `1/ħ_q²`, and states
the identity's relation to the tower.

**1. Pointed words (the resolvent squared).** With `ρ = q⁻¹`, `1 − ρ = ħ_q`, the raising-word
resolvent is `Σ_n ρⁿ = 1/ħ_q` (a simple pole), and the words with one marked position give
`Σ_n (n + 1) ρⁿ = 1/ħ_q²` (`pointed_words_sum`, finite form with its exact remainder). In the
jet of `FilteredLocality.jet_pow` a departure carries the factor `ħ`; a double pole needs one
departure counted with weight `1` instead of `ħ`. Equivalently `(1 − q ∂_q)(1/ħ_q) = 1/ħ_q²`
(`euler_inv_hbar`, ring form), which uses only `q⁻¹ + ħ_q = 1` (`FilteredLocality.weights_sum_one`).

**2. ħ-derivative (the Kashaev energy reading, already proved for `4₁` in
`KashaevCarrierFacts.tendsto_hbar_derivative_kashaev`).** For `S(ħ) = a/ħ + δ log ħ + b + c ħ`,
`−S' = a/ħ² − δ/ħ − c` (`neg_deriv_expansion`): the constant `b` of `S` (a vacuum subtraction)
never reaches the mass; the mass's constant is `−c`, the next coefficient.

**3. Paired (Frobenius / product) class.** A product of two ruled-tower rest masses over `m_e` has
pole order at most two (`paired_mass_le`, `tower_paired_mass_le`). It can carry a double pole, but
near `q = 1` the identity exceeds even this bound whenever `Vol(4₁) ≥ 2`
(`identity_exceeds_paired_bound`, `identity_ne_paired_tower_mass`); `Vol(4₁) = 2.0299…` is a
mathematical constant, carried here as a hypothesis `2 ≤ v`, never a measured value.

**4. Relation to the tower (`identity_split`).** The identity is `P₂ + P₀` with
`P₂ = 2 v F m_e/ħ_q²` and `P₀ = −12 m_e`. `P₂` is neither a tower nor a paired-tower rest mass
near `q = 1`; `|P₀| = 12 m_e` is inside the ruled tower bound on `1 < q ≤ 23/20` (which contains
both pins), so its size is tower-admissible, though no word is known to supply it (audit T1b).

§1–2 over any commutative ring (a derivation for §2), §3–4 over a generic strict ordered
commutative ring. No field operations, no fractions, no measured value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ProtonSecondFunctional

open QOU.MassTheory.MTower.ProtonTowerBound QOU.MTower.ColourTailBound Finset

/-! ## 1. Pointed words -/

/-- **Pointed words.** `(1 − ρ)² Σ_{n<N} (n + 1) ρⁿ = 1 − (N + 1) ρᴺ + N ρᴺ⁺¹`: with
`1 − ρ = ħ_q` the sum over raising words with one marked position is `1/ħ_q²` up to an explicit
remainder. Any commutative ring. -/
theorem pointed_words_sum {R : Type*} [CommRing R] (ρ : R) (N : ℕ) :
    (1 - ρ) ^ 2 * ∑ n ∈ range N, ((n : R) + 1) * ρ ^ n =
      1 - ((N : R) + 1) * ρ ^ N + (N : R) * ρ ^ (N + 1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, mul_add, ih]
    push_cast
    ring

/-- **Euler form (ring form).** With `w (q − 1) = 1`, `G = q w = 1/ħ_q` and its derivative
`G' = (1·(q − 1) − q·1) w² = −w²` (quotient rule for `q/(q − 1)`):
`G − q G' = G²`, i.e. `(1 − q ∂_q)(1/ħ_q) = 1/ħ_q²`. -/
theorem euler_inv_hbar {R : Type*} [CommRing R] {q w : R} (hw : w * (q - 1) = 1) :
    q * w - q * ((1 * (q - 1) - q * 1) * w ^ 2) = (q * w) ^ 2 := by
  linear_combination (-(q * w)) * hw

/-! ## 2. ħ-derivative: a vacuum constant is invisible -/

/-- Over any commutative ring with a derivation `D` (`D ħ = 1`, `ħ ħ⁻¹ = 1`, `ħ D L = 1` for the
logarithm `L`, constants `a δ b c` killed by `D`): for `S = a ħ⁻¹ + δ L + b + c ħ`,
`−D S = a ħ⁻² − δ ħ⁻¹ − c`. The constant `b` does not appear: an ħ-independent vacuum
subtraction in `S` contributes nothing to the derivative mass. -/
theorem neg_deriv_expansion {R : Type*} [CommRing R] (D : Derivation ℤ R R)
    {x xi L a δ b c : R} (hx : x * xi = 1) (hDx : D x = 1) (hL : x * D L = 1)
    (ha : D a = 0) (hδ : D δ = 0) (hb : D b = 0) (hc : D c = 0) :
    -D (a * xi + δ * L + b + c * x) = a * xi ^ 2 - δ * xi - c := by
  have h1 : D (x * xi) = 0 := by rw [hx]; exact D.map_one_eq_zero
  rw [D.leibniz, hDx, smul_eq_mul, smul_eq_mul] at h1
  have hDxi : D xi = -xi ^ 2 := by linear_combination xi * h1 - D xi * hx
  have hDL : D L = xi := by linear_combination xi * hL - D L * hx
  simp only [map_add, D.leibniz, smul_eq_mul, ha, hδ, hb, hc, hDxi, hDL, hDx]
  ring

/-! ## 3. The paired class -/

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Paired bound.** If `m₁ Q ≤ m_e B`, `m₂ Q ≤ m_e B` (`m_i ≥ 0`, `Q ≥ 0`) and
`m m_e = m₁ m₂`, then `m Q² ≤ m_e B²`: a product of two simple-pole masses has pole order at
most two. -/
theorem paired_mass_le {Q B me m₁ m₂ m : K} (hme : 0 < me) (h1 : m₁ * Q ≤ me * B)
    (h2 : m₂ * Q ≤ me * B) (h10 : 0 ≤ m₁) (h20 : 0 ≤ m₂) (hQ : 0 ≤ Q) (hm : m * me = m₁ * m₂) :
    m * Q ^ 2 ≤ me * B ^ 2 := by
  have hB : 0 ≤ me * B := le_trans (mul_nonneg h10 hQ) h1
  have h := mul_le_mul h1 h2 (mul_nonneg h20 hQ) hB
  have e : m₁ * Q * (m₂ * Q) = me * (m * Q ^ 2) := by rw [← mul_assoc]; linear_combination (-Q ^ 2) * hm
  have e2 : me * B * (me * B) = me * (me * B ^ 2) := by ring
  rw [e, e2] at h
  exact le_of_mul_le_mul_left h hme

/-- **Paired tower masses.** Two ruled-tower rest masses `m_i = U·|M_i|` give a paired mass
`m = m₁ m₂/m_e` with `m (q²(q² − 1))² ≤ m_e (([2]² − 1)(q⁴ + 1))²`. -/
theorem tower_paired_mass_le {q C U me m m₁ m₂ : K} (hq : 1 < q) (hu : IsUnit q)
    (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1)) (hC1 : C ≤ 1) (hme : 0 < me)
    (s s' : ℕ → K) (hlo : ∀ k, -C ≤ s k) (hhi : ∀ k, s k ≤ 0) (hlo' : ∀ k, -C ≤ s' k)
    (hhi' : ∀ k, s' k ≤ 0) (n n' : ℕ) (hU0 : 0 ≤ U)
    (hU : U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1))
    (h1 : m₁ = U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)|)
    (h2 : m₂ = U * |∑ k ∈ range n', tau q (k + 1) * s' (k + 1)|) (hpair : m * me = m₁ * m₂) :
    m * (q ^ 2 * (q ^ 2 - 1)) ^ 2 ≤ me * (((q + Ring.inverse q) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 := by
  have b1 := mass_ratio_le hq hu hm hp hC1 s hlo hhi n hU0 hU h1
  have b2 := mass_ratio_le hq hu hm hp hC1 s' hlo' hhi' n' hU0 hU h2
  have hQ : 0 ≤ q ^ 2 * (q ^ 2 - 1) := by
    have : 1 < q ^ 2 := by nlinarith
    exact mul_nonneg (by positivity) (by linarith)
  have h10 : 0 ≤ m₁ := by rw [h1]; exact mul_nonneg hU0 (abs_nonneg _)
  have h20 : 0 ≤ m₂ := by rw [h2]; exact mul_nonneg hU0 (abs_nonneg _)
  exact paired_mass_le hme b1 b2 h10 h20 hQ hpair

/-- `F_Bor ≥ 4` on `1 < q ≤ 21/20` (the same estimate as inside
`ProtonTowerPoleOrder.identity_exceeds_tower_bound`). -/
theorem fBor_ge_four {q qi t : K} (hqi : q * qi = 1) (hq : 1 < q) (hq21 : 20 * q ≤ 21)
    (ht : t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) :
    4 ≤ |t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3 := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hq1 : 0 < q - 1 := by linarith
  have hqi20 : 20 ≤ 21 * qi := by
    have := mul_le_mul_of_nonneg_right hq21 hqi0.le
    linarith [show 20 * q * qi = 20 by linear_combination 20 * hqi]
  have hqi1 : qi < 1 := by
    have := mul_lt_mul_of_pos_right hq hqi0
    linarith
  have hb0 : 0 ≤ 1 - qi := by linarith
  have hh : q - qi = (q - 1) * (1 + qi) := by linear_combination (-1 : K) * hqi
  have hh1 : 10 * (q - qi) ≤ 1 := by
    rw [hh]
    have h1 : (q - 1) * (1 + qi) ≤ (q - 1) * 2 := mul_le_mul_of_nonneg_left (by linarith) hq1.le
    linarith
  have hh0 : 0 ≤ q - qi := by rw [hh]; exact mul_nonneg hq1.le (by linarith)
  set x := (q - qi) ^ 2 with hx
  have hx0 : 0 ≤ x := sq_nonneg _
  have hx1 : 100 * x ≤ 1 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 10 * (q - qi)) hh1 2
    rw [hx]; linarith
  have hx6 : (q - qi) ^ 4 = x ^ 2 := by rw [hx]; ring
  have hx6' : (q - qi) ^ 6 = x ^ 3 := by rw [hx]; ring
  rw [hx6, hx6'] at ht
  have hx2 : 100 * x ^ 2 ≤ x := by
    have := mul_nonneg hx0 (by linarith : (0 : K) ≤ 1 - 100 * x)
    linarith
  have hx3 : 100 * x ^ 3 ≤ x ^ 2 := by
    have := mul_nonneg (sq_nonneg x) (by linarith : (0 : K) ≤ 1 - 100 * x)
    linarith
  have hden : 0 < x + 4 := by linarith
  have ht98 : 49 ≤ 50 * t := by
    by_contra hc
    push_neg at hc
    have : 50 * t * (x + 4) < 49 * (x + 4) := mul_lt_mul_of_pos_right hc hden
    linarith
  have ht0 : 0 ≤ t := by linarith
  rw [abs_of_nonneg ht0]
  have h3 : 3 ≤ q ^ 2 + 1 + qi ^ 2 := by
    have e : q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 3 := by linear_combination 2 * hqi
    rw [e]; linarith [sq_nonneg (q - qi)]
  have h2 : 2 ≤ q + qi := by
    have e : q + qi - 2 = (q - 1) * (1 - qi) := by linear_combination hqi
    have : 0 ≤ (q - 1) * (1 - qi) := mul_nonneg hq1.le hb0
    linarith
  have hqi3 : 4 ≤ 5 * qi ^ 3 := by
    have := pow_le_pow_left₀ (by norm_num : (0 : K) ≤ 20) hqi20 3
    linarith
  have hA : 6 ≤ (q ^ 2 + 1 + qi ^ 2) * (q + qi) := by
    have := mul_le_mul h3 h2 (by norm_num) (by linarith)
    linarith
  have hB := mul_le_mul hA hqi3 (by norm_num) (by linarith)
  have hC := mul_le_mul ht98 hB (by norm_num) (by linarith)
  linarith

/-- Shared neighbourhood facts on `1 < q ≤ 21/20`. -/
theorem nbhd_facts {q qi : K} (hqi : q * qi = 1) (hq : 1 < q) (hq21 : 20 * q ≤ 21) :
    0 ≤ 1 - qi ∧ 1 - qi ≤ q - 1 ∧ 2 ≤ q + qi ∧ 20 * (q + qi) ≤ 41 ∧
      2 * (q - 1) ≤ q ^ 2 * (q ^ 2 - 1) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hq1 : 0 < q - 1 := by linarith
  have hqi1 : qi < 1 := by
    have := mul_lt_mul_of_pos_right hq hqi0
    linarith
  have hb : 1 - qi = (q - 1) * qi := by linear_combination (-1 : K) * hqi
  refine ⟨by linarith, ?_, ?_, by linarith, ?_⟩
  · rw [hb]; have := mul_le_mul_of_nonneg_left hqi1.le hq1.le; linarith
  · have e : q + qi - 2 = (q - 1) * (1 - qi) := by linear_combination hqi
    have : 0 ≤ (q - 1) * (1 - qi) := mul_nonneg hq1.le (by linarith)
    linarith
  · have hQ : q ^ 2 * (q ^ 2 - 1) = q ^ 2 * (q + 1) * (q - 1) := by ring
    have h1 : 1 ≤ q ^ 2 := one_le_pow₀ hq.le
    have hq2 : 2 ≤ q ^ 2 * (q + 1) := by
      have := mul_le_mul h1 (by linarith : (2 : K) ≤ q + 1) (by norm_num) (by linarith)
      linarith
    rw [hQ]; exact mul_le_mul_of_nonneg_right hq2 hq1.le

/-- **The identity exceeds the paired bound near `q = 1`.** For `1 < q ≤ 21/20` and `v ≥ 2`
(`Vol(4₁) = 2.0299…`): `B² ħ_q² < (2 v F − 12 ħ_q²) Q²`, `B = ([2]² − 1)(q⁴ + 1)`,
`Q = q²(q² − 1)`. -/
theorem identity_exceeds_paired_bound {q qi t v : K} (hqi : q * qi = 1) (hq : 1 < q)
    (hq21 : 20 * q ≤ 21) (hv : 2 ≤ v)
    (ht : t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) :
    (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 * (1 - qi) ^ 2 <
      (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) ^ 2 := by
  obtain ⟨hb0, hbq, h2, hs, hqq⟩ := nbhd_facts hqi hq hq21
  have hF := fBor_ge_four hqi hq hq21 ht
  have hq1 : 0 < q - 1 := by linarith
  -- g ≥ 15
  have hbsq : (1 - qi) ^ 2 ≤ (q - 1) ^ 2 := pow_le_pow_left₀ hb0 hbq 2
  have hq1sq : 400 * (q - 1) ^ 2 ≤ 1 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 20 * (q - 1)) (by linarith : 20 * (q - 1) ≤ 1) 2
    linarith
  have hg : 15 ≤ 2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hF (by linarith : (0 : K) ≤ 2 * v)
    linarith
  -- Q² ≥ 4 (q − 1)²
  have hQ2 : 4 * (q - 1) ^ 2 ≤ (q ^ 2 * (q ^ 2 - 1)) ^ 2 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 2 * (q - 1)) hqq 2
    linarith
  -- B ≤ 71/10, B ≥ 0
  have hT2 : 400 * ((q + qi) ^ 2 - 1) ≤ 1281 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 20 * (q + qi)) hs 2
    linarith
  have hT20 : 0 ≤ (q + qi) ^ 2 - 1 := by
    have := pow_le_pow_left₀ (by norm_num : (0 : K) ≤ 2) h2 2
    linarith
  have hq4 : 160000 * (q ^ 4 + 1) ≤ 354481 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 20 * q) hq21 4
    linarith
  have hBle : 10 * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ≤ 71 := by
    have h := mul_le_mul hT2 hq4 (by positivity) (by norm_num)
    have e : 400 * ((q + qi) ^ 2 - 1) * (160000 * (q ^ 4 + 1)) =
        64000000 * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) := by ring
    rw [e] at h
    linarith
  have hB0 : 0 ≤ ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) := mul_nonneg hT20 (by positivity)
  have hB2 : 100 * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 ≤ 5041 := by
    have h := pow_le_pow_left₀ (by positivity) hBle 2
    have e : (10 * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1))) ^ 2 =
        100 * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 := by ring
    rw [e] at h
    linarith
  have hL : 100 * ((((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 * (1 - qi) ^ 2) ≤
      5041 * (q - 1) ^ 2 := by
    have a1 := mul_le_mul_of_nonneg_left hbsq (sq_nonneg (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)))
    have a2 := mul_le_mul_of_nonneg_right hB2 (sq_nonneg (q - 1))
    linarith
  have hR : 60 * (q - 1) ^ 2 ≤
      (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) ^ 2 := by
    have a1 := mul_le_mul hg hQ2 (by positivity) (by linarith)
    linarith
  have hpos : 0 < (q - 1) ^ 2 := by positivity
  linarith

/-- **No-go for the paired class.** Near `q = 1` (`1 < q ≤ 21/20`, `v ≥ 2`) no product of two
ruled-tower rest masses over `m_e` satisfies the proton identity cleared of `ħ_q²`. -/
theorem identity_ne_paired_tower_mass {q qi t v me C U m m₁ m₂ : K} (hqi : q * qi = 1)
    (hq : 1 < q) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1)) (hq21 : 20 * q ≤ 21)
    (hv : 2 ≤ v) (hme : 0 < me)
    (ht : t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6)
    (hC : C ≤ 1) (s s' : ℕ → K) (hlo : ∀ k, -C ≤ s k) (hhi : ∀ k, s k ≤ 0)
    (hlo' : ∀ k, -C ≤ s' k) (hhi' : ∀ k, s' k ≤ 0) (n n' : ℕ) (hU0 : 0 ≤ U)
    (hU : U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1))
    (h1 : m₁ = U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)|)
    (h2 : m₂ = U * |∑ k ∈ range n', tau q (k + 1) * s' (k + 1)|) (hpair : m * me = m₁ * m₂) :
    m * (1 - qi) ^ 2 ≠
      me * (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) := by
  intro heq
  have hu : IsUnit q := ⟨⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩, rfl⟩
  have hinv : Ring.inverse q = qi := QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hqi
  have hb := tower_paired_mass_le hq hu hm hp hC hme s s' hlo hhi hlo' hhi' n n' hU0 hU h1 h2
    hpair
  rw [hinv] at hb
  have hE := identity_exceeds_paired_bound hqi hq hq21 hv ht
  have hb2 : 0 ≤ (1 - qi) ^ 2 := sq_nonneg _
  have k1 := mul_le_mul_of_nonneg_right hb hb2
  have k2 : m * (q ^ 2 * (q ^ 2 - 1)) ^ 2 * (1 - qi) ^ 2 =
      me * (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) ^ 2 := by
    rw [← heq]; ring
  have k3 := mul_lt_mul_of_pos_left hE hme
  have e1 : me * ((((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2) * (1 - qi) ^ 2 =
      me * ((((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 * (1 - qi) ^ 2) := by ring
  have e2 : me * ((2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) ^ 2) =
      me * (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) ^ 2 := by ring
  linarith

/-! ## 4. The relation to the tower -/

/-- **The constant is tower-sized.** On `1 < q ≤ 23/20` (both pins, `q₀ ≈ 1.110`),
`12 m_e` satisfies the ruled tower bound: `12 q²(q² − 1) ≤ ([2]² − 1)(q⁴ + 1)`. -/
theorem twelve_tower_sized {q qi : K} (hqi : q * qi = 1) (hq : 1 < q) (hq23 : 20 * q ≤ 23) :
    12 * (q ^ 2 * (q ^ 2 - 1)) ≤ ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hq1 : 0 < q - 1 := by linarith
  have hqi1 : qi < 1 := by
    have := mul_lt_mul_of_pos_right hq hqi0
    linarith
  have h2 : 2 ≤ q + qi := by
    have e : q + qi - 2 = (q - 1) * (1 - qi) := by linear_combination hqi
    have : 0 ≤ (q - 1) * (1 - qi) := mul_nonneg hq1.le (by linarith)
    linarith
  have hT : 3 ≤ (q + qi) ^ 2 - 1 := by
    have := pow_le_pow_left₀ (by norm_num : (0 : K) ≤ 2) h2 2
    linarith
  have h4 : 2 ≤ q ^ 4 + 1 := by have := one_le_pow₀ (n := 4) hq.le; linarith
  have hR : 6 ≤ ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) := by
    have := mul_le_mul hT h4 (by norm_num) (by linarith)
    linarith
  have hsq : 400 * q ^ 2 ≤ 529 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 20 * q) hq23 2
    linarith
  have hsq1 : 1 ≤ q ^ 2 := one_le_pow₀ hq.le
  have hL : 400 * q ^ 2 * (400 * (q ^ 2 - 1)) ≤ 529 * 129 :=
    mul_le_mul hsq (by linarith) (by linarith) (by norm_num)
  have e : 400 * q ^ 2 * (400 * (q ^ 2 - 1)) = 160000 * (q ^ 2 * (q ^ 2 - 1)) := by ring
  rw [e] at hL
  linarith

/-- **Relation of the identity to the tower (the second-functional statement).** With
`P₂ ħ_q² = 2 v F m_e` the pole term and `P₀ = −12 m_e` the constant, on `1 < q ≤ 21/20`:
(i) `P₂ − 12 m_e` is no ruled-tower rest mass (`ProtonTowerPoleOrder.identity_ne_tower_mass`
needs `20(q − 1) < v`); (ii) for `v ≥ 2` it is no paired-tower mass; (iii) `12 m_e` is within the
ruled tower bound. Stated here as the two bounds (ii) and (iii) that hold together. -/
theorem identity_split {q qi t v : K} (hqi : q * qi = 1) (hq : 1 < q) (hq21 : 20 * q ≤ 21)
    (hv : 2 ≤ v)
    (ht : t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) :
    (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 * (1 - qi) ^ 2 <
        (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
          (q ^ 2 * (q ^ 2 - 1)) ^ 2 ∧
      12 * (q ^ 2 * (q ^ 2 - 1)) ≤ ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) :=
  ⟨identity_exceeds_paired_bound hqi hq hq21 hv ht,
    twelve_tower_sized hqi hq (by linarith)⟩

/-- **Bundled second-mass-functional theorem (`prop:proton-identity-second-mass-functional`).**
Combines all three numbered items with exact `q`-domains:
1. On `1 < q ≤ 21/20` and `v ≥ 2` (which entails `0 < v` and `20(q - 1) < v`), `P` equals no
   ruled-tower rest mass (`ProtonTowerPoleOrder.identity_ne_tower_mass`);
2. On `1 < q ≤ 21/20` and `v ≥ 2`, the pole term exceeds the paired-tower bound
   (`identity_exceeds_paired_bound`) and `P` equals no product of two ruled-tower rest masses
   over `m_e` (`identity_ne_paired_tower_mass`);
3. On `1 < q ≤ 23/20`, the constant satisfies the ruled-tower bound
   `12 q²(q² - 1) ≤ ([2]_q² - 1)(q⁴ + 1)` (`twelve_tower_sized`). -/
theorem proton_identity_second_mass_functional {q qi : K} (hqi : q * qi = 1) (hq : 1 < q) :
    (∀ {t v me C U : K},
      IsUnit (q ^ 2 - 1) → IsUnit (q ^ 2 + 1) →
      20 * q ≤ 21 → 2 ≤ v → 0 < me →
      t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 →
      C ≤ 1 → ∀ (s : ℕ → K), (∀ k, -C ≤ s k) → (∀ k, s k ≤ 0) → ∀ (n : ℕ), 0 ≤ U →
      U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1) →
      U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)| * (1 - qi) ^ 2 ≠
        me * (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2)) ∧
    (∀ {t v : K},
      20 * q ≤ 21 → 2 ≤ v →
      t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 →
      (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) ^ 2 * (1 - qi) ^ 2 <
        (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
          (q ^ 2 * (q ^ 2 - 1)) ^ 2 ∧
      ∀ {me C U m m₁ m₂ : K},
        IsUnit (q ^ 2 - 1) → IsUnit (q ^ 2 + 1) → 0 < me → C ≤ 1 →
        ∀ (s s' : ℕ → K), (∀ k, -C ≤ s k) → (∀ k, s k ≤ 0) →
        (∀ k, -C ≤ s' k) → (∀ k, s' k ≤ 0) → ∀ (n n' : ℕ), 0 ≤ U →
        U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1) →
        m₁ = U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)| →
        m₂ = U * |∑ k ∈ range n', tau q (k + 1) * s' (k + 1)| →
        m * me = m₁ * m₂ →
        m * (1 - qi) ^ 2 ≠
          me * (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2)) ∧
    (20 * q ≤ 23 → 12 * (q ^ 2 * (q ^ 2 - 1)) ≤ ((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) := by
  refine ⟨?_, ?_, fun hq23 => twelve_tower_sized hqi hq hq23⟩
  · intro t v me C U hm hp hq21 hv hme ht hC s hlo hhi n hU0 hU
    exact ProtonTowerPoleOrder.identity_ne_tower_mass hqi hq hm hp hq21 (by linarith)
      (by linarith) hme ht hC s hlo hhi n hU0 hU
  · intro t v hq21 hv ht
    exact ⟨identity_exceeds_paired_bound hqi hq hq21 hv ht,
      fun hm hp hme hC s s' hlo hhi hlo' hhi' n n' hU0 hU h1 h2 hpair =>
        identity_ne_paired_tower_mass hqi hq hm hp hq21 hv hme ht hC s s' hlo hhi hlo' hhi'
          n n' hU0 hU h1 h2 hpair⟩

end QOU.MassTheory.MTower.ProtonSecondFunctional
