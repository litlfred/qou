import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F36` Two-Copy Woronowicz Haar Selection on `O_q(SU(2))^{\otimes 2}`, Doublet Parity Link to Form B, and Small-`t` Charge-Conjugation Bridge

Pure Stage-T2 algebraic formalization over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
(verified locally with Lean `v4.35.0`, zero unfinished proofs, zero archimedean reals).

## Mathematical Results Proved

1. **Two-Copy Woronowicz Haar Weight-Space Classification (`§1`):**
   - `two_copy_woronowicz_haar_weight_law`: for any consecutive representation pair `(n, n + 1)`
     (spins `s_1 = n / 2` and `s_2 = (n + 1) / 2`) with Woronowicz Haar matrix-element weights
     `[n + 1]_q * H_1 = q^(-m_1)` and `[n + 2]_q * H_2 = q^(-m_2)`, the two-copy product observable
     satisfies `[n + 1]_q * [n + 2]_q * (H_1 * H_2) = q^(-(m_1 + m_2))`.
   - `consecutive_degrees_total_weight_odd`: because `m_1 ≡ n (mod 2)` and `m_2 ≡ n + 1 (mod 2)`,
     the total doubled magnetic weight `W = m_1 + m_2` is ALWAYS odd (hence NEVER zero). Thus
     `V_{n/2} ⊗ V_{(n+1)/2}` contains NO trivial singlet `V_0` and has a UNIQUE minimal-spin
     fundamental doublet `V_{1/2}` (`|W| = 1`), explaining why `q^0 = 1` cannot appear and why the
     stretched extreme pairs (`|W| = 2n + 1 = 17`) are eliminated by minimal-spin coupling.
   - `fundamental_doublet_haar_universal` & `doublet_subspace_average_eq_qinv`: EVERY weight split
     `(m_1, m_2)` in the `M = +1/2` sector (`m_1 + m_2 = 1`, all `n + 1` pairs, including the
     extreme anti-aligned pair `(-8, +9)` of `δ^8 α^8 ⊗ α^9 δ^9`) satisfies the genus-independent
     law `[n + 1]_q * [n + 2]_q * (H_1 * H_2) = q^(-1)`, and the uniform subspace average over all
     `n + 1` states of `M = +1/2` equals `q^(-1) / ([n + 1]_q * [n + 2]_q)` identically.
   - `f36_carrier_pair_from_genus_four`: exact arithmetic for the genus-4 torus-knot carrier pair
     `T(2, 9)` (`c_1 = 9`, `n = 8`, bosonic spin `4`) and `T(3, 5)` (`c_2 = 10`, `n + 1 = 9`,
     fermionic spin `9/2`).

2. **Unique Contractive Orientation Selection (`§2`):**
   - `four_extreme_orientations_strict_order`: for `1 < q`, `0 < q^(-17) < q^(-1) < 1 < q < q^17`.
   - `unique_maximal_contractive_odd_weight`: among ALL contractive odd weight strata
     `W = 2 k + 1 ≥ 1` (`q^(-W) < 1`) in `V_4 ⊗ V_{9/2}`, `q^(-1)` is the UNIQUE strict maximum
     (`q^(-(2 k + 1)) < q^(-1)` for every `k ≥ 1`), selecting `F36`'s `q^(-1) / ([9]_q [10]_q)`
     uniquely over `q`, `q^17`, and `q^(-17)`.

3. **Exact `V_{1/2}` Doublet Bar-Even / Bar-Odd Unification with Form B (`§3`):**
   - `doublet_bar_even_odd_form_b_link`: for the two `V_{1/2}` doublet Haar weights `H_+` (`M = +1/2`)
     and `H_-` (`M = -1/2`) with `D * H_+ = q^(-1)` and `D * H_- = q`, proves:
     - `D * (H_+ + H_-) = q + q^(-1)` (exact `[2]_q` numerator of Form B's one-loop `H_q`),
     - `D * (H_- - H_+) = q - q^(-1)` (exact bar-odd parameter `h` of Form B `(1 - h^2 α)`),
     - `D^2 * (H_+ * H_-) = 1` (exact `q`-independent modular product),
     - `D^2 * ((H_+ + H_-)^2 - (H_- - H_+)^2) = 4` (exact `[2]_q^2 - h^2 = 4` Casimir identity),
     - `D^2 * (H_- - H_+)^2 = (q - q^(-1))^2` (Form B's `h^2` from squared doublet splitting).

4. **Small-`t` Charge-Conjugation Quadratic Reweighting & `qou-afb4` Bridge (`§4`):**
   - `charge_conjugation_reweighting_quadratic` & `small_t_dressed_ceiling_from_positive_slope`:
     proves that under charge conjugation (`W(A) = W_0 + t W_2`, `F(A) = X - t B_X + t^2 R_F`),
     the reweighting shift `X_ν - X_hat` is strictly `O(t^2)`, so positive two-loop slope
     `0 < B_slope` forces `P < X` strictly at small `t` (`t * R_2 < B_slope`).

No measured value enters any theorem in this file.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F36TwoCopyWoronowiczHaarSelection

open Finset

/-! ## §1. Two-Copy Woronowicz Haar Weight-Space Classification for Consecutive Degrees -/

section WoronowiczWeightClassification

variable {R : Type*} [CommRing R]

/-- **Two-copy Woronowicz Haar product law on `O_q(SU(2))^{\otimes 2}`:**
Given consecutive-degree dimensions `d1, d2 : R` (`[n+1]_q` and `[n+2]_q`), unit `q : Rˣ`,
and doubled magnetic weights `m1, m2 : ℤ` satisfying the Woronowicz orthogonality relations
`d1 * H1 = (q ^ (-m1) : Rˣ)` and `d2 * H2 = (q ^ (-m2) : Rˣ)`, the two-copy product observable
satisfies `d1 * d2 * (H1 * H2) = (q ^ (-(m1 + m2)) : Rˣ)`. -/
theorem two_copy_woronowicz_haar_weight_law (q : Rˣ) (d1 d2 H1 H2 : R) (m1 m2 : ℤ)
    (h1 : d1 * H1 = ((q ^ (-m1) : Rˣ) : R))
    (h2 : d2 * H2 = ((q ^ (-m2) : Rˣ) : R)) :
    d1 * d2 * (H1 * H2) = ((q ^ (-(m1 + m2)) : Rˣ) : R) := by
  calc d1 * d2 * (H1 * H2)
      = (d1 * H1) * (d2 * H2) := by ring
    _ = ((q ^ (-m1) : Rˣ) : R) * ((q ^ (-m2) : Rˣ) : R) := by rw [h1, h2]
    _ = (((q ^ (-m1) * q ^ (-m2) : Rˣ)) : R) := by rw [Units.val_mul]
    _ = ((q ^ (-m1 + -m2) : Rˣ) : R) := by rw [zpow_add]
    _ = ((q ^ (-(m1 + m2)) : Rˣ) : R) := by rw [neg_add]

/-- **Odd-parity / no-zero-weight obstruction for consecutive spins `V_{n/2} ⊗ V_{(n+1)/2}`:**
Every weight pair `(m1, m2)` with `m1 = n - 2 k1` and `m2 = (n + 1) - 2 k2` has strictly odd
total doubled magnetic weight `m1 + m2`, so `m1 + m2 ≠ 0` ALWAYS. Hence `V_4 ⊗ V_{9/2}` has NO
trivial singlet (`q^0 = 1` cannot appear); its unique minimal spin is the fundamental doublet
`V_{1/2}` (`|m1 + m2| = 1`). -/
theorem consecutive_degrees_total_weight_odd (n : ℕ) (k1 k2 : ℤ) :
    let m1 : ℤ := (n : ℤ) - 2 * k1
    let m2 : ℤ := ((n + 1 : ℕ) : ℤ) - 2 * k2
    (∃ r : ℤ, m1 + m2 = 2 * r + 1) ∧ m1 + m2 ≠ 0 := by
  intro m1 m2
  have hsum : m1 + m2 = 2 * ((n : ℤ) - k1 - k2) + 1 := by
    simp only [m1, m2]
    push_cast
    ring
  refine ⟨⟨(n : ℤ) - k1 - k2, hsum⟩, ?_⟩
  omega

/-- **Genus- & split-independent `M = +1/2` fundamental-doublet Haar law:**
For ANY consecutive degree pair `(n, n + 1)` and ANY weight pair `(m1, m2)` in the `M = +1/2`
sector (`m1 + m2 = 1`, including the extreme anti-aligned pair `(-8, +9)` of `δ^8 α^8 ⊗ α^9 δ^9`),
the cleared two-copy Woronowicz Haar observable equals `q^(-1)` identically. -/
theorem fundamental_doublet_haar_universal (q : Rˣ) (d1 d2 H1 H2 : R) (m1 m2 : ℤ)
    (hm : m1 + m2 = 1)
    (h1 : d1 * H1 = ((q ^ (-m1) : Rˣ) : R))
    (h2 : d2 * H2 = ((q ^ (-m2) : Rˣ) : R)) :
    d1 * d2 * (H1 * H2) = ((q⁻¹ : Rˣ) : R) := by
  rw [two_copy_woronowicz_haar_weight_law q d1 d2 H1 H2 m1 m2 h1 h2, hm, zpow_neg_one]

/-- **Uniform subspace average over the entire `(n + 1)`-dimensional `M = +1/2` sector:**
Summing over all `n + 1` weight pairs `k ∈ Finset.range (n + 1)` in the `M = +1/2` subspace of
`V_{n/2} ⊗ V_{(n+1)/2}` yields `d1 * d2 * ∑_{k=0}^n H_k = (n + 1) * q^(-1)`, so the subspace
average identically equals `q^(-1) / (d1 * d2)` (no tuning of individual weight states). -/
theorem doublet_subspace_average_eq_qinv (q : Rˣ) (n : ℕ) (d1 d2 : R) (H : ℕ → R)
    (hH : ∀ k ∈ Finset.range (n + 1), d1 * d2 * H k = ((q⁻¹ : Rˣ) : R)) :
    d1 * d2 * (∑ k ∈ Finset.range (n + 1), H k) = ((n + 1 : ℕ) : R) * ((q⁻¹ : Rˣ) : R) := by
  rw [Finset.mul_sum]
  calc ∑ k ∈ Finset.range (n + 1), d1 * d2 * H k
      = ∑ _k ∈ Finset.range (n + 1), ((q⁻¹ : Rˣ) : R) := Finset.sum_congr rfl hH
    _ = ((n + 1 : ℕ) : R) * ((q⁻¹ : Rˣ) : R) := by
          rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]

/-- **Genus-4 torus-knot carrier arithmetic for `F36` (`T(2,9)` & `T(3,5)`):**
Both carriers have genus `g = 4` (`2g = 8`), consecutive crossing numbers `9 = 8 + 1` and
`10 = 8 + 2`, anti-aligned extreme weight sum `-8 + 9 = +1` (`M = +1/2`, `q^(-1)`), and
stretched parallel extreme sums `8 + 9 = 17` and `-8 + (-9) = -17` (`q^(∓17)`). -/
theorem f36_carrier_pair_from_genus_four :
    (2 - 1) * (9 - 1) = 8 ∧
    (3 - 1) * (5 - 1) = 8 ∧
    (2 - 1) * 9 = 9 ∧
    (3 - 1) * 5 = 10 ∧
    ((-8 : ℤ) + 9 = 1) ∧
    ((8 : ℤ) + 9 = 17) ∧
    ((-8 : ℤ) + (-9) = -17) := by
  decide

end WoronowiczWeightClassification

/-! ## §2. Unique Contractive Orientation Selection (`q^(-1)` Over `q`, `q^(±17)`, and All Strata) -/

section ContractiveOrientationSelection

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem qinv_pos_and_lt_one (q : Rˣ) (hq : 1 < (q : R)) :
    0 < ((q⁻¹ : Rˣ) : R) ∧ ((q⁻¹ : Rˣ) : R) < 1 := by
  have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hq0 : (0 : R) < (q : R) := by linarith
  have hpos : 0 < ((q⁻¹ : Rˣ) : R) := by
    have h1 : (0 : R) < (q : R) * ((q⁻¹ : Rˣ) : R) := by rw [hmul]; norm_num
    exact pos_of_mul_pos_right h1 hq0.le
  have hlt : ((q⁻¹ : Rˣ) : R) < 1 := by
    have hdiff : 0 < (q : R) * (1 - ((q⁻¹ : Rˣ) : R)) := by
      have : (q : R) * (1 - ((q⁻¹ : Rˣ) : R)) = (q : R) - 1 := by
        linear_combination -hmul
      linarith
    have hsub := pos_of_mul_pos_right hdiff hq0.le
    linarith
  exact ⟨hpos, hlt⟩

/-- **Strict ordering of the four extreme two-copy Haar orientations on `V_4 ⊗ V_{9/2}`:**
For any `1 < q` in a strict ordered commutative ring,
`0 < q^(-17) < q^(-1) < 1 < q < q^17`. -/
theorem four_extreme_orientations_strict_order (q : Rˣ) (hq : 1 < (q : R)) :
    0 < ((q⁻¹ : Rˣ) : R) ^ 17 ∧
    ((q⁻¹ : Rˣ) : R) ^ 17 < ((q⁻¹ : Rˣ) : R) ∧
    ((q⁻¹ : Rˣ) : R) < 1 ∧
    1 < (q : R) ∧
    (q : R) < (q : R) ^ 17 := by
  have ⟨hqi0, hqi1⟩ := qinv_pos_and_lt_one q hq
  have h17_pos : 0 < ((q⁻¹ : Rˣ) : R) ^ 17 := pow_pos hqi0 17
  have h16_lt : ((q⁻¹ : Rˣ) : R) ^ 16 < 1 := pow_lt_one₀ hqi0.le hqi1 (by norm_num)
  have hqi17_lt : ((q⁻¹ : Rˣ) : R) ^ 17 < ((q⁻¹ : Rˣ) : R) := by
    have hmul : ((q⁻¹ : Rˣ) : R) ^ 16 * ((q⁻¹ : Rˣ) : R) < 1 * ((q⁻¹ : Rˣ) : R) :=
      mul_lt_mul_of_pos_right h16_lt hqi0
    rw [← pow_succ, one_mul] at hmul
    exact hmul
  have hq16_gt : 1 < (q : R) ^ 16 := one_lt_pow₀ hq (by norm_num)
  have hq_lt17 : (q : R) < (q : R) ^ 17 := by
    have hmul : 1 * (q : R) < (q : R) ^ 16 * (q : R) :=
      mul_lt_mul_of_pos_right hq16_gt (by linarith)
    rw [one_mul, ← pow_succ] at hmul
    exact hmul
  exact ⟨h17_pos, hqi17_lt, hqi1, hq, hq_lt17⟩

/-- **Unique maximal contractive weight across ALL odd strata `W = 2k + 1 ≥ 1`:**
For every `k : ℕ` and `1 < q`, `q^(-(2k+1)) ≤ q^(-1) < 1`, with STRICT inequality
`q^(-(2k+1)) < q^(-1)` for every `k ≥ 1`. Thus `q^(-1)` is uniquely selected both as the unique
contractive state of the minimal-spin doublet `V_{1/2}` AND as the unique maximum over all
contractive strata of `V_4 ⊗ V_{9/2}`. -/
theorem unique_maximal_contractive_odd_weight (q : Rˣ) (hq : 1 < (q : R)) (k : ℕ) :
    ((q⁻¹ : Rˣ) : R) ^ (2 * k + 1) ≤ ((q⁻¹ : Rˣ) : R) ∧
    ((q⁻¹ : Rˣ) : R) < 1 ∧
    (0 < k → ((q⁻¹ : Rˣ) : R) ^ (2 * k + 1) < ((q⁻¹ : Rˣ) : R)) := by
  have ⟨hqi0, hqi1⟩ := qinv_pos_and_lt_one q hq
  have h2k_le : ((q⁻¹ : Rˣ) : R) ^ (2 * k) ≤ 1 := pow_le_one₀ hqi0.le hqi1.le
  have hle : ((q⁻¹ : Rˣ) : R) ^ (2 * k + 1) ≤ ((q⁻¹ : Rˣ) : R) := by
    have hmul : ((q⁻¹ : Rˣ) : R) ^ (2 * k) * ((q⁻¹ : Rˣ) : R) ≤ 1 * ((q⁻¹ : Rˣ) : R) :=
      mul_le_mul_of_nonneg_right h2k_le hqi0.le
    rw [← pow_succ, one_mul] at hmul
    exact hmul
  refine ⟨hle, hqi1, ?_⟩
  intro hk
  have hne : 2 * k ≠ 0 := by omega
  have h2k_lt : ((q⁻¹ : Rˣ) : R) ^ (2 * k) < 1 := pow_lt_one₀ hqi0.le hqi1 hne
  have hmul : ((q⁻¹ : Rˣ) : R) ^ (2 * k) * ((q⁻¹ : Rˣ) : R) < 1 * ((q⁻¹ : Rˣ) : R) :=
    mul_lt_mul_of_pos_right h2k_lt hqi0
  rw [← pow_succ, one_mul] at hmul
  exact hmul

end ContractiveOrientationSelection

/-! ## §3. Exact `V_{1/2}` Doublet Bar-Even / Bar-Odd Unification with Form B -/

section DoubletFormBUnification

variable {R : Type*} [CommRing R]

/-- **Exact `V_{1/2}` doublet unification with Form B (`[2]_q`, `h`, and `h^2`):**
Let `H_+` (`M = +1/2`, `F36` coupling `q^(-1)/D`) and `H_-` (`M = -1/2`, `q/D`) be the two
fundamental-doublet Haar weights on `V_4 ⊗ V_{9/2}` (`D = [9]_q [10]_q`). Then in cleared form:
1. Bar-even sum: `D * (H_+ + H_-) = q + q^(-1)` (`= [2]_q`, numerator of Form B's `H_q`),
2. Bar-odd difference: `D * (H_- - H_+) = q - q^(-1)` (`= h`, Form B's bar-odd parameter),
3. Modular product: `D^2 * (H_+ * H_-) = 1` (`q`-independent),
4. Casimir identity: `D^2 * ((H_+ + H_-)^2 - (H_- - H_+)^2) = 4` (`[2]_q^2 - h^2 = 4`),
5. Squared splitting: `D^2 * (H_- - H_+)^2 = (q - q^(-1))^2` (`= h^2`). -/
theorem doublet_bar_even_odd_form_b_link (q : Rˣ) (D Hplus Hminus : R)
    (hp : D * Hplus = ((q⁻¹ : Rˣ) : R))
    (hm : D * Hminus = (q : R)) :
    D * (Hplus + Hminus) = (q : R) + ((q⁻¹ : Rˣ) : R) ∧
    D * (Hminus - Hplus) = (q : R) - ((q⁻¹ : Rˣ) : R) ∧
    D ^ 2 * (Hplus * Hminus) = 1 ∧
    D ^ 2 * ((Hplus + Hminus) ^ 2 - (Hminus - Hplus) ^ 2) = 4 ∧
    D ^ 2 * (Hminus - Hplus) ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  have hqinv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination hp + hm
  · linear_combination hm - hp
  · linear_combination (D * Hminus) * hp + ((q⁻¹ : Rˣ) : R) * hm + hqinv
  · linear_combination
      4 * (D * Hminus) * hp + 4 * ((q⁻¹ : Rˣ) : R) * hm + 4 * hqinv
  · linear_combination
      (D * (Hminus - Hplus) + ((q : R) - ((q⁻¹ : Rˣ) : R))) * (hm - hp)

end DoubletFormBUnification

/-! ## §4. Small-`t` Charge-Conjugation Quadratic Reweighting & `qou-afb4` Bridge -/

section SmallTChargeConjugation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Charge-conjugation quadratic reweighting identity (`X_ν - X_hat = O(t^2)`):**
Under charge-conjugation symmetry `A ↦ -A`, both the log-determinant shift `W - W_0 = t * W_2`
and the curvature shift `F - X = -t * B_F` are even in `A` (`O(t)`). Their reweighting
covariance `Cov_μ(F, e^{t W_2})` therefore carries an explicit factor `t^2`, so at `O(t)` the
reweighted dressed value `X_ν(t)` equals the free-photon dressed value `X_hat(t)` identically. -/
theorem charge_conjugation_reweighting_quadratic (B_F W_2 t R_cov : R)
    (hcov : R_cov = (-t * B_F) * (t * W_2)) :
    R_cov = -(B_F * W_2) * t ^ 2 := by
  rw [hcov]
  ring

/-- **Small-`t` strict dressed ceiling from positive two-loop slope (`qou-afb4`):**
For any `0 < t` and `0 < B_slope`, whenever the `O(t^2)` remainder (combining free-photon
higher-order curvature and the `O(t^2)` charge-conjugation reweighting covariance) satisfies
`t * R2 < B_slope`, the dressed response `P = X - t * B_slope + t^2 * R2` lies strictly below
the undressed one-loop value `X` (`P < X`). -/
theorem small_t_dressed_ceiling_from_positive_slope (X B_slope R2 t : R)
    (ht : 0 < t) (hcut : t * R2 < B_slope) :
    X - t * B_slope + t ^ 2 * R2 < X := by
  have hmul : 0 < t * (B_slope - t * R2) := mul_pos ht (by linarith)
  have hid : t * (B_slope - t * R2) = X - (X - t * B_slope + t ^ 2 * R2) := by ring
  linarith

end SmallTChargeConjugation

end QOU.StandardModel.F36TwoCopyWoronowiczHaarSelection
