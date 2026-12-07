/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FigureEightGevreyInduction

/-!
# Gevrey-1 bound for the `4₁` saddle series, step 5: the Gaussian sum

Owner, 2026-12-07: "do Gevrey-1 bound with an explicit r₀", "Do both lean and paper at the
same time". This is §3–4 of `docs/audits/2026-12-07-41-gevrey-one-majorant-proof.md`.

* `nu_gaussMoment_le`: `ν(⟨y^{2a}⟩) ≤ 2^a a!/3^a`, and `⟨y^d⟩ = 0` for odd `d`.
* `nu_zAt_le`: `ν(Z_k) ≤ 6·k!·52^{2k}`.
* `gevrey_one`: **`ν(D_k) ≤ 6·k!·2704^k` for every `k`**, so `|D_k| ≤ 6·k!·2704^k` and the
  Borel radius is at least `r₀ = 1/2704` in `x = 2π/(√3N)`.

`ν(a + b√3) = |a| + 2|b|` dominates the real absolute value because `√3 < 2`. The paper gets
the constant 3 by summing only even `d`; the cruder geometric sum here gives 6.
Every bound is rational and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightGevreyBound

open QOU.Core.FigureEightFormalSaddleSeries QOU.Core.FigureEightFormalSaddleChecks
open QOU.Core.FigureEightGevreyMajorants QOU.Core.FigureEightGevreyVertices
open QOU.Core.FigureEightGevreyExponential QOU.Core.FigureEightGevreyInduction Q3
open Finset

/-! ## Folds -/

theorem foldl_mul_rat (f : ℕ → ℚ) (a : ℚ) (n : ℕ) :
    (List.range n).foldl (fun acc i => acc * f i) a = a * ∏ i ∈ range n, f i := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.foldl_append, ih, prod_range_succ]; simp [mul_assoc]

theorem nu_foldl_mul (x z : Q3) (n : ℕ) :
    nu ((List.range n).foldl (fun acc _ => mul acc x) z) ≤ nu z * nu x ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.foldl_append]
    simp only [List.foldl_cons, List.foldl_nil]
    refine (nu_mul_le _ _).trans ?_
    rw [pow_succ, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right ih (nu_nonneg _)

/-! ## The Gaussian moments -/

theorem nu_inv_two_sqrt3 : nu (inv ⟨0, 2⟩) = 1 / 3 := by decide +kernel

/-- `(2a−1)!! ≤ 2^a a!`. -/
theorem dfact_le_nat (a : ℕ) : ∏ i ∈ range a, (2 * i + 1) ≤ 2 ^ a * a.factorial := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [prod_range_succ, pow_succ, Nat.factorial_succ]
    calc (∏ i ∈ range a, (2 * i + 1)) * (2 * a + 1) ≤ (2 ^ a * a.factorial) * (2 * (a + 1)) :=
          Nat.mul_le_mul ih (by omega)
      _ = _ := by ring

theorem dfact_le (a : ℕ) : ∏ i ∈ range a, ((2 * i + 1 : ℕ) : ℚ) ≤ 2 ^ a * (a.factorial : ℚ) := by
  have := dfact_le_nat a
  rw [← Nat.cast_prod]
  exact_mod_cast this

/-- `ν(⟨y^d⟩) ≤ 2^{d/2}(d/2)!/3^{d/2}`, and `⟨y^d⟩ = 0` for odd `d`. -/
theorem nu_gaussMoment_le (d : ℕ) :
    nu (gaussMoment d) ≤ if d % 2 = 0 then 2 ^ (d / 2) * ((d / 2).factorial : ℚ) / 3 ^ (d / 2) else 0 := by
  unfold gaussMoment
  split_ifs with h1 h2 h2
  · omega
  · rw [nu_zero]
  · refine (nu_foldl_mul _ _ _).trans ?_
    rw [nu_inv_two_sqrt3, foldl_mul_rat]
    have hof : ∀ r : ℚ, nu (ofRat r) = |r| := fun r => by simp [nu, ofRat]
    rw [hof, one_mul, abs_of_nonneg (prod_nonneg fun _ _ => by positivity), div_pow, one_pow,
      mul_one_div]
    have := dfact_le (d / 2)
    gcongr
  · omega

/-! ## `Z_k` and `D_k` -/

/-- `Σ_{d<L} (5/6)^d ≤ 6`. -/
theorem geom_five_sixths (L : ℕ) : ∑ d ∈ range L, (5 / 6 : ℚ) ^ d ≤ 6 := by
  have e : ∀ L, ∑ d ∈ range L, (5 / 6 : ℚ) ^ d = 6 * (1 - (5 / 6) ^ L) := by
    intro L
    induction L with
    | zero => simp
    | succ L ih => rw [sum_range_succ, ih, pow_succ]; ring
  rw [e]
  have : (0 : ℚ) ≤ (5 / 6) ^ L := by positivity
  linarith

/-- One Gaussian term: `ν(e_{2k,d})·ν(⟨y^d⟩) ≤ 52^{2k} k! (5/6)^d`. -/
theorem gauss_term (k d : ℕ) :
    nu (at' (eAt k (2 * k)) d) * nu (gaussMoment d) ≤
      52 ^ (2 * k) * (k.factorial : ℚ) * (5 / 6) ^ d := by
  have hg := nu_gaussMoment_le d
  have hinv := eAt_bound k (2 * k) d
  have hE := nu_nonneg (at' (eAt k (2 * k)) d)
  have hR : (0 : ℚ) ≤ 52 ^ (2 * k) * (k.factorial : ℚ) * (5 / 6) ^ d := by positivity
  split_ifs at hg with hd
  · have hb : bnd (2 * k) d ≤ 52 ^ (2 * k) * (k.factorial : ℚ) := by
      unfold bnd; split_ifs
      · unfold hf; rw [show (2 * k) / 2 = k by omega]
      · positivity
    have hg' : nu (gaussMoment d) ≤ hf d * (2 / 3) ^ (d / 2) := by
      unfold hf; rw [div_pow]; linarith [hg, show (2 : ℚ) ^ (d / 2) * ((d / 2).factorial : ℚ) /
        3 ^ (d / 2) = ((d / 2).factorial : ℚ) * (2 ^ (d / 2) / 3 ^ (d / 2)) by ring]
    have hd2 : (5 / 6 : ℚ) ^ d = (25 / 36) ^ (d / 2) := by
      rw [show d = 2 * (d / 2) by omega, pow_mul]; norm_num
    calc nu (at' (eAt k (2 * k)) d) * nu (gaussMoment d)
        ≤ nu (at' (eAt k (2 * k)) d) * (hf d * (2 / 3) ^ (d / 2)) :=
          mul_le_mul_of_nonneg_left hg' hE
      _ = (nu (at' (eAt k (2 * k)) d) * hf d) * (2 / 3) ^ (d / 2) := by ring
      _ ≤ (52 ^ (2 * k) * (k.factorial : ℚ)) * (2 / 3) ^ (d / 2) :=
          mul_le_mul_of_nonneg_right (hinv.trans hb) (by positivity)
      _ ≤ 52 ^ (2 * k) * (k.factorial : ℚ) * (5 / 6) ^ d := by
          rw [hd2]
          exact mul_le_mul_of_nonneg_left
            (pow_le_pow_left₀ (by norm_num) (by norm_num : (2 / 3 : ℚ) ≤ 25 / 36) _) (by positivity)
  · have : nu (gaussMoment d) = 0 := le_antisymm hg (nu_nonneg _)
    rw [this, mul_zero]; exact hR

/-- **`Z_k` bound.** `ν(Z_k) ≤ 6·k!·52^{2k}`. -/
theorem nu_zAt_le (k : ℕ) : nu (zAt k) ≤ 6 * (k.factorial : ℚ) * 52 ^ (2 * k) := by
  have he : (expCoeffs k (2 * k)).getD (2 * k) [] = eAt k (2 * k) := expCoeffs_getD k le_rfl
  unfold zAt
  simp only
  rw [he]
  refine (nu_lsum_le _ _).trans ?_
  have hterm : ∀ d ∈ range (eAt k (2 * k)).length,
      nu (mul (at' (eAt k (2 * k)) d) (gaussMoment d)) ≤
        52 ^ (2 * k) * (k.factorial : ℚ) * (5 / 6) ^ d := fun d _ =>
    (nu_mul_le _ _).trans (gauss_term k d)
  refine (sum_le_sum hterm).trans ?_
  rw [← mul_sum]
  have := geom_five_sixths (eAt k (2 * k)).length
  have hc : (0 : ℚ) ≤ 52 ^ (2 * k) * (k.factorial : ℚ) := by positivity
  nlinarith

/-- **Gevrey-1 bound for the `4₁` series, explicit.** For every `k`,
`ν(D_k) ≤ 6·k!·2704^k`. So the Borel transform `Σ D_{k+1} ζ^k/k!` converges for
`|ζ| < 1/2704`. -/
theorem gevrey_one (k : ℕ) : nu (unloggedAt k) ≤ 6 * (k.factorial : ℚ) * 2704 ^ k := by
  unfold unloggedAt
  refine (nu_foldl_mul _ _ _).trans ?_
  have hx : nu ⟨0, 1 / 2⟩ = 1 := by norm_num [nu]
  rw [hx, one_pow, mul_one, show (2704 : ℚ) ^ k = 52 ^ (2 * k) by rw [pow_mul]; norm_num]
  exact nu_zAt_le k

/-- The rational part: `|Re D_k| ≤ 6·k!·2704^k`. -/
theorem gevrey_one_rat (k : ℕ) : |(unloggedAt k).a| ≤ 6 * (k.factorial : ℚ) * 2704 ^ k :=
  (le_add_of_nonneg_right (by positivity)).trans (gevrey_one k)

end QOU.Core.FigureEightGevreyBound
