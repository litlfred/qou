/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Tactic

/-!
# `prop:q-rogers-pentagon-archimedean` — the `q`-deformed five-term relation to second order

Write `q = e^h`. The symmetric `q`-integer is `[n]_q = Σ_{j<n} e^{(n-1-2j)h}` (`qIntE`), with
`[n]_q (q - q⁻¹) = qⁿ - q⁻ⁿ` (`qIntE_mul`). The block's argument has three parts:

1. **Second-order coefficients** (`inv_qIntE_sub_inv_le`): `|1/[n]_q - 1/n| ≤ n h²` for every
   `n ≥ 1` and every real `h`. The exponents `(n-1-2j)h` are symmetric about `0`, so the linear
   terms cancel; this is the evenness of `1/[n]_q` in `log q`.
2. **Series bounds** (`li2q_sub_li2_le`, `logq_sub_log_le`): on `|z| ≤ r < 1` and
   `|x - 1| ≤ r`, `|Li₂^q(z) - Li₂(z)| ≤ h² r/(1-r)` and `|log_q x - log x| ≤ h² S(r)`.
3. **Assembly** (`q_rogers_pentagon_archimedean`): if the classical Rogers–Abel five-term
   identity holds at `(u, v)` (a cited classical theorem, Lewin §1.6; Mathlib has no
   dilogarithm), the `q`-deformed five-term combination differs from `log_q · log_q` by at most
   `K(r) h²`, uniformly in `(u, v)` with all arguments in `[-r, r]`; for `q ∈ [1/2, 2]` this is
   `≤ 4 K(r) (q - 1)²`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.QRogersGenuine

open Finset Real

/-- `[n]_q` at `q = e^h`: `Σ_{j<n} e^{(n-1-2j)h}`. -/
noncomputable def qIntE (h : ℝ) (n : ℕ) : ℝ :=
  ∑ j ∈ range n, Real.exp (((n : ℝ) - 1 - 2 * j) * h)

/-- `Li₂^q(z) = Σ_{n ≥ 1} zⁿ/(n [n]_q)`. -/
noncomputable def li2q (h z : ℝ) : ℝ :=
  ∑' n : ℕ, z ^ (n + 1) / (((n : ℝ) + 1) * qIntE h (n + 1))

/-- `Li₂(z) = Σ_{n ≥ 1} zⁿ/n²`. -/
noncomputable def li2 (z : ℝ) : ℝ :=
  ∑' n : ℕ, z ^ (n + 1) / (((n : ℝ) + 1) * ((n : ℝ) + 1))

/-- `log_q(x) = Σ_{n ≥ 1} (-1)^{n+1} (x-1)ⁿ/[n]_q`. -/
noncomputable def logq (h x : ℝ) : ℝ :=
  ∑' n : ℕ, (-1) ^ (n + 2) * (x - 1) ^ (n + 1) / qIntE h (n + 1)

/-- The exponent `a_j = (n-1-2j) h`. -/
theorem exponent_reflect (h : ℝ) (n j : ℕ) (hj : j < n) :
    ((n : ℝ) - 1 - 2 * ((n - 1 - j : ℕ) : ℝ)) * h = -(((n : ℝ) - 1 - 2 * j) * h) := by
  rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]
  push_cast; ring

theorem qIntE_mul (h : ℝ) (n : ℕ) :
    qIntE h n * (Real.exp h - Real.exp (-h)) = Real.exp (n * h) - Real.exp (-(n * h)) := by
  unfold qIntE
  rw [sum_mul]
  have hterm : ∀ j ∈ range n, Real.exp (((n : ℝ) - 1 - 2 * j) * h) * (Real.exp h - Real.exp (-h)) =
      Real.exp (((n : ℝ) - 2 * j) * h) - Real.exp (((n : ℝ) - 2 * ((j + 1 : ℕ) : ℝ)) * h) := by
    intro j _
    rw [mul_sub, ← Real.exp_add, ← Real.exp_add]
    push_cast
    congr 1 <;> congr 1 <;> ring
  rw [sum_congr rfl hterm, sum_range_sub' (fun j : ℕ => Real.exp (((n : ℝ) - 2 * j) * h))]
  simp only [Nat.cast_zero, mul_zero, sub_zero]
  congr 1; ring_nf

theorem qIntE_reflect (h : ℝ) (n : ℕ) :
    qIntE h n = ∑ j ∈ range n, Real.exp (-(((n : ℝ) - 1 - 2 * j) * h)) := by
  unfold qIntE
  rw [← sum_range_reflect]
  refine sum_congr rfl fun j hj => ?_
  rw [exponent_reflect h n j (mem_range.mp hj)]

theorem sum_exponents_zero (h : ℝ) (n : ℕ) : ∑ j ∈ range n, ((n : ℝ) - 1 - 2 * j) * h = 0 := by
  have hr : ∑ j ∈ range n, ((n : ℝ) - 1 - 2 * j) * h =
      ∑ j ∈ range n, -(((n : ℝ) - 1 - 2 * j) * h) := by
    rw [← sum_range_reflect]
    exact sum_congr rfl fun j hj => exponent_reflect h n j (mem_range.mp hj)
  rw [sum_neg_distrib] at hr
  linarith

theorem n_le_qIntE (h : ℝ) (n : ℕ) : (n : ℝ) ≤ qIntE h n := by
  have h2 : 2 * qIntE h n = ∑ j ∈ range n, (Real.exp (((n : ℝ) - 1 - 2 * j) * h) +
      Real.exp (-(((n : ℝ) - 1 - 2 * j) * h))) := by
    rw [sum_add_distrib, ← qIntE_reflect]; unfold qIntE; ring
  have : ∑ j ∈ range n, (2 : ℝ) ≤ 2 * qIntE h n := by
    rw [h2]
    refine sum_le_sum fun j _ => ?_
    have := Real.add_one_le_exp (((n : ℝ) - 1 - 2 * j) * h)
    have := Real.add_one_le_exp (-(((n : ℝ) - 1 - 2 * j) * h))
    linarith
  simp at this
  linarith

theorem qIntE_pos (h : ℝ) {n : ℕ} (hn : 1 ≤ n) : 0 < qIntE h n :=
  lt_of_lt_of_le (by exact_mod_cast hn) (n_le_qIntE h n)

theorem abs_qIntE_sub_le (h : ℝ) (n : ℕ) (hnh : (n : ℝ) * |h| ≤ 1) :
    |qIntE h n - n| ≤ n * ((n : ℝ) * |h|) ^ 2 := by
  have hsplit : qIntE h n - n = ∑ j ∈ range n,
      (Real.exp (((n : ℝ) - 1 - 2 * j) * h) - 1 - ((n : ℝ) - 1 - 2 * j) * h) := by
    rw [sum_sub_distrib, sum_sub_distrib, sum_exponents_zero]
    simp [qIntE]
  rw [hsplit]
  calc |∑ j ∈ range n, (Real.exp (((n : ℝ) - 1 - 2 * j) * h) - 1 - ((n : ℝ) - 1 - 2 * j) * h)|
      ≤ ∑ j ∈ range n, |Real.exp (((n : ℝ) - 1 - 2 * j) * h) - 1 - ((n : ℝ) - 1 - 2 * j) * h| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j ∈ range n, ((n : ℝ) * |h|) ^ 2 := by
        refine sum_le_sum fun j hj => ?_
        have hjn : (j : ℝ) + 1 ≤ n := by exact_mod_cast mem_range.mp hj
        have hj0 : (0 : ℝ) ≤ j := j.cast_nonneg
        have hb : |((n : ℝ) - 1 - 2 * j) * h| ≤ (n : ℝ) * |h| := by
          rw [abs_mul]
          refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg h)
          rw [abs_le]; constructor <;> linarith
        refine (Real.abs_exp_sub_one_sub_id_le (hb.trans hnh)).trans ?_
        rw [← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg _) hb 2
    _ = n * ((n : ℝ) * |h|) ^ 2 := by simp

/-- **Second-order coefficients.** `|1/[n]_q - 1/n| ≤ n h²` for `n ≥ 1`, `q = e^h`. -/
theorem inv_qIntE_sub_inv_le (h : ℝ) {n : ℕ} (hn : 1 ≤ n) :
    |1 / qIntE h n - 1 / n| ≤ n * h ^ 2 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hQ := n_le_qIntE h n
  have hQ0 : 0 < qIntE h n := lt_of_lt_of_le hn0 hQ
  rcases le_or_gt ((n : ℝ) * |h|) 1 with hs | hs
  · have hb := abs_qIntE_sub_le h n hs
    rw [div_sub_div _ _ hQ0.ne' hn0.ne', abs_div, abs_of_pos (mul_pos hQ0 hn0)]
    rw [div_le_iff₀ (mul_pos hQ0 hn0)]
    have : |1 * (n : ℝ) - qIntE h n * 1| = |qIntE h n - n| := by
      rw [← abs_neg]; ring_nf
    rw [this]
    calc |qIntE h n - n| ≤ n * ((n : ℝ) * |h|) ^ 2 := hb
      _ = n * h ^ 2 * (n * n) := by rw [mul_pow, sq_abs]; ring
      _ ≤ n * h ^ 2 * (qIntE h n * n) := by
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          exact mul_le_mul_of_nonneg_right hQ hn0.le
  · have h1 : 0 < 1 / qIntE h n := by positivity
    have h2 : 1 / qIntE h n ≤ 1 / n := one_div_le_one_div_of_le hn0 hQ
    have h3 : |1 / qIntE h n - 1 / n| ≤ 1 / n := by
      rw [abs_le]; constructor <;> linarith [one_div_pos.mpr hn0]
    refine h3.trans ?_
    rw [div_le_iff₀ hn0]
    have : 1 < ((n : ℝ) * |h|) ^ 2 := by nlinarith
    calc (1 : ℝ) ≤ ((n : ℝ) * |h|) ^ 2 := this.le
      _ = n * h ^ 2 * n := by rw [mul_pow, sq_abs]; ring

/-! ## Series bounds -/

variable {r : ℝ}

theorem summable_geom_succ (hr0 : 0 ≤ r) (hr1 : r < 1) : Summable (fun n : ℕ => r ^ (n + 1)) :=
  (summable_geometric_of_lt_one hr0 hr1).mul_left r |>.congr fun n => by ring

theorem tsum_geom_succ (hr0 : 0 ≤ r) (hr1 : r < 1) : ∑' n : ℕ, r ^ (n + 1) = r / (1 - r) := by
  rw [show (fun n : ℕ => r ^ (n + 1)) = fun n => r * r ^ n from funext fun n => by ring,
    tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1, div_eq_mul_inv]

theorem summable_lin_geom (hr0 : 0 ≤ r) (hr1 : r < 1) :
    Summable (fun n : ℕ => ((n : ℝ) + 1) * r ^ (n + 1)) := by
  have hs := (summable_pow_mul_geometric_of_norm_lt_one 1 (r := r)
    (by rw [Real.norm_eq_abs, abs_of_nonneg hr0]; exact hr1))
  have := (summable_nat_add_iff 1).mpr hs
  refine this.congr fun n => ?_
  push_cast; ring

/-- `S(r) = Σ_{n ≥ 1} n rⁿ`. -/
noncomputable def linGeom (r : ℝ) : ℝ := ∑' n : ℕ, ((n : ℝ) + 1) * r ^ (n + 1)

theorem term_bound (h x : ℝ) (n : ℕ) (hx : |x| ≤ r) :
    |x ^ (n + 1) / qIntE h (n + 1) - x ^ (n + 1) / ((n : ℝ) + 1)| ≤
      ((n : ℝ) + 1) * r ^ (n + 1) * h ^ 2 := by
  have hc := inv_qIntE_sub_inv_le h (n := n + 1) (by omega)
  push_cast at hc
  rw [div_eq_mul_one_div, div_eq_mul_one_div (x ^ (n + 1)), ← mul_sub, abs_mul, abs_pow]
  have hr : 0 ≤ r := (abs_nonneg x).trans hx
  calc |x| ^ (n + 1) * |1 / qIntE h (n + 1) - 1 / ((n : ℝ) + 1)|
      ≤ r ^ (n + 1) * (((n : ℝ) + 1) * h ^ 2) :=
        mul_le_mul (pow_le_pow_left₀ (abs_nonneg x) hx _) hc (abs_nonneg _) (pow_nonneg hr _)
    _ = ((n : ℝ) + 1) * r ^ (n + 1) * h ^ 2 := by ring

theorem summable_li2q (h z : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (hz : |z| ≤ r) :
    Summable (fun n : ℕ => z ^ (n + 1) / (((n : ℝ) + 1) * qIntE h (n + 1))) := by
  refine Summable.of_norm_bounded (summable_geom_succ hr0 hr1) fun n => ?_
  have hQ := n_le_qIntE h (n + 1); push_cast at hQ
  have hP : 0 < ((n : ℝ) + 1) * qIntE h (n + 1) := mul_pos (by positivity) (qIntE_pos h (by omega))
  rw [Real.norm_eq_abs, abs_div, abs_pow, abs_of_pos hP]
  rw [div_le_iff₀ hP]
  calc |z| ^ (n + 1) ≤ r ^ (n + 1) := pow_le_pow_left₀ (abs_nonneg z) hz _
    _ ≤ r ^ (n + 1) * (((n : ℝ) + 1) * qIntE h (n + 1)) := by
        apply le_mul_of_one_le_right (by positivity); nlinarith

theorem summable_li2 (z : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (hz : |z| ≤ r) :
    Summable (fun n : ℕ => z ^ (n + 1) / (((n : ℝ) + 1) * ((n : ℝ) + 1))) := by
  have := summable_li2q 0 z hr0 hr1 hz
  refine this.congr fun n => ?_
  congr 2
  have : qIntE 0 (n + 1) = (n : ℝ) + 1 := by simp [qIntE]
  rw [this]

theorem summable_logq (h x : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (hx : |x - 1| ≤ r) :
    Summable (fun n : ℕ => (-1) ^ (n + 2) * (x - 1) ^ (n + 1) / qIntE h (n + 1)) := by
  refine Summable.of_norm_bounded (summable_lin_geom hr0 hr1) fun n => ?_
  have hQ := n_le_qIntE h (n + 1); push_cast at hQ
  have hP : 0 < qIntE h (n + 1) := qIntE_pos h (by omega)
  rw [Real.norm_eq_abs, abs_div, abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos hP]
  rw [div_le_iff₀ hP]
  calc |x - 1| ^ (n + 1) ≤ r ^ (n + 1) := pow_le_pow_left₀ (abs_nonneg _) hx _
    _ ≤ ((n : ℝ) + 1) * r ^ (n + 1) * qIntE h (n + 1) := by
        have : 1 ≤ ((n : ℝ) + 1) * qIntE h (n + 1) := by nlinarith
        nlinarith [pow_nonneg hr0 (n + 1)]

/-- `|Li₂^q(z) - Li₂(z)| ≤ h² r/(1-r)` on `|z| ≤ r < 1`. -/
theorem li2q_sub_li2_le (h z : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (hz : |z| ≤ r) :
    |li2q h z - li2 z| ≤ r / (1 - r) * h ^ 2 := by
  unfold li2q li2
  rw [← (summable_li2q h z hr0 hr1 hz).tsum_sub (summable_li2 z hr0 hr1 hz)]
  have hg : HasSum (fun n : ℕ => r ^ (n + 1) * h ^ 2) (r / (1 - r) * h ^ 2) := by
    have := ((summable_geom_succ hr0 hr1).hasSum).mul_right (h ^ 2)
    rwa [tsum_geom_succ hr0 hr1] at this
  rw [← Real.norm_eq_abs]
  refine tsum_of_norm_bounded hg fun n => ?_
  have ht := term_bound h z n hz
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have e : z ^ (n + 1) / (((n : ℝ) + 1) * qIntE h (n + 1)) -
      z ^ (n + 1) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) =
      (z ^ (n + 1) / qIntE h (n + 1) - z ^ (n + 1) / ((n : ℝ) + 1)) / ((n : ℝ) + 1) := by
    rw [sub_div, div_div, div_div, mul_comm (qIntE h (n + 1))]
  rw [e, Real.norm_eq_abs, abs_div, abs_of_pos hn, div_le_iff₀ hn]
  calc _ ≤ ((n : ℝ) + 1) * r ^ (n + 1) * h ^ 2 := ht
    _ = _ := by ring

theorem neg_one_pow_mul (n : ℕ) : (-1 : ℝ) ^ (n + 2) * (-1) ^ (n + 1) = -1 := by
  have : ((-1 : ℝ) ^ n) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow]
  linear_combination (-1 : ℝ) * this

/-- The classical series `log x = Σ_{n ≥ 1} (-1)^{n+1} (x-1)ⁿ/n` for `|x - 1| < 1`. -/
theorem hasSum_log (x : ℝ) (hx : |x - 1| < 1) :
    HasSum (fun n : ℕ => (-1) ^ (n + 2) * (x - 1) ^ (n + 1) / ((n : ℝ) + 1)) (Real.log x) := by
  have hy : |1 - x| < 1 := by rwa [abs_sub_comm]
  have := (Real.hasSum_pow_div_log_of_abs_lt_one hy).neg
  rw [neg_neg, sub_sub_cancel] at this
  refine this.congr_fun fun n => ?_
  rw [show x - 1 = (-1) * (1 - x) by ring, mul_pow, ← mul_assoc, neg_one_pow_mul]
  ring

/-- `|log_q x - log x| ≤ h² S(r)` on `|x - 1| ≤ r < 1`. -/
theorem logq_sub_log_le (h x : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (hx : |x - 1| ≤ r) :
    |logq h x - Real.log x| ≤ linGeom r * h ^ 2 := by
  have hl := hasSum_log x (hx.trans_lt hr1)
  unfold logq
  rw [← hl.tsum_eq, ← (summable_logq h x hr0 hr1 hx).tsum_sub hl.summable]
  have hg : HasSum (fun n : ℕ => ((n : ℝ) + 1) * r ^ (n + 1) * h ^ 2) (linGeom r * h ^ 2) :=
    ((summable_lin_geom hr0 hr1).hasSum).mul_right (h ^ 2)
  rw [← Real.norm_eq_abs]
  refine tsum_of_norm_bounded hg fun n => ?_
  have ht := term_bound h (x - 1) n hx
  have e : (-1) ^ (n + 2) * (x - 1) ^ (n + 1) / qIntE h (n + 1) -
      (-1) ^ (n + 2) * (x - 1) ^ (n + 1) / ((n : ℝ) + 1) =
      (-1) ^ (n + 2) * ((x - 1) ^ (n + 1) / qIntE h (n + 1) - (x - 1) ^ (n + 1) / ((n : ℝ) + 1)) := by
    ring
  rw [e, Real.norm_eq_abs, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
  exact ht

theorem abs_log_le (x : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (hx : |x - 1| ≤ r) :
    |Real.log x| ≤ linGeom r := by
  have hl := hasSum_log x (hx.trans_lt hr1)
  rw [← hl.tsum_eq, ← Real.norm_eq_abs]
  refine tsum_of_norm_bounded (summable_lin_geom hr0 hr1).hasSum fun n => ?_
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  rw [Real.norm_eq_abs, abs_div, abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos hn, div_le_iff₀ hn]
  have h1 : |x - 1| ^ (n + 1) ≤ r ^ (n + 1) := pow_le_pow_left₀ (abs_nonneg _) hx _
  have h2 : (1 : ℝ) ≤ ((n : ℝ) + 1) * ((n : ℝ) + 1) := by nlinarith
  nlinarith [pow_nonneg hr0 (n + 1)]

theorem linGeom_nonneg (hr0 : 0 ≤ r) : 0 ≤ linGeom r :=
  tsum_nonneg fun n => by positivity

/-! ## Assembly -/

/-- The Rogers arguments `α = u(1-v)/(1-uv)`, `β = v(1-u)/(1-uv)`. -/
noncomputable def rogersA (u v : ℝ) : ℝ := u * (1 - v) / (1 - u * v)
noncomputable def rogersB (u v : ℝ) : ℝ := v * (1 - u) / (1 - u * v)

/-- For `0 < u, v < 1` all five dilogarithm arguments and both logarithm arguments lie in
`(0, 1)`; so on a compact subset of `(0,1)²` they lie in `[-r, r]` and `[1 - r, 1]` for one
`r < 1`. -/
theorem rogers_args_mem (u v : ℝ) (hu0 : 0 < u) (hu1 : u < 1) (hv0 : 0 < v) (hv1 : v < 1) :
    (0 < u * v ∧ u * v < 1) ∧ (0 < rogersA u v ∧ rogersA u v < 1) ∧
      (0 < rogersB u v ∧ rogersB u v < 1) ∧
      (0 < (1 - u) / (1 - u * v) ∧ (1 - u) / (1 - u * v) < 1) ∧
      (0 < (1 - v) / (1 - u * v) ∧ (1 - v) / (1 - u * v) < 1) := by
  have huv : u * v < 1 := by nlinarith
  have hd : 0 < 1 - u * v := by linarith
  unfold rogersA rogersB
  refine ⟨⟨by positivity, huv⟩, ⟨by apply div_pos <;> nlinarith, ?_⟩,
    ⟨by apply div_pos <;> nlinarith, ?_⟩, ⟨by apply div_pos <;> nlinarith, ?_⟩,
    ⟨by apply div_pos <;> nlinarith, ?_⟩⟩ <;>
    rw [div_lt_one hd] <;> nlinarith

/-- **Block theorem, with the classical Rogers–Abel identity as hypothesis.** Let `0 ≤ r < 1`,
`|h| ≤ 1` (`q = e^h`), and let the five dilogarithm arguments lie in `[-r, r]` and the two
logarithm arguments `a = (1-u)/(1-uv)`, `b = (1-v)/(1-uv)` satisfy `|a - 1|, |b - 1| ≤ r`. If
the classical five-term identity `Li₂(u) + Li₂(v) - Li₂(uv) - Li₂(α) - Li₂(β) = log a log b`
holds, then the `q`-deformed combination differs from `log_q a log_q b` by at most
`(5 r/(1-r) + 3 S(r)²) h²`. -/
theorem q_rogers_pentagon_archimedean (hr0 : 0 ≤ r) (hr1 : r < 1) (h u v : ℝ) (hh : |h| ≤ 1)
    (hu : |u| ≤ r) (hv : |v| ≤ r) (huv : |u * v| ≤ r) (hA : |rogersA u v| ≤ r)
    (hB : |rogersB u v| ≤ r)
    (ha : |(1 - u) / (1 - u * v) - 1| ≤ r) (hb : |(1 - v) / (1 - u * v) - 1| ≤ r)
    (hRA : li2 u + li2 v - li2 (u * v) - li2 (rogersA u v) - li2 (rogersB u v) =
      Real.log ((1 - u) / (1 - u * v)) * Real.log ((1 - v) / (1 - u * v))) :
    |(li2q h u + li2q h v - li2q h (u * v) - li2q h (rogersA u v) - li2q h (rogersB u v)) -
        logq h ((1 - u) / (1 - u * v)) * logq h ((1 - v) / (1 - u * v))| ≤
      (5 * (r / (1 - r)) + 3 * linGeom r ^ 2) * h ^ 2 := by
  set a := (1 - u) / (1 - u * v)
  set b := (1 - v) / (1 - u * v)
  have e1 := li2q_sub_li2_le h u hr0 hr1 hu
  have e2 := li2q_sub_li2_le h v hr0 hr1 hv
  have e3 := li2q_sub_li2_le h (u * v) hr0 hr1 huv
  have e4 := li2q_sub_li2_le h (rogersA u v) hr0 hr1 hA
  have e5 := li2q_sub_li2_le h (rogersB u v) hr0 hr1 hB
  have la := logq_sub_log_le h a hr0 hr1 ha
  have lb := logq_sub_log_le h b hr0 hr1 hb
  have La := abs_log_le a hr0 hr1 ha
  have Lb := abs_log_le b hr0 hr1 hb
  have hS := linGeom_nonneg hr0
  have hh2 : h ^ 2 ≤ 1 := by rw [← sq_abs]; nlinarith [abs_nonneg h]
  have hh0 : 0 ≤ h ^ 2 := sq_nonneg h
  -- |log_q b| ≤ 2 S
  have Lqb : |logq h b| ≤ 2 * linGeom r := by
    have : |logq h b| ≤ |logq h b - Real.log b| + |Real.log b| := by
      have := abs_add_le (logq h b - Real.log b) (Real.log b); simpa using this
    nlinarith
  have hprod : |logq h a * logq h b - Real.log a * Real.log b| ≤ 3 * linGeom r ^ 2 * h ^ 2 := by
    have e : logq h a * logq h b - Real.log a * Real.log b =
        (logq h a - Real.log a) * logq h b + Real.log a * (logq h b - Real.log b) := by ring
    rw [e]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul]
    have t1 : |logq h a - Real.log a| * |logq h b| ≤ linGeom r * h ^ 2 * (2 * linGeom r) :=
      mul_le_mul la Lqb (abs_nonneg _) (by positivity)
    have t2 : |Real.log a| * |logq h b - Real.log b| ≤ linGeom r * (linGeom r * h ^ 2) :=
      mul_le_mul La lb (abs_nonneg _) hS
    nlinarith
  have key : (li2q h u + li2q h v - li2q h (u * v) - li2q h (rogersA u v) - li2q h (rogersB u v)) -
      logq h a * logq h b =
      (li2q h u - li2 u) + (li2q h v - li2 v) - (li2q h (u * v) - li2 (u * v)) -
        (li2q h (rogersA u v) - li2 (rogersA u v)) - (li2q h (rogersB u v) - li2 (rogersB u v)) -
        (logq h a * logq h b - Real.log a * Real.log b) := by
    rw [show Real.log a * Real.log b = li2 u + li2 v - li2 (u * v) - li2 (rogersA u v) -
      li2 (rogersB u v) from hRA.symm]
    ring
  rw [key]
  rw [abs_le] at e1 e2 e3 e4 e5 hprod
  rw [abs_le]
  constructor <;> linarith [e1.1, e1.2, e2.1, e2.2, e3.1, e3.2, e4.1, e4.2, e5.1, e5.2,
    hprod.1, hprod.2]

/-- **In terms of `q`.** For `q ∈ [1/2, 2]`, `h = log q` has `|h| ≤ 1` and `h² ≤ 4 (q - 1)²`, and
`qIntE (log q) n` is the symmetric `q`-integer: `[n]_q (q - q⁻¹) = qⁿ - q⁻ⁿ`. -/
theorem log_q_bounds (q : ℝ) (hq1 : 1 / 2 ≤ q) (hq2 : q ≤ 2) :
    |Real.log q| ≤ 1 ∧ Real.log q ^ 2 ≤ 4 * (q - 1) ^ 2 ∧
      ∀ n : ℕ, qIntE (Real.log q) n * (q - q⁻¹) = q ^ n - q⁻¹ ^ n := by
  have hq0 : 0 < q := by linarith
  have hup := Real.log_le_sub_one_of_pos hq0
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq0
  have hlo : (q - 1) * q⁻¹ ≤ Real.log q := by
    have := Real.log_le_sub_one_of_pos hqi
    rw [Real.log_inv] at this
    have e : (q - 1) * q⁻¹ = 1 - q⁻¹ := by field_simp
    linarith
  have hinv : q⁻¹ ≤ 2 := by rw [inv_le_comm₀ hq0 (by norm_num)]; linarith
  have habs : |Real.log q| ≤ 2 * |q - 1| := by
    have h1 : -(|q - 1| * q⁻¹) ≤ (q - 1) * q⁻¹ := by
      have := neg_abs_le ((q - 1) * q⁻¹)
      rwa [abs_mul, abs_of_pos hqi] at this
    have h2 : |q - 1| * q⁻¹ ≤ 2 * |q - 1| := by nlinarith [abs_nonneg (q - 1)]
    rw [abs_le]; constructor
    · linarith
    · linarith [le_abs_self (q - 1), abs_nonneg (q - 1)]
  refine ⟨?_, ?_, fun n => ?_⟩
  · rw [abs_le]; constructor
    · have : (q - 1) * q⁻¹ = 1 - q⁻¹ := by field_simp
      linarith
    · linarith
  · calc Real.log q ^ 2 = |Real.log q| ^ 2 := (sq_abs _).symm
      _ ≤ (2 * |q - 1|) ^ 2 := pow_le_pow_left₀ (abs_nonneg _) habs 2
      _ = 4 * (q - 1) ^ 2 := by rw [mul_pow, sq_abs]; ring
  · have := qIntE_mul (Real.log q) n
    rw [Real.exp_neg, Real.exp_log hq0, Real.exp_neg, Real.exp_nat_mul, Real.exp_log hq0] at this
    rw [inv_pow]; exact this

end QOU.BraidKnot.QRogersGenuine
