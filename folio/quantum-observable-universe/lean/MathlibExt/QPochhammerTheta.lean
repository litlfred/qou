import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

/-!
# MathlibExt.QPochhammerTheta — the infinite q-Pochhammer symbol and the Jacobi theta series

For `q ∈ ℂ` with `‖q‖ < 1`:

* `qPochInf x q = (x; q)_∞ = Π_{n ≥ 0} (1 − x qⁿ)`, multipliable (`qPochInf_multipliable`), with
  the shift `(x; q)_∞ = (1 − x)(xq; q)_∞` (`qPochInf_eq_mul_shift`).
* `jacobiTheta t q = θ(t; q) = Σ_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k`, the lattice-sum side of the
  Garoufalidis–Wheeler normalisation (their eq. (46)), summable for `t ≠ 0`, `0 < ‖q‖ < 1`
  (`jacobiThetaTerm_summable`), with the functional equation `θ(q⁻¹t; q) = −t θ(t; q)`
  (`jacobiTheta_div_q`, their eq. (47)) and its forward form `θ(qt; q) = −θ(t; q)/(qt)`.

-- Ref: [garoufalidis-wheeler-modular-q-holonomic] §2.1, eqs. (46)–(47).

**Not proved here: the Jacobi triple product** `θ(t; q) = (qt; q)_∞ (t⁻¹; q)_∞ (q; q)_∞`, the
product side of (46). Mathlib (this revision) does not have it either. It is stated as the named
hypothesis `JacobiTripleProduct`; consumers take it as an argument.

§7c: the q-series of the cited paper live over `ℂ` (`|q| < 1`), so `ℂ` is the base ring.
-/

namespace MathlibExt.QPochhammerTheta

open Filter Topology

/-! ## The infinite q-Pochhammer symbol -/

/-- `(x; q)_∞ = Π_{n ≥ 0} (1 − x qⁿ)`. -/
noncomputable def qPochInf (x q : ℂ) : ℂ := ∏' n : ℕ, (1 - x * q ^ n)

theorem qPochInf_multipliable (x : ℂ) {q : ℂ} (hq : ‖q‖ < 1) :
    Multipliable fun n : ℕ => (1 - x * q ^ n) := by
  have hs : Summable fun n : ℕ => ‖-(x * q ^ n)‖ := by
    simp only [norm_neg, norm_mul, norm_pow]
    exact (summable_geometric_of_lt_one (norm_nonneg q) hq).mul_left _
  simpa [sub_eq_add_neg] using multipliable_one_add_of_summable hs

/-- `(x; q)_∞ = (1 − x) (xq; q)_∞`. -/
theorem qPochInf_eq_mul_shift (x : ℂ) {q : ℂ} (hq : ‖q‖ < 1) :
    qPochInf x q = (1 - x) * qPochInf (x * q) q := by
  have hf : (fun n : ℕ => 1 - x * q ^ (n + 1)) = fun n : ℕ => 1 - x * q * q ^ n :=
    funext fun n => by ring
  have hm : Multipliable (fun n : ℕ => 1 - x * q ^ (n + 1)) := by
    rw [hf]; exact qPochInf_multipliable (x * q) hq
  have h := tprod_eq_zero_mul' (f := fun n : ℕ => 1 - x * q ^ n) hm
  rw [qPochInf, qPochInf, h, hf]
  simp

/-! ## The theta series -/

/-- The exponent `k(k+1)/2 ∈ ℤ` (exact: `k(k+1)` is even). -/
def tri (k : ℤ) : ℤ := k * (k + 1) / 2

theorem two_mul_tri (k : ℤ) : 2 * tri k = k * (k + 1) := by
  unfold tri
  have : 2 ∣ k * (k + 1) := by
    rcases Int.even_or_odd k with ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact ⟨m * (m + m + 1), by ring⟩
    · exact ⟨(2 * m + 1) * (m + 1), by ring⟩
  exact Int.mul_ediv_cancel' this

theorem tri_sub_one (k : ℤ) : tri (k - 1) = tri k - k := by
  have h1 := two_mul_tri (k - 1); have h2 := two_mul_tri k
  have : 2 * tri (k - 1) = 2 * (tri k - k) := by rw [h1, mul_sub, h2]; ring
  omega

theorem tri_neg_sub_one (k : ℤ) : tri (-k - 1) = tri k := by
  have h1 := two_mul_tri (-k - 1); have h2 := two_mul_tri k
  have : 2 * tri (-k - 1) = 2 * tri k := by rw [h1, h2]; ring
  omega

/-- The `k`-th term `(−1)^k q^{k(k+1)/2} t^k`. -/
noncomputable def jacobiThetaTerm (t q : ℂ) (k : ℤ) : ℂ := (-1) ^ k * q ^ tri k * t ^ k

/-- `θ(t; q) = Σ_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k` (Garoufalidis–Wheeler (46), series side). -/
noncomputable def jacobiTheta (t q : ℂ) : ℂ := ∑' k : ℤ, jacobiThetaTerm t q k

theorem norm_jacobiThetaTerm (t q : ℂ) (k : ℤ) :
    ‖jacobiThetaTerm t q k‖ = ‖q‖ ^ tri k * ‖t‖ ^ k := by
  simp [jacobiThetaTerm, norm_zpow]

/-- Summability of the theta series, by the ratio test in both directions. -/
theorem jacobiThetaTerm_summable {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    Summable (jacobiThetaTerm t q) := by
  have hqn : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have htn : 0 < ‖t‖ := norm_pos_iff.mpr ht
  have hgeo : Tendsto (fun n : ℕ => ‖q‖ ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one hqn.le hq
  rw [← summable_norm_iff, summable_int_iff_summable_nat_and_neg]
  constructor
  · -- `k = n ≥ 0`: ratio `‖q‖^{n+1} ‖t‖ → 0`.
    refine summable_of_ratio_test_tendsto_lt_one (l := 0) zero_lt_one ?_ ?_
    · exact Eventually.of_forall fun n => by
        simp only [norm_jacobiThetaTerm]; positivity
    · have : (fun n : ℕ => ‖‖jacobiThetaTerm t q ((n + 1 : ℕ) : ℤ)‖‖ /
          ‖‖jacobiThetaTerm t q (n : ℤ)‖‖) = fun n : ℕ => ‖q‖ * ‖t‖ * ‖q‖ ^ n := by
        funext n
        simp only [Real.norm_eq_abs, norm_jacobiThetaTerm]
        have hk : tri ((n + 1 : ℕ) : ℤ) = tri (n : ℤ) + 1 + n := by
          have := tri_sub_one ((n + 1 : ℕ) : ℤ); push_cast at this ⊢
          simp only [add_sub_cancel_right] at this; omega
        rw [abs_of_pos (mul_pos (zpow_pos hqn _) (zpow_pos htn _)),
          abs_of_pos (mul_pos (zpow_pos hqn _) (zpow_pos htn _))]
        rw [hk, zpow_add₀ hqn.ne', zpow_add₀ hqn.ne', Nat.cast_succ, zpow_add₀ htn.ne']
        simp only [zpow_natCast]
        field_simp
      rw [this]
      simpa using hgeo.const_mul (‖q‖ * ‖t‖)
  · -- `k = −n ≤ 0`: ratio `‖q‖^n / ‖t‖ → 0`.
    refine summable_of_ratio_test_tendsto_lt_one (l := 0) zero_lt_one ?_ ?_
    · exact Eventually.of_forall fun n => by
        simp only [norm_jacobiThetaTerm]; positivity
    · have : (fun n : ℕ => ‖‖jacobiThetaTerm t q (-((n + 1 : ℕ) : ℤ))‖‖ /
          ‖‖jacobiThetaTerm t q (-(n : ℤ))‖‖) = fun n : ℕ => ‖t‖⁻¹ * ‖q‖ ^ n := by
        funext n
        simp only [Real.norm_eq_abs, norm_jacobiThetaTerm]
        have hk : tri (-((n + 1 : ℕ) : ℤ)) = tri (-(n : ℤ)) + n := by
          have := tri_sub_one (-(n : ℤ)); push_cast at this ⊢
          rw [show -((n : ℤ) + 1) = -(n : ℤ) - 1 by ring, this]; ring
        rw [abs_of_pos (mul_pos (zpow_pos hqn _) (zpow_pos htn _)),
          abs_of_pos (mul_pos (zpow_pos hqn _) (zpow_pos htn _))]
        rw [hk, zpow_add₀ hqn.ne', Nat.cast_succ, neg_add, zpow_add₀ htn.ne']
        have := htn.ne'
        simp only [zpow_natCast]
        field_simp
      rw [this]
      simpa using hgeo.const_mul ‖t‖⁻¹

/-- **Functional equation** (Garoufalidis–Wheeler (47)): `θ(q⁻¹ t; q) = −t θ(t; q)`. -/
theorem jacobiTheta_div_q {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    jacobiTheta (q⁻¹ * t) q = -t * jacobiTheta t q := by
  have hs := jacobiThetaTerm_summable ht hq0 hq
  -- reindex `k ↦ k + 1`
  rw [jacobiTheta, jacobiTheta, ← (Equiv.addRight (1 : ℤ)).tsum_eq, ← tsum_mul_left]
  congr 1; funext k
  simp only [Equiv.coe_addRight, jacobiThetaTerm]
  have hk : tri k = tri (k + 1) - (k + 1) := by
    have := tri_sub_one (k + 1); simp only [add_sub_cancel_right] at this; omega
  rw [mul_zpow, inv_zpow', hk, zpow_sub₀ hq0, zpow_add₀ (neg_ne_zero.mpr one_ne_zero),
    zpow_add₀ ht, zpow_one, zpow_one]
  field_simp
  ring_nf
  rw [← zpow_add₀ hq0]
  ring_nf
  simp

/-- Forward form of (47): `θ(qt; q) = −θ(t; q)/(qt)`. -/
theorem jacobiTheta_mul_q {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    jacobiTheta (q * t) q = -jacobiTheta t q / (q * t) := by
  have h := jacobiTheta_div_q (mul_ne_zero hq0 ht) hq0 hq
  rw [← mul_assoc, inv_mul_cancel₀ hq0, one_mul] at h
  rw [eq_div_iff (mul_ne_zero hq0 ht), h]; ring

theorem neg_one_zpow_neg_sub_one (k : ℤ) : (-1 : ℂ) ^ (-k - 1) = -(-1) ^ k := by
  have h2 : ((-1 : ℂ) ^ k) * (-1) ^ k = 1 := by
    rw [← zpow_add₀ (by norm_num), ← two_mul, zpow_mul]; norm_num
  rw [zpow_sub₀ (by norm_num), zpow_neg, zpow_one, inv_eq_of_mul_eq_one_left h2]
  ring

/-- The involution `k ↦ −k − 1` of `ℤ`. -/
def negSubOne : ℤ ≃ ℤ where
  toFun k := -k - 1
  invFun k := -k - 1
  left_inv k := by ring
  right_inv k := by ring

/-- `θ(1; q) = 0`: the terms `k` and `−k−1` cancel. -/
theorem jacobiTheta_one (q : ℂ) : jacobiTheta 1 q = 0 := by
  have h : ∑' k, jacobiThetaTerm 1 q (negSubOne k) = ∑' k, -jacobiThetaTerm 1 q k := by
    congr 1; funext k
    simp only [negSubOne, Equiv.coe_fn_mk, jacobiThetaTerm, one_zpow, mul_one,
      tri_neg_sub_one, neg_one_zpow_neg_sub_one]
    ring
  rw [negSubOne.tsum_eq, tsum_neg] at h
  unfold jacobiTheta
  linear_combination h / 2

/-- **The Jacobi triple product** (product side of Garoufalidis–Wheeler (46)), as a named
hypothesis: `θ(t; q) = (qt; q)_∞ (t⁻¹; q)_∞ (q; q)_∞` for `t ≠ 0`, `0 < ‖q‖ < 1`. -/
def JacobiTripleProduct : Prop :=
  ∀ t q : ℂ, t ≠ 0 → q ≠ 0 → ‖q‖ < 1 →
    jacobiTheta t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q

end MathlibExt.QPochhammerTheta
