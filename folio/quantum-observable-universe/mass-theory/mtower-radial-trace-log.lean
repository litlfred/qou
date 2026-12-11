/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MassTheory.MTower.SuqHaarReal
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# `prop:mtower-radial-trace-log` — the radial factor as a symmetric Jackson integral

For `q > 1`, `h = q - q⁻¹` and `F(x) = h Σ_{m ≥ 0} ln(1 + x q^{-(2m+1)})` (`towerSum`):

1. `F(qx) - F(x/q) = h ln(1 + x)` (`towerSum_symm_qdiff`), `F(0) = 0`, `0 ≤ F(x) ≤ x`, so `F` is
   continuous at `0`; any solution continuous at `0` with value `0` equals `F`; and a formal
   power series solving the equation has coefficients `(-1)^{n+1}/(n [n]_q)`.
2. The node `q^{-(2m+1)}` has (cell width)/(node) `= h`, and `-λ - 2 = λ ↔ λ = -1`.
3. With `K` acting on the weight spaces of `M(-ρ)` by `q^{-(2m+1)}`, `Tr K = 1/h` and
   `F = Tr ln(1 + xK) / Tr K`.
4. On `M(λ)` the geometric weight sums give the `K`-normalised log-determinant coefficients
   `q^{(n-1)(λ+1)}/(n [n]_q)`; these are bar invariant iff `λ = -1`. The framing prefactor
   `(1 + q²)^n q^{an + bw}` is invariant under both Markov stabilisations at `z = q³/(q²+1)` iff
   `a = -1`, `b = -2`, and the per-strand factor `(1 + q²) q^a` is bar invariant iff `a = -1`.

Not formalised: the exchange of the logarithm series with the weight sum in item 4 (the
coefficient computation is done on the geometric sums), and the premise `P_f`, which the block
states as a premise.
-/

set_option autoImplicit false

namespace QOU.MTowerF10.RadialTraceLog

open Filter Topology

variable {q : ℝ}

/-- The symmetric `q`-integer `[n]_q = (qⁿ - q⁻ⁿ)/(q - q⁻¹)`. -/
noncomputable def qInt (q : ℝ) (n : ℕ) : ℝ := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

theorem h_pos (hq : 1 < q) : 0 < q - q⁻¹ := by
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

theorem qpow_sub_pos (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) : 0 < q ^ n - q⁻¹ ^ n := by
  have h1 : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have h2 : q⁻¹ ^ n < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
  linarith

/-! ## Item 1 -/

theorem towerSum_zero (q : ℝ) : towerSum q 0 = 0 := by
  simp [towerSum]

theorem towerSum_nonneg (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ towerSum q x := by
  unfold towerSum
  refine mul_nonneg (h_pos hq).le (tsum_nonneg fun m => Real.log_nonneg ?_)
  have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
  linarith

/-- `F(x) ≤ x`, from `ln(1 + t) ≤ t` and `Σ q^{-(2m+1)} = 1/h`. -/
theorem towerSum_le (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) : towerSum q x ≤ x := by
  have hS := (verma_qdim_hasSum hq).mul_left x
  have hlog := summable_log_geom hq hx 1
  have hle : (∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))) ≤ x * (1 / (q - q⁻¹)) := by
    rw [← hS.tsum_eq]
    refine hlog.tsum_le_tsum (fun m => ?_) hS.summable
    have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
    have := Real.log_le_sub_one_of_pos (show 0 < 1 + x * q⁻¹ ^ (2 * m + 1) by linarith)
    linarith
  unfold towerSum
  have hh := h_pos hq
  calc (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))
      ≤ (q - q⁻¹) * (x * (1 / (q - q⁻¹))) := mul_le_mul_of_nonneg_left hle hh.le
    _ = x := by rw [mul_comm x, ← mul_assoc, mul_one_div_cancel hh.ne', one_mul]

theorem towerSum_continuousWithinAt (hq : 1 < q) :
    ContinuousWithinAt (towerSum q) (Set.Ici 0) 0 := by
  rw [ContinuousWithinAt, towerSum_zero]
  have hid : Tendsto (fun x : ℝ => x) (𝓝[Set.Ici 0] 0) (𝓝 0) :=
    tendsto_nhdsWithin_of_tendsto_nhds (fun _ h => h)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hid ?_ ?_
  · filter_upwards [self_mem_nhdsWithin] with x hx using towerSum_nonneg hq hx
  · filter_upwards [self_mem_nhdsWithin] with x hx using towerSum_le hq hx

/-- Uniqueness: a solution of the homogeneous equation continuous at `0` with `G(0) = 0`
vanishes on `[0, ∞)`, since `G(x) = G(x q^{-2n}) → G(0)`. -/
theorem homogeneous_unique (hq : 1 < q) (G : ℝ → ℝ)
    (hG : ContinuousWithinAt G (Set.Ici 0) 0) (h0 : G 0 = 0)
    (hdiff : ∀ x, 0 ≤ x → G (q * x) - G (x / q) = 0) :
    ∀ x, 0 ≤ x → G x = 0 := by
  intro x hx
  have hq0 : q ≠ 0 := by positivity
  have hstep : ∀ y, 0 ≤ y → G y = G (y * (q⁻¹ ^ 2)) := by
    intro y hy
    have := hdiff (y / q) (by positivity)
    rw [show q * (y / q) = y by field_simp, show y / q / q = y * q⁻¹ ^ 2 by field_simp] at this
    linarith
  have hiter : ∀ n : ℕ, G x = G (x * (q⁻¹ ^ 2) ^ n) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [ih, hstep (x * (q⁻¹ ^ 2) ^ n) (by positivity)]
      congr 1; ring
  have hlim : Tendsto (fun n : ℕ => x * (q⁻¹ ^ 2) ^ n) atTop (𝓝[Set.Ici 0] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have h1 : q⁻¹ ^ 2 < 1 := by
        have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
        have : 0 < q⁻¹ := by positivity
        nlinarith
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) h1).const_mul x
    · exact Eventually.of_forall fun n => by simp only [Set.mem_Ici]; positivity
  have hG' := (hG.tendsto.comp hlim)
  rw [h0] at hG'
  have hconst : Tendsto (fun n : ℕ => G (x * (q⁻¹ ^ 2) ^ n)) atTop (𝓝 (G x)) := by
    simp only [← hiter]; exact tendsto_const_nhds
  exact tendsto_nhds_unique hconst hG'

/-- **Item 1 (uniqueness).** A solution of `G(qx) - G(x/q) = h ln(1 + x)` on `[0, ∞)` that is
continuous at `0` with `G(0) = 0` is `F`. -/
theorem symm_jackson_unique (hq : 1 < q) (G : ℝ → ℝ)
    (hG : ContinuousWithinAt G (Set.Ici 0) 0) (h0 : G 0 = 0)
    (hdiff : ∀ x, 0 ≤ x → G (q * x) - G (x / q) = (q - q⁻¹) * Real.log (1 + x)) :
    ∀ x, 0 ≤ x → G x = towerSum q x := by
  intro x hx
  have := homogeneous_unique hq (fun y => G y - towerSum q y)
    (hG.sub (towerSum_continuousWithinAt hq)) (by simp [h0, towerSum_zero])
    (fun y hy => by
      have h1 := hdiff y hy
      have h2 := towerSum_symm_qdiff hq hy
      simp only; linarith) x hx
  linarith

/-- The formal series `ln(1 + X) = Σ_{n ≥ 1} (-1)^{n+1} Xⁿ/n`. -/
noncomputable def logOnePlus : PowerSeries ℝ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (-1) ^ (n + 1) / n

/-- **Item 1 (coefficients).** A formal power series `P` with
`P(qX) - P(X/q) = h ln(1 + X)` has coefficients `(-1)^{n+1}/(n [n]_q)` for `n ≥ 1`. -/
theorem symm_jackson_coeff (hq : 1 < q) (P : PowerSeries ℝ)
    (hP : PowerSeries.rescale q P - PowerSeries.rescale q⁻¹ P =
      PowerSeries.C (q - q⁻¹) * logOnePlus) (n : ℕ) (hn : 1 ≤ n) :
    PowerSeries.coeff n P = (-1) ^ (n + 1) / (n * qInt q n) := by
  have hc := congrArg (PowerSeries.coeff n) hP
  rw [map_sub, PowerSeries.coeff_rescale, PowerSeries.coeff_rescale, PowerSeries.coeff_C_mul,
    logOnePlus, PowerSeries.coeff_mk, if_neg (show n ≠ 0 by omega)] at hc
  have hd := qpow_sub_pos hq hn
  have hh := h_pos hq
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold qInt
  generalize PowerSeries.coeff n P = c at hc ⊢
  rw [eq_div_iff (mul_pos hn' (div_pos hd hh)).ne']
  have hc' : c * (q ^ n - q⁻¹ ^ n) = (q - q⁻¹) * ((-1) ^ (n + 1) / n) := by rw [← hc]; ring
  rw [show c * (↑n * ((q ^ n - q⁻¹ ^ n) / (q - q⁻¹))) =
      (c * (q ^ n - q⁻¹ ^ n)) * n / (q - q⁻¹) by ring, hc']
  generalize q - q⁻¹ = H at hh ⊢
  field_simp

/-! ## Item 2 -/

/-- **Item 2.** (cell width)/(node) `= h` for the cell `[q^{-2m-2}, q^{-2m}]` with node
`q^{-(2m+1)}`, and `λ = -1` is the only fixed point of `λ ↦ -λ - 2`. -/
theorem node_weight (hq : 1 < q) (m : ℕ) :
    (q⁻¹ ^ (2 * m) - q⁻¹ ^ (2 * m + 2)) / q⁻¹ ^ (2 * m + 1) = q - q⁻¹ ∧
      ∀ lam : ℝ, -lam - 2 = lam ↔ lam = -1 := by
  have hq0 : q ≠ 0 := by positivity
  refine ⟨?_, fun lam => by constructor <;> intro h <;> linarith⟩
  have hpos : q⁻¹ ^ (2 * m + 1) ≠ 0 := by positivity
  rw [div_eq_iff hpos]
  have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  rw [show 2 * m + 2 = (2 * m) + 2 by ring, show 2 * m + 1 = (2 * m) + 1 by ring]
  simp only [pow_add]
  linear_combination (-(q⁻¹ ^ (2 * m))) * hqu

/-! ## Item 3 -/

/-- **Item 3.** For `K` acting on the weight spaces of `M(-ρ)` by `q^{-(2m+1)}`:
`Tr K = 1/h` and `F(x) = Tr ln(1 + xK) / Tr K`. -/
theorem verma_trace_log (hq : 1 < q) (x : ℝ) :
    (∑' m : ℕ, q⁻¹ ^ (2 * m + 1)) = 1 / (q - q⁻¹) ∧
      towerSum q x = (∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))) /
        (∑' m : ℕ, q⁻¹ ^ (2 * m + 1)) := by
  have hT := (verma_qdim_hasSum hq).tsum_eq
  refine ⟨hT, ?_⟩
  rw [hT, towerSum, div_div_eq_mul_div, div_one, mul_comm]

/-! ## Item 4 -/

theorem zpow_eq_one_iff (hq : 1 < q) (k : ℤ) : q ^ k = 1 ↔ k = 0 := by
  constructor
  · intro h
    have : q ^ k = q ^ (0 : ℤ) := by rw [h, zpow_zero]
    exact zpow_right_injective₀ (by linarith) (by linarith) this
  · rintro rfl; simp

/-- The power sums of the weights of `M(λ)`: `Σ_m (q^{λ - 2m})ⁿ = q^{nλ}/(1 - q^{-2n})`. -/
theorem verma_power_sum (hq : 1 < q) (lam : ℤ) {n : ℕ} (hn : 1 ≤ n) :
    HasSum (fun m : ℕ => (q ^ (lam - 2 * (m : ℤ))) ^ n) (q ^ (n * lam) / (1 - q⁻¹ ^ (2 * n))) := by
  have hq0 : q ≠ 0 := by positivity
  have hr0 : 0 ≤ q⁻¹ ^ (2 * n) := by positivity
  have hr1 : q⁻¹ ^ (2 * n) < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left (q ^ (n * lam))
  convert hg using 1
  · funext m
    rw [← zpow_natCast, ← zpow_mul, ← zpow_natCast (q⁻¹ ^ (2 * n)) m, ← zpow_natCast q⁻¹ (2 * n),
      ← zpow_mul, inv_zpow', ← zpow_add₀ hq0]
    congr 1
    push_cast; ring

/-- **Item 4 (coefficients).** The `K`-normalised `n`-th coefficient on `M(λ)`,
`(Σ_m (q^{λ-2m})ⁿ/n) / Σ_m q^{λ-2m}`, equals `q^{(n-1)(λ+1)}/(n [n]_q)`. -/
theorem verma_normalised_coeff (hq : 1 < q) (lam : ℤ) {n : ℕ} (hn : 1 ≤ n) :
    (q ^ (n * lam) / (1 - q⁻¹ ^ (2 * n)) / n) / (q ^ lam / (1 - q⁻¹ ^ 2)) =
      q ^ (((n : ℤ) - 1) * (lam + 1)) / (n * qInt q n) := by
  have hq0 : q ≠ 0 := by positivity
  have hh := h_pos hq
  have hd := qpow_sub_pos hq hn
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have e1 : 1 - q⁻¹ ^ (2 * n) = q⁻¹ ^ n * (q ^ n - q⁻¹ ^ n) := by
    rw [mul_sub, ← mul_pow, inv_mul_cancel₀ hq0, one_pow, ← pow_add, show n + n = 2 * n by ring]
  have e2 : 1 - q⁻¹ ^ 2 = q⁻¹ * (q - q⁻¹) := by
    rw [mul_sub, inv_mul_cancel₀ hq0, sq]
  have e3 : q ^ (((n : ℤ) - 1) * (lam + 1)) = q ^ (n * lam) * q⁻¹ ^ lam * q ^ (n : ℤ) * q⁻¹ := by
    rw [inv_zpow', ← zpow_neg_one, ← zpow_add₀ hq0, ← zpow_add₀ hq0, ← zpow_add₀ hq0]
    congr 1; ring
  rw [e1, e2, e3, qInt, zpow_natCast]
  have hli : q⁻¹ ^ lam = (q ^ lam)⁻¹ := by rw [inv_zpow']; exact zpow_neg q lam
  have hl : q ^ lam ≠ 0 := zpow_ne_zero _ hq0
  have hun : q⁻¹ ^ n = (q ^ n)⁻¹ := inv_pow q n
  have hqn : q ^ n ≠ 0 := pow_ne_zero _ hq0
  rw [hli]
  generalize q ^ n - q⁻¹ ^ n = D at hd ⊢
  generalize q - q⁻¹ = H at hh ⊢
  rw [hun]
  field_simp

/-- **Item 4 (selection).** For `n ≥ 2` the coefficient `q^{(n-1)(λ+1)}/(n [n]_q)` is invariant
under `q ↦ q⁻¹` iff `λ = -1`. -/
theorem bar_selects_minus_rho (hq : 1 < q) (lam : ℤ) {n : ℕ} (hn : 2 ≤ n) :
    q ^ (((n : ℤ) - 1) * (lam + 1)) / (n * qInt q n) =
        q⁻¹ ^ (((n : ℤ) - 1) * (lam + 1)) / (n * qInt q⁻¹ n) ↔ lam = -1 := by
  have hq0 : q ≠ 0 := by positivity
  have hsym : qInt q⁻¹ n = qInt q n := by
    unfold qInt; rw [inv_inv]
    have hh := h_pos hq
    have : q⁻¹ - q = -(q - q⁻¹) := by ring
    rw [this, show q⁻¹ ^ n - q ^ n = -(q ^ n - q⁻¹ ^ n) by ring, neg_div_neg_eq]
  have hden : (n : ℝ) * qInt q n ≠ 0 := by
    have hd := qpow_sub_pos hq (show 1 ≤ n by omega)
    have hh := h_pos hq
    have : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
    unfold qInt; positivity
  rw [hsym, div_left_inj' hden, inv_zpow']
  constructor
  · intro h
    have h2 := zpow_right_injective₀ (show 0 < q by linarith) (show q ≠ 1 by linarith) h
    have : ((n : ℤ) - 1) * (lam + 1) = 0 := by simp only at h2; linarith
    rcases mul_eq_zero.mp this with h3 | h3
    · omega
    · linarith
  · rintro rfl; simp

/-- **Item 4 (framing).** With `z = q³/(1 + q²)` and `h = q - q⁻¹`, the prefactor
`(1 + q²)^n q^{an + bw}` is unchanged by the positive stabilisation (`n ↦ n+1`, `w ↦ w+1`, trace
times `z`) and the negative one (`n ↦ n+1`, `w ↦ w-1`, trace times `z - h`) iff `a = -1` and
`b = -2`; and the per-strand factor `(1 + q²) q^a` is bar invariant iff `a = -1`. -/
theorem framing_selects (hq : 1 < q) (a b : ℤ) :
    (((1 + q ^ 2) * q ^ a * q ^ b * (q ^ 3 / (1 + q ^ 2)) = 1 ∧
        (1 + q ^ 2) * q ^ a * q ^ (-b) * (q ^ 3 / (1 + q ^ 2) - (q - q⁻¹)) = 1) ↔
      (a = -1 ∧ b = -2)) ∧
    ((1 + q ^ 2) * q ^ a = (1 + q⁻¹ ^ 2) * q⁻¹ ^ a ↔ a = -1) := by
  have hq0 : q ≠ 0 := by positivity
  have h2 : (1 + q ^ 2) ≠ 0 := by positivity
  have hz1 : (1 + q ^ 2) * (q ^ 3 / (1 + q ^ 2)) = q ^ (3 : ℤ) := by
    rw [mul_div_cancel₀ _ h2]; exact (zpow_natCast q 3).symm
  have hz2 : (1 + q ^ 2) * (q ^ 3 / (1 + q ^ 2) - (q - q⁻¹)) = q ^ (-1 : ℤ) := by
    rw [zpow_neg_one]; field_simp; ring
  have hbar : (1 + q⁻¹ ^ 2) = (1 + q ^ 2) * q ^ (-2 : ℤ) := by
    rw [zpow_neg, zpow_two]; field_simp; ring
  constructor
  · have e1 : (1 + q ^ 2) * q ^ a * q ^ b * (q ^ 3 / (1 + q ^ 2)) = q ^ (a + b + 3) := by
      rw [zpow_add₀ hq0, zpow_add₀ hq0, ← hz1]; ring
    have e2 : (1 + q ^ 2) * q ^ a * q ^ (-b) * (q ^ 3 / (1 + q ^ 2) - (q - q⁻¹)) =
        q ^ (a - b - 1) := by
      rw [show a - b - 1 = a + -b + -1 by ring, zpow_add₀ hq0, zpow_add₀ hq0, ← hz2]; ring
    rw [e1, e2, zpow_eq_one_iff hq, zpow_eq_one_iff hq]
    omega
  · rw [hbar, inv_zpow', mul_assoc, ← zpow_add₀ hq0]
    rw [mul_right_inj' h2]
    constructor
    · intro h
      have := zpow_right_injective₀ (show 0 < q by linarith) (show q ≠ 1 by linarith) h
      simp only at this; omega
    · rintro rfl; norm_num

/-- **Block theorem (`prop:mtower-radial-trace-log`, items 1–4).** -/
theorem mtower_radial_trace_log (hq : 1 < q) :
    (∀ x, 0 ≤ x → towerSum q (q * x) - towerSum q (x / q) = (q - q⁻¹) * Real.log (1 + x)) ∧
    towerSum q 0 = 0 ∧ ContinuousWithinAt (towerSum q) (Set.Ici 0) 0 ∧
    (∀ G : ℝ → ℝ, ContinuousWithinAt G (Set.Ici 0) 0 → G 0 = 0 →
      (∀ x, 0 ≤ x → G (q * x) - G (x / q) = (q - q⁻¹) * Real.log (1 + x)) →
      ∀ x, 0 ≤ x → G x = towerSum q x) ∧
    (∀ P : PowerSeries ℝ, PowerSeries.rescale q P - PowerSeries.rescale q⁻¹ P =
        PowerSeries.C (q - q⁻¹) * logOnePlus →
      ∀ n, 1 ≤ n → PowerSeries.coeff n P = (-1) ^ (n + 1) / (n * qInt q n)) ∧
    (∀ m : ℕ, (q⁻¹ ^ (2 * m) - q⁻¹ ^ (2 * m + 2)) / q⁻¹ ^ (2 * m + 1) = q - q⁻¹) ∧
    (∀ x, towerSum q x = (∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))) /
        (∑' m : ℕ, q⁻¹ ^ (2 * m + 1)) ∧ (∑' m : ℕ, q⁻¹ ^ (2 * m + 1)) = 1 / (q - q⁻¹)) ∧
    (∀ (lam : ℤ) (n : ℕ), 2 ≤ n →
      (q ^ (n * lam) / (1 - q⁻¹ ^ (2 * n)) / n) / (q ^ lam / (1 - q⁻¹ ^ 2)) =
        q ^ (((n : ℤ) - 1) * (lam + 1)) / (n * qInt q n) ∧
      (q ^ (((n : ℤ) - 1) * (lam + 1)) / (n * qInt q n) =
        q⁻¹ ^ (((n : ℤ) - 1) * (lam + 1)) / (n * qInt q⁻¹ n) ↔ lam = -1)) ∧
    (∀ a b : ℤ,
      (((1 + q ^ 2) * q ^ a * q ^ b * (q ^ 3 / (1 + q ^ 2)) = 1 ∧
        (1 + q ^ 2) * q ^ a * q ^ (-b) * (q ^ 3 / (1 + q ^ 2) - (q - q⁻¹)) = 1) ↔
        (a = -1 ∧ b = -2)) ∧
      ((1 + q ^ 2) * q ^ a = (1 + q⁻¹ ^ 2) * q⁻¹ ^ a ↔ a = -1)) :=
  ⟨fun x hx => towerSum_symm_qdiff hq hx, towerSum_zero q, towerSum_continuousWithinAt hq,
    fun G hG h0 hd => symm_jackson_unique hq G hG h0 hd,
    fun P hP n hn => symm_jackson_coeff hq P hP n hn,
    fun m => (node_weight hq m).1,
    fun x => ⟨(verma_trace_log hq x).2, (verma_trace_log hq x).1⟩,
    fun lam n hn => ⟨verma_normalised_coeff hq lam (by omega), bar_selects_minus_rho hq lam hn⟩,
    fun a b => framing_selects hq a b⟩

end QOU.MTowerF10.RadialTraceLog
