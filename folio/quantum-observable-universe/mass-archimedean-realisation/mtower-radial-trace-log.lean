import QOU.Transcendental.MassTheory.MTower.SuqHaarReal
import QOU.Transcendental.MassTheory.MTower.TraceLogSeries
import Mathlib.Topology.Order.Basic

/-!
# QOU.MTowerF10.RadialTraceLog — `prop:mtower-radial-trace-log`

LaTeX label: `prop:mtower-radial-trace-log`

`mtower_radial_trace_log` (2026-12-11) bundles items (1)–(4) of the proposition for real
`q > 1`, on top of `towerSum_symm_qdiff` and the algebraic F10/F10c lemmas of
`QOU.MassTheory.MTower.SuqHaar`:

* (1) the symmetric `q`-difference equation; `towerSum_unique`: a solution with `G 0 = 0`,
  continuous at `0` from the right, is `towerSum` (via `qdiff_zero_of_continuous` and
  `0 ≤ F(x) ≤ x`); forced coefficients `a = c · h/(qⁿ − q⁻ⁿ)`.
* (2) `midpoint_weight` and `dot_action_fixed_iff`.
* (3) `verma_trace_log`: `h · Tr K = 1` and `F · Tr K = Tr ln(1 + xK)` (ring-first).
* (4) `verma_power_sum_hasSum`, `verma_coeff_real` (the coefficient ratio is
  `q^{(n−1)(λ+1)} h/(qⁿ − q⁻ⁿ)`), `verma_log_det_hasSum` (these are the power-series
  coefficients of `Tr ln(1 + xK) / Tr K` for `|x| < q^{−λ}`), `qint_bar`, `verma_bar_iff` (bar invariance iff `λ = −1`),
  `framing_iff` (both Markov stabilisations at `z = q³/(q²+1)` iff `a = −1`, `b = −2`),
  `per_strand_bar_iff`.

No `sorry`, no axiom beyond the standard three.
-/

set_option autoImplicit false

namespace QOU.MTowerF10.RadialTraceLog

open Filter Topology QOU.MTowerF10

/-- Uniqueness for the symmetric `q`-difference equation: a function on `[0, ∞)` with
`G(qx) = G(x/q)`, `G 0 = 0`, continuous at `0` from the right, vanishes. -/
theorem qdiff_zero_of_continuous {q : ℝ} (hq : 1 < q) {G : ℝ → ℝ}
    (hG : ∀ x, 0 ≤ x → G (q * x) = G (x / q)) (h0 : G 0 = 0)
    (hc : ContinuousWithinAt G (Set.Ici 0) 0) : ∀ x, 0 ≤ x → G x = 0 := by
  intro x hx
  have hq0 : 0 < q := by linarith
  have hstep : ∀ n : ℕ, G (x * (q⁻¹ ^ 2) ^ n) = G x := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hy : 0 ≤ x * (q⁻¹ ^ 2) ^ n * q⁻¹ := by positivity
      have h1 := hG _ hy
      have e1 : q * (x * (q⁻¹ ^ 2) ^ n * q⁻¹) = x * (q⁻¹ ^ 2) ^ n := by
        field_simp
      have e2 : x * (q⁻¹ ^ 2) ^ n * q⁻¹ / q = x * (q⁻¹ ^ 2) ^ (n + 1) := by
        rw [div_eq_mul_inv]; ring
      rw [e1, e2] at h1
      rw [← h1, ih]
  have hr0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hr1 : q⁻¹ ^ 2 < 1 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have h0' : 0 < q⁻¹ := by positivity
    nlinarith
  have ht : Tendsto (fun n : ℕ => x * (q⁻¹ ^ 2) ^ n) atTop (𝓝[Set.Ici 0] 0) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨?_, Eventually.of_forall (fun n => Set.mem_Ici.mpr (by positivity))⟩
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).const_mul x
  have hlim := (hc.tendsto.comp ht)
  rw [h0] at hlim
  have hconst : (G ∘ fun n : ℕ => x * (q⁻¹ ^ 2) ^ n) = fun _ => G x := by
    funext n; exact hstep n
  rw [hconst] at hlim
  exact tendsto_nhds_unique tendsto_const_nhds hlim

/-- `0 ≤ F(x) ≤ x` on `[0, ∞)`. -/
theorem towerSum_bounds {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    0 ≤ towerSum q x ∧ towerSum q x ≤ x := by
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hS := summable_log_geom hq hx 1
  have hV := (verma_qdim_hasSum hq).mul_left x
  have hle : ∀ m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) ≤ x * q⁻¹ ^ (2 * m + 1) := by
    intro m
    have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
    have := Real.log_le_sub_one_of_pos (by linarith : 0 < 1 + x * q⁻¹ ^ (2 * m + 1))
    linarith
  have hnn : ∀ m : ℕ, 0 ≤ Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) := fun m =>
    Real.log_nonneg (by have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
                        linarith)
  unfold towerSum
  refine ⟨mul_nonneg hh.le (tsum_nonneg hnn), ?_⟩
  have h1 : ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) ≤ x * (1 / (q - q⁻¹)) :=
    hS.tsum_le_of_sum_le (fun s => by
      calc ∑ m ∈ s, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))
          ≤ ∑ m ∈ s, x * q⁻¹ ^ (2 * m + 1) := Finset.sum_le_sum (fun m _ => hle m)
        _ ≤ x * (1 / (q - q⁻¹)) :=
          sum_le_hasSum s (fun m _ => by positivity) hV)
  calc (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))
      ≤ (q - q⁻¹) * (x * (1 / (q - q⁻¹))) := mul_le_mul_of_nonneg_left h1 hh.le
    _ = x := by have : q ^ 2 - 1 ≠ 0 := by nlinarith
                field_simp

theorem towerSum_zero (q : ℝ) : towerSum q 0 = 0 := by
  simp [towerSum]

theorem towerSum_continuousWithinAt {q : ℝ} (hq : 1 < q) :
    ContinuousWithinAt (towerSum q) (Set.Ici 0) 0 := by
  rw [ContinuousWithinAt, towerSum_zero]
  have hup : Tendsto (fun x : ℝ => x) (𝓝[Set.Ici 0] 0) (𝓝 0) :=
    tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
  · filter_upwards [self_mem_nhdsWithin] with x hx using (towerSum_bounds hq hx).1
  · filter_upwards [self_mem_nhdsWithin] with x hx using (towerSum_bounds hq hx).2

/-- **Item 1, uniqueness.** A solution of `G(qx) − G(x/q) = h ln(1+x)` on `[0, ∞)` with
`G 0 = 0`, continuous at `0` from the right, is `F = towerSum q`. -/
theorem towerSum_unique {q : ℝ} (hq : 1 < q) {G : ℝ → ℝ}
    (hG : ∀ x, 0 ≤ x → G (q * x) - G (x / q) = (q - q⁻¹) * Real.log (1 + x))
    (h0 : G 0 = 0) (hc : ContinuousWithinAt G (Set.Ici 0) 0) :
    ∀ x, 0 ≤ x → G x = towerSum q x := by
  have hD := qdiff_zero_of_continuous hq (G := fun x => G x - towerSum q x)
    (fun x hx => by
      have h1 := hG x hx
      have h2 := towerSum_symm_qdiff hq hx
      (try simp only); linarith)
    (by simp [h0, towerSum_zero]) (hc.sub (towerSum_continuousWithinAt hq))
  intro x hx
  have := hD x hx
  (try simp only at this); linarith

/-- **Item 3 (Verma trace-log), ring-first.** `h · Tr K = 1` and `F(x) · Tr K = Tr ln(1 + xK)`,
with `Tr K = Σₘ q^{−(2m+1)}` and `Tr ln(1 + xK) = Σₘ ln(1 + x q^{−(2m+1)})`. -/
theorem verma_trace_log {q : ℝ} (hq : 1 < q) (x : ℝ) :
    (q - q⁻¹) * ∑' m : ℕ, q⁻¹ ^ (2 * m + 1) = 1 ∧
      towerSum q x * ∑' m : ℕ, q⁻¹ ^ (2 * m + 1) =
        ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) := by
  have hh : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hT : ∑' m : ℕ, q⁻¹ ^ (2 * m + 1) = 1 / (q - q⁻¹) := (verma_qdim_hasSum hq).tsum_eq
  refine ⟨by rw [hT, mul_one_div_cancel hh], ?_⟩
  rw [hT]; unfold towerSum
  rw [mul_comm (q - q⁻¹), mul_assoc, mul_one_div_cancel hh, mul_one]

/-- **Item 4, coefficient.** The `n`-th (`n = k + 1`) coefficient ratio of the `K`-normalised
log-determinant on `M(λ)`: with `t = q^λ`, the closed-form geometric sums give
`q^{k(λ+1)} · h / (qⁿ − q⁻ⁿ)`, i.e. `q^{(n−1)(λ+1)}/[n]_q`. -/
theorem verma_coeff_real {q : ℝ} (hq : 1 < q) (l : ℝ) (k : ℕ) :
    (q ^ l) ^ (k + 1) * (1 - (q⁻¹ ^ 2) ^ (k + 1))⁻¹ * (q ^ l * (1 - q⁻¹ ^ 2)⁻¹)⁻¹ =
      q ^ ((k : ℝ) * (l + 1)) * ((q - q⁻¹) * (q ^ (k + 1) - q⁻¹ ^ (k + 1))⁻¹) := by
  have hq0 : 0 < q := by linarith
  have hq' : q ≠ 0 := ne_of_gt hq0
  have hu : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hu0 : 0 < q⁻¹ := by positivity
  have hA : (q⁻¹ ^ 2) ^ (k + 1) < 1 := pow_lt_one₀ (by positivity) (by nlinarith) (by omega)
  have hB : q⁻¹ ^ 2 < 1 := by nlinarith
  have ht : 0 < q ^ l := Real.rpow_pos_of_pos hq0 l
  have h := verma_coeff (K := ℝ) (Units.mk0 q hq') (t := q ^ l) (isUnit_iff_ne_zero.mpr ht.ne') k
    (isUnit_iff_ne_zero.mpr (by simp only [Units.val_inv_eq_inv_val, Units.val_mk0]; linarith))
    (isUnit_iff_ne_zero.mpr (by simp only [Units.val_inv_eq_inv_val, Units.val_mk0]; linarith))
  simp only [Ring.inverse_eq_inv', Units.val_inv_eq_inv_val, Units.val_mk0] at h
  rw [h, mul_comm (k : ℝ), Real.rpow_mul_natCast hq0.le, Real.rpow_add hq0, Real.rpow_one]


/-- The weight sums on `M(λ)` (`K`-weights `q^{λ−2m}`): `Σₘ (q^λ q^{−2m})ⁿ = (q^λ)ⁿ / (1 − q^{−2n})`.
With `n = 1` this is `Tr K`, with `n = k + 1` the `xⁿ`-coefficient sum of `Tr ln(1 + xK)`
(times `(−1)^{n+1}/n`); `verma_coeff_real` is their quotient. -/
theorem verma_power_sum_hasSum {q : ℝ} (hq : 1 < q) (l : ℝ) {n : ℕ} (hn : 1 ≤ n) :
    HasSum (fun m : ℕ => (q ^ l * q⁻¹ ^ (2 * m)) ^ n) ((q ^ l) ^ n * (1 - (q⁻¹ ^ 2) ^ n)⁻¹) := by
  have hu : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hu0 : 0 < q⁻¹ := by have : 0 < q := by linarith
                           positivity
  have hr : (q⁻¹ ^ 2) ^ n < 1 := pow_lt_one₀ (by positivity) (by nlinarith) (by omega)
  have h := (hasSum_geometric_of_lt_one (by positivity) hr).mul_left ((q ^ l) ^ n)
  convert h using 2 with m
  rw [mul_pow, ← pow_mul, ← pow_mul, ← pow_mul]; ring

/-- **Item 4, the log-determinant.** On `M(λ)`, for `|x| < q^{−λ}`, the `K`-normalised trace-log
`Tr ln(1 + xK) / Tr K` is the sum of the power series with `n`-th coefficient
`(−1)ⁿ⁺¹ q^{(n−1)(λ+1)} / (n [n]_q)` (`n = k + 1`). -/
theorem verma_log_det_hasSum {q : ℝ} (hq : 1 < q) (l x : ℝ) (hx : |x| * q ^ l < 1) :
    HasSum (fun k : ℕ => (-1) ^ k / (k + 1) *
        (q ^ ((k : ℝ) * (l + 1)) * ((q - q⁻¹) * (q ^ (k + 1) - q⁻¹ ^ (k + 1))⁻¹)) * x ^ (k + 1))
      ((∑' m : ℕ, Real.log (1 + x * (q ^ l * q⁻¹ ^ (2 * m)))) *
        (∑' m : ℕ, q ^ l * q⁻¹ ^ (2 * m))⁻¹) := by
  have hq0 : 0 < q := by linarith
  have hu0 : 0 < q⁻¹ := by positivity
  have hu : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hK : ∑' m : ℕ, q ^ l * q⁻¹ ^ (2 * m) = q ^ l * (1 - q⁻¹ ^ 2)⁻¹ := by
    simpa using (verma_power_sum_hasSum hq l le_rfl).tsum_eq
  have h := (((hasSum_traceLog (Real.rpow_pos_of_pos hq0 l) (pow_pos hu0 2)
    (pow_lt_one₀ hu0.le hu two_ne_zero)).1 x hx).2).mul_right (q ^ l * (1 - q⁻¹ ^ 2)⁻¹)⁻¹
  simp only [← pow_mul q⁻¹ 2] at h
  rw [hK]
  refine h.congr_fun fun k => ?_
  rw [← verma_coeff_real hq l k, ← pow_mul]
  ring

/-- **Item 4, bar selection.** For `n = k + 1 ≥ 2`, the factor `q^{k(λ+1)}` is invariant
under `q ↦ q⁻¹` iff `λ = −1` (the symmetric `[n]_q` is invariant). -/
theorem verma_bar_iff {q : ℝ} (hq : 1 < q) (l : ℝ) {k : ℕ} (hk : 1 ≤ k) :
    q⁻¹ ^ ((k : ℝ) * (l + 1)) = q ^ ((k : ℝ) * (l + 1)) ↔ l = -1 := by
  have hq0 : 0 < q := by linarith
  rw [Real.inv_rpow hq0.le, ← Real.rpow_neg hq0.le]
  constructor
  · intro h
    have h2 := rpow_inj_of_one_lt hq h
    have hk' : (k : ℝ) ≠ 0 := by positivity
    have : (k : ℝ) * (l + 1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h3 | h3
    · exact absurd h3 hk'
    · linarith
  · rintro rfl; simp

/-- The symmetric `q`-integer is bar invariant: numerator and denominator both change sign. -/
theorem qint_bar (q : ℝ) (n : ℕ) :
    (q⁻¹ ^ n - q⁻¹⁻¹ ^ n) * (q - q⁻¹) = (q ^ n - q⁻¹ ^ n) * (q⁻¹ - q⁻¹⁻¹) := by
  rw [inv_inv]; ring

/-- **Item 4, framing.** At `z = q³/(q²+1)`, the prefactor `(1+q²)ⁿ q^{an+bw}` is invariant
under the positive stabilisation (`n, w ↦ n+1, w+1`, trace × `z`) and the negative one
(`n, w ↦ n+1, w−1`, trace × `z − h`) iff `a = −1`, `b = −2`. -/
theorem framing_iff {q : ℝ} (hq : 1 < q) (a b : ℝ) :
    ((1 + q ^ 2) * q ^ (a + b) * (q ^ 3 / (q ^ 2 + 1)) = 1 ∧
      (1 + q ^ 2) * q ^ (a - b) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = 1) ↔
      (a = -1 ∧ b = -2) := by
  have hq0 : 0 < q := by linarith
  have hq' : q ≠ 0 := ne_of_gt hq0
  have hp : q ^ 2 + 1 ≠ 0 := by positivity
  have e1 : (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1)) = q ^ ((3 : ℕ) : ℝ) := by
    rw [Real.rpow_natCast]; field_simp; ring
  have e2 : (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q ^ (-1 : ℝ) := by
    rw [Real.rpow_neg_one]; field_simp; ring
  have c1 : (1 + q ^ 2) * q ^ (a + b) * (q ^ 3 / (q ^ 2 + 1)) = q ^ (a + b + 3) := by
    rw [mul_comm (1 + q ^ 2), mul_assoc, e1, ← Real.rpow_add hq0]; norm_num
  have c2 : (1 + q ^ 2) * q ^ (a - b) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q ^ (a - b + -1) := by
    rw [mul_comm (1 + q ^ 2), mul_assoc, e2, ← Real.rpow_add hq0]
  rw [c1, c2]
  constructor
  · rintro ⟨h1, h2⟩
    have i1 := rpow_inj_of_one_lt hq (h1.trans (Real.rpow_zero q).symm)
    have i2 := rpow_inj_of_one_lt hq (h2.trans (Real.rpow_zero q).symm)
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- **Item 4, per-strand factor.** `(1 + q⁻²)(q⁻¹)^a = (1 + q²) q^a` iff `a = −1`. -/
theorem per_strand_bar_iff {q : ℝ} (hq : 1 < q) (a : ℝ) :
    (1 + q⁻¹ ^ 2) * q⁻¹ ^ a = (1 + q ^ 2) * q ^ a ↔ a = -1 := by
  have hq0 : 0 < q := by linarith
  have hp : 0 < 1 + q ^ 2 := by positivity
  have e : 1 + q⁻¹ ^ 2 = (1 + q ^ 2) * q ^ (-2 : ℝ) := by
    rw [Real.rpow_neg hq0.le, Real.rpow_two]; field_simp; ring
  rw [e, Real.inv_rpow hq0.le, ← Real.rpow_neg hq0.le, mul_assoc, ← Real.rpow_add hq0]
  constructor
  · intro h
    have := rpow_inj_of_one_lt hq (mul_left_cancel₀ hp.ne' h)
    linarith
  · rintro rfl; norm_num

/-- **`prop:mtower-radial-trace-log`, items (1)–(4)** for `q > 1`. -/
theorem mtower_radial_trace_log {q : ℝ} (hq : 1 < q) :
    -- (1) the symmetric q-difference equation, uniqueness, forced coefficients
    (∀ x, 0 ≤ x → towerSum q (q * x) - towerSum q (x / q) = (q - q⁻¹) * Real.log (1 + x)) ∧
    towerSum q 0 = 0 ∧ ContinuousWithinAt (towerSum q) (Set.Ici 0) 0 ∧
    (∀ G : ℝ → ℝ, (∀ x, 0 ≤ x → G (q * x) - G (x / q) = (q - q⁻¹) * Real.log (1 + x)) →
        G 0 = 0 → ContinuousWithinAt G (Set.Ici 0) 0 → ∀ x, 0 ≤ x → G x = towerSum q x) ∧
    (∀ (n : ℕ) (a c : ℝ), 1 ≤ n → a * (q ^ n - q⁻¹ ^ n) = (q - q⁻¹) * c →
        a = c * ((q - q⁻¹) * (q ^ n - q⁻¹ ^ n)⁻¹)) ∧
    -- (2) midpoint node, cell width / node = h, and the dot-action fixed point
    (∀ m : ℕ, (q⁻¹ ^ (2 * m) - q⁻¹ ^ (2 * m + 2)) * (q⁻¹ ^ (2 * m + 1))⁻¹ = q - q⁻¹ ∧
        (q⁻¹ ^ (2 * m + 1)) ^ 2 = q⁻¹ ^ (2 * m) * q⁻¹ ^ (2 * m + 2)) ∧
    (∀ l : ℤ, -l - 2 = l ↔ l = -1) ∧
    -- (3) Verma trace-log
    (∀ x : ℝ, (q - q⁻¹) * ∑' m : ℕ, q⁻¹ ^ (2 * m + 1) = 1 ∧
        towerSum q x * ∑' m : ℕ, q⁻¹ ^ (2 * m + 1) =
          ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))) ∧
    -- (4) Verma weight sums and coefficients, bar selection, framing, per-strand factor
    (∀ (l : ℝ) (n : ℕ), 1 ≤ n → HasSum (fun m : ℕ => (q ^ l * q⁻¹ ^ (2 * m)) ^ n)
        ((q ^ l) ^ n * (1 - (q⁻¹ ^ 2) ^ n)⁻¹)) ∧
    (∀ n : ℕ, (q⁻¹ ^ n - q⁻¹⁻¹ ^ n) * (q - q⁻¹) = (q ^ n - q⁻¹ ^ n) * (q⁻¹ - q⁻¹⁻¹)) ∧
    (∀ (l : ℝ) (k : ℕ),
        (q ^ l) ^ (k + 1) * (1 - (q⁻¹ ^ 2) ^ (k + 1))⁻¹ * (q ^ l * (1 - q⁻¹ ^ 2)⁻¹)⁻¹ =
          q ^ ((k : ℝ) * (l + 1)) * ((q - q⁻¹) * (q ^ (k + 1) - q⁻¹ ^ (k + 1))⁻¹)) ∧
    (∀ l x : ℝ, |x| * q ^ l < 1 →
        HasSum (fun k : ℕ => (-1) ^ k / (k + 1) *
            (q ^ ((k : ℝ) * (l + 1)) * ((q - q⁻¹) * (q ^ (k + 1) - q⁻¹ ^ (k + 1))⁻¹)) * x ^ (k + 1))
          ((∑' m : ℕ, Real.log (1 + x * (q ^ l * q⁻¹ ^ (2 * m)))) *
            (∑' m : ℕ, q ^ l * q⁻¹ ^ (2 * m))⁻¹)) ∧
    (∀ (l : ℝ) (k : ℕ), 1 ≤ k →
        (q⁻¹ ^ ((k : ℝ) * (l + 1)) = q ^ ((k : ℝ) * (l + 1)) ↔ l = -1)) ∧
    (∀ a b : ℝ, ((1 + q ^ 2) * q ^ (a + b) * (q ^ 3 / (q ^ 2 + 1)) = 1 ∧
        (1 + q ^ 2) * q ^ (a - b) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = 1) ↔
        (a = -1 ∧ b = -2)) ∧
    (∀ a : ℝ, (1 + q⁻¹ ^ 2) * q⁻¹ ^ a = (1 + q ^ 2) * q ^ a ↔ a = -1) := by
  have hq0 : 0 < q := by linarith
  have hq' : q ≠ 0 := ne_of_gt hq0
  refine ⟨fun x hx => towerSum_symm_qdiff hq hx, towerSum_zero q,
    towerSum_continuousWithinAt hq, fun G hG h0 hc => towerSum_unique hq hG h0 hc, ?_, ?_,
    dot_action_fixed_iff, verma_trace_log hq, fun l n hn => verma_power_sum_hasSum hq l hn,
    qint_bar q, verma_coeff_real hq, verma_log_det_hasSum hq,
    fun l k hk => verma_bar_iff hq l hk, framing_iff hq, per_strand_bar_iff hq⟩
  · intro n a c hn ha
    have hlt : q⁻¹ ^ n < q ^ n :=
      pow_lt_pow_left₀ (by have := inv_lt_one_of_one_lt₀ hq; linarith) (by positivity) (by omega)
    have hh : q⁻¹ < q := by have := inv_lt_one_of_one_lt₀ hq; linarith
    have h := symm_coeff_forced (K := ℝ) (Units.mk0 q hq') (a := a) (c := c) (n := n)
      (isUnit_iff_ne_zero.mpr (by simp only [Units.val_inv_eq_inv_val, Units.val_mk0]; linarith))
      (isUnit_iff_ne_zero.mpr (by simp only [Units.val_inv_eq_inv_val, Units.val_mk0]; linarith))
      (by simpa only [Units.val_inv_eq_inv_val, Units.val_mk0] using ha)
    simp only [Ring.inverse_eq_inv', Units.val_inv_eq_inv_val, Units.val_mk0, mul_inv, inv_inv] at h
    rw [h]; ring
  · intro m
    have h := midpoint_weight (K := ℝ) (Units.mk0 q hq') m
    simpa only [Ring.inverse_eq_inv', Units.val_inv_eq_inv_val, Units.val_mk0] using h

/-- **`prop:mtower-radial-trace-log`.** The symmetric $q$-difference equation with $F(0) = 0$ and continuity at $0$, uniqueness of such a solution, the linear coefficient solve, and the Verma trace-log. -/
theorem mtower_jackson_trace_log_statement {q : ℝ} (hq : 1 < q) :
    (∀ x, 0 ≤ x → towerSum q (q * x) - towerSum q (x / q) = (q - q⁻¹) * Real.log (1 + x)) ∧
    towerSum q 0 = 0 ∧
    ContinuousWithinAt (towerSum q) (Set.Ici 0) 0 ∧
    (∀ G : ℝ → ℝ, (∀ x, 0 ≤ x → G (q * x) - G (x / q) = (q - q⁻¹) * Real.log (1 + x)) →
        G 0 = 0 → ContinuousWithinAt G (Set.Ici 0) 0 → ∀ x, 0 ≤ x → G x = towerSum q x) ∧
    (∀ (n : ℕ) (a c : ℝ), 1 ≤ n → a * (q ^ n - q⁻¹ ^ n) = (q - q⁻¹) * c →
        a = c * ((q - q⁻¹) * (q ^ n - q⁻¹ ^ n)⁻¹)) ∧
    (∀ x : ℝ, (q - q⁻¹) * ∑' m : ℕ, q⁻¹ ^ (2 * m + 1) = 1 ∧
        towerSum q x * ∑' m : ℕ, q⁻¹ ^ (2 * m + 1) =
          ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))) :=
  have h := mtower_radial_trace_log hq
  ⟨h.1,
    h.2.1,
    h.2.2.1,
    h.2.2.2.1,
    h.2.2.2.2.1,
    h.2.2.2.2.2.2.2.1⟩

/-- **`prop:mtower-verma-bar-and-framing-selection`.** Verma weight sums, bar invariance of the symmetric $q$-integer, the coefficient quotient, the log-determinant power series, bar selection of $\lambda = -1$, the framing from the two Markov stabilisations at $z = q^3/(q^2+1)$, and the per-strand factor. -/
theorem mtower_verma_bar_framing_statement {q : ℝ} (hq : 1 < q) :
    (∀ (l : ℝ) (n : ℕ), 1 ≤ n → HasSum (fun m : ℕ => (q ^ l * q⁻¹ ^ (2 * m)) ^ n)
        ((q ^ l) ^ n * (1 - (q⁻¹ ^ 2) ^ n)⁻¹)) ∧
    (∀ n : ℕ, (q⁻¹ ^ n - q⁻¹⁻¹ ^ n) * (q - q⁻¹) = (q ^ n - q⁻¹ ^ n) * (q⁻¹ - q⁻¹⁻¹)) ∧
    (∀ (l : ℝ) (k : ℕ),
        (q ^ l) ^ (k + 1) * (1 - (q⁻¹ ^ 2) ^ (k + 1))⁻¹ * (q ^ l * (1 - q⁻¹ ^ 2)⁻¹)⁻¹ =
          q ^ ((k : ℝ) * (l + 1)) * ((q - q⁻¹) * (q ^ (k + 1) - q⁻¹ ^ (k + 1))⁻¹)) ∧
    (∀ l x : ℝ, |x| * q ^ l < 1 →
        HasSum (fun k : ℕ => (-1) ^ k / (k + 1) *
            (q ^ ((k : ℝ) * (l + 1)) * ((q - q⁻¹) * (q ^ (k + 1) - q⁻¹ ^ (k + 1))⁻¹)) * x ^ (k + 1))
          ((∑' m : ℕ, Real.log (1 + x * (q ^ l * q⁻¹ ^ (2 * m)))) *
            (∑' m : ℕ, q ^ l * q⁻¹ ^ (2 * m))⁻¹)) ∧
    (∀ (l : ℝ) (k : ℕ), 1 ≤ k →
        (q⁻¹ ^ ((k : ℝ) * (l + 1)) = q ^ ((k : ℝ) * (l + 1)) ↔ l = -1)) ∧
    (∀ a b : ℝ, ((1 + q ^ 2) * q ^ (a + b) * (q ^ 3 / (q ^ 2 + 1)) = 1 ∧
        (1 + q ^ 2) * q ^ (a - b) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = 1) ↔
        (a = -1 ∧ b = -2)) ∧
    (∀ a : ℝ, (1 + q⁻¹ ^ 2) * q⁻¹ ^ a = (1 + q ^ 2) * q ^ a ↔ a = -1) :=
  have h := mtower_radial_trace_log hq
  ⟨h.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

end QOU.MTowerF10.RadialTraceLog
