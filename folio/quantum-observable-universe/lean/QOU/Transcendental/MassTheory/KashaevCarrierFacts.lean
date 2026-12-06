/-
# The 4₁ Kashaev sum and what each reading of it can carry

Thread "Explain and Lean-prove Kashaev 4_1 volume issue" (2026-12-06). Companion to
`KashaevValueCarrier.lean` (PR #11765) and the audit
`docs/audits/2026-12-05-kashaev-value-carrier.md`.

Kashaev's invariant of the figure-eight knot at `q = exp(2πi/N)` is the sum
`⟨4₁⟩_N = ∑_{k<N} |(1-q)(1-q²)⋯(1-q^k)|²`, and `|1 - q^j|² = 2 - 2 cos(2πj/N)`, so every
summand is a product of nonnegative reals. This file proves, with no measured input:

* the finite definitions and exact values `⟨4₁⟩_2 = 5`, `⟨4₁⟩_3 = 13`; positivity of every term;
* from the cited leading asymptotic `log K N = b N + (3/2) log N + c + o(1)` (Andersen–Hansen,
  Garoufalidis–Zagier; the class `KashaevAsymptotic`, **no instance here**), that the **log
  reading** has order `N = 2π/ħ`, the **difference reading** tends to `b`, and the **value
  reading** is not of order `N²` (so it cannot carry `Vol/ħ²`);
* two structural obstructions to matching `ħ = log q₀`: a real `q > 1` is never a root of
  unity, and `1 - q⁻¹ < log q` (so `ħ_q = 1 - q⁻¹` and `log q` never agree).

Nothing is wired and nothing is fitted. The identification `b = Vol(4₁)/2π` is cited, not used.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.RingTheory.RootsOfUnity.Lemmas
import QOU.Transcendental.MassTheory.KashaevValueCarrier

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-! ### The finite sum -/

/-- `|1 - q^j|²` for `q = exp(2πi/N)`, written as the real number `2 - 2 cos (2π j / N)`. -/
noncomputable def kashaevFactor (N j : ℕ) : ℝ := 2 - 2 * Real.cos (2 * Real.pi * j / N)

/-- The `k`-th summand `|(q;q)_k|² = ∏_{j=1}^k |1 - q^j|²`. -/
noncomputable def kashaevTerm (N k : ℕ) : ℝ := ∏ j ∈ Icc 1 k, kashaevFactor N j

/-- Kashaev's invariant of `4₁` at `exp(2πi/N)`. -/
noncomputable def kashaevSum (N : ℕ) : ℝ := ∑ k ∈ range N, kashaevTerm N k

theorem kashaevFactor_nonneg (N j : ℕ) : 0 ≤ kashaevFactor N j := by
  unfold kashaevFactor
  have := Real.cos_le_one (2 * Real.pi * j / N)
  linarith

theorem kashaevTerm_nonneg (N k : ℕ) : 0 ≤ kashaevTerm N k :=
  Finset.prod_nonneg fun j _ => kashaevFactor_nonneg N j

theorem kashaevSum_nonneg (N : ℕ) : 0 ≤ kashaevSum N :=
  Finset.sum_nonneg fun k _ => kashaevTerm_nonneg N k

@[simp] theorem kashaevTerm_zero (N : ℕ) : kashaevTerm N 0 = 1 := by
  simp [kashaevTerm]

/-- For `N ≥ 1` the sum is at least its first term `1`: it is positive. -/
theorem one_le_kashaevSum {N : ℕ} (hN : 1 ≤ N) : 1 ≤ kashaevSum N := by
  unfold kashaevSum
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  rw [Finset.sum_range_succ']
  have : 0 ≤ ∑ k ∈ range M, kashaevTerm (M + 1) (k + 1) :=
    Finset.sum_nonneg fun k _ => kashaevTerm_nonneg _ _
  simp only [kashaevTerm_zero]
  linarith

/-- The exact value at `N = 2`: `1 + |1-(-1)|² = 5`. -/
theorem kashaevSum_two : kashaevSum 2 = 5 := by
  have h : Real.cos (2 * Real.pi * (1 : ℕ) / (2 : ℕ)) = -1 := by
    rw [show 2 * Real.pi * ((1 : ℕ) : ℝ) / ((2 : ℕ) : ℝ) = Real.pi by push_cast; ring]
    exact Real.cos_pi
  simp [kashaevSum, kashaevTerm, kashaevFactor, Finset.sum_range_succ] at *
  norm_num [h]

/-- The exact value at `N = 3`: `1 + 3 + 9 = 13`. -/
theorem kashaevSum_three : kashaevSum 3 = 13 := by
  have h1 : Real.cos (2 * Real.pi * ((1 : ℕ) : ℝ) / ((3 : ℕ) : ℝ)) = -1 / 2 := by
    rw [show 2 * Real.pi * ((1 : ℕ) : ℝ) / ((3 : ℕ) : ℝ) = Real.pi - Real.pi / 3 by
      push_cast; ring, Real.cos_pi_sub, Real.cos_pi_div_three]
    norm_num
  have h2 : Real.cos (2 * Real.pi * ((2 : ℕ) : ℝ) / ((3 : ℕ) : ℝ)) = -1 / 2 := by
    rw [show 2 * Real.pi * ((2 : ℕ) : ℝ) / ((3 : ℕ) : ℝ) = Real.pi / 3 + Real.pi by
      push_cast; ring, Real.cos_add_pi, Real.cos_pi_div_three]
    norm_num
  simp [kashaevSum, kashaevTerm, kashaevFactor, Finset.sum_range_succ,
    Finset.prod_Icc_succ_top] at *
  norm_num [h1, h2]

/-! ### What the three readings of a family `K : ℕ → ℝ` can carry -/

/-- **Conjecture class (cited; no instance here).** Leading asymptotic
`log K N = b·N + (3/2)·log N + c + r N` with `r N → 0` and `K N > 0`. For `K = ⟨4₁⟩_N` this is
the Andersen–Hansen / Garoufalidis–Zagier asymptotic with `b = Vol(4₁)/2π`,
`c = -(1/4) log 3`. The proof for `4₁` uses positivity of the summands (see above) and
Laplace's method; it is not formalised. -/
class KashaevAsymptotic (K : ℕ → ℝ) (b : ℝ) : Prop where
  pos : ∀ N : ℕ, 1 ≤ N → 0 < K N
  shape : ∃ (c : ℝ) (r : ℕ → ℝ), Tendsto r atTop (𝓝 0) ∧ ∀ N : ℕ, 1 ≤ N →
    Real.log (K N) = b * N + 3 / 2 * Real.log N + c + r N

variable {K : ℕ → ℝ} {b : ℝ}

private theorem tendsto_log_nat_div_nat :
    Tendsto (fun N : ℕ => Real.log N / N) atTop (𝓝 0) := by
  have h := (Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero).comp
    tendsto_natCast_atTop_atTop
  refine h.congr fun N => ?_
  simp

/-- **Log reading has order `N = 2π/ħ`**: `log K N / N → b`. Equivalently
`ħ · log K N → 2π b` for `ħ = 2π/N`; with `b = Vol/2π` this is `Vol/ħ` per unit `ħ`, not `Vol/ħ²`. -/
theorem KashaevAsymptotic.tendsto_log_div (h : KashaevAsymptotic K b) :
    Tendsto (fun N : ℕ => Real.log (K N) / N) atTop (𝓝 b) := by
  obtain ⟨c, r, hr0, hlog⟩ := h.shape
  have hc : Tendsto (fun N : ℕ => c / (N : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have hr : Tendsto (fun N : ℕ => r N / (N : ℝ)) atTop (𝓝 0) :=
    hr0.div_atTop tendsto_natCast_atTop_atTop
  have hl := tendsto_log_nat_div_nat.const_mul (3 / 2 : ℝ)
  have hsum := (((tendsto_const_nhds (x := b)).add hl).add hc).add hr
  simp only [mul_zero, add_zero] at hsum
  refine hsum.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hN' : (N : ℝ) ≠ 0 := by positivity
  rw [hlog N hN]
  field_simp

/-- **Difference reading tends to `b`**: `log K (N+1) - log K N → b`. This is the one
`ħ`-derivative of the log, the "energy reading" of PR #9692. -/
theorem KashaevAsymptotic.tendsto_log_diff (h : KashaevAsymptotic K b) :
    Tendsto (fun N : ℕ => Real.log (K (N + 1)) - Real.log (K N)) atTop (𝓝 b) := by
  obtain ⟨c, r, hr, hlog⟩ := h.shape
  have hr1 : Tendsto (fun N : ℕ => r (N + 1)) atTop (𝓝 0) :=
    hr.comp (tendsto_add_atTop_nat 1)
  have hl := Real.tendsto_log_nat_add_one_sub_log.const_mul (3 / 2 : ℝ)
  have hsum := (((tendsto_const_nhds (x := b)).add hl).add (hr1.sub hr))
  simp only [mul_zero, add_zero, sub_self] at hsum
  refine hsum.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  rw [hlog (N + 1) (by omega), hlog N hN]
  push_cast
  ring

/-- **The ħ-derivative reading does carry `Vol/ħ²`.** With `ħ_N = 2π/N`,
`ħ_{N+1} - ħ_N = -2π/(N(N+1))`, so the difference quotient `-Δ log K / Δħ` is
`Δ log K · N(N+1)/(2π)`. Dividing by `N² = (2π/ħ)²` it tends to `b/(2π)`, which is the
coefficient of `1/ħ²` in `Vol/ħ² = (2πb)·N²/(2π)²`. -/
theorem KashaevAsymptotic.tendsto_hbar_derivative (h : KashaevAsymptotic K b) :
    Tendsto (fun N : ℕ =>
      (Real.log (K (N + 1)) - Real.log (K N)) * ((N : ℝ) * (N + 1) / (2 * Real.pi))
        / (N : ℝ) ^ 2) atTop (𝓝 (b / (2 * Real.pi))) := by
  have h1 : Tendsto (fun N : ℕ => ((N : ℝ) + 1) / N) atTop (𝓝 1) := by
    have := (tendsto_const_nhds (x := (1 : ℝ))).add
      (tendsto_const_nhds (x := (1 : ℝ)) |>.div_atTop (tendsto_natCast_atTop_atTop (R := ℝ)))
    simp only [add_zero] at this
    refine this.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with N hN
    have : (N : ℝ) ≠ 0 := by positivity
    field_simp
  have h2 := (h.tendsto_log_diff.mul h1).div_const (2 * Real.pi)
  simp only [mul_one] at h2
  refine h2.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have : (N : ℝ) ≠ 0 := by positivity
  field_simp

/-- **No-go for the value reading.** Under the leading asymptotic with `b > 0`, `K` grows
exponentially, so the value is not bounded by `C·N²` and cannot carry `Vol/ħ²`. -/
theorem KashaevAsymptotic.not_valueCarrier (h : KashaevAsymptotic K b) (hb : 0 < b) :
    ¬ KashaevValueCarrier K := by
  have hev : ∀ᶠ N : ℕ in atTop, b / 2 < Real.log (K N) / N :=
    h.tendsto_log_div.eventually (lt_mem_nhds (by linarith))
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp (hev.and (eventually_ge_atTop 1))
  refine not_kashaevValueCarrier_of_expGrowth K (b / 2) (by linarith) N₀ fun N hN => ?_
  obtain ⟨h1, h2⟩ := hN₀ N hN
  have hNpos : (0 : ℝ) < N := by exact_mod_cast h2
  have hKpos := h.pos N h2
  have : b / 2 * N < Real.log (K N) := by
    have := (lt_div_iff₀ hNpos).mp h1
    linarith
  exact (Real.lt_log_iff_exp_lt hKpos).mp this |>.le

/-! ### Structural obstructions to `ħ = log q₀` (no numerical input) -/

/-- A real `q > 1` is never a root of unity, whereas Kashaev's invariant is evaluated only at
`exp(2πi/N)`. So `q₀ > 1` is never a point of the Kashaev family. -/
theorem real_gt_one_not_rootOfUnity {q : ℝ} (hq : 1 < q) {n : ℕ} (hn : 0 < n) : q ^ n ≠ 1 :=
  (one_lt_pow₀ hq hn.ne').ne'

/-- Matching `ħ = 2π/N` to `ħ = log q` forces `N = 2π / log q`; conversely that real `N`
works. Whether `2π/log q` is an integer is a fact about the chosen `q`, not about the family. -/
theorem hbar_match_iff {q : ℝ} (hq : 1 < q) {N : ℕ} (hN : 0 < N) :
    2 * Real.pi / N = Real.log q ↔ (N : ℝ) = 2 * Real.pi / Real.log q := by
  have hl : 0 < Real.log q := Real.log_pos hq
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  constructor
  · intro h
    rw [← h]; field_simp
  · intro h
    rw [h]; field_simp

/-- For `q > 1`, `1 - q⁻¹ < log q`: the quantum `ħ_q = 1 - q⁻¹` is strictly smaller than
`ħ = log q`, so the two normalisations never agree. -/
theorem one_sub_inv_lt_log {q : ℝ} (hq : 1 < q) : 1 - q⁻¹ < Real.log q := by
  have hq0 : 0 < q := by linarith
  have hinv : q⁻¹ ≠ 1 := by
    intro h
    have := inv_eq_one.mp h
    linarith
  have := Real.log_lt_sub_one_of_pos (inv_pos.mpr hq0) hinv
  rw [Real.log_inv] at this
  linarith

/-- Hence `log q / ħ_q > 1`, and `(log q / ħ_q)² > 1`: even an exact energy reading
`Vol/(log q)²` differs from `Vol/ħ_q²` by a factor strictly above `1`. -/
theorem one_lt_sq_log_div_hbar {q : ℝ} (hq : 1 < q) :
    1 < (Real.log q / (1 - q⁻¹)) ^ 2 := by
  have hq0 : 0 < q := by linarith
  have hpos : 0 < 1 - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have h := one_sub_inv_lt_log hq
  have : 1 < Real.log q / (1 - q⁻¹) := (one_lt_div hpos).mpr h
  nlinarith

/-! ### The last term is exactly `N²` -/

theorem sq_norm_one_sub_exp (θ : ℝ) :
    ‖1 - Complex.exp (θ * Complex.I)‖ ^ 2 = 2 - 2 * Real.cos θ := by
  rw [Complex.sq_norm, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  nlinarith [Real.sin_sq_add_cos_sq θ]

/-- **The last summand is `N²`**: `|(q;q)_{N-1}|² = N²` (cyclotomic identity
`∏_{j=1}^{N-1} (1 - q^j) = N`). It is `(2π/ħ)²`, the order of `Vol/ħ²`, but carries no `Vol`:
the `N²` in `⟨4₁⟩_N / N²` is this term, not the volume. -/
theorem kashaevTerm_last (n : ℕ) : kashaevTerm (n + 1) n = ((n : ℝ) + 1) ^ 2 := by
  set μ : ℂ := Complex.exp (2 * Real.pi * Complex.I / ((n + 1 : ℕ) : ℂ)) with hμ
  have hprim : IsPrimitiveRoot μ (n + 1) := Complex.isPrimitiveRoot_exp (n + 1) (by omega)
  have hprod := hprim.prod_one_sub_pow_eq_order
  have hfac : ∀ j : ℕ, kashaevFactor (n + 1) j = ‖1 - μ ^ j‖ ^ 2 := by
    intro j
    have : μ ^ j = Complex.exp ((2 * Real.pi * j / ((n + 1 : ℕ) : ℝ) : ℝ) * Complex.I) := by
      rw [hμ, ← Complex.exp_nat_mul]
      congr 1
      push_cast
      ring
    rw [this, sq_norm_one_sub_exp]
    rfl
  unfold kashaevTerm
  rw [show Icc 1 n = Ico 1 (n + 1) from rfl, Finset.prod_Ico_eq_prod_range]
  simp only [Nat.add_sub_cancel, hfac, add_comm 1]
  have h2 : ‖∏ k ∈ range n, (1 - μ ^ (k + 1))‖ = (n : ℝ) + 1 := by
    rw [hprod]; norm_cast
  rw [norm_prod] at h2
  rw [Finset.prod_pow, h2]

end QOU.Transcendental.MassTheory.KashaevCarrier
