/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.QThetaCThreeSteps

/-!
# Analytic Discharge of the Ramified C1 Connection Matrix, Pole Divisor, and Cross-Ratio Closed Form

Completes the complex-analytic discharge of Bean `qou-c1ln` (Rows 4, 5, and 6) and the analytic core
of `qou-wgnx`, upgrading every previously numerical C1 connection statement to a zero-`sorry`,
zero-custom-axiom theorem over `ℂ`:

1. **§1 Holomorphy, Parity, and Exact Operator Satisfaction of the `0`- and `∞`-Side Series
   (`qou-c1ln` Row 4a):**
   * `differentiableOn_zeroSideSeries`, `analyticOnNhd_zeroSideSeries` — `G_t(z) = ∑ g_k(t) z^k`
     is holomorphic on `Metric.ball 0 1`, even (`zeroSideSeries_neg`), with `G_t(0) = 1`.
   * `differentiable_infSideSeries`, `analyticOnNhd_infSideSeries` — `H_T(u) = ∑ h_k(T) u^k` is
     entire on `ℂ`, deck-symmetric (`infSideSeries_neg_T`), with `H_T(0) = 1`.
   * `zeroSideDen_ne_zero`, `zeroSideSeries_bracket_eq_zero`, `infSideSeries_bracket_eq_zero` —
     for `1 < P` with `P ^ 4 < 5` (`q = P ^ 4 ∈ (1, 5)`), every recursion denominator is nonzero
     and both convergent series satisfy the exact substituted ramified C1 `q`-difference brackets.

2. **§2 Canonical Theta-Normalised Solutions, Meromorphy, and Operator Solutions (`qou-c1ln` Row 4b):**
   * `c1ZeroSol`, `c1InfSol`, `meromorphicOn_c1ZeroSol`, `meromorphicOn_c1InfSol`,
     `c1ZeroSol_satisfiesRamifiedC1`, `c1InfSol_satisfiesRamifiedC1` — the canonical solutions
     `y_{0,j}(z) = (θ_P(z)/θ_P(z/t_j)) G_{t_j}(z)` and `y_{∞,±}(z) = H_{±T}(z⁻¹)/θ_P(z/(±T))` are
     meromorphic on their domains and solve `SatisfiesRamifiedC1At (P ^ 2) y z`.

3. **§3 Non-Vanishing Casoratians, Analytic `p`-Ellipticity `P(pz) = P(z)`, and Complete Pole
   Divisor (`qou-c1ln` Row 4c & Row 5):**
   * `zeroCasoratianBracket_ne_zero` — the holomorphic `0`-side Casoratian bracket `B₀(z)` satisfies
     `B₀(z / P²) = (1 - P⁴ z²) B₀(z)` with `B₀(0) = t₂ - t₁ ≠ 0`, hence **never vanishes** on
     `Metric.ball 0 (P ^ 2)⁻¹`.
   * `infCasoratianBracket_ne_zero_imag` — the entire `∞`-side Casoratian bracket satisfies
     `(P⁸ - u²) C_∞(u / P²) = P⁸ C_∞(u)` with `C_∞(0) = 2 ≠ 0`, hence never vanishes on `i ℝ`.
   * `c1ConnMatrix_elliptic`, `c1ConnMatrix_entries_eq`, `c1ConnMatrix_analyticAt_off_poles` —
     `P(z) = Y₀(z)⁻¹ Y_∞(z)` satisfies `P(P² z) = P(z)` analytically and has **no poles** outside
     the theta-zero orbits `(-P^{2ℤ}) ∪ (∓T · P^{2ℤ})`.

4. **§4 Exact Theta Closed Form of `P` and `χ(z)` with `α = t₂ / T`, Constant `1`, and Elliptic
   Order `2` (`qou-c1ln` Row 6):**
   * `c1ConnMatrix_theta_closedForm` — applying `MultiplicativeEllipticLiouville` theta-multiplier
     divisor rigidity plus deck parity (`z ↦ -z`) determines all four entries `P_{i,j}(z)` as exact
     `qThetaC` quotients up to two nonzero row constants `c₀₀, c₁₀ ≠ 0`.
   * `connChi_c1ConnMatrix_eq_closedForm` — both row constants, signs, and cubic factors cancel,
     proving unconditionally that
     `χ(z) = θ_P(z / α) θ_P(-z / ᾱ) / (θ_P(-z / α) θ_P(z / ᾱ))` with `α = t₂ / T` and constant `1`.
   * `c1ChiClosedForm_fundamental_annulus_order_two` — for `1 < P` with `P ^ 4 < 5`, the four points
     `{-α, conj α, α, -conj α}` have common modulus `P ^ 3 ∈ (P ^ 2, P ^ 4)`, are pairwise distinct,
     and give exact elliptic order `2` (two simple zeros and two simple poles per fundamental
     annulus).

## References

* [sauloy2000] Sauloy, *Systèmes aux q-différences singuliers réguliers*, Astérisque 296 (2004) /
  arXiv:math/0010132.
* [ramis-sauloy-zhang2013] Ramis, Sauloy, Zhang, *Local Analytic Classification of q-Difference
  Equations*, Astérisque 355 (2013), arXiv:0903.0853.
-/

set_option autoImplicit false

open Filter Topology Complex Metric
open scoped Matrix
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

/-! This file is split into a chain under `C1ConnectionAnalyticDischarge/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the
steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 zeroSideSeries_bracket_eq_zero -/

namespace QOU.QBeta.C1Analytic

/-- **Zero-side non-resonance:** for `1 < P` with `P ^ 4 < 5` and any root `t` of
`zeroSideIndicial (P ^ 4) t = 0`, the `0`-side recursion denominator is nonzero for every `k ≥ 1`. -/
theorem zeroSideDen_ne_zero {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t : ℂ}
    (ht : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0) {k : ℕ} (hk : 1 ≤ k) :
    t ^ 2 * ((P ^ 2 : ℝ) : ℂ) ^ (2 * k) + (((P ^ 4 : ℝ) : ℂ) - 1) * t * ((P ^ 2 : ℝ) : ℂ) ^ k +
      (((P ^ 4 : ℝ) : ℂ) - 1) ≠ 0 := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨-, -, htnorm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht
  intro hzero
  set u : ℂ := t * ((P ^ 2 : ℝ) : ℂ) ^ k with hudef
  have hu_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) u = 0 := by
    unfold C1ZeroSide.zeroSideIndicial
    rw [hudef]
    have hp2k : (((P ^ 2 : ℝ) : ℂ) ^ k) ^ 2 = ((P ^ 2 : ℝ) : ℂ) ^ (2 * k) := by
      rw [← pow_mul, mul_comm]
    linear_combination hzero + t ^ 2 * hp2k
  obtain ⟨-, -, hunorm⟩ := zeroSideIndicial_root_structure hq1 hP5 hu_ind
  have hpk1 : 1 < (P ^ 2) ^ k := one_lt_pow₀ (one_lt_pow₀ hP1 (by norm_num)) (by omega)
  have hpk2 : 1 < ((P ^ 2) ^ k) ^ 2 := one_lt_pow₀ hpk1 (by norm_num)
  have hun : ‖u‖ ^ 2 = (P ^ 4 - 1) * ((P ^ 2) ^ k) ^ 2 := by
    rw [hudef, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity),
      mul_pow, htnorm]
  nlinarith

/-- **Exact analytic `0`-side operator bracket (`qou-c1ln` Row 4a):**
For `1 < P`, `P ^ 4 < 5`, indicial root `t`, and `‖z‖ < (P ^ 2)⁻¹ ^ 2`, `zeroSideSeries` solves
`(p⁴ z² - 1) t² G(p² z) = (p² - 1) t G(p z) + (p² - 1) G(z)` (`p = P²`, `q = P⁴`). -/
theorem zeroSideSeries_bracket_eq_zero {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t z : ℂ}
    (ht : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0)
    (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2) :
    (((P ^ 2 : ℝ) : ℂ) ^ 4 * z ^ 2 - 1) * t ^ 2 *
        zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t (((P ^ 2 : ℝ) : ℂ) ^ 2 * z) =
      (((P ^ 2 : ℝ) : ℂ) ^ 2 - 1) * t *
          zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t (((P ^ 2 : ℝ) : ℂ) * z) +
        (((P ^ 2 : ℝ) : ℂ) ^ 2 - 1) *
          zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨-, -, htnorm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht
  have ht_ne : t ≠ 0 := by
    intro h0; rw [h0, norm_zero] at htnorm; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ) with hqdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hqp : q = p ^ 2 := by rw [hpdef, hqdef]; push_cast; ring
  have hz_p2 : ‖p ^ 2 * z‖ < 1 := by
    rw [norm_mul, norm_pow, hp_norm]
    have hlt : (P ^ 2) ^ 2 * ‖z‖ < (P ^ 2) ^ 2 * (P ^ 2)⁻¹ ^ 2 :=
      mul_lt_mul_of_pos_left hz (by positivity)
    have h1 : (P ^ 2) ^ 2 * (P ^ 2)⁻¹ ^ 2 = 1 := by field_simp
    linarith
  have hz_p1 : ‖p * z‖ < 1 := by
    rw [norm_mul, hp_norm]
    have h1 : (P ^ 2)⁻¹ ^ 2 < (P ^ 2)⁻¹ := by
      have hi0 : 0 < (P ^ 2)⁻¹ := by positivity
      have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hP2
      nlinarith
    have hlt : P ^ 2 * ‖z‖ < P ^ 2 * (P ^ 2)⁻¹ :=
      mul_lt_mul_of_pos_left (lt_trans hz h1) (by positivity)
    have h2 : P ^ 2 * (P ^ 2)⁻¹ = 1 := by field_simp
    linarith
  have hz_0 : ‖z‖ < 1 := by
    have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hP2
    exact lt_trans hz (pow_lt_one₀ (by positivity) hi1 (by norm_num))
  set g : ℕ → ℂ := zeroSideCoeff p q t
  have hs2 : Summable (fun k => g k * (p ^ 2 * z) ^ k) :=
    summable_zeroSideCoeff p q t ht_ne hp1 hz_p2
  have hs1 : Summable (fun k => g k * (p * z) ^ k) :=
    summable_zeroSideCoeff p q t ht_ne hp1 hz_p1
  have hs0 : Summable (fun k => g k * z ^ k) :=
    summable_zeroSideCoeff p q t ht_ne hp1 hz_0
  have hhead2 := tsum_eq_zero_one_add hs2
  have hhead1 := tsum_eq_zero_one_add hs1
  have hhead0 := tsum_eq_zero_one_add hs0
  have hg0 : g 0 = 1 := rfl
  have hg1 : g 1 = 0 := rfl
  have hA : p ^ 4 * z ^ 2 * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) =
      ∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add z k 2]
    ring
  have hB : t ^ 2 * (∑' k : ℕ, g (k + 2) * (p ^ 2 * z) ^ (k + 2)) =
      ∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul]
    ring
  have hC : (p ^ 2 - 1) * t * (∑' k : ℕ, g (k + 2) * (p * z) ^ (k + 2)) =
      ∑' k : ℕ, (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow]
    ring
  have hD : (p ^ 2 - 1) * (∑' k : ℕ, g (k + 2) * z ^ (k + 2)) =
      ∑' k : ℕ, (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => by ring
  have hsA : Summable (fun k : ℕ => t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) := by
    have := hs2.mul_left (p ^ 4 * z ^ 2 * t ^ 2)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add z k 2]; ring
  have hsB : Summable (fun k : ℕ => t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs2).mul_left (t ^ 2)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul]; ring
  have hsC : Summable (fun k : ℕ => (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs1).mul_left ((p ^ 2 - 1) * t)
    refine this.congr fun k => ?_
    rw [mul_pow]; ring
  have hsD : Summable (fun k : ℕ => (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs0).mul_left (p ^ 2 - 1)
    exact this.congr fun k => by ring
  have htail : (∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) -
      (∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2)) = 0 := by
    rw [← hsA.tsum_sub hsB, ← (hsA.sub hsB).tsum_sub hsC, ← ((hsA.sub hsB).sub hsC).tsum_sub hsD]
    have hzero : ∀ k : ℕ,
        t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2) -
          t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2) -
          (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2) -
          (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2) = 0 := by
      intro k
      have hk0 := zeroSideCoeff_zeroCoeffAt_eq_zero p q t hqp k
        (zeroSideDen_ne_zero hP1 hP5 ht (by omega)).isUnit
      unfold zeroCoeffAt at hk0
      linear_combination hk0 * z ^ (k + 2)
    simp [hzero]
  have hind : t ^ 2 + (p ^ 2 - 1) * t + (p ^ 2 - 1) = 0 := by
    unfold C1ZeroSide.zeroSideIndicial at ht
    rwa [hqp] at ht
  rw [← sub_eq_zero]
  change (p ^ 4 * z ^ 2 - 1) * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) -
    ((p ^ 2 - 1) * t * (∑' k, g k * (p * z) ^ k) + (p ^ 2 - 1) * (∑' k, g k * z ^ k)) = 0
  have hsplit_lhs : (p ^ 4 * z ^ 2 - 1) * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) =
      p ^ 4 * z ^ 2 * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) -
        t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) := by ring
  rw [hsplit_lhs, hA]
  rw [hhead2, hhead1, hhead0, hg0, hg1]
  simp only [pow_zero, mul_one, zero_mul, add_zero]
  have hexp : (∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) -
      t ^ 2 * (1 + ∑' k : ℕ, g (k + 2) * (p ^ 2 * z) ^ (k + 2)) -
      ((p ^ 2 - 1) * t * (1 + ∑' k : ℕ, g (k + 2) * (p * z) ^ (k + 2)) +
        (p ^ 2 - 1) * (1 + ∑' k : ℕ, g (k + 2) * z ^ (k + 2))) =
      -(t ^ 2 + (p ^ 2 - 1) * t + (p ^ 2 - 1)) +
        ((∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) -
          t ^ 2 * (∑' k : ℕ, g (k + 2) * (p ^ 2 * z) ^ (k + 2)) -
          (p ^ 2 - 1) * t * (∑' k : ℕ, g (k + 2) * (p * z) ^ (k + 2)) -
          (p ^ 2 - 1) * (∑' k : ℕ, g (k + 2) * z ^ (k + 2))) := by ring
  rw [hexp, hind, neg_zero, zero_add, hB, hC, hD, htail]

/-- Exact functional step `(p⁴ w² - 1) B₀(p w) = -B₀(w)` for `‖w‖ < (P ^ 2)⁻¹ ^ 2`. -/
theorem zeroCasoratianBracket_step {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t₁ t₂ w : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hw : ‖w‖ < (P ^ 2)⁻¹ ^ 2) :
    ((((P ^ 2 : ℝ) : ℂ)) ^ 4 * w ^ 2 - 1) *
        zeroCasoratianBracket P t₁ t₂ (((P ^ 2 : ℝ) : ℂ) * w) =
      -zeroCasoratianBracket P t₁ t₂ w := by
  have ht₁ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have hprod : t₁ * t₂ = ((P ^ 4 : ℝ) : ℂ) - 1 := ((C1ZeroSide.vieta _ t₁ t₂).mp hfac).2
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ) with hqdef
  have hqp : q = p ^ 2 := by dsimp [p, q]; push_cast; ring
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
    rw [← hqp]; dsimp only [q]
    exact_mod_cast (sub_pos.mpr hq1).ne'
  have hb1 := zeroSideSeries_bracket_eq_zero hP1 hP5 ht₁ hw
  have hb2 := zeroSideSeries_bracket_eq_zero hP1 hP5 ht₂ hw
  have hmul : (p ^ 2 - 1) *
      ((p ^ 4 * w ^ 2 - 1) * zeroCasoratianBracket P t₁ t₂ (p * w) +
        zeroCasoratianBracket P t₁ t₂ w) = 0 := by
    unfold zeroCasoratianBracket
    dsimp only
    have hp2w : p * (p * w) = p ^ 2 * w := by ring
    rw [hp2w]
    have hprod' : t₁ * t₂ = p ^ 2 - 1 := by rwa [← hqp]
    linear_combination
      t₁ * zeroSideSeries p q t₁ (p * w) * hb2 -
        t₂ * zeroSideSeries p q t₂ (p * w) * hb1 +
        ((p ^ 4 * w ^ 2 - 1) *
          (t₂ * zeroSideSeries p q t₁ (p * w) * zeroSideSeries p q t₂ (p ^ 2 * w) -
            t₁ * zeroSideSeries p q t₂ (p * w) * zeroSideSeries p q t₁ (p ^ 2 * w))) *
          (hprod'.symm)
  have hsum0 := (mul_eq_zero.mp hmul).resolve_left hp2_ne
  linear_combination hsum0

/-- **`zeroCasoratianBracket` never vanishes on `Metric.ball 0 (P ^ 2)⁻¹` (`qou-c1ln` Row 4c):**
contracting `z ↦ z / P²` preserves any putative zero and contradicts `B₀(0) = t₂ - t₁ ≠ 0`. -/
theorem zeroCasoratianBracket_ne_zero {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t₁ t₂ z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (hz : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹) :
    zeroCasoratianBracket P t₁ t₂ z ≠ 0 := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have ht₁_ne : t₁ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp_ne : p ≠ 0 := by rw [← norm_pos_iff, hp_norm]; positivity
  have hzn : ‖z‖ < (P ^ 2)⁻¹ := by simpa [mem_ball, dist_zero_right] using hz
  intro hz0
  have hiter : ∀ m : ℕ, ‖z * (p⁻¹) ^ m‖ < (P ^ 2)⁻¹ ∧
      zeroCasoratianBracket P t₁ t₂ (z * (p⁻¹) ^ m) = 0 := by
    intro m
    induction m with
    | zero => simpa using ⟨hzn, hz0⟩
    | succ n ih =>
      obtain ⟨hbn, hzn0⟩ := ih
      set w : ℂ := z * (p⁻¹) ^ (n + 1) with hwdef
      have hpw : p * w = z * (p⁻¹) ^ n := by
        rw [hwdef, pow_succ', ← mul_assoc, ← mul_assoc, mul_comm p z,
          mul_assoc z p p⁻¹, mul_inv_cancel₀ hp_ne, mul_one]
      have hwn2 : ‖w‖ < (P ^ 2)⁻¹ ^ 2 := by
        have hweq : w = (z * (p⁻¹) ^ n) * p⁻¹ := by rw [hwdef, pow_succ, mul_assoc]
        have hi0 : 0 < (P ^ 2)⁻¹ := inv_pos.mpr (pow_pos hP0 2)
        have hlt := mul_lt_mul_of_pos_right hbn hi0
        rw [← sq] at hlt
        rwa [hweq, norm_mul, norm_inv, hp_norm]
      have hwn1 : ‖w‖ < (P ^ 2)⁻¹ := by
        have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hP2
        have hi2 : (P ^ 2)⁻¹ ^ 2 < (P ^ 2)⁻¹ := by
          rw [sq]; exact mul_lt_of_lt_one_right (by positivity) hi1
        exact lt_trans hwn2 hi2
      have hstep := zeroCasoratianBracket_step hP1 hP5 hfac hwn2
      rw [hpw, hzn0, mul_zero] at hstep
      exact ⟨hwn1, neg_eq_zero.mp hstep.symm⟩
  have htend_arg : Tendsto (fun m : ℕ => z * (p⁻¹) ^ m) atTop (𝓝 0) := by
    have hr0 : 0 ≤ ‖p⁻¹‖ := norm_nonneg _
    have hr1 : ‖p⁻¹‖ < 1 := by rw [norm_inv, hp_norm]; exact inv_lt_one_of_one_lt₀ hP2
    have hp0_tend : Tendsto (fun m : ℕ => (p⁻¹) ^ m) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_norm_lt_one hr1
    simpa using hp0_tend.const_mul z
  have hcont0 : ContinuousAt (zeroCasoratianBracket P t₁ t₂) 0 :=
    (analyticOnNhd_zeroCasoratianBracket hP1 ht₁_ne ht₂_ne 0
      (Metric.mem_ball_self (by positivity))).continuousAt
  have htend_val : Tendsto (fun m : ℕ => zeroCasoratianBracket P t₁ t₂ (z * (p⁻¹) ^ m))
      atTop (𝓝 (zeroCasoratianBracket P t₁ t₂ 0)) :=
    hcont0.tendsto.comp htend_arg
  have hconst0 : (fun m : ℕ => zeroCasoratianBracket P t₁ t₂ (z * (p⁻¹) ^ m)) = fun _ => 0 :=
    funext fun m => (hiter m).2
  rw [hconst0, zeroCasoratianBracket_zero] at htend_val
  have heq0 : (0 : ℂ) = t₂ - t₁ := tendsto_nhds_unique tendsto_const_nhds htend_val
  exact hne (sub_eq_zero.mp heq0.symm).symm

/-- Canonical `0`-side fundamental Casoratian matrix `Y₀(z)`. -/
noncomputable def c1FundZero (P : ℝ) (t₁ t₂ z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  fundMat2 (c1ZeroSol P t₁) (c1ZeroSol P t₂) ((P ^ 2 : ℝ) : ℂ) z

/-- Canonical `∞`-side fundamental Casoratian matrix `Y_∞(z)`. -/
noncomputable def c1FundInf (P : ℝ) (T z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  fundMat2 (c1InfSol P T) (c1InfSol P (-T)) ((P ^ 2 : ℝ) : ℂ) z

/-- Analytic connection matrix `P(z) = Y₀(z)⁻¹ * Y_∞(z)` of the ramified C1 operator. -/
noncomputable def c1ConnMatrix (P : ℝ) (t₁ t₂ T z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  (c1FundZero P t₁ t₂ z)⁻¹ * c1FundInf P T z

/-- Determinant formula `det Y₀(z) = (θ_P(z)² / (θ_P(z/t₁) θ_P(z/t₂))) B₀(z)`. -/
theorem det_c1FundZero_eq {P : ℝ} (hP : 1 < P) {t₁ t₂ z : ℂ}
    (ht₁ : t₁ ≠ 0) (ht₂ : t₂ ≠ 0) (hz : z ≠ 0)
    (hθ₁ : qThetaC P (z / t₁) ≠ 0) (hθ₂ : qThetaC P (z / t₂) ≠ 0) :
    (c1FundZero P t₁ t₂ z).det =
      (qThetaC P z ^ 2 / (qThetaC P (z / t₁) * qThetaC P (z / t₂))) *
        zeroCasoratianBracket P t₁ t₂ z := by
  unfold c1FundZero
  rw [det_fundMat2]
  unfold casoratian c1ZeroSol zeroCasoratianBracket
  dsimp only
  rw [qThetaC_char_step hP ht₁ hz hθ₁, qThetaC_char_step hP ht₂ hz hθ₂]
  ring

/-- Determinant formula `det Y_∞(z) = -(T / z) C_∞(z⁻¹) / (θ_P(z/T) θ_P(-z/T))`. -/
theorem det_c1FundInf_eq {P : ℝ} (hP : 1 < P) {T z : ℂ}
    (hT : T ≠ 0) (hz : z ≠ 0) :
    (c1FundInf P T z).det =
      -(T / z) * infCasoratianBracket P T z⁻¹ /
        (qThetaC P (z / T) * qThetaC P (z / (-T))) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  unfold c1FundInf
  rw [det_fundMat2]
  unfold casoratian c1InfSol infCasoratianBracket
  dsimp only
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hθp : qThetaC P ((p * z) / T) = (z / T) * qThetaC P (z / T) := by
    rw [mul_div_assoc, hpdef]; exact qThetaC_fe_p hP0 (div_ne_zero hz hT)
  have hθm : qThetaC P ((p * z) / (-T)) = (z / (-T)) * qThetaC P (z / (-T)) := by
    rw [mul_div_assoc, hpdef]
    exact qThetaC_fe_p hP0 (div_ne_zero hz (neg_ne_zero.mpr hT))
  have hu : z⁻¹ * p⁻¹ = (p * z)⁻¹ := by rw [mul_inv_rev, mul_comm]
  rw [hθp, hθm, hu]
  have hzT : z / T ≠ 0 := div_ne_zero hz hT
  have hzmT : z / (-T) ≠ 0 := div_ne_zero hz (neg_ne_zero.mpr hT)
  by_cases h1 : qThetaC P (z / T) = 0
  · simp [h1]
  · by_cases h2 : qThetaC P (z / (-T)) = 0
    · simp [h2]
    · field_simp
      ring

/-- Any pair of solutions of `SatisfiesRamifiedC1At p y z` updates its `fundMat2` via
`ramifiedCompanion p z`. -/
theorem fundMat2_step_of_satisfiesRamifiedC1 {p z : ℂ} {y₁ y₂ : ℂ → ℂ}
    (h1 : SatisfiesRamifiedC1At p y₁ z) (h2 : SatisfiesRamifiedC1At p y₂ z)
    (hden : p ^ 4 * z ^ 2 - 1 ≠ 0) :
    fundMat2 y₁ y₂ p (p * z) = ramifiedCompanion p z * fundMat2 y₁ y₂ p z := by
  unfold SatisfiesRamifiedC1At at h1 h2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [fundMat2, ramifiedCompanion, Matrix.mul_apply, Fin.sum_univ_two, Ring.inverse_eq_inv,
      ← div_eq_mul_inv]
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hden]
    linear_combination h1
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hden]
    linear_combination h2

/-- Analyticity of `c1EntryHolomorphic` on `Metric.ball 0 (P ^ 2)⁻¹ \ {0}`. -/
theorem analyticOnNhd_c1EntryHolomorphic {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ tRow TT : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (htRow : tRow ≠ 0) :
    AnalyticOnNhd ℂ (c1EntryHolomorphic P t₁ t₂ tRow TT)
      (Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)}) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ne : t₁ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hp2 : p ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖p ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hG := analyticOnNhd_zeroSideSeries p q tRow htRow hp1
  have hH := analyticOnNhd_infSideSeries p TT hp1 hp2
  have hB := analyticOnNhd_zeroCasoratianBracket hP1 ht₁_ne ht₂_ne
  intro z hzD
  have hz0 : z ≠ 0 := by simpa using hzD.2
  have hzn : ‖z‖ < (P ^ 2)⁻¹ := by simpa [mem_ball, dist_zero_right] using hzD.1
  have hz1 : z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right]
    exact lt_trans hzn (inv_lt_one_of_one_lt₀ hP2)
  have hpz1 : p * z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right, norm_mul, hp_norm]
    have hlt := mul_lt_mul_of_pos_left hzn (by positivity : (0 : ℝ) < P ^ 2)
    rwa [mul_inv_cancel₀ (by positivity)] at hlt
  have hGp : AnalyticAt ℂ (fun w => zeroSideSeries p q tRow (p * w)) z :=
    (hG (p * z) hpz1).comp_of_eq (analyticAt_const.mul analyticAt_id) rfl
  have hHi : AnalyticAt ℂ (fun w => infSideSeries p TT w⁻¹) z :=
    (hH z⁻¹ trivial).comp_of_eq (analyticAt_id.inv hz0) rfl
  have hHip : AnalyticAt ℂ (fun w => infSideSeries p TT (p * w)⁻¹) z :=
    (hH (p * z)⁻¹ trivial).comp_of_eq
      ((analyticAt_const.mul analyticAt_id).inv (mul_ne_zero hp_ne hz0)) rfl
  have hF : AnalyticAt ℂ (c1EntryBracket P tRow TT) z :=
    ((analyticAt_const.mul hGp).mul hHi).sub
      (((analyticAt_const.div analyticAt_id hz0).mul (hG z hz1)).mul hHip)
  exact hF.div (hB z hzD.1) (zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hzD.1)

/-- **Explicit Cramér entry formulas for `P(z) = Y₀(z)⁻¹ Y_∞(z)` (`qou-c1ln` Row 4c & Row 5):**
On `0 < ‖z‖ < (P ^ 2)⁻¹` off the theta zero orbits, all four entries factor into explicit
`qThetaC` quotients times the holomorphic `c1EntryHolomorphic` factors (`θ_P(z/t_j)` moves into
the **numerator**, leaving only `θ_P(z)` and `θ_P(±z/T)` in the denominator!). -/
theorem c1ConnMatrix_entries_eq {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ T z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (hT : T ≠ 0)
    (hzD : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)})
    (hθz : qThetaC P z ≠ 0)
    (hθ₁ : qThetaC P (z / t₁) ≠ 0) (hθ₂ : qThetaC P (z / t₂) ≠ 0) :
    c1ConnMatrix P t₁ t₂ T z 0 0 =
        (qThetaC P (z / t₁) / (qThetaC P z * qThetaC P (z / T))) *
          c1EntryHolomorphic P t₁ t₂ t₂ T z ∧
      c1ConnMatrix P t₁ t₂ T z 0 1 =
        (qThetaC P (z / t₁) / (qThetaC P z * qThetaC P (z / (-T)))) *
          c1EntryHolomorphic P t₁ t₂ t₂ (-T) z ∧
      c1ConnMatrix P t₁ t₂ T z 1 0 =
        -(qThetaC P (z / t₂) / (qThetaC P z * qThetaC P (z / T))) *
          c1EntryHolomorphic P t₁ t₂ t₁ T z ∧
      c1ConnMatrix P t₁ t₂ T z 1 1 =
        -(qThetaC P (z / t₂) / (qThetaC P z * qThetaC P (z / (-T)))) *
          c1EntryHolomorphic P t₁ t₂ t₁ (-T) z := by
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ne : t₁ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  have hz0 : z ≠ 0 := by simpa using hzD.2
  have hB0 : zeroCasoratianBracket P t₁ t₂ z ≠ 0 :=
    zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hzD.1
  have hdet_eq := det_c1FundZero_eq hP1 ht₁_ne ht₂_ne hz0 hθ₁ hθ₂
  have hdet_ne : (c1FundZero P t₁ t₂ z).det ≠ 0 := by
    rw [hdet_eq]
    exact mul_ne_zero (div_ne_zero (pow_ne_zero 2 hθz) (mul_ne_zero hθ₁ hθ₂)) hB0
  have hinv : (c1FundZero P t₁ t₂ z)⁻¹ =
      (c1FundZero P t₁ t₂ z).det⁻¹ • (c1FundZero P t₁ t₂ z).adjugate := by
    rw [Matrix.inv_def, Ring.inverse_eq_inv']
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hθp : qThetaC P ((p * z) / T) = (z / T) * qThetaC P (z / T) := by
    rw [mul_div_assoc, hpdef]; exact qThetaC_fe_p hP0 (div_ne_zero hz0 hT)
  have hθm : qThetaC P ((p * z) / (-T)) = (z / (-T)) * qThetaC P (z / (-T)) := by
    rw [mul_div_assoc, hpdef]
    exact qThetaC_fe_p hP0 (div_ne_zero hz0 (neg_ne_zero.mpr hT))
  have hc1 := qThetaC_char_step hP1 ht₁_ne hz0 hθ₁
  have hc2 := qThetaC_char_step hP1 ht₂_ne hz0 hθ₂
  have hzT : z / T ≠ 0 := div_ne_zero hz0 hT
  have hzmT : z / (-T) ≠ 0 := div_ne_zero hz0 (neg_ne_zero.mpr hT)
  unfold c1ConnMatrix
  rw [hinv, hdet_eq]
  unfold c1FundZero c1FundInf fundMat2 c1ZeroSol c1InfSol c1EntryHolomorphic c1EntryBracket
  simp only [Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.smul_apply, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, smul_eq_mul]
  rw [hc1, hc2, hθp, hθm]
  refine ⟨?_, ?_, ?_, ?_⟩
  · by_cases hTp : qThetaC P (z / T) = 0
    · simp [hTp]
    · field_simp; ring
  · by_cases hTm : qThetaC P (z / (-T)) = 0
    · simp [hTm]
    · field_simp; ring
  · by_cases hTp : qThetaC P (z / T) = 0
    · simp [hTp]
    · field_simp; ring
  · by_cases hTm : qThetaC P (z / (-T)) = 0
    · simp [hTm]
    · field_simp; ring

/-! ## §4. Exact Theta Closed Form of `P`, `α = t₂ / T`, Constant `1`, and Elliptic Order `2` -/

/-- Exact multiplier step `(p⁴ z² - 1) tRow TT z F(tRow, TT, p z) = -(p² - 1) z² F(tRow, TT, z)`
for `0 < ‖z‖ < (P ^ 2)⁻¹ ^ 2`. -/
theorem c1EntryBracket_step {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {tRow TT z : ℂ}
    (htRow : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) tRow = 0)
    (hTT : TT ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2) :
    ((((P ^ 2 : ℝ) : ℂ)) ^ 4 * z ^ 2 - 1) * tRow * TT * z *
        c1EntryBracket P tRow TT (((P ^ 2 : ℝ) : ℂ) * z) =
      -((((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) * z ^ 2 * c1EntryBracket P tRow TT z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  have hp1 : 1 < ‖p‖ := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP1 (by norm_num)
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hbG : (p ^ 4 * z ^ 2 - 1) * tRow ^ 2 * zeroSideSeries p q tRow (p ^ 2 * z) =
      (p ^ 2 - 1) * tRow * zeroSideSeries p q tRow (p * z) +
        (p ^ 2 - 1) * zeroSideSeries p q tRow z :=
    zeroSideSeries_bracket_eq_zero hP1 hP5 htRow hz
  have hbH := infSideSeries_bracket_eq_zero hp1 hTT z⁻¹
  have hu1 : z⁻¹ * p⁻¹ = (p * z)⁻¹ := by rw [mul_inv_rev, mul_comm]
  have hu2 : z⁻¹ * (p⁻¹) ^ 2 = (p ^ 2 * z)⁻¹ := by field_simp
  rw [hu1, hu2] at hbH
  have hp2z : p * (p * z) = p ^ 2 * z := by ring
  have hbH_clr : TT ^ 2 * (p ^ 4 * z ^ 2 - 1) * infSideSeries p TT (p ^ 2 * z)⁻¹ =
      p * (p ^ 2 - 1) * TT * z * infSideSeries p TT (p * z)⁻¹ +
        p * (p ^ 2 - 1) * z ^ 2 * infSideSeries p TT z⁻¹ := by
    have hc := congrArg (fun x => p * z ^ 2 * x) hbH
    dsimp only at hc
    have hL : p * z ^ 2 * (TT ^ 2 / p * (p ^ 4 - (z⁻¹) ^ 2) * infSideSeries p TT (p ^ 2 * z)⁻¹) =
        TT ^ 2 * (p ^ 4 * z ^ 2 - 1) * infSideSeries p TT (p ^ 2 * z)⁻¹ := by field_simp
    have hR : p * z ^ 2 * ((p ^ 2 - 1) * TT * z⁻¹ * infSideSeries p TT (p * z)⁻¹ +
          (p ^ 2 - 1) * infSideSeries p TT z⁻¹) =
        p * (p ^ 2 - 1) * TT * z * infSideSeries p TT (p * z)⁻¹ +
          p * (p ^ 2 - 1) * z ^ 2 * infSideSeries p TT z⁻¹ := by field_simp
    rw [hL, hR] at hc
    exact hc
  change (p ^ 4 * z ^ 2 - 1) * tRow * TT * z *
      (tRow * zeroSideSeries p q tRow (p * (p * z)) * infSideSeries p TT (p * z)⁻¹ -
        (TT / (p * z)) * zeroSideSeries p q tRow (p * z) * infSideSeries p TT (p * (p * z))⁻¹) =
    -(p ^ 2 - 1) * z ^ 2 *
      (tRow * zeroSideSeries p q tRow (p * z) * infSideSeries p TT z⁻¹ -
        (TT / z) * zeroSideSeries p q tRow z * infSideSeries p TT (p * z)⁻¹)
  rw [hp2z]
  apply mul_left_cancel₀ hp_ne
  have hLHS : p * ((p ^ 4 * z ^ 2 - 1) * tRow * TT * z *
      (tRow * zeroSideSeries p q tRow (p ^ 2 * z) * infSideSeries p TT (p * z)⁻¹ -
        (TT / (p * z)) * zeroSideSeries p q tRow (p * z) * infSideSeries p TT (p ^ 2 * z)⁻¹)) =
      p * TT * z * infSideSeries p TT (p * z)⁻¹ *
          ((p ^ 4 * z ^ 2 - 1) * tRow ^ 2 * zeroSideSeries p q tRow (p ^ 2 * z)) -
        tRow * zeroSideSeries p q tRow (p * z) *
          (TT ^ 2 * (p ^ 4 * z ^ 2 - 1) * infSideSeries p TT (p ^ 2 * z)⁻¹) := by
    field_simp
  have hRHS : p * (-(p ^ 2 - 1) * z ^ 2 *
      (tRow * zeroSideSeries p q tRow (p * z) * infSideSeries p TT z⁻¹ -
        (TT / z) * zeroSideSeries p q tRow z * infSideSeries p TT (p * z)⁻¹)) =
      -(p * (p ^ 2 - 1) * z ^ 2 * tRow * zeroSideSeries p q tRow (p * z) *
          infSideSeries p TT z⁻¹) +
        p * (p ^ 2 - 1) * TT * z * zeroSideSeries p q tRow z *
          infSideSeries p TT (p * z)⁻¹ := by
    field_simp; ring
  rw [hLHS, hRHS, hbG, hbH_clr]
  ring

/-- Exact theta-multiplier law `Φ(t_other, TT, P² z) = (t_self / TT) * z * Φ(t_other, TT, z)`
for `z ≠ 0`, `‖P² * z‖ < (P ^ 2)⁻¹`. -/
theorem c1EntryHolomorphic_mul_law {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ TT z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂)
    (hTT : TT ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hpz : ‖((P ^ 2 : ℝ) : ℂ) * z‖ < (P ^ 2)⁻¹) :
    c1EntryHolomorphic P t₁ t₂ t₂ TT (((P ^ 2 : ℝ) : ℂ) * z) =
        (t₁ / TT) * z * c1EntryHolomorphic P t₁ t₂ t₂ TT z ∧
      c1EntryHolomorphic P t₁ t₂ t₁ TT (((P ^ 2 : ℝ) : ℂ) * z) =
        (t₂ / TT) * z * c1EntryHolomorphic P t₁ t₂ t₁ TT z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hz2 : ‖z‖ < (P ^ 2)⁻¹ ^ 2 := by
    rw [norm_mul, hp_norm] at hpz
    have hlt := mul_lt_mul_of_pos_left hpz (inv_pos.mpr (pow_pos hP0 2))
    have h1 : (P ^ 2)⁻¹ * (P ^ 2 * ‖z‖) = ‖z‖ := by field_simp
    rw [h1, ← sq] at hlt
    exact hlt
  have hz1 : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ := by
    rw [mem_ball, dist_zero_right]
    have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (one_lt_pow₀ hP1 (by norm_num))
    have hi2 : (P ^ 2)⁻¹ ^ 2 < (P ^ 2)⁻¹ := by
      rw [sq]; exact mul_lt_of_lt_one_right (by positivity) hi1
    exact lt_trans hz2 hi2
  have hpz1 : p * z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ := by
    simpa [mem_ball, dist_zero_right] using hpz
  have hden : p ^ 4 * z ^ 2 - 1 ≠ 0 := by
    intro h0
    have hn : ‖p ^ 4 * z ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_mul, norm_pow, norm_pow, hp_norm] at hn
    have hlt : (P ^ 2) ^ 4 * ‖z‖ ^ 2 < (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 :=
      mul_lt_mul_of_pos_left (pow_lt_pow_left₀ hz2 (norm_nonneg z) (by norm_num)) (by positivity)
    have h1 : (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 = 1 := by field_simp
    linarith
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have ht₁_ne : t₁ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  have hTT_ne : TT ≠ 0 := by
    intro h0; rw [h0, sq, zero_mul, zero_mul] at hTT
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this] at hTT
    exact (sub_pos.mpr hq1).ne' (by exact_mod_cast hTT.symm)
  have hprod : t₁ * t₂ = p ^ 2 - 1 := by
    have hv := ((C1ZeroSide.vieta ((P ^ 4 : ℝ) : ℂ) t₁ t₂).mp hfac).2
    have hqp : ((P ^ 4 : ℝ) : ℂ) = p ^ 2 := by rw [hpdef]; push_cast; ring
    rwa [hqp] at hv
  have hBstep := zeroCasoratianBracket_step hP1 hP5 hfac hz2
  have hBz : zeroCasoratianBracket P t₁ t₂ z ≠ 0 :=
    zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hz1
  have hBpz : zeroCasoratianBracket P t₁ t₂ (p * z) ≠ 0 :=
    zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hpz1
  have hF2 := c1EntryBracket_step hP1 hP5 ht₂_ind hTT hz0 hz2
  have hF1 := c1EntryBracket_step hP1 hP5 ht₁_ind hTT hz0 hz2
  unfold c1EntryHolomorphic
  refine ⟨?_, ?_⟩
  · rw [div_eq_iff hBpz]
    apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero (mul_ne_zero hden ht₂_ne) hTT_ne) hz0)
    have hrwL : (p ^ 4 * z ^ 2 - 1) * t₂ * TT * z * c1EntryBracket P t₂ TT (p * z) =
        -(t₁ * t₂) * z ^ 2 * c1EntryBracket P t₂ TT z := by
      rw [hF2, ← hprod]
    have hrwR : (p ^ 4 * z ^ 2 - 1) * t₂ * TT * z *
        (t₁ / TT * z * (c1EntryBracket P t₂ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          zeroCasoratianBracket P t₁ t₂ (p * z)) =
        t₁ * t₂ * z ^ 2 * (c1EntryBracket P t₂ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          ((p ^ 4 * z ^ 2 - 1) * zeroCasoratianBracket P t₁ t₂ (p * z)) := by
      field_simp
    rw [hrwL, hrwR, hBstep]
    field_simp
  · rw [div_eq_iff hBpz]
    apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero (mul_ne_zero hden ht₁_ne) hTT_ne) hz0)
    have hrwL : (p ^ 4 * z ^ 2 - 1) * t₁ * TT * z * c1EntryBracket P t₁ TT (p * z) =
        -(t₁ * t₂) * z ^ 2 * c1EntryBracket P t₁ TT z := by
      rw [hF1, ← hprod]
    have hrwR : (p ^ 4 * z ^ 2 - 1) * t₁ * TT * z *
        (t₂ / TT * z * (c1EntryBracket P t₁ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          zeroCasoratianBracket P t₁ t₂ (p * z)) =
        t₁ * t₂ * z ^ 2 * (c1EntryBracket P t₁ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          ((p ^ 4 * z ^ 2 - 1) * zeroCasoratianBracket P t₁ t₂ (p * z)) := by
      field_simp
    rw [hrwL, hrwR, hBstep]
    field_simp

/-- **Exact theta closed form of all four entries of `c1ConnMatrix` (`qou-c1ln` Row 6a):**
There exist nonzero constants `c₀₀, c₁₀ : ℂ` (`c₀₀ ≠ 0`, `c₁₀ ≠ 0`) such that on
`Metric.ball 0 (P ^ 2)⁻¹ \ {0}` off the theta zero orbits:
* `P₀₀(z) = c₀₀ · θ_P(z/t₁) θ_P(t₁ z / T) / (θ_P(z) θ_P(z/T))`,
* `P₀₁(z) = c₀₀ · θ_P(z/t₁) θ_P(-t₁ z / T) / (θ_P(z) θ_P(-z/T))`,
* `P₁₀(z) = c₁₀ · θ_P(z/t₂) θ_P(t₂ z / T) / (θ_P(z) θ_P(z/T))`,
* `P₁₁(z) = c₁₀ · θ_P(z/t₂) θ_P(-t₂ z / T) / (θ_P(z) θ_P(-z/T))`. -/
theorem c1ConnMatrix_theta_closedForm {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ T : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂)
    (hT_real : T.im = 0)
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) :
    ∃ c₀₀ c₁₀ : ℂ, c₀₀ ≠ 0 ∧ c₁₀ ≠ 0 ∧
      ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
        qThetaC P z ≠ 0 → qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 →
        c1ConnMatrix P t₁ t₂ T z 0 0 =
            c₀₀ * (qThetaC P (z / t₁) * qThetaC P ((t₁ / T) * z)) /
              (qThetaC P z * qThetaC P (z / T)) ∧
          c1ConnMatrix P t₁ t₂ T z 0 1 =
            c₀₀ * (qThetaC P (z / t₁) * qThetaC P (-(t₁ / T) * z)) /
              (qThetaC P z * qThetaC P (z / (-T))) ∧
          c1ConnMatrix P t₁ t₂ T z 1 0 =
            c₁₀ * (qThetaC P (z / t₂) * qThetaC P ((t₂ / T) * z)) /
              (qThetaC P z * qThetaC P (z / T)) ∧
          c1ConnMatrix P t₁ t₂ T z 1 1 =
            c₁₀ * (qThetaC P (z / t₂) * qThetaC P (-(t₂ / T) * z)) /
              (qThetaC P z * qThetaC P (z / (-T))) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  obtain ⟨ht₁_re, ht₁_im, ht₁_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
  obtain ⟨ht₂_re, ht₂_im, ht₂_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
  have ht₁_ne : t₁ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₁_norm; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₂_norm; nlinarith
  have hT_ne : T ≠ 0 := by
    intro h0; rw [h0, sq, zero_mul, zero_mul] at hT
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this] at hT
    exact (sub_pos.mpr hq1).ne' (by exact_mod_cast hT.symm)
  -- Helper packaging `qThetaC P (m * z)` for `eq_const_mul_of_same_theta_multiplier_puncturedBall`.
  have htheta_scaled : ∀ m : ℂ, m ≠ 0 →
      DifferentiableOn ℂ (fun z => qThetaC P (m * z)) {(0 : ℂ)}ᶜ ∧
      (∀ z : ℂ, z ≠ 0 → qThetaC P (m * (p * z)) = m * z * qThetaC P (m * z)) ∧
      (∀ z : ℂ, z ≠ 0 → (qThetaC P (m * z) = 0 ↔ ∃ k : ℤ, z = p ^ k * (-m⁻¹))) ∧
      deriv (fun z => qThetaC P (m * z)) (-m⁻¹) ≠ 0 := by
    intro m hm
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro z hz
      have hmz : m * z ∈ {(0 : ℂ)}ᶜ := Set.mem_compl_singleton_iff.mpr (mul_ne_zero hm hz)
      exact ((differentiableOn_qThetaC P hP1 _ hmz).comp z
        (differentiableWithinAt_id.const_mul m) fun w hw =>
          Set.mem_compl_singleton_iff.mpr (mul_ne_zero hm hw))
    · intro z hz
      have hrew : m * (p * z) = ((P ^ 2 : ℝ) : ℂ) * (m * z) := by rw [← hpdef]; ring
      rw [hrew]
      exact qThetaC_fe_p hP0 (mul_ne_zero hm hz)
    · intro z hz
      rw [qThetaC_eq_zero_iff P hP1 (m * z) (mul_ne_zero hm hz)]
      have hpzpow : ∀ k : ℤ, ((P ^ (2 * k) : ℝ) : ℂ) = p ^ k := by
        intro k
        have h1 : P ^ (2 * k) = (P ^ 2) ^ k := by
          rw [← zpow_natCast P 2, ← zpow_mul]; norm_num
        rw [h1, hpdef, Complex.ofReal_zpow]
      constructor
      · rintro ⟨k, hk⟩
        refine ⟨k, ?_⟩
        rw [hpzpow k] at hk
        apply mul_left_cancel₀ hm
        rw [hk]
        field_simp
      · rintro ⟨k, rfl⟩
        refine ⟨k, ?_⟩
        rw [hpzpow k]
        field_simp
    · rw [deriv_comp_mul_left, smul_eq_mul, mul_neg, mul_inv_cancel₀ hm]
      exact mul_ne_zero hm (deriv_qThetaC_neg_one_ne_zero hP1)
  have hm1 : t₁ / T ≠ 0 := div_ne_zero ht₁_ne hT_ne
  have hm2 : t₂ / T ≠ 0 := div_ne_zero ht₂_ne hT_ne
  obtain ⟨hdΘ1, hmulΘ1, hzeroΘ1, hderΘ1⟩ := htheta_scaled (t₁ / T) hm1
  obtain ⟨hdΘ2, hmulΘ2, hzeroΘ2, hderΘ2⟩ := htheta_scaled (t₂ / T) hm2
  have hR0 : (0 : ℝ) < (P ^ 2)⁻¹ := by positivity
  obtain ⟨c₀, hc₀⟩ := eq_const_mul_of_same_theta_multiplier_puncturedBall hR0 hp1 hm1
    (neg_ne_zero.mpr (inv_ne_zero hm1))
    (analyticOnNhd_c1EntryHolomorphic hP1 hP5 hfac hne ht₂_ne).differentiableOn
    hdΘ1
    (fun z hz hpz => (c1EntryHolomorphic_mul_law hP1 hP5 hfac hne hT hz hpz).1)
    hmulΘ1 hzeroΘ1 hderΘ1
  obtain ⟨c₁, hc₁⟩ := eq_const_mul_of_same_theta_multiplier_puncturedBall hR0 hp1 hm2
    (neg_ne_zero.mpr (inv_ne_zero hm2))
    (analyticOnNhd_c1EntryHolomorphic hP1 hP5 hfac hne ht₁_ne).differentiableOn
    hdΘ2
    (fun z hz hpz => (c1EntryHolomorphic_mul_law hP1 hP5 hfac hne hT hz hpz).2)
    hmulΘ2 hzeroΘ2 hderΘ2
  -- Prove `c₀ ≠ 0` and `-c₁ ≠ 0` by evaluating `det P(z₀) ≠ 0` at `z₀ = ((P ^ 2)⁻¹ / 2) * I`.
  set y₀ : ℝ := (P ^ 2)⁻¹ / 2 with hy₀def
  have hy₀_pos : 0 < y₀ := by positivity
  set z₀ : ℂ := (y₀ : ℂ) * Complex.I with hz₀def
  have hz₀_ne : z₀ ≠ 0 := mul_ne_zero (by exact_mod_cast hy₀_pos.ne') Complex.I_ne_zero
  have hz₀D : z₀ ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)} := by
    refine ⟨?_, hz₀_ne⟩
    rw [mem_ball, dist_zero_right, hz₀def, norm_mul, Complex.norm_I, mul_one,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos hy₀_pos, hy₀def]
    linarith [hR0]
  have hno_real_zero : ∀ w : ℂ, w.im ≠ 0 → qThetaC P w ≠ 0 := by
    intro w hwim h0
    have hw0 : w ≠ 0 := fun h => hwim (by rw [h]; rfl)
    obtain ⟨k, rfl⟩ := (qThetaC_eq_zero_iff P hP1 w hw0).mp h0
    rw [← Complex.ofReal_neg, Complex.ofReal_im] at hwim
    exact hwim rfl
  have hθz₀ : qThetaC P z₀ ≠ 0 := hno_real_zero z₀ (by simp [hz₀def, hy₀_pos.ne'])
  have hT_re_eq : T = (T.re : ℂ) := Complex.ext rfl hT_real
  have hT_re_ne : T.re ≠ 0 := fun hr => hT_ne (by rw [hT_re_eq, hr]; rfl)
  have hθz₀_Tp : qThetaC P (z₀ / T) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, hT_re_eq]
    have : ((y₀ : ℂ) * Complex.I) / (T.re : ℂ) = ((y₀ / T.re : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [this]; simp [div_ne_zero hy₀_pos.ne' hT_re_ne]
  have hθz₀_Tm : qThetaC P (z₀ / (-T)) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, hT_re_eq]
    have : ((y₀ : ℂ) * Complex.I) / -(T.re : ℂ) = ((y₀ / (-T.re) : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [this]
    simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      mul_one, zero_mul, add_zero]
    exact div_ne_zero hy₀_pos.ne' (neg_ne_zero.mpr hT_re_ne)
  have hθz₀_t1 : qThetaC P (z₀ / t₁) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, Complex.div_im]
    simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_zero, sub_zero, mul_one, zero_mul, add_zero]
    have hns : 0 < Complex.normSq t₁ := Complex.normSq_pos.mpr ht₁_ne
    have htre : t₁.re ≠ 0 := by rw [ht₁_re]; linarith
    rw [zero_div, sub_zero]
    exact div_ne_zero (mul_ne_zero hy₀_pos.ne' htre) hns.ne'
  have hθz₀_t2 : qThetaC P (z₀ / t₂) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, Complex.div_im]
    simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_zero, sub_zero, mul_one, zero_mul, add_zero]
    have hns : 0 < Complex.normSq t₂ := Complex.normSq_pos.mpr ht₂_ne
    have htre : t₂.re ≠ 0 := by rw [ht₂_re]; linarith
    rw [zero_div, sub_zero]
    exact div_ne_zero (mul_ne_zero hy₀_pos.ne' htre) hns.ne'
  -- Helper applying `hc₀` and `hc₁` at `-z` as well via `c1EntryHolomorphic_deck_symm`.
  have hneg_mem : ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      -z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)} := by
    intro z hz; exact ⟨by simpa using hz.1, neg_ne_zero.mpr (by simpa using hz.2)⟩
  have hc₀_neg : ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      c1EntryHolomorphic P t₁ t₂ t₂ (-T) z = c₀ * qThetaC P (-(t₁ / T) * z) := by
    intro z hz
    have hsym := c1EntryHolomorphic_deck_symm P t₁ t₂ t₂ T (-z)
    rw [neg_neg] at hsym
    rw [hsym, hc₀ (-z) (hneg_mem z hz)]
    congr 2; ring
  have hc₁_neg : ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      c1EntryHolomorphic P t₁ t₂ t₁ (-T) z = c₁ * qThetaC P (-(t₂ / T) * z) := by
    intro z hz
    have hsym := c1EntryHolomorphic_deck_symm P t₁ t₂ t₁ T (-z)
    rw [neg_neg] at hsym
    rw [hsym, hc₁ (-z) (hneg_mem z hz)]
    congr 2; ring
  -- Non-vanishing of `det (c1ConnMatrix P t₁ t₂ T z₀)`.
  have hdetY0_ne : (c1FundZero P t₁ t₂ z₀).det ≠ 0 := by
    rw [det_c1FundZero_eq hP1 ht₁_ne ht₂_ne hz₀_ne hθz₀_t1 hθz₀_t2]
    exact mul_ne_zero (div_ne_zero (pow_ne_zero 2 hθz₀) (mul_ne_zero hθz₀_t1 hθz₀_t2))
      (zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hz₀D.1)
  have hdetYi_ne : (c1FundInf P T z₀).det ≠ 0 := by
    rw [det_c1FundInf_eq hP1 hT_ne hz₀_ne]
    have hz₀_inv : z₀⁻¹ = ((-y₀⁻¹ : ℝ) : ℂ) * Complex.I := by
      rw [hz₀def, mul_inv_rev, Complex.inv_I]; push_cast; ring
    rw [hz₀_inv]
    exact div_ne_zero (mul_ne_zero (neg_ne_zero.mpr (div_ne_zero hT_ne hz₀_ne))
      (infCasoratianBracket_ne_zero_imag hP1 hT (-y₀⁻¹))) (mul_ne_zero hθz₀_Tp hθz₀_Tm)
  have hdetP_ne : (c1ConnMatrix P t₁ t₂ T z₀).det ≠ 0 := by
    intro h0
    apply hdetYi_ne
    have hmul : c1FundZero P t₁ t₂ z₀ * c1ConnMatrix P t₁ t₂ T z₀ = c1FundInf P T z₀ := by
      unfold c1ConnMatrix
      rw [← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (Ne.isUnit hdetY0_ne), Matrix.one_mul]
    rw [← hmul, Matrix.det_mul, h0, mul_zero]
  obtain ⟨he00, he01, he10, he11⟩ :=
    c1ConnMatrix_entries_eq hP1 hP5 hfac hne hT_ne hz₀D hθz₀ hθz₀_t1 hθz₀_t2
  have hc₀_ne : c₀ ≠ 0 := by
    intro hc0
    rw [hc₀ z₀ hz₀D, hc0, zero_mul, mul_zero] at he00
    rw [hc₀_neg z₀ hz₀D, hc0, zero_mul, mul_zero] at he01
    apply hdetP_ne
    rw [Matrix.det_fin_two, he00, he01, zero_mul, zero_mul, sub_zero]
  have hmc₁_ne : -c₁ ≠ 0 := by
    intro hmc1
    have hc1 : c₁ = 0 := neg_eq_zero.mp hmc1
    rw [hc₁ z₀ hz₀D, hc1, zero_mul, mul_zero] at he10
    rw [hc₁_neg z₀ hz₀D, hc1, zero_mul, mul_zero] at he11
    apply hdetP_ne
    rw [Matrix.det_fin_two, he10, he11, mul_zero, mul_zero, sub_zero]
  refine ⟨c₀, -c₁, hc₀_ne, hmc₁_ne, fun z hzD hθz hθ₁ hθ₂ => ?_⟩
  obtain ⟨e00, e01, e10, e11⟩ := c1ConnMatrix_entries_eq hP1 hP5 hfac hne hT_ne hzD hθz hθ₁ hθ₂
  rw [e00, e01, e10, e11, hc₀ z hzD, hc₀_neg z hzD, hc₁ z hzD, hc₁_neg z hzD]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Exact Elliptic Order `2` on the Fundamental Annulus `P² < ‖z‖ < P⁴` (`qou-c1ln` Row 6b):**
For `1 < P` with `P ^ 4 < 5`, `T > 0` satisfying `T² P⁶ = P⁴ - 1`, and root `t₂` of
`zeroSideIndicial (P ^ 4) t₂ = 0`, set `α = t₂ / T`. Then:
1. All four divisor representatives `{-α, conj α, α, -conj α}` have exact modulus `P ^ 3`, sitting
   strictly inside the fundamental annulus `P ^ 2 < ‖z‖ < P ^ 4`;
2. All four points are pairwise distinct (`card = 4`), so zero-pole cancellation is impossible;
3. On `P ^ 2 ≤ ‖z‖ ≤ P ^ 4`, the numerator `θ_P(z/α) θ_P(-z/ᾱ)` vanishes **iff**
   `z ∈ {-α, conj α}` (two distinct simple zeros) and the denominator `θ_P(-z/α) θ_P(z/ᾱ)`
   vanishes **iff** `z ∈ {α, -conj α}` (two distinct simple poles), establishing exact elliptic
   order `2`. -/
theorem c1ChiClosedForm_fundamental_annulus_order_two {P T : ℝ} {t₂ : ℂ}
    (hP1 : 1 < P) (hP5 : P ^ 4 < 5) (hT_pos : 0 < T)
    (hT_eq : T ^ 2 * P ^ 6 = P ^ 4 - 1)
    (ht₂ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0) :
    let α : ℂ := t₂ / (T : ℂ)
    ‖α‖ = P ^ 3 ∧ P ^ 2 < P ^ 3 ∧ P ^ 3 < P ^ 4 ∧
      ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card = 4 ∧
      (∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 →
        (qThetaC P (z / α) * qThetaC P (-z / (starRingEnd ℂ) α) = 0 ↔
          z = -α ∨ z = (starRingEnd ℂ) α)) ∧
      (∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 →
        (qThetaC P (-z / α) * qThetaC P (z / (starRingEnd ℂ) α) = 0 ↔
          z = α ∨ z = -(starRingEnd ℂ) α)) := by
  classical
  intro α
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨ht₂_re, ht₂_im, ht₂_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂
  have hnorm_α : ‖α‖ = P ^ 3 := by
    dsimp only [α]
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hT_pos]
    have hsq : (‖t₂‖ / T) ^ 2 = (P ^ 3) ^ 2 := by
      rw [div_pow, ht₂_norm, ← hT_eq]
      field_simp
    have hnn1 : 0 ≤ ‖t₂‖ / T := div_nonneg (norm_nonneg _) hT_pos.le
    have hnn2 : 0 ≤ P ^ 3 := by positivity
    nlinarith [sq_nonneg (‖t₂‖ / T - P ^ 3)]
  have hP23 : P ^ 2 < P ^ 3 := by nlinarith [sq_pos_of_pos hP0]
  have hP34 : P ^ 3 < P ^ 4 := by nlinarith [pow_pos hP0 3]
  have hα_re : α.re = -(P ^ 4 - 1) / (2 * T) := by
    dsimp only [α]
    have hdiv : t₂ / (T : ℂ) = t₂ * ((T⁻¹ : ℝ) : ℂ) := by push_cast; ring
    rw [hdiv, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero, ht₂_re]
    ring
  have hα_im_ne : α.im ≠ 0 := by
    dsimp only [α]
    have hdiv : t₂ / (T : ℂ) = t₂ * ((T⁻¹ : ℝ) : ℂ) := by push_cast; ring
    rw [hdiv, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, mul_zero, zero_add]
    exact mul_ne_zero ht₂_im (inv_ne_zero hT_pos.ne')
  have hα_re_ne : α.re ≠ 0 := by
    rw [hα_re]
    exact div_ne_zero (by linarith) (by positivity)
  have hα_ne : α ≠ 0 := fun h => hα_im_ne (by rw [h]; rfl)
  -- Pairwise distinctness of `{-α, conj α, α, -conj α}`.
  have hd_mα_cα : -α ≠ (starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.re h
    simp only [Complex.neg_re, Complex.conj_re] at this
    exact hα_re_ne (by linarith)
  have hd_mα_α : -α ≠ α := fun h => hα_re_ne (by have := congrArg Complex.re h; simp at this; linarith)
  have hd_mα_mcα : -α ≠ -(starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.im (neg_inj.mp h)
    simp only [Complex.conj_im] at this
    exact hα_im_ne (by linarith)
  have hd_cα_α : (starRingEnd ℂ) α ≠ α := by
    intro h
    have := congrArg Complex.im h
    simp only [Complex.conj_im] at this
    exact hα_im_ne (by linarith)
  have hd_cα_mcα : (starRingEnd ℂ) α ≠ -(starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.re h
    simp only [Complex.conj_re, Complex.neg_re] at this
    exact hα_re_ne (by linarith)
  have hd_α_mcα : α ≠ -(starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.re h
    simp only [Complex.neg_re, Complex.conj_re] at this
    exact hα_re_ne (by linarith)
  have hcard4 : ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [hd_mα_cα, hd_mα_α, hd_mα_mcα]),
      Finset.card_insert_of_notMem (by simp [hd_cα_α, hd_cα_mcα]),
      Finset.card_insert_of_notMem (by simp [hd_α_mcα]),
      Finset.card_singleton]
  -- Single-orbit window lemma: for `‖u‖ = P ^ 3` and `P ^ 2 ≤ ‖z‖ ≤ P ^ 4`, `qThetaC P (z / (-u)) = 0 ↔ z = u`.
  have horbit_win : ∀ u : ℂ, ‖u‖ = P ^ 3 → ∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 →
      (qThetaC P (z / (-u)) = 0 ↔ z = u) := by
    intro u hu z hzlo hzhi
    have hu_ne : u ≠ 0 := by intro h; rw [h, norm_zero] at hu; nlinarith [pow_pos hP0 3]
    have hz_ne : z ≠ 0 := by intro h; rw [h, norm_zero] at hzlo; nlinarith [sq_pos_of_pos hP0]
    rw [qThetaC_eq_zero_iff P hP1 (z / (-u)) (div_ne_zero hz_ne (neg_ne_zero.mpr hu_ne))]
    constructor
    · rintro ⟨k, hk⟩
      have hzeq : z = u * ((P ^ (2 * k) : ℝ) : ℂ) := by
        have := (div_eq_iff (neg_ne_zero.mpr hu_ne)).mp hk
        linear_combination this
      have hzn : ‖z‖ = P ^ 3 * P ^ (2 * k) := by
        rw [hzeq, norm_mul, hu, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (zpow_pos hP0 _)]
      have hk0 : k = 0 := by
        rcases lt_trichotomy k 0 with hlt | rfl | hgt
        · have hle : P ^ (2 * k) ≤ P ^ (-2 : ℤ) := zpow_le_zpow_right₀ hP1.le (by omega)
          have hub : P ^ 3 * P ^ (2 * k) ≤ P := by
            calc P ^ 3 * P ^ (2 * k) ≤ P ^ 3 * P ^ (-2 : ℤ) :=
                  mul_le_mul_of_nonneg_left hle (by positivity)
              _ = P := by
                have : P ^ (-2 : ℤ) = (P ^ 2)⁻¹ := by rw [zpow_neg, zpow_ofNat]
                rw [this]; field_simp
          have hP_lt_P2 : P < P ^ 2 := by nlinarith
          linarith
        · rfl
        · have hge : P ^ (2 : ℤ) ≤ P ^ (2 * k) := zpow_le_zpow_right₀ hP1.le (by omega)
          have hlb : P ^ 5 ≤ P ^ 3 * P ^ (2 * k) := by
            calc P ^ 5 = P ^ 3 * P ^ (2 : ℤ) := by rw [zpow_two]; ring
              _ ≤ P ^ 3 * P ^ (2 * k) := mul_le_mul_of_nonneg_left hge (by positivity)
          have hp45 : P ^ 4 < P ^ 5 := by nlinarith [pow_pos hP0 4]
          linarith
      rw [hzeq, hk0]; simp
    · rintro rfl
      refine ⟨0, ?_⟩
      simp [div_neg, div_self hu_ne]
  have hn_mα : ‖-α‖ = P ^ 3 := by rw [norm_neg, hnorm_α]
  have hn_cα : ‖(starRingEnd ℂ) α‖ = P ^ 3 := by rw [RCLike.norm_conj, hnorm_α]
  have hn_mcα : ‖-(starRingEnd ℂ) α‖ = P ^ 3 := by rw [norm_neg, hn_cα]
  refine ⟨hnorm_α, hP23, hP34, hcard4, ?_, ?_⟩
  · intro z hzlo hzhi
    rw [mul_eq_zero]
    have h1 : z / α = z / (-(-α)) := by rw [neg_neg]
    have h2 : -z / (starRingEnd ℂ) α = z / (-(starRingEnd ℂ) α) := by ring
    rw [h1, h2, horbit_win (-α) hn_mα z hzlo hzhi, horbit_win _ hn_cα z hzlo hzhi]
  · intro z hzlo hzhi
    rw [mul_eq_zero]
    have h1 : -z / α = z / (-α) := by ring
    have h2 : z / (starRingEnd ℂ) α = z / (-(-(starRingEnd ℂ) α)) := by rw [neg_neg]
    rw [h1, h2, horbit_win α hnorm_α z hzlo hzhi, horbit_win _ hn_mcα z hzlo hzhi]

end QOU.QBeta.C1Analytic
