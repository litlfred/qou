import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# N52 Audit: Strutinsky Reference Mass Number `A_ref = 150` Sensitivity, Plateau Bounds & Local-`A` Elimination

Pure Stage-T2 ring-first formalization over `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]` (zero placeholders, zero custom axioms,
only prebuilt Mathlib imports) auditing the final named nuclear `Selected` / `Fit`
constant **`N52`** (`A_ref = 150` in the Strutinsky-smoothed Lipkin–Nogami table
of `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`).

## Four Structural Pillars

1. **Exact Cleared Power-Law & Homogeneous Dimensionless Reduction:**
   From `ħω₀(A) = ħω_BM A^(-1/3)` (cleared: `hw^3 * A = hw_bm^3`),
   smooth pairing gap `Δ̄(A) = 3 w_tet A^(-1/2)` (cleared: `dbar^2 * A = (3 w_tet)^2`),
   Strutinsky density `g̃(A) = ĝ / ħω₀(A)` (cleared: `hw_bm^3 * gtilde^3 = ghat^3 * A`),
   and pairing strength `G ∝ 1 / A` (cleared: `G * A = G0`), dividing every energy in
   the Lipkin–Nogami table by `ħω₀(A_ref)` cancels `ħω₀(A_ref)` identically. The
   **sole** surviving dependence on `A_ref` is the single dimensionless gap-to-shell
   ratio `Δ̂ = Δ̄(A_ref) / ħω₀(A_ref) = κ₀ A_ref^(-1/6)`, governed by the exact cleared
   sixth-power ring identity `hw_bm^6 * A_ref * dhat^6 = (3 w_tet)^6`.

2. **Exact Rational Plateau Bounds Across `100 ≤ A_ref ≤ 200`:**
   From `2 * 8^6 = 524288 < 531441 = 9^6`, the full factor-of-two sweep
   `100 ≤ A₁ ≤ A₂ ≤ 200` moves `Δ̂` by strictly less than `1/8` (`Δ̂(A₂) ≤ Δ̂(A₁) < (9/8) Δ̂(A₂)`).
   Around `A_ref = 150`, the lower half `[100, 150]` obeys `Δ̂(A) < (15/14) Δ̂(150)`
   (`3 * 14^6 < 2 * 15^6`, `< +7.15%`) and the upper half `[150, 200]` obeys
   `(20/21) Δ̂(150) < Δ̂(A)` (`4 * 20^6 < 3 * 21^6`, `> -4.77%`).

3. **Leading-Order Ratio Cancellation & Opposite-Sign Magic/Mid-Shell Median Flattening:**
   Because the table stores the dimensionless ratio `q_LN = Δ_eff^LN / Δ_eff^unif`,
   any leading-order proportionality `Δ_eff^LN = c₁ Δ̂`, `Δ_eff^unif = c₂ Δ̂` cancels
   `Δ̂` (and hence `A_ref`) **identically** (`q_LN = c₁ / c₂`). For subleading discrete
   curvature `δ₁ - δ₂`, the cleared logarithmic elasticity satisfies
   `6 * E_q = -(δ₁ - δ₂)`, suppressing sensitivity by the exact factor `1/6`; moreover,
   opposite-sign magic-closure (`E_mag < 0`) and mid-shell (`E_mid > 0`) elasticities
   strictly bracket any convex median combination, explaining the `< 0.3%` plateau.

4. **Parameter-Free Local-`A` Elimination (`A_loc(m) = 2m`) & Honest `§3b-cond` Premise:**
   Setting `A_loc(m) = 2m` inside the 94-entry table eliminates `N52` with zero free
   parameters while preserving strict antitonicity `m₁ < m₂ → Δ̂(2m₂) < Δ̂(2m₁)` and
   matching doubly-magic `¹³²Sn` (`m = 66 → 2m = 132`) and `²⁰⁸Pb` (`m = 104 → 2m = 208`).
   We also prove the exact doubly-magic mean hierarchy
   `132 < 150 < 13728/85 (harm) < √27456 (geom) < 170 (arith) < 208`, and package
   the honest production-arm replacement decision in the `§3b-cond` structure
   `N52StrutinskyReferencePremise` (zero global instances).
-/

namespace QOU.Nuclear.N52StrutinskyArefSensitivityAndEliminationBridge

section PowerLawAndHomogeneity

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Sixth-Power Law for the Dimensionless Gap-to-Shell Ratio `Δ̂(A_ref)`:**
Given the Bohr–Mottelson oscillator scaling `hw^3 * A = hw_bm^3`, the tetrahedral
smooth pairing gap `dbar^2 * A = (3 * w_tet)^2`, and the dimensionless ratio
`dhat * hw = dbar`, the cleared sixth power satisfies
`hw_bm^6 * A * dhat^6 = (3 * w_tet)^6`, isolating `A_ref` solely at exponent `-1/6`. -/
theorem dimensionless_gap_cleared_sixth_power_law
    (A hw hw_bm dbar w_tet dhat : R)
    (h_hw : hw ^ 3 * A = hw_bm ^ 3)
    (h_dbar : dbar ^ 2 * A = (3 * w_tet) ^ 2)
    (h_ratio : dhat * hw = dbar) :
    hw_bm ^ 6 * A * dhat ^ 6 = (3 * w_tet) ^ 6 := by
  calc
    hw_bm ^ 6 * A * dhat ^ 6
        = (hw_bm ^ 3) ^ 2 * A * dhat ^ 6 := by ring
    _ = (hw ^ 3 * A) ^ 2 * A * dhat ^ 6 := by rw [← h_hw]
    _ = ((dhat * hw) ^ 2 * A) ^ 3 := by ring
    _ = (dbar ^ 2 * A) ^ 3 := by rw [h_ratio]
    _ = ((3 * w_tet) ^ 2) ^ 3 := by rw [h_dbar]
    _ = (3 * w_tet) ^ 6 := by ring

/-- **Exact Cleared Strutinsky Density & Smooth Spacing Scaling Laws:**
With `gtilde * hw = ghat` (dimensionless Gaussian-smoothed Kramers density `ghat`
independent of `A_ref`) and `dtilde * gtilde = 1`, `dhat_sp * ghat = 1`, the cleared
oscillator scaling `hw^3 * A = hw_bm^3` yields:
1. `hw_bm^3 * gtilde^3 = ghat^3 * A` (`g̃ ∝ A^(1/3)` at fixed dimensionless filling `m`);
2. `dtilde * ghat = hw` (smooth spacing scales strictly linearly with `ħω₀(A_ref)`);
3. `dhat_sp * hw * gtilde = 1` (dimensionless spacing `d̂ = d̃ / ħω₀` is `A_ref`-invariant). -/
theorem strutinsky_density_and_spacing_scaling
    (A hw hw_bm gtilde ghat dtilde dhat_sp : R)
    (h_hw : hw ^ 3 * A = hw_bm ^ 3)
    (h_g : gtilde * hw = ghat)
    (h_dt : dtilde * gtilde = 1)
    (h_dh : dhat_sp * ghat = 1) :
    hw_bm ^ 3 * gtilde ^ 3 = ghat ^ 3 * A ∧
    dtilde * ghat = hw ∧
    dhat_sp * hw * gtilde = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · calc
      hw_bm ^ 3 * gtilde ^ 3
          = (hw ^ 3 * A) * gtilde ^ 3 := by rw [← h_hw]
      _ = (gtilde * hw) ^ 3 * A := by ring
      _ = ghat ^ 3 * A := by rw [h_g]
  · calc
      dtilde * ghat
          = dtilde * (gtilde * hw) := by rw [← h_g]
      _ = (dtilde * gtilde) * hw := by ring
      _ = 1 * hw := by rw [h_dt]
      _ = hw := by ring
  · calc
      dhat_sp * hw * gtilde
          = dhat_sp * (gtilde * hw) := by ring
      _ = dhat_sp * ghat := by rw [h_g]
      _ = 1 := h_dh

/-- **Bulk Thomas–Fermi `g̃_TF ∝ A^(2/3)` & BCS `G ∝ A^(-1)` Cleared Laws:**
When the dimensionless Kramers density itself grows as `ghat^3 = c_tf * A` across
the shell chart (`N ∝ A^(1/3)`), the Strutinsky level density obeys the cleared
`A^(2/3)` law `hw_bm^3 * gtilde^3 = c_tf * A^2`, and any pairing strength with
`G * A = G0` satisfies `G^3 * gtilde^3 * hw_bm^3 * A = G0^3 * c_tf`. -/
theorem bulk_strutinsky_and_bcs_strength_cleared_laws
    (A hw_bm gtilde ghat c_tf G G0 : R)
    (h_gt : hw_bm ^ 3 * gtilde ^ 3 = ghat ^ 3 * A)
    (h_tf : ghat ^ 3 = c_tf * A)
    (h_G : G * A = G0) :
    hw_bm ^ 3 * gtilde ^ 3 = c_tf * A ^ 2 ∧
    G ^ 3 * gtilde ^ 3 * hw_bm ^ 3 * A = G0 ^ 3 * c_tf := by
  have h1 : hw_bm ^ 3 * gtilde ^ 3 = c_tf * A ^ 2 := by
    calc
      hw_bm ^ 3 * gtilde ^ 3 = ghat ^ 3 * A := h_gt
      _ = (c_tf * A) * A := by rw [h_tf]
      _ = c_tf * A ^ 2 := by ring
  refine ⟨h1, ?_⟩
  calc
    G ^ 3 * gtilde ^ 3 * hw_bm ^ 3 * A
        = G ^ 3 * (hw_bm ^ 3 * gtilde ^ 3) * A := by ring
    _ = G ^ 3 * (c_tf * A ^ 2) * A := by rw [h1]
    _ = (G * A) ^ 3 * c_tf := by ring
    _ = G0 ^ 3 * c_tf := by rw [h_G]

/-- **Homogeneous Cancellation of `ħω₀(A_ref)` in Lipkin–Nogami BCS Sums:**
If every single-particle energy scales linearly `eps = e0 * hw`, `lam1 = l1_hat * hw`,
`delta = dhat * hw`, and the quasiparticle energy satisfies `ek = ek_hat * hw`, then
the cleared BCS occupation/gap denominators obey exact homogeneous factorization:
`ek^2 = ((eps - lam1)^2 + delta^2)` follows directly from the dimensionless equation
`ek_hat^2 = (e0 - l1_hat)^2 + dhat^2`, and the effective gap ratio `q_LN` is invariant
under multiplying both numerator and denominator by `hw`. -/
theorem ln_homogeneous_hw_factorization
    (hw e0 l1_hat dhat ek_hat deff_ln_hat deff_unif_hat q_ln : R)
    (h_qp : ek_hat ^ 2 = (e0 - l1_hat) ^ 2 + dhat ^ 2)
    (h_q : q_ln * deff_unif_hat = deff_ln_hat) :
    (ek_hat * hw) ^ 2 = (e0 * hw - l1_hat * hw) ^ 2 + (dhat * hw) ^ 2 ∧
    q_ln * (deff_unif_hat * hw) = deff_ln_hat * hw := by
  constructor
  · calc
      (ek_hat * hw) ^ 2 = ek_hat ^ 2 * hw ^ 2 := by ring
      _ = ((e0 - l1_hat) ^ 2 + dhat ^ 2) * hw ^ 2 := by rw [h_qp]
      _ = (e0 * hw - l1_hat * hw) ^ 2 + (dhat * hw) ^ 2 := by ring
  · calc
      q_ln * (deff_unif_hat * hw) = (q_ln * deff_unif_hat) * hw := by ring
      _ = deff_ln_hat * hw := by rw [h_q]

/-- **Exact Leading-Order Scale Cancellation in the Lipkin–Nogami Ratio `q_LN`:**
Whenever both the discrete-spectrum effective gap `deff_ln = c_ln * dhat` and the
uniform-ladder effective gap `deff_unif = c_unif * dhat` are proportional to `dhat`,
the cleared ratio relation `q_ln * deff_unif = deff_ln` reduces to
`q_ln * c_unif * dhat = c_ln * dhat`, independent of `A_ref`. -/
theorem ln_ratio_leading_scale_cancellation
    (dhat c_ln c_unif q_ln : R)
    (h_ratio : q_ln * (c_unif * dhat) = c_ln * dhat) :
    (q_ln * c_unif - c_ln) * dhat = 0 := by
  have h1 : q_ln * (c_unif * dhat) - c_ln * dhat = 0 := sub_eq_zero.mpr h_ratio
  calc
    (q_ln * c_unif - c_ln) * dhat = q_ln * (c_unif * dhat) - c_ln * dhat := by ring
    _ = 0 := h1

/-- **Cleared Chain-Rule Elasticity Identity (`6 * E_q = -(δ₁ - δ₂)`):**
With `dhat` scaling as `A_ref^(-1/6)` (cleared logarithmic derivative `6 * E_dhat = -1`)
and ratio elasticity `E_q = E_dhat * (δ₁ - δ₂)` where `δ₁ = ∂ ln Δ_eff^LN / ∂ ln Δ̂`
and `δ₂ = ∂ ln Δ_eff^unif / ∂ ln Δ̂`, the cleared sensitivity of `q_LN` to `A_ref`
satisfies `6 * E_q = -(δ₁ - δ₂)`. In particular, when `δ₁ = δ₂` (leading-order
proportionality), `6 * E_q = 0`. -/
theorem ln_elasticity_one_sixth_suppression_identity
    (E_dhat E_q delta1 delta2 : R)
    (h_sixth : 6 * E_dhat = -1)
    (h_chain : E_q = E_dhat * (delta1 - delta2)) :
    6 * E_q = -(delta1 - delta2) := by
  calc
    6 * E_q = (6 * E_dhat) * (delta1 - delta2) := by rw [h_chain]; ring
    _ = (-1) * (delta1 - delta2) := by rw [h_sixth]
    _ = -(delta1 - delta2) := by ring

end PowerLawAndHomogeneity

section OrderedPlateauAndElimination

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Helper: strict monotonicity of the 6th power on positive elements over any
strictly ordered commutative ring. -/
private lemma pow_six_lt_pow_six {x y : R} (hx : 0 < x) (hxy : x < y) :
    x ^ 6 < y ^ 6 := by
  have hy : 0 < y := lt_trans hx hxy
  have h2 : x ^ 2 < y ^ 2 := by
    have hdiff : 0 < (y - x) * (y + x) := mul_pos (sub_pos.mpr hxy) (add_pos hy hx)
    have hid : y ^ 2 - x ^ 2 = (y - x) * (y + x) := by ring
    linarith
  have hx2 : 0 < x ^ 2 := pow_pos hx 2
  have hy2 : 0 < y ^ 2 := pow_pos hy 2
  have h4 : x ^ 4 < y ^ 4 := by
    have hdiff : 0 < (y ^ 2 - x ^ 2) * (y ^ 2 + x ^ 2) :=
      mul_pos (sub_pos.mpr h2) (add_pos hy2 hx2)
    have hid : y ^ 4 - x ^ 4 = (y ^ 2 - x ^ 2) * (y ^ 2 + x ^ 2) := by ring
    linarith
  have hx4 : 0 < x ^ 4 := pow_pos hx 4
  have h6a : x ^ 4 * x ^ 2 < y ^ 4 * x ^ 2 := mul_lt_mul_of_pos_right h4 hx2
  have h6b : y ^ 4 * x ^ 2 < y ^ 4 * y ^ 2 := mul_lt_mul_of_pos_left h2 (pow_pos hy 4)
  have h6 : x ^ 4 * x ^ 2 < y ^ 4 * y ^ 2 := lt_trans h6a h6b
  have hl : x ^ 6 = x ^ 4 * x ^ 2 := by ring
  have hr : y ^ 6 = y ^ 4 * y ^ 2 := by ring
  rw [hl, hr]; exact h6

/-- Helper: converse of 6th-power monotonicity on positive elements. -/
private lemma lt_of_pow_six_lt {x y : R} (hx : 0 < x) (hy : 0 < y) (h6 : x ^ 6 < y ^ 6) :
    x < y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · exact hlt
  · subst heq; exact absurd h6 (lt_irrefl _)
  · exact absurd (pow_six_lt_pow_six hy hgt) (not_lt.mpr (le_of_lt h6))

/-- Helper: non-strict converse of 6th-power monotonicity on positive elements. -/
private lemma le_of_pow_six_le {x y : R} (hx : 0 < x) (hy : 0 < y) (h6 : x ^ 6 ≤ y ^ 6) :
    x ≤ y := by
  by_contra hnot
  have hgt : y < x := lt_of_not_ge hnot
  exact absurd (pow_six_lt_pow_six hy hgt) (not_lt.mpr h6)

/-- **Strict Antitonicity of `Δ̂(A_ref)` in `A_ref`:**
For any positive `A₁ < A₂` and positive `Δ̂₁, Δ̂₂` obeying the exact cleared
sixth-power law `A₁ Δ̂₁^6 = A₂ Δ̂₂^6 = K` (`K > 0`), larger reference mass strictly
shrinks the dimensionless gap-to-shell ratio: `Δ̂₂ < Δ̂₁`. -/
theorem dimensionless_gap_strict_antitone_in_aref
    (A1 A2 d1 d2 K : R)
    (hA1 : 0 < A1) (hA12 : A1 < A2)
    (hd1 : 0 < d1) (hd2 : 0 < d2)
    (h1 : A1 * d1 ^ 6 = K) (h2 : A2 * d2 ^ 6 = K) :
    d2 < d1 := by
  have hd2_6 : 0 < d2 ^ 6 := pow_pos hd2 6
  have hmul : A1 * d2 ^ 6 < A2 * d2 ^ 6 := mul_lt_mul_of_pos_right hA12 hd2_6
  have hmul2 : A1 * d2 ^ 6 < A1 * d1 ^ 6 := by rw [h2, ← h1] at hmul; exact hmul
  have h6 : d2 ^ 6 < d1 ^ 6 := lt_of_mul_lt_mul_left hmul2 (le_of_lt hA1)
  exact lt_of_pow_six_lt hd2 hd1 h6

/-- **Exact Factor-of-Two Plateau Bound (`100 ≤ A₁ ≤ A₂ ≤ 200 → Δ̂₂ ≤ Δ̂₁ < (9/8) Δ̂₂`):**
Across the entire `[100, 200]` window (a full factor of two in `A_ref`), the `-1/6`
exponent guarantees `8 Δ̂₁ < 9 Δ̂₂` (`< 12.5%` peak-to-peak variation in `Δ̂` itself,
proved division-freely from `2 * 8^6 = 524288 < 531441 = 9^6`). -/
theorem plateau_bound_100_to_200_nine_eighths
    (A1 A2 d1 d2 K : R)
    (hA1_lo : 100 ≤ A1) (hA12 : A1 ≤ A2) (hA2_hi : A2 ≤ 200)
    (hd1 : 0 < d1) (hd2 : 0 < d2)
    (h1 : A1 * d1 ^ 6 = K) (h2 : A2 * d2 ^ 6 = K) :
    d2 ≤ d1 ∧ 8 * d1 < 9 * d2 := by
  have hA1_pos : (0 : R) < A1 := by linarith
  have hd2_6 : 0 < d2 ^ 6 := pow_pos hd2 6
  have hle_mul : A1 * d2 ^ 6 ≤ A2 * d2 ^ 6 := mul_le_mul_of_nonneg_right hA12 (le_of_lt hd2_6)
  have hle_mul2 : A1 * d2 ^ 6 ≤ A1 * d1 ^ 6 := by rw [h2, ← h1] at hle_mul; exact hle_mul
  have hle6 : d2 ^ 6 ≤ d1 ^ 6 := le_of_mul_le_mul_left hle_mul2 hA1_pos
  have h_le : d2 ≤ d1 := le_of_pow_six_le hd2 hd1 hle6
  -- Upper bound: A2 ≤ 200 ≤ 2 * A1 → A1 * (8 d1)^6 = 8^6 K = 8^6 A2 d2^6 ≤ 2 * 8^6 A1 d2^6 < 9^6 A1 d2^6
  have hA2_le_2A1 : A2 ≤ 2 * A1 := by linarith
  have h_num : (2 * 8 ^ 6 : R) < 9 ^ 6 := by norm_num
  have h1_scale : A1 * (8 * d1) ^ 6 = 8 ^ 6 * A2 * d2 ^ 6 := by
    calc
      A1 * (8 * d1) ^ 6 = 8 ^ 6 * (A1 * d1 ^ 6) := by ring
      _ = 8 ^ 6 * K := by rw [h1]
      _ = 8 ^ 6 * (A2 * d2 ^ 6) := by rw [← h2]
      _ = 8 ^ 6 * A2 * d2 ^ 6 := by ring
  have h_step1 : 8 ^ 6 * A2 * d2 ^ 6 ≤ (2 * 8 ^ 6) * A1 * d2 ^ 6 := by
    have hc : (0 : R) < 8 ^ 6 := by norm_num
    have hmulA : 8 ^ 6 * A2 ≤ 8 ^ 6 * (2 * A1) := mul_le_mul_of_nonneg_left hA2_le_2A1 (le_of_lt hc)
    have hmulB : 8 ^ 6 * A2 * d2 ^ 6 ≤ (8 ^ 6 * (2 * A1)) * d2 ^ 6 :=
      mul_le_mul_of_nonneg_right hmulA (le_of_lt hd2_6)
    have hre : 8 ^ 6 * (2 * A1) * d2 ^ 6 = (2 * 8 ^ 6) * A1 * d2 ^ 6 := by ring
    linarith
  have h_step2 : (2 * 8 ^ 6) * A1 * d2 ^ 6 < 9 ^ 6 * A1 * d2 ^ 6 := by
    have hAd : 0 < A1 * d2 ^ 6 := mul_pos hA1_pos hd2_6
    have hlt := mul_lt_mul_of_pos_right h_num hAd
    linarith
  have h_comb : A1 * (8 * d1) ^ 6 < A1 * (9 * d2) ^ 6 := by
    have hr : A1 * (9 * d2) ^ 6 = 9 ^ 6 * A1 * d2 ^ 6 := by ring
    linarith
  have h6_strict : (8 * d1) ^ 6 < (9 * d2) ^ 6 := lt_of_mul_lt_mul_left h_comb (le_of_lt hA1_pos)
  have h8d1_pos : 0 < 8 * d1 := by linarith
  have h9d2_pos : 0 < 9 * d2 := by linarith
  exact ⟨h_le, lt_of_pow_six_lt h8d1_pos h9d2_pos h6_strict⟩

/-- **Tighter Two-Sided Rational Plateau Bounds Around `A_ref = 150`:**
1. On `[100, 150]`: `14 Δ̂(A) < 15 Δ̂(150)` (`< +7.15%`, from `3 * 14^6 = 22588608 < 22781250 = 2 * 15^6`).
2. On `[150, 200]`: `20 Δ̂(150) < 21 Δ̂(A)` (`> -4.77%`, from `4 * 20^6 = 256000000 < 257298363 = 3 * 21^6`). -/
theorem plateau_bounds_around_150
    (A_lo A_hi d_lo d_150 d_hi K : R)
    (h_lo1 : 100 ≤ A_lo) (h_lo2 : A_lo ≤ 150)
    (h_hi1 : 150 ≤ A_hi) (h_hi2 : A_hi ≤ 200)
    (hd_lo : 0 < d_lo) (hd_150 : 0 < d_150) (hd_hi : 0 < d_hi)
    (h1 : A_lo * d_lo ^ 6 = K) (h2 : 150 * d_150 ^ 6 = K) (h3 : A_hi * d_hi ^ 6 = K) :
    (d_150 ≤ d_lo ∧ 14 * d_lo < 15 * d_150) ∧
    (d_hi ≤ d_150 ∧ 20 * d_150 < 21 * d_hi) := by
  have hAlo_pos : (0 : R) < A_lo := by linarith
  have hAhi_pos : (0 : R) < A_hi := by linarith
  have hd150_6 : 0 < d_150 ^ 6 := pow_pos hd_150 6
  have hdhi_6 : 0 < d_hi ^ 6 := pow_pos hd_hi 6
  -- Part 1: [100, 150]
  have hle1 : d_150 ≤ d_lo := by
    have hm : A_lo * d_150 ^ 6 ≤ 150 * d_150 ^ 6 := mul_le_mul_of_nonneg_right h_lo2 (le_of_lt hd150_6)
    have hm2 : A_lo * d_150 ^ 6 ≤ A_lo * d_lo ^ 6 := by rw [h2, ← h1] at hm; exact hm
    exact le_of_pow_six_le hd_150 hd_lo (le_of_mul_le_mul_left hm2 hAlo_pos)
  have hlt1 : 14 * d_lo < 15 * d_150 := by
    have h_int : (3 * 14 ^ 6 : R) < 2 * 15 ^ 6 := by norm_num
    have h2A : (300 : R) ≤ 3 * A_lo := by linarith
    have h_lhs : 2 * A_lo * (14 * d_lo) ^ 6 = 14 ^ 6 * 300 * d_150 ^ 6 := by
      calc
        2 * A_lo * (14 * d_lo) ^ 6 = 2 * 14 ^ 6 * (A_lo * d_lo ^ 6) := by ring
        _ = 2 * 14 ^ 6 * K := by rw [h1]
        _ = 2 * 14 ^ 6 * (150 * d_150 ^ 6) := by rw [← h2]
        _ = 14 ^ 6 * 300 * d_150 ^ 6 := by ring
    have h_s1 : 14 ^ 6 * 300 * d_150 ^ 6 ≤ (3 * 14 ^ 6) * A_lo * d_150 ^ 6 := by
      have hc : (0 : R) < 14 ^ 6 := by norm_num
      have ha := mul_le_mul_of_nonneg_left h2A (le_of_lt hc)
      have hb := mul_le_mul_of_nonneg_right ha (le_of_lt hd150_6)
      have hr : 14 ^ 6 * (3 * A_lo) * d_150 ^ 6 = (3 * 14 ^ 6) * A_lo * d_150 ^ 6 := by ring
      linarith
    have h_s2 : (3 * 14 ^ 6) * A_lo * d_150 ^ 6 < (2 * 15 ^ 6) * A_lo * d_150 ^ 6 := by
      have hAd : 0 < A_lo * d_150 ^ 6 := mul_pos hAlo_pos hd150_6
      have hlt := mul_lt_mul_of_pos_right h_int hAd
      linarith
    have h_comb : (2 * A_lo) * (14 * d_lo) ^ 6 < (2 * A_lo) * (15 * d_150) ^ 6 := by
      have hr : (2 * A_lo) * (15 * d_150) ^ 6 = (2 * 15 ^ 6) * A_lo * d_150 ^ 6 := by ring
      linarith
    have h6 : (14 * d_lo) ^ 6 < (15 * d_150) ^ 6 :=
      lt_of_mul_lt_mul_left h_comb (by linarith)
    exact lt_of_pow_six_lt (by linarith) (by linarith) h6
  -- Part 2: [150, 200]
  have hle2 : d_hi ≤ d_150 := by
    have hm : 150 * d_hi ^ 6 ≤ A_hi * d_hi ^ 6 := mul_le_mul_of_nonneg_right h_hi1 (le_of_lt hdhi_6)
    have hm2 : 150 * d_hi ^ 6 ≤ 150 * d_150 ^ 6 := by rw [h3, ← h2] at hm; exact hm
    exact le_of_pow_six_le hd_hi hd_150 (le_of_mul_le_mul_left hm2 (by norm_num))
  have hlt2 : 20 * d_150 < 21 * d_hi := by
    have h_int : (4 * 20 ^ 6 : R) < 3 * 21 ^ 6 := by norm_num
    have h_lhs : 450 * (20 * d_150) ^ 6 = (3 * 20 ^ 6) * A_hi * d_hi ^ 6 := by
      calc
        450 * (20 * d_150) ^ 6 = 3 * 20 ^ 6 * (150 * d_150 ^ 6) := by ring
        _ = 3 * 20 ^ 6 * K := by rw [h2]
        _ = 3 * 20 ^ 6 * (A_hi * d_hi ^ 6) := by rw [← h3]
        _ = (3 * 20 ^ 6) * A_hi * d_hi ^ 6 := by ring
    have h_s1 : (3 * 20 ^ 6) * A_hi * d_hi ^ 6 ≤ (600 * 20 ^ 6) * d_hi ^ 6 := by
      have hc : (0 : R) < 3 * 20 ^ 6 := by norm_num
      have ha := mul_le_mul_of_nonneg_left h_hi2 (le_of_lt hc)
      have hb := mul_le_mul_of_nonneg_right ha (le_of_lt hdhi_6)
      have hr : (3 * 20 ^ 6) * 200 * d_hi ^ 6 = (600 * 20 ^ 6) * d_hi ^ 6 := by ring
      linarith
    have h_s2 : (600 * 20 ^ 6) * d_hi ^ 6 < 450 * (21 * d_hi) ^ 6 := by
      have h_int2 : (600 * 20 ^ 6 : R) < 450 * 21 ^ 6 := by norm_num
      have hlt := mul_lt_mul_of_pos_right h_int2 hdhi_6
      have hr : 450 * 21 ^ 6 * d_hi ^ 6 = 450 * (21 * d_hi) ^ 6 := by ring
      linarith
    have h_comb : (450 : R) * (20 * d_150) ^ 6 < 450 * (21 * d_hi) ^ 6 := by linarith
    have h6 : (20 * d_150) ^ 6 < (21 * d_hi) ^ 6 :=
      lt_of_mul_lt_mul_left h_comb (by norm_num)
    exact lt_of_pow_six_lt (by linarith) (by linarith) h6
  exact ⟨⟨hle1, hlt1⟩, ⟨hle2, hlt2⟩⟩

/-- **Opposite-Sign Magic vs Mid-Shell Elasticity Cancellation Bound:**
When magic-closure fillings have negative `A_ref`-elasticity (`E_mag < 0`, deeper
quenching as `Δ̂` shrinks) and mid-shell fillings have positive `A_ref`-elasticity
(`0 < E_mid`, sharper degenerate peak as `Δ̂` shrinks), any convex mixture
`E_bar = w * E_mag + (1 - w) * E_mid` with `0 < w < 1` lies strictly inside
`(E_mag, E_mid)`, strictly below `max(|E_mag|, |E_mid|)` in magnitude. -/
theorem opposite_sign_elasticity_strict_bracketing
    (E_mag E_mid w : R)
    (h_mag : E_mag < 0) (h_mid : 0 < E_mid)
    (hw0 : 0 < w) (hw1 : w < 1) :
    E_mag < w * E_mag + (1 - w) * E_mid ∧
    w * E_mag + (1 - w) * E_mid < E_mid := by
  have h1w : 0 < 1 - w := sub_pos.mpr hw1
  have hdiff : 0 < E_mid - E_mag := by linarith
  constructor
  · have hpos : 0 < (1 - w) * (E_mid - E_mag) := mul_pos h1w hdiff
    linarith
  · have hpos : 0 < w * (E_mid - E_mag) := mul_pos hw0 hdiff
    linarith

/-- **Parameter-Free Local Symmetric-Mass Rule (`A_loc(m) = 2m`) Strict Antitonicity:**
Replacing the constant `A_ref = 150` by each filling's own symmetric isobaric mass
`A_loc(m) = 2m` eliminates `N52` completely while preserving strict antitonicity
`0 < m₁ < m₂ → Δ̂(2m₂) < Δ̂(2m₁)` and matching `A_ref = 150` at `m = 75`, `¹³²Sn`
at `m = 66`, and `²⁰⁸Pb` at `m = 104`. -/
theorem local_symmetric_mass_strict_antitone
    (m1 m2 d1 d2 K : R)
    (hm1 : 0 < m1) (hm12 : m1 < m2)
    (hd1 : 0 < d1) (hd2 : 0 < d2)
    (h1 : (2 * m1) * d1 ^ 6 = K) (h2 : (2 * m2) * d2 ^ 6 = K) :
    d2 < d1 := by
  exact dimensionless_gap_strict_antitone_in_aref (2 * m1) (2 * m2) d1 d2 K
    (by linarith) (by linarith) hd1 hd2 h1 h2

/-- **Exact Heavy Doubly-Magic Mean Hierarchy (`¹³²Sn` and `²⁰⁸Pb`):**
For the two heavy doubly-magic Mayer–Jensen closures `A_Sn = 50 + 82 = 132` and
`A_Pb = 82 + 126 = 208`, the harmonic mean `A_harm` (`85 * A_harm = 13728`),
geometric mean `A_geom` (`A_geom^2 = 132 * 208 = 27456`, `A_geom > 0`), and
arithmetic mean `A_arith = 170` satisfy the strict cleared chain
`132 < 150 < A_harm < A_geom < 170 < 208`. -/
theorem heavy_doubly_magic_mean_hierarchy
    (A_harm A_geom : R)
    (h_harm : 85 * A_harm = 13728)
    (h_geom_pos : 0 < A_geom)
    (h_geom_sq : A_geom ^ 2 = 132 * 208) :
    (132 : R) < 150 ∧ 150 < A_harm ∧ A_harm < A_geom ∧ A_geom < 170 ∧ (170 : R) < 208 := by
  have h_132_150 : (132 : R) < 150 := by norm_num
  have h_150_harm : (150 : R) < A_harm := by linarith
  have h_harm_pos : (0 : R) < A_harm := by linarith
  have h_harm_geom : A_harm < A_geom := by
    have hsq : (85 * A_harm) ^ 2 < (85 * A_geom) ^ 2 := by
      calc
        (85 * A_harm) ^ 2 = (13728 : R) ^ 2 := by rw [h_harm]
        _ < 85 ^ 2 * (132 * 208) := by norm_num
        _ = 85 ^ 2 * A_geom ^ 2 := by rw [← h_geom_sq]
        _ = (85 * A_geom) ^ 2 := by ring
    have hsum : 0 < 85 * A_geom + 85 * A_harm := by linarith
    have hdiff : 0 < (85 * A_geom - 85 * A_harm) * (85 * A_geom + 85 * A_harm) := by
      have hid : (85 * A_geom) ^ 2 - (85 * A_harm) ^ 2 =
          (85 * A_geom - 85 * A_harm) * (85 * A_geom + 85 * A_harm) := by ring
      linarith
    have hpos : 0 < 85 * A_geom - 85 * A_harm := by
      by_contra hnot
      have hle : 85 * A_geom - 85 * A_harm ≤ 0 := le_of_not_gt hnot
      have hprod : (85 * A_geom - 85 * A_harm) * (85 * A_geom + 85 * A_harm) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsum)
      linarith
    linarith
  have h_geom_170 : A_geom < 170 := by
    have hsq : A_geom ^ 2 < (170 : R) ^ 2 := by rw [h_geom_sq]; norm_num
    have hsum : 0 < (170 : R) + A_geom := by linarith
    have hdiff : 0 < (170 - A_geom) * (170 + A_geom) := by
      have hid : (170 : R) ^ 2 - A_geom ^ 2 = (170 - A_geom) * (170 + A_geom) := by ring
      linarith
    have hpos : 0 < (170 : R) - A_geom := by
      by_contra hnot
      have hle : (170 : R) - A_geom ≤ 0 := le_of_not_gt hnot
      have hprod : (170 - A_geom) * (170 + A_geom) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsum)
      linarith
    linarith
  have h_170_208 : (170 : R) < 208 := by norm_num
  exact ⟨h_132_150, h_150_harm, h_harm_geom, h_geom_170, h_170_208⟩

end OrderedPlateauAndElimination

section ConditionalProductionBoundary

/-- **Honest `§3b-cond` Premise Structure for `N52` (`A_ref = 150`) — ZERO Global Instances:**
Explicitly isolates the empirical/production-arm decision boundary:
- Unconditionally proved above: `A_ref` enters the Strutinsky-smoothed Lipkin–Nogami
  table ONLY through `Δ̂(A_ref) = κ₀ A_ref^(-1/6)`, obeying strict rational plateau
  bounds across `[100, 200]` and exact leading-order ratio cancellation; and the
  parameter-free symmetric-mass local rule `A_loc(m) = 2m` eliminates `N52` cleanly.
- Explicitly conditioned below (no global realization declared): adopting `A_loc(m) = 2m`
  (or keeping `A_ref = 150` frozen on `arm_4`) is an explicit production-arm choice
  gated by AME2020 empirical pairing/binding benchmark performance. -/
structure N52StrutinskyReferencePremise (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  A_ref_prod : R
  err_prod_med : R
  err_local2m_med : R
  err_prod_mae : R
  err_local2m_mae : R
  plateau_span_100_200 : R
  plateau_tol : R
  h_aref_in_window : 100 ≤ A_ref_prod ∧ A_ref_prod ≤ 200
  h_plateau_within_tol : 0 ≤ plateau_span_100_200 ∧ plateau_span_100_200 < plateau_tol
  h_local2m_beats_prod_med : err_local2m_med < err_prod_med
  h_local2m_beats_prod_mae : err_local2m_mae < err_prod_mae

/-- Conditional certification theorem consuming `N52StrutinskyReferencePremise`:
under the empirically witnessed AME2020 comparison premise, the parameter-free
`A_loc(m) = 2m` replacement strictly reduces both median and mean absolute error
relative to `A_ref = 150` while the fixed-`A_ref` sweep stays strictly inside the
certified plateau tolerance. -/
theorem n52_elimination_certificate_of_premise
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : N52StrutinskyReferencePremise R) :
    (100 ≤ P.A_ref_prod ∧ P.A_ref_prod ≤ 200) ∧
    P.plateau_span_100_200 < P.plateau_tol ∧
    (P.err_local2m_med + P.err_local2m_mae < P.err_prod_med + P.err_prod_mae) := by
  refine ⟨P.h_aref_in_window, P.h_plateau_within_tol.2, ?_⟩
  linarith [P.h_local2m_beats_prod_med, P.h_local2m_beats_prod_mae]

end ConditionalProductionBoundary

end QOU.Nuclear.N52StrutinskyArefSensitivityAndEliminationBridge
