import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# The Jacobi theta series as a located cut, with an explicit geometric rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler step of brief S-CV, drained by
`scripts/coev-routing-audit.py`.

`θ(t; q) = ∑_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k` (`MathlibExt.QPochhammerTheta.jacobiTheta`)
is a two-sided `tsum` over `ℂ`. For `t ≠ 0` and `0 < ‖q‖ < 1` the quadratic
exponent beats `t^{±k}` past an explicit index `K`, after which every term is at
most `‖q‖^m` (the same domination as `jacobiThetaTerm_summable`). Hence:

* `norm_partial_sub_tsum_le`: an `ℕ`-series dominated by `r^m` past `K` has
  `‖∑_{k<n} a k − ∑' a‖ ≤ r^{n−K}/(1−r)` for `n ≥ K`;
* `jacobiTheta_re_convergesTo`, `jacobiTheta_im_convergesTo`: the real and
  imaginary parts of the symmetric partial sums
  `S_n = ∑_{k<n} (term k + term (−k−1))` give located cuts containing
  `Re θ` and `Im θ` (`QOU.Core.CutLimit.ConvergesTo`), with modulus read off the
  geometric rate.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.JacobiThetaLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit MathlibExt.QPochhammerTheta

/-- **Geometric tail rate.** If `‖a (m + K)‖ ≤ r^m` for all `m`, with `0 ≤ r < 1`,
then for `n ≥ K` the `n`-th partial sum is within `r^{n−K}/(1−r)` of the sum. -/
theorem norm_partial_sub_tsum_le {a : ℕ → ℂ} {r : ℝ} {K : ℕ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, ‖a (m + K)‖ ≤ r ^ m) {n : ℕ} (hn : K ≤ n) :
    ‖(∑ k ∈ Finset.range n, a k) - ∑' k, a k‖ ≤ r ^ (n - K) / (1 - r) := by
  have hgeom : Summable (fun m : ℕ => r ^ m) := summable_geometric_of_lt_one hr0 hr
  have hsum : Summable a := by
    rw [← summable_norm_iff]
    exact (summable_nat_add_iff K).mp
      (Summable.of_nonneg_of_le (fun _ => norm_nonneg _) h hgeom)
  have hb : ∀ i : ℕ, ‖a (i + n)‖ ≤ r ^ (n - K) * r ^ i := by
    intro i
    have := h (i + (n - K))
    rw [show i + (n - K) + K = i + n by omega, pow_add] at this
    linarith [mul_comm (r ^ i) (r ^ (n - K))]
  have hmaj : Summable (fun i : ℕ => r ^ (n - K) * r ^ i) := hgeom.mul_left _
  have hnorm : Summable (fun i : ℕ => ‖a (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb hmaj
  rw [← hsum.sum_add_tsum_nat_add n, sub_add_cancel_left, norm_neg]
  calc ‖∑' i : ℕ, a (i + n)‖
      ≤ ∑' i : ℕ, ‖a (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, r ^ (n - K) * r ^ i := Summable.tsum_le_tsum hb hnorm hmaj
    _ = r ^ (n - K) / (1 - r) := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr, div_eq_mul_inv]

variable {t q : ℂ}

/-- Domination of the positive side past an explicit index. -/
theorem exists_pos_side_le (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ∃ K : ℕ, ∀ m : ℕ, ‖jacobiThetaTerm t q ((m + K : ℕ) : ℤ)‖ ≤ ‖q‖ ^ m := by
  have hqn : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have htn : 0 < ‖t‖ := norm_pos_iff.mpr ht
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (inv_pos.mpr htn) hq
  have hrs : ‖q‖ ^ N * ‖t‖ ≤ 1 := by
    have hmul := mul_le_mul_of_nonneg_right hN.le htn.le
    rwa [inv_mul_cancel₀ htn.ne'] at hmul
  refine ⟨2 * N + 2, fun m => ?_⟩
  set n := m + (2 * N + 2)
  rw [norm_jacobiThetaTerm, tri_natCast, zpow_natCast, zpow_natCast]
  have hexp : N * n + m ≤ n * (n + 1) / 2 := by
    have h2 : 2 * (N * n + m) ≤ n * (n + 1) := by dsimp [n]; nlinarith
    omega
  have hqpow : ‖q‖ ^ (n * (n + 1) / 2) ≤ ‖q‖ ^ (N * n + m) :=
    pow_le_pow_of_le_one hqn.le hq.le hexp
  calc ‖q‖ ^ (n * (n + 1) / 2) * ‖t‖ ^ n
      ≤ ‖q‖ ^ (N * n + m) * ‖t‖ ^ n :=
        mul_le_mul_of_nonneg_right hqpow (pow_nonneg htn.le n)
    _ = ‖q‖ ^ m * (‖q‖ ^ N * ‖t‖) ^ n := by rw [pow_add, pow_mul, mul_pow]; ring
    _ ≤ ‖q‖ ^ m * 1 :=
        mul_le_mul_of_nonneg_left (pow_le_one₀ (by positivity) hrs) (pow_nonneg hqn.le m)
    _ = ‖q‖ ^ m := mul_one _

/-- Domination of the negative side past an explicit index. -/
theorem exists_neg_side_le (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ∃ K : ℕ, ∀ m : ℕ, ‖jacobiThetaTerm t q (-((m + K : ℕ) : ℤ) - 1)‖ ≤ ‖q‖ ^ m := by
  have hqn : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have htn : 0 < ‖t‖ := norm_pos_iff.mpr ht
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one htn hq
  have hrs : ‖q‖ ^ M * ‖t‖⁻¹ ≤ 1 := by
    have hmul := mul_le_mul_of_nonneg_right hM.le (inv_nonneg.mpr htn.le)
    rwa [mul_inv_cancel₀ htn.ne'] at hmul
  refine ⟨2 * M + 2, fun m => ?_⟩
  set d := m + (2 * M + 2)
  rw [norm_jacobiThetaTerm, tri_neg_sub_one, tri_natCast, zpow_natCast]
  have hneg_t : ‖t‖ ^ (-((d : ℕ) : ℤ) - 1) = (‖t‖⁻¹) ^ (d + 1) := by
    rw [show -((d : ℕ) : ℤ) - 1 = -((d + 1 : ℕ) : ℤ) by push_cast; ring,
      zpow_neg, zpow_natCast, inv_pow]
  rw [hneg_t]
  have hexp : M * (d + 1) + m ≤ d * (d + 1) / 2 := by
    have h2 : 2 * (M * (d + 1) + m) ≤ d * (d + 1) := by dsimp [d]; nlinarith
    omega
  have hqpow : ‖q‖ ^ (d * (d + 1) / 2) ≤ ‖q‖ ^ (M * (d + 1) + m) :=
    pow_le_pow_of_le_one hqn.le hq.le hexp
  calc ‖q‖ ^ (d * (d + 1) / 2) * (‖t‖⁻¹) ^ (d + 1)
      ≤ ‖q‖ ^ (M * (d + 1) + m) * (‖t‖⁻¹) ^ (d + 1) :=
        mul_le_mul_of_nonneg_right hqpow (pow_nonneg (inv_nonneg.mpr htn.le) _)
    _ = ‖q‖ ^ m * (‖q‖ ^ M * ‖t‖⁻¹) ^ (d + 1) := by rw [pow_add, pow_mul, mul_pow]; ring
    _ ≤ ‖q‖ ^ m * 1 :=
        mul_le_mul_of_nonneg_left (pow_le_one₀ (by positivity) hrs) (pow_nonneg hqn.le m)
    _ = ‖q‖ ^ m := mul_one _

/-- The symmetric partial sum `S_n = ∑_{k<n} (term k + term (−k−1))`. -/
noncomputable def thetaPartial (t q : ℂ) (n : ℕ) : ℂ :=
  ∑ k ∈ Finset.range n,
    (jacobiThetaTerm t q (k : ℤ) + jacobiThetaTerm t q (-(k : ℤ) - 1))

/-- **The rate.** Past an explicit index `K`,
`‖S_n − θ(t; q)‖ ≤ 2 ‖q‖^{n−K} / (1 − ‖q‖)`. -/
theorem exists_norm_thetaPartial_sub_le (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ∃ K : ℕ, ∀ n : ℕ, K ≤ n →
      ‖thetaPartial t q n - jacobiTheta t q‖ ≤ 2 * (‖q‖ ^ (n - K) / (1 - ‖q‖)) := by
  obtain ⟨K₁, h₁⟩ := exists_pos_side_le ht hq0 hq
  obtain ⟨K₂, h₂⟩ := exists_neg_side_le ht hq0 hq
  have hr0 : 0 ≤ ‖q‖ := norm_nonneg _
  set a : ℕ → ℂ := fun k => jacobiThetaTerm t q (k : ℤ)
  set b : ℕ → ℂ := fun k => jacobiThetaTerm t q (-(k : ℤ) - 1)
  have ha : ∀ m, ‖a (m + (K₁ + K₂))‖ ≤ ‖q‖ ^ m := fun m => by
    have := h₁ (m + K₂)
    rw [show m + K₂ + K₁ = m + (K₁ + K₂) by omega] at this
    exact this.trans (pow_le_pow_of_le_one hr0 hq.le (by omega))
  have hb : ∀ m, ‖b (m + (K₁ + K₂))‖ ≤ ‖q‖ ^ m := fun m => by
    have := h₂ (m + K₁)
    rw [show m + K₁ + K₂ = m + (K₁ + K₂) by omega] at this
    exact this.trans (pow_le_pow_of_le_one hr0 hq.le (by omega))
  have hsum : Summable (jacobiThetaTerm t q) := jacobiThetaTerm_summable ht hq0 hq
  have hsplit : jacobiTheta t q = (∑' k, a k) + ∑' k, b k := by
    rw [jacobiTheta, tsum_of_nat_of_neg_add_one
      (hsum.comp_injective Nat.cast_injective)
      (hsum.comp_injective fun x y h => by simpa using h)]
    congr 1
    refine tsum_congr fun k => ?_
    simp only [b]
    congr 1
    ring
  refine ⟨K₁ + K₂, fun n hn => ?_⟩
  have hpart : thetaPartial t q n
      = (∑ k ∈ Finset.range n, a k) + ∑ k ∈ Finset.range n, b k := Finset.sum_add_distrib
  rw [hpart, hsplit, add_sub_add_comm, two_mul]
  exact (norm_add_le _ _).trans (add_le_add
    (norm_partial_sub_tsum_le hr0 hq ha hn) (norm_partial_sub_tsum_le hr0 hq hb hn))

/-- From the geometric rate to the located cut, for any real projection that is
`1`-Lipschitz for the norm. -/
theorem convergesTo_of_geometric {s : ℕ → ℝ} {L r C : ℝ} {K : ℕ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ n, K ≤ n → |s n - L| ≤ C * r ^ (n - K)) : ConvergesTo s L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N₀, hN₀⟩ := exists_pow_lt_of_lt_one (div_pos hε (by positivity : (0 : ℝ) < |C| + 1)) hr
  refine ⟨N₀ + K, fun n hn => ?_⟩
  have hpow : r ^ (n - K) ≤ r ^ N₀ := pow_le_pow_of_le_one hr0 hr.le (by omega)
  have hC : C * r ^ (n - K) ≤ (|C| + 1) * r ^ N₀ := by
    have h1 : C * r ^ (n - K) ≤ |C| * r ^ (n - K) :=
      mul_le_mul_of_nonneg_right (le_abs_self C) (pow_nonneg hr0 _)
    have h2 : |C| * r ^ (n - K) ≤ (|C| + 1) * r ^ N₀ :=
      mul_le_mul (by linarith) hpow (pow_nonneg hr0 _) (by positivity)
    linarith
  have hlt : (|C| + 1) * r ^ N₀ < ε := by
    rw [lt_div_iff₀ (by positivity)] at hN₀
    linarith [mul_comm (r ^ N₀) (|C| + 1)]
  exact lt_of_le_of_lt ((h n (by omega)).trans hC) hlt

/-- **`Re θ(t; q)` is a located cut, by the geometric rate.** -/
theorem jacobiTheta_re_convergesTo (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ConvergesTo (fun n => (thetaPartial t q n).re) (jacobiTheta t q).re := by
  obtain ⟨K, hK⟩ := exists_norm_thetaPartial_sub_le ht hq0 hq
  refine convergesTo_of_geometric (C := 2 / (1 - ‖q‖)) (K := K) (norm_nonneg q) hq
    fun n hn => ?_
  rw [← Complex.sub_re]
  refine (Complex.abs_re_le_norm _).trans ((hK n hn).trans (le_of_eq ?_))
  ring

/-- **`Im θ(t; q)` is a located cut, by the geometric rate.** -/
theorem jacobiTheta_im_convergesTo (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ConvergesTo (fun n => (thetaPartial t q n).im) (jacobiTheta t q).im := by
  obtain ⟨K, hK⟩ := exists_norm_thetaPartial_sub_le ht hq0 hq
  refine convergesTo_of_geometric (C := 2 / (1 - ‖q‖)) (K := K) (norm_nonneg q) hq
    fun n hn => ?_
  rw [← Complex.sub_im]
  refine (Complex.abs_im_le_norm _).trans ((hK n hn).trans (le_of_eq ?_))
  ring

end QOU.Transcendental.JacobiThetaLocatedCut
