import QOU.FluidDynamics.q_ns_qlegendre_dissipation_window

/-!
# QOU.FluidDynamics.q_ns_qlegendre_scales — the two scales of the one-link
model, proved without logarithms (q-NS Part A, qou-q3dc / qou-pa7n)

**Scope.** *Within a QOU.* PR #11301 (`q_ns_qlegendre_link_flux`) stated two
scales only as a reading: the viscous crossover at `s ~ 1/δ` and the coupling
edge at `s ~ log(1/δ)/δ`. This file proves both as inequalities, in an ordered
field, with explicit constants. There is no logarithm and no exponential: the
"`log₂`" is replaced by block bounds `2^k ≤ (1+δ)^{mk}` and
`(1+δ)^{mk} ≤ 2^k`. So the file stays out of `QOU/Transcendental/`. It is about
the one-link model, not the q-NS dynamics, and it does not prove Part A.

Notation: `P = q² = 1 + δ`, mode `s` has `z = P^{s+1}`, `u = z − 1`, `n = s + 1`.

## Results

Power bounds (no condition on `δ` beyond `0 ≤ δ`):
* `pow_mul_one_sub_le`: `(1+δ)^n (1 − nδ) ≤ 1`.
* `pow_sub_one_bounds`: `nδ ≤ (1+δ)^n − 1`, and `(1+δ)^n − 1 ≤ 2nδ` when
  `nδ ≤ 1/2`.
* `pow_block_ge`: if `1 ≤ mδ` then `2^k ≤ (1+δ)^{mk}`.
* `pow_block_le`: if `2mδ ≤ 1` then `(1+δ)^{mk} ≤ 2^k`.

**The viscous crossover `s ~ 1/δ`** (`ν` comparable to `δ` within a factor `c`,
as `nuq_comparable` gives with `c = 12` for `ν_q`):
* `rho_crossover_bounds`: for `1 ≤ n` and `nδ ≤ 1/2`,
  `1 ≤ 9144576 c² (nδ)² ρ_s` and `(nδ)² ρ_s ≤ 9 c²`.
  So `ρ_s` is of exact order `(nδ)^{-2}`: transfer beats dissipation on the link
  (`ρ ≫ 1`) when `nδ ≪ 1/c`, and the two balance at `n ≍ 1/δ`.
* `rho_tail_bound`: for `1 ≤ n`, `(nδ)^4 ρ_s ≤ 36 c²`. Past the crossover,
  `ρ_s` falls at least like `(nδ)^{-4}`.

**The dissipation window `s ~ δ^{-1/2}`** (with `ν ≤ δ ≤ 12ν`, as
`nuq_comparable` gives for `ν_q`):
* `nu_lam_window_bounds`: for `1 ≤ n` and `nδ ≤ 1/2`,
  `n²δ/24 ≤ ν λ_n ≤ 24 n²δ`. So the dissipation weight of mode `n` is of exact
  order `n²δ`, and reaches order one at `n ≍ δ^{-1/2}`.

**The coupling edge `s ~ log₂(1/δ)/δ`**:
* `Rc_le_beyond`: if `1 ≤ mδ`, `mk ≤ n` and `M ≤ δ 2^k` with `0 < M`, then
  `Rc_s ≤ 256/M²`.
* `Rc_ge_before`: if `2mδ ≤ 1`, `n ≤ mk`, `δ 2^k ≤ M` and `z ≥ 2`, then
  `1/(16384 M²) ≤ Rc_s`.
  With `m ≍ 1/δ`, `k` counts blocks of length `≍ 1/δ`, so `n ≍ k/δ`. The
  coupling is of order one exactly while `δ 2^k` is of order one, that is
  `k ≍ log₂(1/δ)` and `n ≍ log₂(1/δ)/δ`.

So the window `n ≍ δ^{-1/2}` comes before the crossover `n ≍ 1/δ`, which comes before the edge `n ≍ log₂(1/δ)/δ`. The ratios
`δ^{-1/2}` and `log₂(1/δ)` are, which is unbounded as `δ → 0`; this last sentence is a
reading of the two families of inequalities, not a separate Lean statement.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A);
  QOU/FluidDynamics/q_ns_qlegendre_link_flux (`rhoz_bounds_m`, `nuq_comparable`);
  QOU/FluidDynamics/q_ns_qlegendre_band_edge (`Rcz_bounds`, `Rcz_pow_eq_Rc`).
-/

namespace QOU.FluidDynamics.QLegendreClassical

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `(1+δ)^n (1 − nδ) ≤ 1` for `0 ≤ δ`. -/
theorem pow_mul_one_sub_le {δ : K} (hδ : 0 ≤ δ) (n : ℕ) :
    (1 + δ) ^ n * (1 - n * δ) ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp : 0 ≤ (1 + δ) ^ n := pow_nonneg (by linarith) n
    have key : (1 + δ) * (1 - ((n : K) + 1) * δ) ≤ 1 - n * δ := by
      have : 0 ≤ ((n : K) + 1) * δ ^ 2 := by positivity
      nlinarith
    calc (1 + δ) ^ (n + 1) * (1 - ((n + 1 : ℕ) : K) * δ)
        = (1 + δ) ^ n * ((1 + δ) * (1 - ((n : K) + 1) * δ)) := by push_cast; ring
      _ ≤ (1 + δ) ^ n * (1 - n * δ) := mul_le_mul_of_nonneg_left key hp
      _ ≤ 1 := ih

/-- **Two-sided power bound.** `nδ ≤ (1+δ)^n − 1`, and `(1+δ)^n − 1 ≤ 2nδ` when
    `nδ ≤ 1/2`. -/
theorem pow_sub_one_bounds {δ : K} (hδ : 0 ≤ δ) (n : ℕ) :
    n * δ ≤ (1 + δ) ^ n - 1 ∧ (n * δ ≤ 1 / 2 → (1 + δ) ^ n - 1 ≤ 2 * (n * δ)) := by
  refine ⟨?_, fun h => ?_⟩
  · have := one_add_mul_le_pow (show (-2 : K) ≤ δ by linarith) n
    linarith
  · have h1 := pow_mul_one_sub_le hδ n
    have hx : 0 ≤ (n : K) * δ := mul_nonneg (Nat.cast_nonneg n) hδ
    have hp : 1 ≤ (1 + δ) ^ n := one_le_pow₀ (by linarith)
    -- (1+δ)^n (1 − x) ≤ 1 with x ≤ 1/2 gives (1+δ)^n ≤ 1 + 2x
    nlinarith

/-- **Block lower bound.** If `1 ≤ mδ` then `2^k ≤ (1+δ)^{mk}`. -/
theorem pow_block_ge {δ : K} (hδ : 0 ≤ δ) {m : ℕ} (hm : 1 ≤ (m : K) * δ) (k : ℕ) :
    (2 : K) ^ k ≤ (1 + δ) ^ (m * k) := by
  have h2 : (2 : K) ≤ (1 + δ) ^ m := by
    have := (pow_sub_one_bounds hδ m).1; linarith
  rw [pow_mul]
  exact pow_le_pow_left₀ (by norm_num) h2 k

/-- **Block upper bound.** If `2mδ ≤ 1` then `(1+δ)^{mk} ≤ 2^k`. -/
theorem pow_block_le {δ : K} (hδ : 0 ≤ δ) {m : ℕ} (hm : 2 * ((m : K) * δ) ≤ 1) (k : ℕ) :
    (1 + δ) ^ (m * k) ≤ (2 : K) ^ k := by
  have h2 : (1 + δ) ^ m ≤ 2 := by
    have := (pow_sub_one_bounds hδ m).2 (by linarith); linarith
  rw [pow_mul]
  exact pow_le_pow_left₀ (pow_nonneg (by linarith) m) h2 k

/-- **The viscous crossover `s ~ 1/δ`.** With `ν` comparable to `δ`
    (`δ ≤ cν`, `ν ≤ cδ`), `1 ≤ n` and `nδ ≤ 1/2`, the link ratio at
    `u = (1+δ)^n − 1` satisfies `1 ≤ 9144576 c² (nδ)² ρ` and `(nδ)² ρ ≤ 9 c²`. -/
theorem rho_crossover_bounds {δ ν : K} (c n : ℕ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hν : 0 < ν) (hc1 : δ ≤ c * ν) (hc2 : ν ≤ c * δ) (hn : 1 ≤ n)
    (hnδ : (n : K) * δ ≤ 1 / 2) :
    1 ≤ 9144576 * (c : K) ^ 2 * ((n : K) * δ) ^ 2 * rhoz (1 + δ) ν ((1 + δ) ^ n) ∧
      ((n : K) * δ) ^ 2 * rhoz (1 + δ) ν ((1 + δ) ^ n) ≤ 9 * (c : K) ^ 2 := by
  obtain ⟨hlo, hhi⟩ := pow_sub_one_bounds hδ.le n
  have hhi := hhi hnδ
  generalize hu : (1 + δ) ^ n - 1 = u at hlo hhi
  have hz : (1 + δ) ^ n = 1 + u := by rw [← hu]; ring
  rw [hz]
  have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
  have hx : δ ≤ (n : K) * δ := by nlinarith
  have hδu : δ ≤ u := le_trans hx hlo
  obtain ⟨b1, b2⟩ := rhoz_bounds_m c hδ hδ1 hδu hν hc1 hc2
  have hρ := rhoz_pos hδ hδu hν
  generalize rhoz (1 + δ) ν (1 + u) = ρ at b1 b2 hρ ⊢
  generalize hX : (n : K) * δ = x at hlo hhi hnδ hx ⊢
  have hx0 : 0 < x := lt_of_lt_of_le hδ hx
  have hu0 : 0 ≤ u := le_trans hx0.le hlo
  -- W = u(u+2) lies in [2x, 6x]
  have hW1 : 2 * x ≤ u * (u + 2) := by
    have := mul_nonneg hu0 hu0
    linarith [show u * (u + 2) = u * u + 2 * u by ring]
  have hW2 : u * (u + 2) ≤ 6 * x := by
    have hu1 : u ≤ 1 := by linarith
    have : u * u ≤ u := by
      have := mul_le_mul_of_nonneg_left hu1 hu0; linarith
    linarith [show u * (u + 2) = u * u + 2 * u by ring]
  have hW0 : 0 ≤ u * (u + 2) := by positivity
  have hc0 : (0 : K) ≤ c := Nat.cast_nonneg c
  constructor
  · have hWsq : (u * (u + 2)) ^ 2 ≤ 36 * x ^ 2 := by
      have := pow_le_pow_left₀ hW0 hW2 2
      linarith [show (6 * x) ^ 2 = 36 * x ^ 2 by ring]
    have hk : 0 ≤ 254016 * (c : K) ^ 2 := by positivity
    calc (1 : K) ≤ 254016 * (c : K) ^ 2 * (u * (u + 2)) ^ 2 * ρ := b1
      _ ≤ 254016 * (c : K) ^ 2 * (36 * x ^ 2) * ρ :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hWsq hk) hρ.le
      _ = 9144576 * (c : K) ^ 2 * x ^ 2 * ρ := by ring
  · have hWsq : 4 * x ^ 2 ≤ (u * (u + 2)) ^ 2 := by
      have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 2 * x) hW1 2
      linarith [show (2 * x) ^ 2 = 4 * x ^ 2 by ring]
    have : 4 * (x ^ 2 * ρ) ≤ 36 * (c : K) ^ 2 := by
      calc 4 * (x ^ 2 * ρ) = (4 * x ^ 2) * ρ := by ring
        _ ≤ (u * (u + 2)) ^ 2 * ρ := mul_le_mul_of_nonneg_right hWsq hρ.le
        _ ≤ 36 * (c : K) ^ 2 := b2
    linarith

/-- **Past the crossover.** For `1 ≤ n`, `(nδ)^4 ρ ≤ 36 c²`: the link ratio falls
    at least like `(nδ)^{-4}`. -/
theorem rho_tail_bound {δ ν : K} (c n : ℕ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hν : 0 < ν) (hc1 : δ ≤ c * ν) (hc2 : ν ≤ c * δ) (hn : 1 ≤ n) :
    ((n : K) * δ) ^ 4 * rhoz (1 + δ) ν ((1 + δ) ^ n) ≤ 36 * (c : K) ^ 2 := by
  obtain ⟨hlo, -⟩ := pow_sub_one_bounds hδ.le n
  generalize hu : (1 + δ) ^ n - 1 = u at hlo
  have hz : (1 + δ) ^ n = 1 + u := by rw [← hu]; ring
  rw [hz]
  have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
  have hx : δ ≤ (n : K) * δ := by nlinarith
  have hδu : δ ≤ u := le_trans hx hlo
  obtain ⟨-, b2⟩ := rhoz_bounds_m c hδ hδ1 hδu hν hc1 hc2
  have hρ := rhoz_pos hδ hδu hν
  generalize rhoz (1 + δ) ν (1 + u) = ρ at b2 hρ ⊢
  generalize (n : K) * δ = x at hlo hx ⊢
  have hx0 : 0 ≤ x := le_trans hδ.le hx
  have hu0 : 0 ≤ u := le_trans hx0 hlo
  have h1 : x ^ 2 ≤ u * (u + 2) := by nlinarith
  have h2 : x ^ 4 ≤ (u * (u + 2)) ^ 2 := by
    have := pow_le_pow_left₀ (sq_nonneg x) h1 2
    calc x ^ 4 = (x ^ 2) ^ 2 := by ring
      _ ≤ _ := this
  calc x ^ 4 * ρ ≤ (u * (u + 2)) ^ 2 * ρ := mul_le_mul_of_nonneg_right h2 hρ.le
    _ ≤ 36 * (c : K) ^ 2 := b2

/-- **The dissipation window `s ~ δ^{-1/2}`.** With `ν ≤ δ ≤ 12ν`, `1 ≤ n` and
    `nδ ≤ 1/2`, the dissipation weight of the mode at `w = (1+δ)^n` satisfies
    `n²δ/24 ≤ ν λ ≤ 24 n²δ`. -/
theorem nu_lam_window_bounds {δ ν : K} (n : ℕ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hν1 : ν ≤ δ) (hν2 : δ ≤ 12 * ν) (hn : 1 ≤ n) (hnδ : (n : K) * δ ≤ 1 / 2) :
    (n : K) ^ 2 * δ / 24 ≤ ν * lamz (1 + δ) ((1 + δ) ^ n) ∧
      ν * lamz (1 + δ) ((1 + δ) ^ n) ≤ 24 * ((n : K) ^ 2 * δ) := by
  obtain ⟨hlo, hhi⟩ := pow_sub_one_bounds hδ.le n
  have hhi := hhi hnδ
  generalize hu : (1 + δ) ^ n - 1 = u at hlo hhi
  have hz : (1 + δ) ^ n = 1 + u := by rw [← hu]; ring
  rw [hz]
  have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
  have hx : δ ≤ (n : K) * δ := by nlinarith
  have hu0 : 0 ≤ u := le_trans (le_trans hδ.le hx) hlo
  have hup := nu_lamz_le hδ hδ1 hu0 hν1
  have hdn := nu_lamz_ge hδ hu0 hν2
  have hsq : (n : K) ^ 2 * δ = ((n : K) * δ) ^ 2 / δ := by
    rw [eq_div_iff hδ.ne']; ring
  generalize ν * lamz (1 + δ) (1 + u) = D at hup hdn ⊢
  rw [hsq]
  generalize hX : (n : K) * δ = x at hlo hhi hnδ hx ⊢
  have hx0 : 0 < x := lt_of_lt_of_le hδ hx
  constructor
  · -- u(u+δ)/(12δ(1+u)) ≥ x²/(24δ)
    refine le_trans ?_ hdn
    rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    have h1 : x * x ≤ u * (u + δ) := by nlinarith
    have h2 : 1 + u ≤ 2 := by linarith
    have : x ^ 2 * (12 * δ * (1 + u)) ≤ x ^ 2 * (12 * δ * 2) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      have : 0 < 12 * δ := by positivity
      nlinarith
    have h3 : x ^ 2 * (δ * 24) ≤ u * (u + δ) * (δ * 24) := by
      have := mul_le_mul_of_nonneg_right h1 (by positivity : (0 : K) ≤ δ * 24)
      linarith [show x ^ 2 = x * x by ring]
    linarith [show x ^ 2 * (12 * δ * 2) = x ^ 2 * (δ * 24) by ring]
  · refine le_trans hup ?_
    rw [div_le_iff₀ hδ, show 24 * (x ^ 2 / δ) * δ = 24 * x ^ 2 by
      rw [mul_assoc, div_mul_cancel₀ _ hδ.ne']]
    have h1 : u + δ ≤ 3 * x := by linarith
    have h2 : u * (u + δ) ≤ (2 * x) * (3 * x) :=
      mul_le_mul hhi h1 (by linarith) (by linarith)
    have : 4 * (u * (u + δ)) ≤ 4 * ((2 * x) * (3 * x)) := by linarith
    linarith [show 4 * ((2 * x) * (3 * x)) = 24 * x ^ 2 by ring,
      show 4 * u * (u + δ) = 4 * (u * (u + δ)) by ring]

/-- **Coupling small beyond the edge.** If `1 ≤ mδ`, `mk ≤ n` and
    `0 < M ≤ δ 2^k`, then `Rc ≤ 256/M²` at `z = (1+δ)^n`. -/
theorem Rc_le_beyond {δ M : K} {m k n : ℕ} (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hm : 1 ≤ (m : K) * δ) (hk : 1 ≤ k) (hmk : m * k ≤ n) (hM : 0 < M)
    (hMk : M ≤ δ * 2 ^ k) :
    Rcz (1 + δ) ((1 + δ) ^ n) ≤ 256 / M ^ 2 := by
  have hb := pow_block_ge hδ.le hm k
  have hmono : (1 + δ) ^ (m * k) ≤ (1 + δ) ^ n :=
    pow_le_pow_right₀ (by linarith) hmk
  have h2k : (2 : K) ≤ 2 ^ k := by
    calc (2 : K) = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ k := pow_le_pow_right₀ (by norm_num) hk
  have hz : (2 : K) ≤ (1 + δ) ^ n := by linarith
  have hup := (Rcz_bounds hδ hδ1 hz).2
  have hMz : M ≤ δ * (1 + δ) ^ n := by nlinarith
  calc Rcz (1 + δ) ((1 + δ) ^ n) ≤ 256 / (δ * (1 + δ) ^ n) ^ 2 := hup
    _ ≤ 256 / M ^ 2 := by
        apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
        exact pow_le_pow_left₀ hM.le hMz 2

/-- **Coupling of order one before the edge.** If `2mδ ≤ 1`, `n ≤ mk`,
    `δ 2^k ≤ M` and `(1+δ)^n ≥ 2`, then `1/(16384 M²) ≤ Rc` at `z = (1+δ)^n`. -/
theorem Rc_ge_before {δ M : K} {m k n : ℕ} (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hm : 2 * ((m : K) * δ) ≤ 1) (hnmk : n ≤ m * k) (hMk : δ * 2 ^ k ≤ M)
    (hz : 2 ≤ (1 + δ) ^ n) :
    1 / (16384 * M ^ 2) ≤ Rcz (1 + δ) ((1 + δ) ^ n) := by
  have hb := pow_block_le hδ.le hm k
  have hmono : (1 + δ) ^ n ≤ (1 + δ) ^ (m * k) :=
    pow_le_pow_right₀ (by linarith) hnmk
  have hlo := (Rcz_bounds hδ hδ1 hz).1
  have hz0 : 0 < δ * (1 + δ) ^ n := by positivity
  have hzM : δ * (1 + δ) ^ n ≤ M := by nlinarith
  calc 1 / (16384 * M ^ 2) ≤ 1 / (16384 * (δ * (1 + δ) ^ n) ^ 2) := by
        apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
        have := pow_le_pow_left₀ hz0.le hzM 2
        linarith
    _ ≤ Rcz (1 + δ) ((1 + δ) ^ n) := hlo

section Statement

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

/-- **Transfer against dissipation on one link, all parts.** `linkRate c A b a ν l` is the
energy rate `2cAba - 2νl a²` of the receiving mode, `Rc q s = R_s(q)`, `lam q n = λ_n`, and for
`n = s + 1` the number `ρ_n` is `R_s(q) / (ν λ_{s+2})²`.
(a) A nonnegative rate bounds the receiving amplitude. For `q > 1`, `δ = q² - 1 ≤ 1`:
(b) the bounds on `(nδ)⁴ρ_n` and on `(nδ)²ρ_n`;
(c) the size of the dissipation rate `ν λ_n`;
(d) `ν_q = (1 - q⁻¹)/2` satisfies the hypotheses, so (b) holds for it with `ℓ = 12`. -/
theorem one_link_transfer_dissipation :
    (∀ c A b a ν l : K, 0 < ν → 0 < l → 0 ≤ 2 * (c * A * b * a) - 2 * (ν * l) * a ^ 2 →
      a ^ 2 ≤ c ^ 2 / (ν * l) ^ 2 * (A ^ 2 * b ^ 2)) ∧
    (∀ (q : Kˣ) (ν : K) (l s : ℕ), 1 < (q : K) → (q : K) * q - 1 ≤ 1 → 0 < ν →
      (q : K) * q - 1 ≤ l * ν → ν ≤ l * ((q : K) * q - 1) →
      (((s + 1 : ℕ) : K) * ((q : K) * q - 1)) ^ 4 * (Rc q s / (ν * lam q (s + 2)) ^ 2) ≤
          36 * (l : K) ^ 2 ∧
        (((s + 1 : ℕ) : K) * ((q : K) * q - 1) ≤ 1 / 2 →
          1 / (9144576 * (l : K) ^ 2) ≤
              (((s + 1 : ℕ) : K) * ((q : K) * q - 1)) ^ 2 *
                (Rc q s / (ν * lam q (s + 2)) ^ 2) ∧
            (((s + 1 : ℕ) : K) * ((q : K) * q - 1)) ^ 2 *
                (Rc q s / (ν * lam q (s + 2)) ^ 2) ≤ 9 * (l : K) ^ 2)) ∧
    (∀ (q : Kˣ) (ν : K) (n : ℕ), 1 < (q : K) → (q : K) * q - 1 ≤ 1 → 1 ≤ n →
      ν ≤ (q : K) * q - 1 → (q : K) * q - 1 ≤ 12 * ν → (n : K) * ((q : K) * q - 1) ≤ 1 / 2 →
      (n : K) ^ 2 * ((q : K) * q - 1) / 24 ≤ ν * lam q n ∧
        ν * lam q n ≤ 24 * ((n : K) ^ 2 * ((q : K) * q - 1))) ∧
    (∀ q : K, 1 < q → q * q ≤ 2 →
      0 < (1 - q⁻¹) / 2 ∧ (1 - q⁻¹) / 2 ≤ q * q - 1 ∧ q * q - 1 ≤ 12 * ((1 - q⁻¹) / 2) ∧
        (1 - q⁻¹) / 2 ≤ 12 * (q * q - 1)) := by
  have hx : ∀ q : Kˣ, 1 < (q : K) → 0 < (q : K) * q - 1 := fun q h => by nlinarith
  have hp : ∀ q : Kˣ, 1 < (q : K) → ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1 := fun q h m =>
    (one_lt_pow₀ (by linarith [hx q h]) (Nat.succ_ne_zero m)).ne'
  refine ⟨fun c A b a ν l hν hl h => sq_le_of_linkRate_nonneg (mul_pos hν hl) h, ?_, ?_, ?_⟩
  · intro q ν l s hq h1 hν hl1 hl2
    have h0 := hx q hq
    have e : 1 + ((q : K) * q - 1) = (q : K) * q := by ring
    have hr := rhoz_pow_eq q (hp q hq) ν s
    refine ⟨?_, fun hn => ?_⟩
    · have h := rho_tail_bound l (s + 1) h0 h1 hν hl1 hl2 (by omega)
      rwa [e, hr] at h
    · have h := rho_crossover_bounds l (s + 1) h0 h1 hν hl1 hl2 (by omega) hn
      rw [e, hr] at h
      refine ⟨?_, h.2⟩
      have hl0 : (0 : K) < l := by
        rcases Nat.eq_zero_or_pos l with rfl | h'
        · exfalso; rw [Nat.cast_zero, zero_mul] at hl1; linarith
        · exact_mod_cast h'
      rw [div_le_iff₀ (by positivity)]
      calc (1 : K) ≤ _ := h.1
        _ = _ := by ring
  · intro q ν n hq h1 hn hν1 hν2 hnδ
    have h0 := hx q hq
    have h := nu_lam_window_bounds n h0 h1 hν1 hν2 hn hnδ
    rwa [show 1 + ((q : K) * q - 1) = (q : K) * q by ring, lamz_pow_eq_lam q h0.ne'] at h
  · intro q hq hq2
    obtain ⟨h1, h2⟩ := nuq_comparable hq hq2
    have h3 : 0 < (1 - q⁻¹) / 2 := by linarith [inv_lt_one_of_one_lt₀ hq]
    exact ⟨h3, h2, h1, by linarith⟩

end Statement

end QOU.FluidDynamics.QLegendreClassical
