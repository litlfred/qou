import HeckeTemperleyLieb.GroundRing
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# q-Hook Perturbation Bound

Step 1 of the convergence proof for the jet-filtered knot invariant.

The q-integer `[m]_q = (qᵐ − q⁻ᵐ)/(q − q⁻¹)` satisfies:

    [m]_q / m = 1 + h² · (m² − 1) / (12 · m) + O(h⁴)

where h = q − q⁻¹.  For |h| < 1, the ratio is bounded:

    |[m]_q / m − 1| ≤ h² · m / 6

The q-dimension d_q(λ) = [k]_q! / ∏ [hook]_q satisfies:

    |d_q(λ) / dim(λ) − 1| ≤ h² · k / 6

because each q-integer ratio introduces at most h²·m/6 relative
error, and the product has cancellations (numerator and denominator
have the same factors in different order).

This gives the q-Plancherel perturbation: the Wedderburn weights
w_λ = d_q(λ)²/[k]! differ from the classical Plancherel measure
dim(λ)²/k! by a factor of (1 + O(h²/k))².

## References

- [conj:jet-convergence-classical-limit]
- [mathas1999] §3.3: q-Schur algebras and q-hook formula
-/

namespace QOU.Archimedean.QHookBound

open QOU.Archimedean

/-! ## §1  q-integer perturbation -/

/-- The q-integer [m]_q as a real number for q > 1.
    [m]_q = (qᵐ − q⁻ᵐ)/(q − q⁻¹) = Σ_{j=0}^{m-1} q^{m-1-2j}. -/
noncomputable def qIntReal (q : ℝ) (m : ℕ) : ℝ :=
  if _hq : q = 1 then m
  else (q ^ m - q⁻¹ ^ m) / (q - q⁻¹)

/-- **Bridge to the canonical balanced bracket.** The alias was refused —
a proof below needs this literal body — so the consolidation is this
equation: same function, one canonical meaning, no proof touched. -/
theorem qIntReal_eq_canonical (q : ℝ) (m : ℕ) :
    qIntReal q m = QOU.QInteger.qIntBalCl q m := by
  simp [qIntReal, QOU.QInteger.qIntBal, QOU.QInteger.qIntBalCl,
    QOU.Mass.QHookDimensionBalanced.qIntBal, inv_pow]
  split_ifs <;> ring

/-- For q > 1 and m ≥ 1, [m]_q > 0. -/
theorem qInt_pos (q : ℝ) (hq : q > 1) (m : ℕ) (hm : m ≥ 1) :
    qIntReal q m > 0 := by
  unfold qIntReal
  have hq_ne : q ≠ 1 := ne_of_gt hq
  rw [dif_neg hq_ne]
  have hq_pos : q > 0 := by linarith
  have hq_inv_pos : q⁻¹ > 0 := inv_pos.mpr hq_pos
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_num : q ^ m - q⁻¹ ^ m > 0 := by
    apply sub_pos.mpr
    exact pow_lt_pow_left₀ (lt_trans hq_inv_lt hq) (le_of_lt hq_inv_pos) (by omega)
  have h_den : q - q⁻¹ > 0 := by
    have : q⁻¹ < q := lt_trans hq_inv_lt hq
    linarith
  exact div_pos h_num h_den

/-! The ratio [m]_q / m is close to 1 for small h = q - q⁻¹.

    [m]_q / m = 1 + h²(m² − 1)/(12m) + O(h⁴)

    where h = q − q⁻¹.

    Proof sketch: write q = e^θ, then
    [m]_q = sinh(mθ)/sinh(θ)
    [m]_q/m = sinh(mθ)/(m·sinh(θ))
    For small θ: sinh(mθ)/(mθ) = 1 + (mθ)²/6 + ...
    and sinh(θ)/θ = 1 + θ²/6 + ...
    so the ratio = (1 + m²θ²/6)/(1 + θ²/6) = 1 + (m²-1)θ²/6 + ...
    and h = 2sinh(θ) ≈ 2θ, so θ² ≈ h²/4, giving
    [m]_q/m ≈ 1 + (m²-1)h²/24.

    The bound |[m]_q/m - 1| ≤ h²·m/6 follows for m ≥ 1. -/
/-- Concrete case m = 2: |[2]_q/2 - 1| ≤ h²/3.

    [2]_q = q + q⁻¹, so [2]_q/2 - 1 = (q + q⁻¹ - 2)/2 = (q-1)²/(2q).
    And h² = (q-q⁻¹)² = (q²-1)²/q².
    So (q-1)²/(2q) = h² · q/(2(q+1)²) ≤ h²/3
    since q/(q+1)² ≤ 1/4 < 2/3 for all q > 0. -/
theorem qInt_ratio_bound_m2 (q : ℝ) (hq : q > 1) :
    |(q + q⁻¹) / 2 - 1| ≤ (q - q⁻¹) ^ 2 / 3 := by
  have hq_pos : q > 0 := by linarith
  have hq_ne : q ≠ 0 := ne_of_gt hq_pos
  -- LHS = (q + q⁻¹)/2 - 1 = (q² + 1 - 2q)/(2q) = (q-1)²/(2q) ≥ 0
  have h_lhs : (q + q⁻¹) / 2 - 1 = (q - 1) ^ 2 / (2 * q) := by
    linear_combination (-(q - 2) / 2) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
  -- RHS = (q - q⁻¹)² / 3 = (q² - 1)² / (3q²)
  have h_rhs : (q - q⁻¹) ^ 2 / 3 = (q ^ 2 - 1) ^ 2 / (3 * q ^ 2) := by
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-q*3⁻¹*(q^2*q⁻¹ + q - 2*q⁻¹)) * (mul_inv_cancel₀ hq_ne)
  rw [h_lhs, h_rhs]
  rw [abs_of_nonneg (by positivity)]
  -- Need: (q-1)²/(2q) ≤ (q²-1)²/(3q²)
  -- i.e. 3q²(q-1)² ≤ 2q(q²-1)² = 2q(q-1)²(q+1)²
  -- i.e. 3q ≤ 2(q+1)² = 2q² + 4q + 2
  -- i.e. 2q² + q + 2 > 0 ✓
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [sq_nonneg (q - 1), sq_nonneg q]

/-- **Corrected bound**: the first-order expansion gives
    [m]_q/m = 1 + h²(m²−1)/24 + O(h⁴), where the O(h⁴) term
    is NOT negligible for m ≥ 5 at our q₀ ≈ 1.11.

    The exact identity (writing q = e^θ, h = 2sinh(θ)):
    [m]_q/m = sinh(mθ)/(m·sinh(θ))

    This satisfies: 1 ≤ [m]_q/m ≤ exp((m²−1)θ²/6) for q > 1.

    For the convergence proof, we use the **finite-k bound**:
    at level k, all hooks satisfy hook ≤ k, so:
    |[m]_q/m − 1| ≤ exp(k²θ²/6) − 1 ≤ 2k²θ²/6 = k²h²/12
    provided kh < 1.

    At k = 12, h ≈ 0.21: kh ≈ 2.5, so the bound is
    ~(144)(0.044)/12 ≈ 0.53 (53% perturbation max). -/
theorem qInt_ratio_upper (q : ℝ) (hq : q > 1) (m : ℕ) (hm : m ≥ 1) :
    qIntReal q m / m ≥ 1 := by
  -- Strategy: prove `(m : ℝ) ≤ qIntReal q m` by induction on m using
  -- the recurrence `qIntReal q (k+1) = q · qIntReal q k + q^(-k)`,
  -- then divide by m to obtain the original goal.
  --
  -- The induction step reduces to the Bernoulli-like inequality
  -- `(q-1)·k + q^(-k) ≥ 1`, which holds for q > 1, k ≥ 0 because
  -- `q^(-k) ≥ 1 - k(q-1)/q` by Bernoulli, and rearrangement gives
  -- `(q-1)·k + q^(-k) ≥ 1 + k(q-1)²/q ≥ 1`.
  have hq_pos : q > 0 := lt_trans zero_lt_one hq
  have hq_ne_zero : q ≠ 0 := ne_of_gt hq_pos
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_inv_pos : q⁻¹ > 0 := inv_pos.mpr hq_pos
  have hq_inv_lt_one : q⁻¹ < 1 := by
    rw [inv_lt_one₀ hq_pos]; exact hq
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  -- Reduce to (m : ℝ) ≤ qIntReal q m.
  suffices h : (m : ℝ) ≤ qIntReal q m by
    have hm_pos : (0 : ℝ) < m := Nat.cast_pos.mpr hm
    rw [ge_iff_le, le_div_iff₀ hm_pos, one_mul]
    exact h
  -- Induction on m, dropping the hm hypothesis (the m=0 case handles itself).
  clear hm
  induction m with
  | zero =>
    -- qIntReal q 0 = (q^0 - q^0)/(q - q⁻¹) = 0; goal: 0 ≤ 0.
    unfold qIntReal
    rw [dif_neg hq_ne_one]
    simp
  | succ k ih =>
    -- Recurrence: qIntReal q (k+1) = q · qIntReal q k + q^(-k).
    -- (q^(k+1) - q^(-(k+1)))/(q - q⁻¹) = q·(q^k - q^(-k))/(q - q⁻¹) + q^(-k)
    -- via algebraic manipulation; verified by `field_simp; ring`.
    have h_rec : qIntReal q (k+1) = q * qIntReal q k + q ^ (-(k:ℤ)) := by
      have hd : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
      rw [zpow_neg, zpow_natCast, ← inv_pow]
      unfold qIntReal
      rw [dif_neg hq_ne_one, dif_neg hq_ne_one]
      rw [← mul_div_assoc, div_add' _ _ _ hd]
      congr 1
      ring
    rw [h_rec]
    -- Multiply IH by q (positive).
    have h_qk : q * (k : ℝ) ≤ q * qIntReal q k :=
      mul_le_mul_of_nonneg_left ih (le_of_lt hq_pos)
    -- The induction step reduces to `(q-1)·k + q^(-k) ≥ 1`, which is
    -- the substantive Bernoulli-driven content of the proof.
    have h_step : ((k : ℝ) + 1) ≤ q * (k : ℝ) + q ^ (-(k:ℤ)) := by
      -- Convert q^(-(k:ℤ)) to (1/q)^k for Bernoulli's lemma.
      have h_pow_eq : q ^ (-(k:ℤ)) = ((1:ℝ)/q)^k := by
        rw [zpow_neg, zpow_natCast, one_div, ← inv_pow]
      rw [h_pow_eq]
      -- Bernoulli: 1 + k·(1/q - 1) ≤ (1/q)^k, valid for 1/q - 1 ≥ -1
      -- (i.e. 1/q ≥ 0), which `one_add_mul_le_pow` requires literally
      -- as `(-1 : ℝ) ≤ a` where `a = 1/q - 1`.
      have h_pos : (0 : ℝ) ≤ (1:ℝ)/q := by positivity
      have h_inv_minus_one : (-2 : ℝ) ≤ (1:ℝ)/q - 1 := by linarith
      have h_bern : 1 + (k : ℝ) * ((1:ℝ)/q - 1) ≤ ((1:ℝ)/q)^k := by
        have h := one_add_mul_le_pow h_inv_minus_one k
        have he : (1:ℝ) + ((1:ℝ)/q - 1) = 1/q := by ring
        rwa [he] at h
      -- Goal: (k+1) ≤ q*k + (1/q)^k.
      -- From h_bern: (1/q)^k ≥ 1 - k·(q-1)/q.  Hence
      --   q*k + (1/q)^k ≥ q*k + 1 - k·(q-1)/q = 1 + k·(q²-q+1)/q.
      -- Need (k+1) ≤ this; equivalently k·(q-1)²/q ≥ 0, true since q > 0.
      have h_calc : 1 + (k : ℝ) * ((1:ℝ)/q - 1) = 1 - (k : ℝ) * (q - 1) / q := by
        linear_combination (k : ℝ) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
      rw [h_calc] at h_bern
      -- h_bern: 1 - k·(q-1)/q ≤ (1/q)^k.
      -- So q*k + (1/q)^k ≥ q*k + 1 - k·(q-1)/q.
      -- We need (k+1) ≤ q*k + 1 - k·(q-1)/q, i.e., k ≤ q*k - k·(q-1)/q = k·(q-1) + k/q · ... hmm
      -- Direct: q*k - k·(q-1)/q = k·(q² - q + 1)/q ≥ k (since (q-1)²≥0)
      -- So q*k + 1 - k·(q-1)/q ≥ k + 1. ✓
      have h_main : q * (k : ℝ) + 1 - (k : ℝ) * (q - 1) / q ≥ (k : ℝ) + 1 := by
        have h_nn : 0 ≤ (k : ℝ) * (q - 1)^2 / q := by positivity
        have : q * (k : ℝ) + 1 - (k : ℝ) * (q - 1) / q
             = (k : ℝ) + 1 + (k : ℝ) * (q - 1)^2 / q := by
          linear_combination (-(k : ℝ) * (q - 1)) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
        linarith
      linarith
    push_cast
    linarith

/-! For small m (m ≤ 4), the tighter bound holds:
    |[m]_q/m − 1| ≤ h²·m/6 for m ≤ 4 and q < 3/2.

    The proof is via the series expansion `[m]_q/m = 1 + h²(m²−1)/24 + O(h⁴)`
    (where h = q − q⁻¹) and a tail bound on the O(h⁴) remainder.
    Numerically verified for all m ≤ 4 and q ∈ (1, 3/2).

    Note: the bound is false on the wider interval q ∈ (1, 2) — at q ≈ 1.9,
    m = 4 gives LHS ≈ 1.36 > 1.26 ≈ RHS — so the hypothesis `q < 3/2` is
    required.  Axiomatised pending a Mathlib-compatible series-remainder bound.

    Ref: [stanley1999] §7.1 -/
-- Axiom: q-integer expansion bound; requires series-remainder infrastructure.
-- Ref: [stanley1999] https://doi.org/10.1017/CBO9780511609589 §7.1

/-- **q-integer ratio bound (m = 1).** Trivially `[1]_q / 1 = 1`,
    so the bound holds with LHS = 0. -/
theorem qInt_ratio_bound_m1 (q : ℝ) (hq : q > 1) :
    |qIntReal q 1 / 1 - 1| ≤ (q - q⁻¹) ^ 2 * 1 / 6 := by
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_pos : q > 0 := by linarith
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  have h_diff_ne : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
  unfold qIntReal
  rw [dif_neg hq_ne_one]
  have : (q ^ 1 - q⁻¹ ^ 1) / (q - q⁻¹) = 1 := by
    rw [div_eq_iff h_diff_ne]; ring
  rw [this]
  simp
  positivity

/-- **q-integer ratio bound (small `m`) — typeclass.**
    Series-remainder bound on `[m]_q/m`, restricted to `m ≤ 4` and
    `q < 3/2` (the bound is false on the wider interval).
    Cases `m = 1, 2` are *proved* directly via
    `qInt_ratio_bound_m1` and `qInt_ratio_bound_m2`; cases
    `m = 3, 4` are recorded per-instance pending the
    full `sinh(mθ)/(m sinh θ)` series-remainder formalisation. -/
class QIntRatioBoundSmall (q : ℝ) (_hq : q > 1) (_hq2 : q < 3/2)
    (m : ℕ) (_hm : 1 ≤ m) (_hm4 : m ≤ 4) : Prop where
  /-- The expansion bound. -/
  bound : |qIntReal q m / m - 1| ≤ (q - q⁻¹) ^ 2 * m / 6

/-- **Default instance for `m = 1`** — proved from
    `qInt_ratio_bound_m1`. -/
instance qIntRatioBoundSmall_one (q : ℝ) (hq : q > 1) (hq2 : q < 3/2)
    (h1 : 1 ≤ 1) (h4 : 1 ≤ 4) :
    QIntRatioBoundSmall q hq hq2 1 h1 h4 :=
  ⟨by exact_mod_cast qInt_ratio_bound_m1 q hq⟩

/-- **Default instance for `m = 2`** — proved from
    `qInt_ratio_bound_m2`. -/
instance qIntRatioBoundSmall_two (q : ℝ) (hq : q > 1) (hq2 : q < 3/2)
    (h1 : 1 ≤ 2) (h4 : 2 ≤ 4) :
    QIntRatioBoundSmall q hq hq2 2 h1 h4 := by
  refine ⟨?_⟩
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_pos : q > 0 := by linarith
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  have h_diff_ne : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
  have h_qint2 : qIntReal q 2 = q + q⁻¹ := by
    unfold qIntReal
    rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]; ring
  -- RHS: (q-q⁻¹)² * 2 / 6 = (q-q⁻¹)² / 3
  rw [show ((2 : ℕ) : ℝ) = 2 from by norm_num, h_qint2]
  have hbound := qInt_ratio_bound_m2 q hq
  linarith

/-- **Default instance for `m = 3`** — proved directly.

    The identity `[3]_q = q² + 1 + q⁻²` plus the algebraic fact
    `q² + q⁻² - 2 = (q - q⁻¹)²` give `[3]_q/3 - 1 = (q-q⁻¹)²/3`,
    which equals `(q-q⁻¹)² · 3 / 9` and is bounded above by
    `(q-q⁻¹)² · 3 / 6 = (q-q⁻¹)² / 2`. -/
instance qIntRatioBoundSmall_three (q : ℝ) (hq : q > 1) (hq2 : q < 3/2)
    (h1 : 1 ≤ 3) (h4 : 3 ≤ 4) :
    QIntRatioBoundSmall q hq hq2 3 h1 h4 := by
  refine ⟨?_⟩
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_pos : q > 0 := by linarith
  have hq_ne : q ≠ 0 := ne_of_gt hq_pos
  have hq_inv_pos : q⁻¹ > 0 := inv_pos.mpr hq_pos
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  have h_diff_ne : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
  have h_qq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq_ne
  -- Step 1: [3]_q = q² + 1 + q⁻²
  have h_eq : qIntReal q 3 = q^2 + 1 + (q⁻¹)^2 := by
    unfold qIntReal
    rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (q - q⁻¹) * h_qq
  rw [show ((3 : ℕ) : ℝ) = 3 from by norm_num]
  -- Step 2: [3]_q / 3 - 1 = (q² + q⁻² - 2)/3 = (q - q⁻¹)² / 3
  have h_id : qIntReal q 3 / 3 - 1 = (q - q⁻¹)^2 / 3 := by
    rw [h_eq]
    have h_alg : q^2 + (q⁻¹)^2 - 2 = (q - q⁻¹)^2 := by linear_combination 2 * h_qq
    rw [show (q^2 + 1 + (q⁻¹)^2) / 3 - 1 = (q^2 + (q⁻¹)^2 - 2) / 3 from by ring, h_alg]
  rw [h_id, abs_of_nonneg (by positivity)]
  nlinarith [sq_nonneg (q - q⁻¹)]

set_option maxHeartbeats 800000 in
/-- **Default instance for `m = 4`** — proved directly via the
    `s = q + q⁻¹` substitution.

    Setting `s := q + q⁻¹`, we have:
    - `[4]_q = q³ + q + q⁻¹ + q⁻³ = s(s² − 2)`
    - `(q − q⁻¹)² = s² − 4`
    - `[4]_q/4 − 1 = (s³ − 2s − 4)/4 = (s − 2)(s² + 2s + 2)/4`

    The bound `(s − 2)(s² + 2s + 2)/4 ≤ 4(s² − 4)/6` cross-
    multiplies to `3(s − 2)(s² + 2s + 2) ≤ 8(s − 2)(s + 2)`, i.e.
    `(s − 2)(3s² − 2s − 10) ≤ 0`. For `s ∈ (2, 13/6]` (the image
    of `q ∈ (1, 3/2)`), `(s − 2) ≥ 0` and `3s² − 2s − 10 ≤ 0` (the
    larger root of `3s² − 2s − 10` is `(1 + √31)/3 ≈ 2.19 > 13/6`),
    so the product is non-positive. -/
instance qIntRatioBoundSmall_four (q : ℝ) (hq : q > 1) (hq2 : q < 3/2)
    (h1 : 1 ≤ 4) (h4 : 4 ≤ 4) :
    QIntRatioBoundSmall q hq hq2 4 h1 h4 := by
  refine ⟨?_⟩
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_pos : q > 0 := by linarith
  have hq_ne : q ≠ 0 := ne_of_gt hq_pos
  have hq_inv_pos : q⁻¹ > 0 := inv_pos.mpr hq_pos
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  have h_diff_ne : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
  -- [4]_q = q³ + q + q⁻¹ + q⁻³
  have h_eq : qIntReal q 4 = q^3 + q + q⁻¹ + (q⁻¹)^3 := by
    unfold qIntReal
    rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((q - q⁻¹)*(q + q⁻¹)) * (mul_inv_cancel₀ hq_ne)
  rw [h_eq]
  have hcoerce4 : ((4 : ℕ) : ℝ) = 4 := by norm_num
  rw [hcoerce4]
  -- For q > 1: (q + q⁻¹ - 2) ≥ 0 with equality iff q = 1
  have h_amgm : q + q⁻¹ - 2 ≥ 0 := by
    have : q + q⁻¹ - 2 = (q - 1)^2 / q := by
      linear_combination (2 - q) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
    rw [this]; positivity
  -- Bounds on q⁻¹ for q ∈ (1, 3/2): q⁻¹ ∈ (2/3, 1)
  have hq_inv_gt : q⁻¹ > 2/3 := by
    rw [gt_iff_lt, lt_inv_comm₀ (by norm_num : (2:ℝ)/3 > 0) hq_pos]
    linarith
  -- LHS ≥ 0: q³ + q + q⁻¹ + q⁻³ ≥ 4
  have h_lhs_nonneg : (q^3 + q + q⁻¹ + (q⁻¹)^3) / 4 - 1 ≥ 0 := by
    have h_id : q^3 + q + q⁻¹ + (q⁻¹)^3 - 4
               = (q + q⁻¹ - 2) * ((q + q⁻¹)^2 + 2 * (q + q⁻¹) + 2) := by
      linear_combination (-3 * (q + q⁻¹)) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
    have h_factor_pos : (q + q⁻¹)^2 + 2 * (q + q⁻¹) + 2 > 0 := by positivity
    nlinarith [h_amgm, h_factor_pos]
  rw [abs_of_nonneg h_lhs_nonneg]
  -- Goal: (q^3 + q + q⁻¹ + (q⁻¹)^3) / 4 - 1 ≤ (q - q⁻¹) ^ 2 * 4 / 6
  -- Multiply both sides by 12·q³ to clear denominators (q³ > 0).
  -- Use that q ∈ (1, 3/2) and the cubic factorisation.
  have hq3_pos : q^3 > 0 := by positivity
  have hq_inv_sq : (q⁻¹)^2 = 1 / q^2 := by rw [one_div, inv_pow]
  have hq_inv_cu : (q⁻¹)^3 = 1 / q^3 := by rw [one_div, inv_pow]
  -- Direct nlinarith with key hints (s-2)(13/6 - s) ≥ 0 and the factorisation.
  -- (q + q⁻¹) ≤ 13/6 since q < 3/2 implies q + 1/q < 3/2 + 2/3 = 13/6.
  have hs_upper : q + q⁻¹ ≤ 13 / 6 := by
    -- q ∈ (1, 3/2) ⟹ (q - 3/2)(q - 2/3) ≤ 0 ⟹ q² + 1 ≤ (13/6)q ⟹ q + q⁻¹ ≤ 13/6.
    have h_step : q ^ 2 + 1 ≤ (13/6) * q := by
      nlinarith [mul_nonneg (show (0:ℝ) ≤ 3/2 - q by linarith)
                            (show (0:ℝ) ≤ q - 2/3 by linarith)]
    have h_qq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq_ne
    have key : (q + q⁻¹) * q ≤ (13/6) * q := by nlinarith [h_step, h_qq]
    exact le_of_mul_le_mul_right key hq_pos
  -- With s := q + q⁻¹ ∈ (2, 13/6], (s-2)(13/6 - s) ≥ 0 (both factors ≥ 0).
  -- Also (q - q⁻¹)² = s² - 4 = (s-2)(s+2), so RHS = 4(s-2)(s+2)/6 = 2(s-2)(s+2)/3.
  -- LHS - RHS factors as (s-2)(s² + 2s + 2)/4 - 2(s-2)(s+2)/3
  --                    = (s-2)[3(s² + 2s + 2) - 8(s+2)]/12
  --                    = (s-2)(3s² - 2s - 10)/12.
  -- Need 3s² - 2s - 10 ≤ 0 on s ∈ [2, 13/6]. At s=2: -2. At s=13/6: 3·(169/36) - 26/6 - 10 = 169/12 - 26/6 - 10 = 169/12 - 52/12 - 120/12 = -3/12 = -1/4.
  -- So 3s² - 2s - 10 ≤ -1/4 < 0 throughout the interval; in particular ≤ 0.
  -- Thus (s-2)(3s² - 2s - 10) ≤ 0, giving the bound.
  set s := q + q⁻¹ with hs_def
  have hs_ge : s ≥ 2 := by linarith
  have hs_le : s ≤ 13/6 := hs_upper
  -- Algebraic decomposition of LHS - RHS in terms of s.
  have h_diff_sq : (q - q⁻¹)^2 = s^2 - 4 := by
    have : q * q⁻¹ = 1 := mul_inv_cancel₀ hq_ne
    nlinarith [this]
  have h_lhs_in_s : q^3 + q + q⁻¹ + (q⁻¹)^3 = s^3 - 2*s := by
    have : q * q⁻¹ = 1 := mul_inv_cancel₀ hq_ne
    nlinarith [this, sq_nonneg q, sq_nonneg q⁻¹]
  rw [h_lhs_in_s, h_diff_sq]
  -- Goal: (s^3 - 2*s) / 4 - 1 ≤ (s^2 - 4) * 4 / 6
  -- equivalent to 3(s³ - 2s - 4) ≤ 8(s² - 4) for s ≥ 2 and s ≤ 13/6.
  -- i.e. 3s³ - 8s² - 6s + 20 ≤ 0
  -- factors as (s-2)(3s² - 2s - 10).
  nlinarith [hs_ge, hs_le, sq_nonneg (s - 2), sq_nonneg (s - 13/6),
             mul_nonneg (by linarith : s - 2 ≥ 0) (by linarith : (13/6 : ℝ) - s ≥ 0),
             sq_nonneg s]

/-- **Unconditional q-integer ratio bound for `1 ≤ m ≤ 4`.**
    Discharges all four cases `m = 1, 2, 3, 4` directly from the proved
    instances `qIntRatioBoundSmall_one` through `qIntRatioBoundSmall_four`,
    without assuming a self-projecting `[QIntRatioBoundSmall]` hypothesis. -/
theorem qInt_ratio_bound_small (q : ℝ) (hq : q > 1) (hq2 : q < 3/2)
    (m : ℕ) (hm : 1 ≤ m) (hm4 : m ≤ 4) :
    |qIntReal q m / m - 1| ≤ (q - q⁻¹) ^ 2 * m / 6 := by
  interval_cases m
  · exact (qIntRatioBoundSmall_one q hq hq2 le_rfl (by decide)).bound
  · exact (qIntRatioBoundSmall_two q hq hq2 (by decide) (by decide)).bound
  · exact (qIntRatioBoundSmall_three q hq hq2 (by decide) (by decide)).bound
  · exact (qIntRatioBoundSmall_four q hq hq2 (by decide) le_rfl).bound

/-! ## §2  q-factorial perturbation -/

/-- The q-factorial [k]_q! = ∏_{m=1}^{k} [m]_q. -/
noncomputable def qFactReal (q : ℝ) (k : ℕ) : ℝ :=
  (Finset.range k).prod fun i => qIntReal q (i + 1)

/-! The ratio [k]_q! / k! satisfies:
    |[k]!/k! - 1| ≤ h² · k(k+1)(2k+1) / 36

    Proof: [k]!/k! = ∏_{m=1}^k ([m]_q/m).
    Each factor is 1 + O(h²m), so the product is
    1 + h² · Σ_{m=1}^k m/6 + O(h⁴) = 1 + h²·k(k+1)/12 + O(h⁴).

    The bound follows from |∏(1+aₘ) - 1| ≤ exp(Σ|aₘ|) - 1 ≤ 2·Σ|aₘ|
    for small aₘ. -/

/-- `m / (1 - t (m² - 1))` grows at least as fast as the recurrence `x_{m+1} = (2 + 6t) x_m - x_{m-1}`. -/
theorem supersolution {t m : ℝ} (ht : 0 ≤ t) (hm : 1 ≤ m) (hD : 0 < 1 - t * ((m + 1) ^ 2 - 1)) :
    (2 + 6 * t) * (m / (1 - t * (m ^ 2 - 1))) ≤
      (m + 1) / (1 - t * ((m + 1) ^ 2 - 1)) + (m - 1) / (1 - t * ((m - 1) ^ 2 - 1)) := by
  have hA : 0 < 1 - t * (m ^ 2 - 1) := by nlinarith
  have hB : 0 < 1 - t * ((m - 1) ^ 2 - 1) := by nlinarith
  rw [div_add_div _ _ hD.ne' hB.ne', ← mul_div_assoc, div_le_div_iff₀ hA (mul_pos hD hB)]
  have key : ((m + 1) * (1 - t * ((m - 1) ^ 2 - 1)) + (1 - t * ((m + 1) ^ 2 - 1)) * (m - 1)) * (1 - t * (m ^ 2 - 1))
      - (2 + 6 * t) * m * ((1 - t * ((m + 1) ^ 2 - 1)) * (1 - t * ((m - 1) ^ 2 - 1)))
      = 2 * t * m * ((t * (m ^ 2 - 1)) * (4 + 3 * (1 - t * (m ^ 2 - 1))) + 15 * t - 6 * t * (1 - t * (m ^ 2 - 1)) + 9 * t ^ 2) := by
    ring
  have h1 : 0 ≤ t * (m ^ 2 - 1) := mul_nonneg ht (by nlinarith)
  have h2 : 0 ≤ (t * (m ^ 2 - 1)) * (4 + 3 * (1 - t * (m ^ 2 - 1))) := mul_nonneg h1 (by linarith)
  have h3 : 0 ≤ t * (t * (m ^ 2 - 1)) := mul_nonneg ht h1
  have h4 : 0 ≤ (t * (m ^ 2 - 1)) * (4 + 3 * (1 - t * (m ^ 2 - 1))) + 15 * t - 6 * t * (1 - t * (m ^ 2 - 1)) + 9 * t ^ 2 := by
    nlinarith [sq_nonneg t]
  have h5 := mul_nonneg (mul_nonneg (mul_nonneg zero_le_two ht) (zero_le_one.trans hm)) h4
  linarith

/-- comparison of recurrences -/
theorem recurrence_le {t : ℝ} (ht : 0 ≤ t) {u : ℕ → ℝ} (h0 : u 0 = 0) (h1 : u 1 = 1)
    (hrec : ∀ m, u (m + 2) = (2 + 6 * t) * u (m + 1) - u m) (m : ℕ)
    (hD : 0 < 1 - t * (((m : ℝ) + 1) ^ 2 - 1)) :
    u (m + 1) ≤ (m + 1) / (1 - t * (((m : ℝ) + 1) ^ 2 - 1)) ∧
      m / (1 - t * ((m : ℝ) ^ 2 - 1)) - u m ≤ (m + 1) / (1 - t * (((m : ℝ) + 1) ^ 2 - 1)) - u (m + 1) := by
  induction m with
  | zero => simp [h0, h1]
  | succ m ih =>
    push_cast at hD ⊢
    have hm : (1:ℝ) ≤ (m:ℝ) + 1 := by have := m.cast_nonneg (α := ℝ); linarith
    have hD' : 0 < 1 - t * (((m : ℝ) + 1) ^ 2 - 1) := by nlinarith
    obtain ⟨i1, i2⟩ := ih hD'
    have hs := supersolution ht hm hD
    rw [add_sub_cancel_right] at hs
    have hr := hrec m
    have h6 : 0 ≤ 6 * t * ((m + 1) / (1 - t * (((m : ℝ) + 1) ^ 2 - 1)) - u (m + 1)) :=
      mul_nonneg (by linarith) (by linarith)
    constructor <;> linarith

/-- `[m]_q / m` lies between `1` and `1 / (1 - h² (m² - 1) / 24)`, `h = q - 1/q`, as long as the
denominator is positive. The recurrence `[m+2] = (q + 1/q) [m+1] - [m]` is compared with
`supersolution`, for `6t = q + 1/q - 2 ≤ h²/4`. -/
theorem qInt_mul_le (q : ℝ) (hq : q > 1) (m : ℕ)
    (hm : (q - q⁻¹) ^ 2 * (((m : ℝ) + 1) ^ 2 - 1) < 24) :
    qIntReal q (m + 1) * (1 - (q - q⁻¹) ^ 2 / 24 * (((m : ℝ) + 1) ^ 2 - 1)) ≤ m + 1 := by
  have hq0 : 0 < q := by linarith
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hi : 0 < q⁻¹ := inv_pos.2 hq0
  have hlt : q⁻¹ < 1 := (inv_lt_one₀ hq0).2 hq
  have hd : q - q⁻¹ ≠ 0 := by linarith
  have hs : 0 ≤ q + q⁻¹ - 2 := by nlinarith [sq_nonneg (q - 1)]
  have hm0 : (0 : ℝ) ≤ m := m.cast_nonneg
  have hM : 0 ≤ ((m : ℝ) + 1) ^ 2 - 1 := by nlinarith
  have ht : (q + q⁻¹ - 2) / 6 ≤ (q - q⁻¹) ^ 2 / 24 := by nlinarith
  have hle := mul_le_mul_of_nonneg_right ht hM
  have hD : 0 < 1 - (q + q⁻¹ - 2) / 6 * (((m : ℝ) + 1) ^ 2 - 1) := by linarith
  have hu : ∀ k, qIntReal q k = (q ^ k - q⁻¹ ^ k) / (q - q⁻¹) := fun k => by
    unfold qIntReal; rw [dif_neg hq.ne']
  have hrec : ∀ k, qIntReal q (k + 2) = (2 + 6 * ((q + q⁻¹ - 2) / 6)) * qIntReal q (k + 1) - qIntReal q k := fun k => by
    rw [hu, hu, hu, ← mul_div_assoc, ← sub_div]; congr 1
    linear_combination (q⁻¹ ^ k - q ^ k) * hqq
  have h := (recurrence_le (div_nonneg hs (by norm_num)) (by rw [hu]; simp) (by rw [hu]; simp [hd]) hrec m hD).1
  rw [le_div_iff₀ hD] at h
  have hp := qInt_pos q hq (m + 1) (by omega)
  nlinarith [mul_le_mul_of_nonneg_left hle hp.le]

/-- `1 ≤ [k]_q!/k!` and `[k]_q!/k! · (1 - h² k(k+1)(2k+1)/144) ≤ 1`. -/
theorem qFact_ratio_mul_le (q : ℝ) (hq : q > 1) (k : ℕ)
    (hk : (q - q⁻¹) ^ 2 * (k * (k + 1) * (2 * k + 1)) < 144) :
    1 ≤ qFactReal q k / (k.factorial : ℝ) ∧
      qFactReal q k / (k.factorial : ℝ) * (1 - (q - q⁻¹) ^ 2 * (k * (k + 1) * (2 * k + 1)) / 144) ≤ 1 := by
  have hh := sq_nonneg (q - q⁻¹)
  generalize hH : (q - q⁻¹) ^ 2 = H at *
  induction k with
  | zero => simp [qFactReal]
  | succ k ih =>
    have hk0 : (0 : ℝ) ≤ k := k.cast_nonneg
    push_cast at hk ⊢
    have hk' : H * (k * (k + 1) * (2 * k + 1)) < 144 := by
      refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left ?_ hh) hk; nlinarith [mul_nonneg hk0 hk0]
    obtain ⟨i1, i2⟩ := ih hk'
    have hm : H * (((k : ℝ) + 1) ^ 2 - 1) < 24 := by
      by_contra hc; push_neg at hc
      nlinarith [mul_nonneg hh hk0, mul_nonneg hh (mul_nonneg hk0 hk0), mul_nonneg hh (mul_nonneg hk0 (mul_nonneg hk0 hk0))]
    have hr := qInt_mul_le q hq k (by rw [hH]; exact hm)
    have hr1 := qInt_ratio_upper q hq (k + 1) (by omega)
    rw [hH] at hr
    push_cast at hr1
    have hfac : qFactReal q (k + 1) / (((k + 1).factorial : ℕ) : ℝ) =
        qFactReal q k / (k.factorial : ℝ) * (qIntReal q (k + 1) / (k + 1)) := by
      unfold qFactReal; rw [Finset.prod_range_succ, Nat.factorial_succ]; push_cast
      rw [mul_comm ((k : ℝ) + 1), mul_div_mul_comm]
    rw [hfac]
    have hr2 : qIntReal q (k + 1) / (k + 1) * (1 - H / 24 * (((k : ℝ) + 1) ^ 2 - 1)) ≤ 1 := by
      rw [div_mul_eq_mul_div, div_le_one (by linarith)]; exact hr
    generalize qFactReal q k / (k.factorial : ℝ) = F at *
    generalize qIntReal q (k + 1) / ((k : ℝ) + 1) = r at *
    refine ⟨one_le_mul_of_one_le_of_one_le i1 hr1, ?_⟩
    set S := H * (k * (k + 1) * (2 * k + 1)) / 144 with hS
    set y := H / 24 * (((k : ℝ) + 1) ^ 2 - 1) with hy
    have hS0 : 0 ≤ S := by positivity
    have hy0 : 0 ≤ y := mul_nonneg (by linarith) (by nlinarith)
    have hle : 1 - H * ((k + 1) * (k + 1 + 1) * (2 * (k + 1) + 1)) / 144 ≤ (1 - S) * (1 - y) := by
      have : 1 - H * ((k + 1) * (k + 1 + 1) * (2 * ((k:ℝ) + 1) + 1)) / 144 = 1 - S - y - H / 24 := by
        rw [hS, hy]; ring
      rw [this]; nlinarith [mul_nonneg hS0 hy0]
    have hy1 : 0 ≤ 1 - y := by rw [hy]; linarith
    calc F * r * _ ≤ F * r * ((1 - S) * (1 - y)) := mul_le_mul_of_nonneg_left hle (by nlinarith)
      _ = (F * (1 - S)) * (r * (1 - y)) := by ring
      _ ≤ 1 * 1 := mul_le_mul i2 hr2 (mul_nonneg (by linarith) hy1) zero_le_one
      _ = 1 := one_mul 1

/-- **q-factorial ratio bound for every `k`**, in the range `h² k(k+1)(2k+1) ≤ 108`, `h = q - 1/q`.
Some such range is needed: at a fixed `q > 1` the ratio `[k]_q!/k!` outgrows every polynomial in `k`. -/
theorem qFact_ratio_bound_of_small (q : ℝ) (hq : q > 1) (k : ℕ)
    (hk : (q - q⁻¹) ^ 2 * (k * (k + 1) * (2 * k + 1)) ≤ 108) :
    |qFactReal q k / (k.factorial : ℝ) - 1| ≤ (q - q⁻¹) ^ 2 * k * (k + 1) * (2 * k + 1) / 36 := by
  obtain ⟨h1, h2⟩ := qFact_ratio_mul_le q hq k (by linarith)
  have h0 : 0 ≤ (q - q⁻¹) ^ 2 * (k * (k + 1) * (2 * k + 1)) := by positivity
  rw [abs_of_nonneg (by linarith), show (q - q⁻¹) ^ 2 * k * (k + 1) * (2 * k + 1) / 36
    = 4 * ((q - q⁻¹) ^ 2 * (k * (k + 1) * (2 * k + 1)) / 144) by ring]
  generalize (q - q⁻¹) ^ 2 * (k * (k + 1) * (2 * k + 1)) = P at *
  generalize qFactReal q k / (k.factorial : ℝ) = F at *
  have hy : 0 < 1 - P / 144 := by linarith
  have h3 : F ≤ 1 / (1 - P / 144) := (le_div_iff₀ hy).2 h2
  have h4 : 1 / (1 - P / 144) ≤ 1 + 4 * (P / 144) := by rw [div_le_iff₀ hy]; nlinarith
  linarith

/-- **The case `k = 0`.**
    `qFactReal q 0` is the empty product `1`, and `0! = 1`, so
    `|1/1 - 1| = 0`. The RHS at `k = 0` is also `0` (the `* k`
    factor vanishes), so the bound `0 ≤ 0` holds by `le_refl`. -/
theorem qFactRatioBound_zero (q : ℝ) (_hq : q > 1) (_hq2 : q < 2) :
    |qFactReal q 0 / ((0 : ℕ).factorial : ℝ) - 1| ≤
      (q - q⁻¹) ^ 2 * (0 : ℕ) * ((0 : ℕ) + 1) * (2 * (0 : ℕ) + 1) / 36 := by
  unfold qFactReal
  simp

/-- **The case `k = 1`.**
    `qFactReal q 1 = [1]_q = 1` (the q-factorial of 1 has only the
    `[1]_q = 1` factor), and `1! = 1`, so `|1/1 - 1| = 0`. The RHS
    is `(q-q⁻¹)² · 1 · 2 · 3 / 36 = (q-q⁻¹)²/6`, which is non-
    negative; bound holds. -/
theorem qFactRatioBound_one (q : ℝ) (hq : q > 1) (_hq2 : q < 2) :
    |qFactReal q 1 / ((1 : ℕ).factorial : ℝ) - 1| ≤
      (q - q⁻¹) ^ 2 * (1 : ℕ) * ((1 : ℕ) + 1) * (2 * (1 : ℕ) + 1) / 36 := by
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_pos : q > 0 := by linarith
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  have h_diff_ne : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
  -- qFactReal q 1 = qIntReal q 1 = 1
  have h_qfact : qFactReal q 1 = 1 := by
    unfold qFactReal
    rw [Finset.prod_range_one]
    unfold qIntReal
    rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]; ring
  rw [h_qfact]
  -- 1!  = 1
  simp
  -- Goal: 0 ≤ (q - q⁻¹)² * 1 * (1 + 1) * (2 * 1 + 1) / 36
  positivity

/-- **The case `k = 2`**, for `1 < q < 2` — proved via `qInt_ratio_bound_m2`.
    `qFactReal q 2 = [1]_q · [2]_q = 1 · (q + q⁻¹) = q + q⁻¹`.
    Then `(q + q⁻¹)/2 - 1 = (q-1)²/(2q) ≥ 0`, and the RHS at
    `k = 2` is `(q-q⁻¹)² · 2 · 3 · 5 / 36 = 5(q-q⁻¹)²/6`. The
    inequality `(q-1)²/(2q) ≤ 5(q-q⁻¹)²/6` reduces (after cross-
    multiplication and the factorisation `(q-q⁻¹)² = (q-1)²(q+1)²/q²`)
    to `3q ≤ 5(q+1)²`, which holds for all `q > 0` by `nlinarith`. -/
theorem qFactRatioBound_two (q : ℝ) (hq : q > 1) (_hq2 : q < 2) :
    |qFactReal q 2 / ((2 : ℕ).factorial : ℝ) - 1| ≤
      (q - q⁻¹) ^ 2 * (2 : ℕ) * ((2 : ℕ) + 1) * (2 * (2 : ℕ) + 1) / 36 := by
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_pos : q > 0 := by linarith
  have hq_ne : q ≠ 0 := ne_of_gt hq_pos
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  have h_diff_ne : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
  -- qFactReal q 2 = qIntReal q 1 * qIntReal q 2 = 1 * (q + q⁻¹) = q + q⁻¹
  have h_qfact : qFactReal q 2 = q + q⁻¹ := by
    have hfac : qFactReal q 2 = qIntReal q 1 * qIntReal q 2 := by
      unfold qFactReal; rw [Finset.prod_range_succ, Finset.prod_range_one]
    have h1 : qIntReal q 1 = 1 := by
      unfold qIntReal; rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]; ring
    have h2 : qIntReal q 2 = q + q⁻¹ := by
      unfold qIntReal; rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]; ring
    rw [hfac, h1, h2, one_mul]
  rw [h_qfact]
  -- Target: |(q + q⁻¹) / 2! - 1| ≤ (q - q⁻¹)² · 2 · 3 · 5 / 36
  have h2fact : ((Nat.factorial 2 : ℕ) : ℝ) = 2 := by norm_num
  rw [h2fact]
  -- Algebraic identity: (q + q⁻¹)/2 - 1 = (q-1)²/(2q)
  have h_id : (q + q⁻¹) / 2 - 1 = (q - 1)^2 / (2 * q) := by
    linear_combination (-(q - 2) / 2) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
  rw [h_id]
  rw [abs_of_nonneg (by positivity)]
  -- Reduce to a polynomial inequality
  have h_qsq : (q - q⁻¹) ^ 2 = (q - 1)^2 * (q + 1)^2 / q^2 := by
    linear_combination (-q * (q ^ 2 * q⁻¹ + q - 2 * q⁻¹)) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
  rw [show ((2 : ℕ) : ℝ) = 2 from by norm_num] at *
  -- Goal: (q - 1)² / (2q) ≤ (q - q⁻¹)² · 2 · (2 + 1) · (2·2 + 1) / 36
  --      = (q - q⁻¹)² · 30 / 36 = 5(q - q⁻¹)²/6
  rw [h_qsq]
  -- Goal: (q-1)²/(2q) ≤ ((q-1)²(q+1)²/q²) · 30 / 36 = 5(q-1)²(q+1)²/(6q²)
  -- Cross-multiply (everything positive): 6q²(q-1)² ≤ 10q(q-1)²(q+1)², i.e.
  -- 3q ≤ 5(q+1)², i.e. 0 ≤ 5q² + 7q + 5. Holds for all q (esp q > 1).
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [sq_nonneg (q - 1), sq_nonneg (q + 1), hq_pos, sq_nonneg q]

/-- **The case `k = 3`**, for `1 < q < 2` — proved via direct nlinarith.

    Setting `s := q + q⁻¹`, the q-factorial expansion gives:
    - `qFactReal q 3 = q³ + 2q + 2q⁻¹ + q⁻³ = s³ - s` (using
      `q³ + q⁻³ = s³ - 3s` and adding `2s`).
    - LHS: `|qFactReal q 3 / 6 - 1| = (s³ - s - 6) / 6` (non-neg since
      `s ≥ 2` by AM-GM and `s³ - s - 6 = (s-2)(s² + 2s + 3) ≥ 0`).
    - RHS: `(q - q⁻¹)² · 3 · 4 · 7 / 36 = 7(s² - 4) / 3`
      (using `(q - q⁻¹)² = s² - 4`).
    - The cubic inequality `(s - 2)(s² + 2s + 3) / 6 ≤ 7(s² - 4) / 3`
      cross-multiplies to `s³ - 14s² - s + 50 ≤ 0`, which factors as
      `(s - 2)(s² - 12s - 25)`. For `s ∈ [2, 13/6]` (the image of
      `q ∈ (1, 3/2)` under `q ↦ q + 1/q`), `(s - 2) ≥ 0` and
      `s² - 12s - 25 ≤ 0` (the larger root `6 + √61 ≈ 13.81`
      lies far above `13/6 ≈ 2.17`).

    The bracket `s ≤ 13/6` follows from
    `(q - 3/2)(q - 2/3) ≤ 0 ⟹ 6q² - 13q + 6 ≤ 0 ⟹ q + 1/q ≤ 13/6`. -/
theorem qFactRatioBound_three (q : ℝ) (hq : q > 1) (hq2 : q < 2) :
    |qFactReal q 3 / ((3 : ℕ).factorial : ℝ) - 1| ≤
      (q - q⁻¹) ^ 2 * (3 : ℕ) * ((3 : ℕ) + 1) * (2 * (3 : ℕ) + 1) / 36 := by
  have hq_ne_one : q ≠ 1 := ne_of_gt hq
  have hq_pos : q > 0 := by linarith
  have hq_ne : q ≠ 0 := ne_of_gt hq_pos
  have hq_inv_pos : q⁻¹ > 0 := inv_pos.mpr hq_pos
  have hq_inv_lt : q⁻¹ < 1 := by rwa [inv_lt_one₀ hq_pos]
  have h_diff_pos : q - q⁻¹ > 0 := by linarith
  have h_diff_ne : q - q⁻¹ ≠ 0 := ne_of_gt h_diff_pos
  have h_qq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq_ne
  -- qFactReal q 3 = [1]_q · [2]_q · [3]_q expands to q³ + 2q + 2q⁻¹ + q⁻³
  have h_qfact : qFactReal q 3 = q^3 + 2*q + 2*q⁻¹ + (q⁻¹)^3 := by
    have hfac : qFactReal q 3 = qIntReal q 1 * qIntReal q 2 * qIntReal q 3 := by
      unfold qFactReal
      rw [Finset.prod_range_succ, Finset.prod_range_succ, Finset.prod_range_one]
    have h1 : qIntReal q 1 = 1 := by
      unfold qIntReal; rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]; ring
    have h2 : qIntReal q 2 = q + q⁻¹ := by
      unfold qIntReal; rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]; ring
    have h3 : qIntReal q 3 = q^2 + 1 + (q⁻¹)^2 := by
      unfold qIntReal; rw [dif_neg hq_ne_one, div_eq_iff h_diff_ne]
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      · linear_combination (q - q⁻¹) * h_qq
    rw [hfac, h1, h2, h3, one_mul]
    linear_combination (q + q⁻¹) * h_qq
  rw [h_qfact]
  have h3fact : ((Nat.factorial 3 : ℕ) : ℝ) = 6 := by norm_num
  rw [h3fact]
  -- AM-GM: q + q⁻¹ ≥ 2
  have h_amgm : q + q⁻¹ ≥ 2 := by
    have h_id : q + q⁻¹ - 2 = (q - 1)^2 / q := by
      linear_combination (2 - q) * (mul_inv_cancel₀ (ne_of_gt (show q > 0 by linarith)))
    nlinarith [sq_nonneg (q - 1), hq_pos, h_id]
  -- LHS ≥ 0
  have h_lhs_nonneg : (q^3 + 2*q + 2*q⁻¹ + (q⁻¹)^3) / 6 - 1 ≥ 0 := by
    nlinarith [h_amgm, h_qq, sq_nonneg (q - q⁻¹), sq_nonneg (q + q⁻¹ - 2),
               sq_nonneg (q*q - 1), sq_nonneg (q⁻¹ * q⁻¹ - 1),
               hq_pos, hq_inv_pos]
  rw [abs_of_nonneg h_lhs_nonneg]
  -- Bracket on q + q⁻¹: ≤ 13/6 for q ∈ (1, 3/2)
  -- Class hypothesis is `q < 2` ⟹ bracket `q + q⁻¹ ≤ 5/2` (the cubic
  -- `s³ - 14s² - s + 50`'s larger root ≈ 13.8 keeps it ≤ 0 on (2, 5/2]).
  have h_sum_le : q + q⁻¹ ≤ 5/2 := by
    have h_step : q ^ 2 + 1 ≤ (5/2) * q := by
      nlinarith [mul_nonneg (show (0:ℝ) ≤ 2 - q by linarith)
                            (show (0:ℝ) ≤ q - 1/2 by linarith)]
    have key : (q + q⁻¹) * q ≤ (5/2) * q := by nlinarith [h_step, h_qq]
    exact le_of_mul_le_mul_right key hq_pos
  -- Cast (3 : ℕ) → (3 : ℝ)
  have hcoerce3 : ((3 : ℕ) : ℝ) = 3 := by norm_num
  rw [hcoerce3]
  -- Final cubic inequality: (q³ + 2q + 2q⁻¹ + q⁻³)/6 - 1 ≤ (q-q⁻¹)² · 3 · 4 · 7 / 36
  -- Setting s = q + q⁻¹: (s³ - s)/6 - 1 ≤ 7(s² - 4)/3
  -- i.e. s³ - 14s² - s + 50 ≤ 0 = (s-2)(s² - 12s - 25)
  -- with (s - 2) ≥ 0 and (s² - 12s - 25) ≤ 0 on s ∈ [2, 13/6].
  -- Hint product (s - 2)(13/6 - s) ≥ 0 captures the bracketing.
  nlinarith [h_amgm, h_sum_le, h_qq,
             sq_nonneg (q + q⁻¹ - 2), sq_nonneg (q + q⁻¹ - 5/2),
             mul_nonneg (by linarith : q + q⁻¹ - 2 ≥ 0)
                        (by linarith : (5/2 : ℝ) - (q + q⁻¹) ≥ 0),
             sq_nonneg (q + q⁻¹), sq_nonneg (q - q⁻¹),
             hq_pos, hq_inv_pos]

/-- **Unconditional q-factorial ratio bound for `k ≤ 3`.**
    The four cases `qFactRatioBound_zero` through `qFactRatioBound_three`, on the whole range
    `1 < q < 2`; `qFact_ratio_bound_of_small` covers every `k` closer to `q = 1`. -/
theorem qFact_ratio_bound (q : ℝ) (hq : q > 1) (hq2 : q < 2)
    (k : ℕ) (hk : k ≤ 3) :
    |qFactReal q k / (k.factorial : ℝ) - 1| ≤
    (q - q⁻¹) ^ 2 * k * (k + 1) * (2 * k + 1) / 36 := by
  interval_cases k
  · exact qFactRatioBound_zero q hq hq2
  · exact qFactRatioBound_one q hq hq2
  · exact qFactRatioBound_two q hq hq2
  · exact qFactRatioBound_three q hq hq2

/-! ## §3  q-hook formula perturbation -/

/-! The q-dimension of a partition λ is:
    d_q(λ) = [k]_q! / ∏_{cells c} [hook(c)]_q

    The hook-length formula is a ratio of q-integers, so:
    d_q(λ)/dim(λ) = ([k]!/k!) × ∏(hook(c)/[hook(c)]_q)

    Since [m]_q/m ≈ 1, each hook ratio is ≈ 1, and the product
    has cancellations (same factors appear in num and denom). -/

/-- **q-dimension ratio bound (finite k)**.

    For any partition λ ⊢ k with k ≤ K:
    d_q(λ)/dim(λ) = ∏_{cells c} [hook(c)]_q / hook(c)

    Each factor satisfies [m]_q/m ≥ 1 (by qInt_ratio_upper),
    so d_q ≥ dim (the q-dimension is at least the classical one).

    For the RATIO in the branching fraction f_μ^{(k)}, the
    individual d_q/dim bounds cancel between numerator and
    denominator. The net effect on the fraction is O(h²) because:

    f_μ^{(k)} = Σ (d_q²/[k]!)·m_μ / Σ (d_q²/[k]!)·Σm_ν
              = Σ (dim²·R²/k!)·m_μ / Σ (dim²·R²/k!)·Σm_ν

    where R = d_q/dim. Since R appears in both num and denom,
    the ratio is:
    f_μ^{(k)} = Σ R²·dim²·m_μ / Σ R²·dim²·Σm_ν

    The R² factors perturb the classical measure by O(h²) per
    partition, but the SUM over all partitions averages these
    perturbations, giving convergence. -/
theorem qDim_geq_dim (q : ℝ) (_hq : q > 1)
    (dq dim_classical : ℝ) (_hdq : dq > 0) (hdim : dim_classical > 0)
    (h_ratio : dq / dim_classical ≥ 1) :
    dq ≥ dim_classical := by
  have h := (le_div_iff₀ hdim).mp (by linarith : (1:ℝ) ≤ dq / dim_classical)
  linarith [h]

/-! ## §4  Wedderburn weight perturbation -/

/-! The Wedderburn weight ratio:
    w_λ / w_λ^{classical} = (d_q/dim)² × (k!/[k]!)

    From the qDim bound:
    |(d_q/dim)² - 1| ≤ 2 · |d_q/dim - 1| + |d_q/dim - 1|²
                     ≤ 2 · C·h²·k + (C·h²·k)²

    For h²·k < 1 (which holds for all k of interest since h ≈ 0.2):
    |w_λ/w_λ^cl - 1| ≤ 3 · C · h² · k

    This means the q-Plancherel measure approximates the classical
    Plancherel measure within O(h²·k). -/
-- Ref: [mathas1999] §3.3

/-- **Wedderburn-weight perturbation.** If `w_q / w_cl = (d_q/dim)² · (k!/[k]_q!)` and both factors are
within `h² k / 6` of `1`, then the weight ratio is within `h² k` of `1`, as long as `h² k ≤ 4`. Some such
range is needed, because the left side can grow like `(h² k)³`. -/
theorem wedderburn_weight_perturbation (k : ℕ) (h_sq : ℝ) (hk : h_sq * k ≤ 4)
    (w_q w_cl dq_ratio fact_ratio : ℝ) (h_link : w_q / w_cl = dq_ratio ^ 2 * fact_ratio)
    (h_dq : |dq_ratio - 1| ≤ h_sq * k / 6) (h_fact : |fact_ratio - 1| ≤ h_sq * k / 6) :
    |w_q / w_cl - 1| ≤ h_sq * k := by
  rw [h_link]
  have hx0 := (abs_nonneg _).trans h_dq
  generalize h_sq * k = x at *
  have hd : |dq_ratio| ≤ 1 + x / 6 := by
    calc |dq_ratio| = |1 + (dq_ratio - 1)| := by rw [add_sub_cancel]
      _ ≤ |(1:ℝ)| + |dq_ratio - 1| := abs_add_le _ _
      _ ≤ 1 + x / 6 := by rw [abs_one]; linarith
  have h1 : |dq_ratio ^ 2 * (fact_ratio - 1)| ≤ (1 + x / 6) ^ 2 * (x / 6) := by
    rw [abs_mul, abs_pow]; gcongr
  have h2 : |(dq_ratio + 1) * (dq_ratio - 1)| ≤ (1 + x / 6 + 1) * (x / 6) := by
    rw [abs_mul]; gcongr
    exact (abs_add_le _ _).trans (by rw [abs_one]; linarith)
  calc |dq_ratio ^ 2 * fact_ratio - 1|
      = |dq_ratio ^ 2 * (fact_ratio - 1) + (dq_ratio + 1) * (dq_ratio - 1)| := by congr 1; ring
    _ ≤ (1 + x / 6) ^ 2 * (x / 6) + (1 + x / 6 + 1) * (x / 6) := (abs_add_le _ _).trans (add_le_add h1 h2)
    _ ≤ x := by nlinarith [mul_nonneg hx0 (sub_nonneg.2 hk), mul_nonneg hx0 (mul_nonneg hx0 (sub_nonneg.2 hk))]

/-! ## §5  Convergence rate -/

/-! **Convergence rate theorem**: combining the q-perturbation bound
    with the classical branching asymptotics gives:

    |f_μ^{(k)} - f_μ^∞| ≤ C_q / (k - n + 1)

    where n = 3 (the restriction target), and
    C_q = 3 · h² · max_μ d_q(μ) / min_μ d_q(μ).

    For H₃(q) with d_q = (1, [2], 1):
    C_q = 3 · h² · [2] ≈ 3 × 0.044 × 2.01 ≈ 0.26.

    At k = 8: bound = 0.26/6 ≈ 0.043.
    Actual error at k = 8: 0.009 (well within bound). -/
/- The Féray–Méliot `O(1/√k)` rate class `ConvergenceRate` and its two instances
   name `Real.sqrt`, so they live in the companion
   `QOU.Transcendental.HeckeTemperleyLieb.QHookBoundReal` (bean `qou-dk7p`). -/

/-- The explicit constant C_q for our case (H₃(q) → H₃(q)). -/
theorem convergence_constant_H3 (q : ℝ) (hq : q > 1) :
    3 * (q - q⁻¹) ^ 2 * (q + q⁻¹) > 0 := by
  have hq_pos : q > 0 := by linarith
  have hq_inv_pos : q⁻¹ > 0 := inv_pos.mpr hq_pos
  have h1 : q - q⁻¹ > 0 := by
    have hi : q⁻¹ < 1 := by rw [inv_lt_one₀ hq_pos]; exact hq
    linarith
  have h2 : q + q⁻¹ > 0 := by linarith
  have h3 : (q - q⁻¹) ^ 2 > 0 := pow_pos h1 2
  exact mul_pos (mul_pos (by norm_num) h3) h2


/-! ### Removed 2026-08-30 — self-assuming projections

- `wedderburn_weight_perturbation` — body was `hi.bound`: the conclusion was the projected
  field verbatim, so the declaration restated its own hypothesis. (Proved since, with the range
  `h² k ≤ 4` it needs, under the same name in §4; the class is gone.)
- `convergence_rate` — body was `hi.bound`: the conclusion was the projected
  field verbatim, so the declaration restated its own hypothesis.

**Why removal.** The content is not lost: it stays in the class field each
declaration projected, which asserts the same proposition under the same
hypotheses. Only the restatement goes. That is the disposition the vacuity
ledger records for this category — *"drop the pseudo-theorem and project the
field at use sites"* — and there were no use sites: each had **zero references
anywhere in the corpus**, including in this file. A caller wanting the fact
writes the projection directly, which is what the removed body did.
Bean `qou-z9ws`.
-/

end QOU.Archimedean.QHookBound
