import Mathlib

/-!
# M_tower front F11 — exact lemmas behind the consistency audit

Probe-side Lean for `computations/probes/mtower/f11_consistency_audit_probe.py` (milestone
`qou-mfx1`, epic `qou-mfx2`). Not a content block. Audit:
`docs/audits/2026-11-30-mtower-consistency-audit.md`.

* I1 (polylog readings).
  - `symJackson_unique`: a function with symmetric q-difference zero (`G (q x) = G (x / q)` for
    `x > 0`), continuous at `0` with `G 0 = 0`, vanishes on `x > 0`. So the Verma reading
    `f(x) = h ∑ₘ log (1 + x q^{-(2m+1)})` and the symmetric-Jackson antiderivative of
    `log (1 + t) / t` agree: both vanish at `0`, both are continuous there, and both have the same
    symmetric q-derivative.
  - `haar_coeff`: the Haar (Jackson base `q⁻²`) reading has coefficients `q^j / (j [j+1])`, not
    the Verma `1 / (j [j])`. Stated multiplied out: `(1 - q⁻²)(q^{j+1} - q^{-(j+1)}) =
    q^j (q - q⁻¹)(1 - q^{-2(j+1)})`.
  - `plainJackson_term`: a plain-Jackson (base `q⁻²`) term equals `1/q` times a Verma term at
    `q x`, which is the termwise form of `(d)(x) = (1/q)·(a)(q x)`.
* I7 (truncation). `verma_weights_hasSum`: `∑ₘ q^{-(2m+1)} = 1/(q - q⁻¹)`, so `h ∑ₘ q^{-(2m+1)} = 1`.
  `verma_le_self`: `h ∑ₘ log (1 + x q^{-(2m+1)}) ≤ x` for `x ≥ 0`, so a colour-tower tail
  `∑_{k>K} f(1/r_k)` is bounded by `∑_{k>K} 1/r_k`.
* I3 (cut normalisation). `nn_twist_ratio`: `θ_{k-1}/θ_k = q^{-2k}` with `θ_k = q^{k(k+1)}`. The
  `nn` bond `β_k = θ_k⁻¹` therefore has `1/r_k = q^{2k}` in the `1/r` orientation, and the
  reduced (side-free) piece convention diverges like `k²` there.

No `sorry`, no new axiom.
-/

namespace QOU.MTower.F11

open Real Filter Topology

/-- I1: uniqueness of the symmetric-Jackson antiderivative. -/
theorem symJackson_unique {q : ℝ} (hq : 1 < q) (G : ℝ → ℝ)
    (hcont : ContinuousAt G 0) (h0 : G 0 = 0)
    (hper : ∀ x > 0, G (q * x) = G (x / q)) : ∀ x > 0, G x = 0 := by
  intro x hx
  have hq0 : 0 < q := by linarith
  -- one step: G x = G (x / q^2)
  have step : ∀ y > 0, G y = G (y / q ^ 2) := by
    intro y hy
    have h1 := hper (y / q) (div_pos hy hq0)
    have e1 : q * (y / q) = y := by field_simp
    have e2 : y / q / q = y / q ^ 2 := by rw [div_div, sq]
    rw [e1, e2] at h1
    exact h1
  have iter : ∀ n : ℕ, G x = G (x / (q ^ 2) ^ n) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hpos : 0 < x / (q ^ 2) ^ n := div_pos hx (pow_pos (pow_pos hq0 2) n)
      rw [ih, step _ hpos, div_div, pow_succ (q ^ 2) n]
  have hlim : Tendsto (fun n : ℕ => x / (q ^ 2) ^ n) atTop (𝓝 0) := by
    have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
    have : Tendsto (fun n : ℕ => ((q ^ 2)⁻¹) ^ n) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (inv_nonneg.mpr (by positivity))
        (inv_lt_one_of_one_lt₀ hq2)
    have := this.const_mul x
    simpa [div_eq_mul_inv, inv_pow] using this
  have hG : Tendsto (fun n : ℕ => G (x / (q ^ 2) ^ n)) atTop (𝓝 0) := by
    have := hcont.tendsto.comp hlim
    simpa [h0, Function.comp_def] using this
  have hconst : Tendsto (fun _ : ℕ => G x) atTop (𝓝 (G x)) := tendsto_const_nhds
  have heq : (fun n : ℕ => G (x / (q ^ 2) ^ n)) = fun _ => G x := by
    funext n; exact (iter n).symm
  rw [heq] at hG
  exact tendsto_nhds_unique hconst hG

/-- I1: the Haar (Jackson base `q⁻²`) coefficient identity, multiplied out. -/
theorem haar_coeff {q : ℝ} (hq : 0 < q) (j : ℕ) :
    (1 - (q ^ 2)⁻¹) * (q ^ (j + 1) - (q ^ (j + 1))⁻¹)
      = q ^ j * (q - q⁻¹) * (1 - ((q ^ 2) ^ (j + 1))⁻¹) := by
  have hq0 : q ≠ 0 := hq.ne'
  field_simp
  ring

/-- I1: a plain-Jackson term is `1/q` times a Verma term at `q x`. -/
theorem plainJackson_term {q : ℝ} (hq : 0 < q) (x : ℝ) (n : ℕ) :
    (1 - (q ^ 2)⁻¹) * Real.log (1 + x * ((q ^ 2) ^ n)⁻¹)
      = (1 / q) * ((q - q⁻¹) * Real.log (1 + (q * x) * (q ^ (2 * n + 1))⁻¹)) := by
  have hq0 : q ≠ 0 := hq.ne'
  have e : (q * x) * (q ^ (2 * n + 1))⁻¹ = x * ((q ^ 2) ^ n)⁻¹ := by
    rw [← pow_mul, pow_succ]; field_simp
  rw [e]; field_simp

/-- I7: the Verma weights `q^{-(2m+1)}` sum to `1/(q - q⁻¹)`. -/
theorem verma_weights_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun m : ℕ => (q ^ (2 * m + 1))⁻¹) (1 / (q - q⁻¹)) := by
  have hq0 : 0 < q := by linarith
  have hr0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hr1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (one_lt_pow₀ hq (by norm_num))
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left q⁻¹
  have hfun : (fun m : ℕ => q⁻¹ * ((q ^ 2)⁻¹) ^ m) = fun m : ℕ => (q ^ (2 * m + 1))⁻¹ := by
    funext m; rw [inv_pow, ← pow_mul, pow_succ, mul_inv, mul_comm]
  rw [hfun] at hg
  convert hg using 1
  have h2 : (q ^ 2)⁻¹ ≠ 1 := ne_of_lt hr1
  have hq2 : q ^ 2 - 1 ≠ 0 := by nlinarith
  field_simp

/-- I7: `f(x) ≤ x` on `x ≥ 0` for the Verma form `f(x) = h ∑ₘ log (1 + x q^{-(2m+1)})`. -/
theorem verma_le_self {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) :
    (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) ≤ x := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hw := verma_weights_hasSum hq
  have hwx : HasSum (fun m : ℕ => x * (q ^ (2 * m + 1))⁻¹) (x * (1 / (q - q⁻¹))) := hw.mul_left x
  have hnn : ∀ m : ℕ, 0 ≤ Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) := fun m =>
    Real.log_nonneg (by have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
                        linarith)
  have hle : ∀ m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) ≤ x * (q ^ (2 * m + 1))⁻¹ := by
    intro m
    have hpos : 0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
      have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
      linarith
    have := Real.log_le_sub_one_of_pos hpos
    linarith
  have hs : Summable (fun m : ℕ => Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)) :=
    Summable.of_nonneg_of_le hnn hle hwx.summable
  have htsum : ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) ≤ x * (1 / (q - q⁻¹)) :=
    hs.tsum_le_of_sum_le fun s => (sum_le_hasSum s (fun m _ => by positivity) hwx).trans' <|
      Finset.sum_le_sum fun m _ => hle m
  calc (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)
      ≤ (q - q⁻¹) * (x * (1 / (q - q⁻¹))) := mul_le_mul_of_nonneg_left htsum hh.le
    _ = x := by rw [mul_one_div, mul_div_assoc', mul_comm, mul_div_assoc, div_self hh.ne', mul_one]

/-- I3: the `nn` twist ratio, `θ_{k-1} / θ_k = q^{-2k}` with `θ_k = q^{k(k+1)}`. -/
theorem nn_twist_ratio {q : ℝ} (hq : 0 < q) (k : ℕ) :
    q ^ (k * (k + 1)) / q ^ ((k + 1) * (k + 2)) = ((q ^ 2) ^ (k + 1))⁻¹ := by
  have hq0 : q ≠ 0 := hq.ne'
  have : (k + 1) * (k + 2) = k * (k + 1) + 2 * (k + 1) := by ring
  rw [← pow_mul, this, pow_add]
  field_simp

/-! ## F11b (v): orientation sign tension

`t` is the slot function along the colour tower: `t = g` (orientation `r`, monotone) or
`t = g ∘ (·)⁻¹` (orientation `1/r`, antitone), with `t 1 = 0` (vacuum subtraction). Suppose a bond
raises every unknot-normalised ratio, `1 ≤ r k ≤ r' k`, where `r` belongs to the nucleon `Y` and `r'`
to `bond.Y`. Then the nucleon mass `m = ∑ t (r k)` and the bond's binding `b = ∑ t (r k) - ∑ t (r' k)`
can never both be positive. Monotone `t` gives `m ≥ 0` and `b ≤ 0`; antitone `t` gives `m ≤ 0` and
`b ≥ 0`. -/

theorem orientation_tension_mono {t : ℝ → ℝ} (ht : Monotone t) (h1 : t 1 = 0)
    (s : Finset ℕ) (r r' : ℕ → ℝ) (hr : ∀ k ∈ s, 1 ≤ r k) (hrr : ∀ k ∈ s, r k ≤ r' k) :
    0 ≤ ∑ k ∈ s, t (r k) ∧ ∑ k ∈ s, t (r k) - ∑ k ∈ s, t (r' k) ≤ 0 := by
  refine ⟨Finset.sum_nonneg fun k hk => h1 ▸ ht (hr k hk), ?_⟩
  have : ∑ k ∈ s, t (r k) ≤ ∑ k ∈ s, t (r' k) := Finset.sum_le_sum fun k hk => ht (hrr k hk)
  linarith

theorem orientation_tension_anti {t : ℝ → ℝ} (ht : Antitone t) (h1 : t 1 = 0)
    (s : Finset ℕ) (r r' : ℕ → ℝ) (hr : ∀ k ∈ s, 1 ≤ r k) (hrr : ∀ k ∈ s, r k ≤ r' k) :
    ∑ k ∈ s, t (r k) ≤ 0 ∧ 0 ≤ ∑ k ∈ s, t (r k) - ∑ k ∈ s, t (r' k) := by
  refine ⟨Finset.sum_nonpos fun k hk => h1 ▸ ht (hr k hk), ?_⟩
  have : ∑ k ∈ s, t (r' k) ≤ ∑ k ∈ s, t (r k) := Finset.sum_le_sum fun k hk => ht (hrr k hk)
  linarith

/-! ## F11c: the colour measure must be finite

`w k ≥ 0` is the colour measure and `a k = g (1 / r̃_k)` is the vacuum-subtracted slot term in the `1/r`
orientation. As `r̃_k → ∞`, `a k → g 0 = -f 1 < 0`. An infinite measure (for example the uniform one, or
`[k+1]`) then makes the mass `∑ w k * a k` diverge, while any finite measure keeps it finite.
Invariance, extensivity and vacuum subtraction hold for every `w`, so finiteness is the only one of
these constraints that touches `w`. -/

theorem infinite_measure_diverges {w a : ℕ → ℝ} (hw : ∀ k, 0 ≤ w k) (hns : ¬ Summable w)
    {L : ℝ} (hL : L < 0) (ha : Tendsto a atTop (𝓝 L)) : ¬ Summable (fun k => w k * a k) := by
  intro hs
  apply hns
  have hev : ∀ᶠ k in atTop, a k ≤ L / 2 :=
    ha.eventually (ge_mem_nhds (by linarith : L < L / 2))
  have hs' : Summable (fun k => (2 / (-L)) * (-(w k * a k))) := (hs.neg).mul_left _
  refine Summable.of_norm_bounded_eventually_nat hs' ?_
  filter_upwards [hev] with k hk
  rw [Real.norm_eq_abs, abs_of_nonneg (hw k)]
  have hL' : 0 < -L := by linarith
  have : w k * (-L / 2) ≤ w k * (-(a k)) := mul_le_mul_of_nonneg_left (by linarith) (hw k)
  rw [show (2 / (-L)) * (-(w k * a k)) = (2 / (-L)) * (w k * (-(a k))) by ring]
  calc w k = (2 / (-L)) * (w k * (-L / 2)) := by field_simp; rw [mul_div_assoc, div_self hL.ne, mul_one]
    _ ≤ (2 / (-L)) * (w k * (-(a k))) := mul_le_mul_of_nonneg_left this (by positivity)

theorem finite_measure_converges {w a : ℕ → ℝ} (hw : ∀ k, 0 ≤ w k) (hs : Summable w)
    {C : ℝ} (ha : ∀ k, |a k| ≤ C) : Summable (fun k => w k * a k) := by
  refine Summable.of_norm_bounded (hs.mul_right C) fun k => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw k)]
  exact mul_le_mul_of_nonneg_left (ha k) (hw k)

/-! ## F11c (explore): the Markov-trace colour measure

With the def's normalisation (per-strand factor `[2]`), the Markov trace of the colour-`k` Jones–Wenzl
projector is `τ(P_k) = [k+1] / [2]^k`; for example F8's Ocneanu weights `w₂ = [3]/[2]²` and
`w₃ = [4]/[2]³`. As a colour measure it is bar-invariant pointwise (`[k+1]` and `[2]` are symmetric in
`q ↔ q⁻¹`) and finite. Its total mass is exactly `[2]²`. -/

theorem trace_measure_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℕ => ((q ^ (k + 1) - (q⁻¹) ^ (k + 1)) / (q - q⁻¹)) / (q + q⁻¹) ^ k)
      ((q + q⁻¹) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hb : 0 < q + q⁻¹ := by linarith
  have hh : q - q⁻¹ ≠ 0 := by linarith
  set b := q + q⁻¹ with hbdef
  have r1lt : q / b < 1 := by rw [div_lt_one hb]; linarith
  have r2lt : q⁻¹ / b < 1 := by rw [div_lt_one hb]; linarith
  have g1 := (hasSum_geometric_of_lt_one (by positivity) r1lt).mul_left (q / (q - q⁻¹))
  have g2 := (hasSum_geometric_of_lt_one (by positivity) r2lt).mul_left (q⁻¹ / (q - q⁻¹))
  have hs := g1.sub g2
  convert hs using 1
  · funext k
    rw [div_pow, div_pow, pow_succ, pow_succ]
    field_simp
  · have e1 : 1 - q / b ≠ 0 := by linarith
    have e2 : 1 - q⁻¹ / b ≠ 0 := by linarith
    have e3 : q ^ 2 - 1 ≠ 0 := by nlinarith
    have e4 : -1 + q ^ 2 ≠ 0 := by nlinarith
    rw [hbdef] at e1 e2 ⊢
    field_simp
    ring

end QOU.MTower.F11
