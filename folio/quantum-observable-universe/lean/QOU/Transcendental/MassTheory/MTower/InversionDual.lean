import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# M_tower front F3b, dual (b) — the `x ↔ 1/x` inversion of the slot functional

Probe-side Lean for `computations/probes/mtower/f3b_slot_sum_variants_probe.py`, ITEM 3(b)
(epic `qou-mtwr`; owner ruling 2026-11-30 "Record (a),(b) as lemmas"). Not a content block.

The slot functional is `f(x) = −Li₂^q(−x) = h · ln (−x q⁻¹; q⁻²)_∞`, `h = q − q⁻¹`, `q > 1`.
The inversion dual `f(x) + f(1/x)` is `h · ln` of the left side of

    (−x q⁻¹; q⁻²)_∞ · (−x⁻¹ q⁻¹; q⁻²)_∞ · (q⁻²; q⁻²)_∞ = Σ_{k ∈ ℤ} q^{−k²} x^k,

which is `inversion_dual_product` below, **conditional on the Jacobi triple product**. Mathlib
does not have the triple product; the corpus states it as the named hypothesis
`MathlibExt.QPochhammerTheta.JacobiTripleProduct`, taken here as an argument (owner ruling
2026-11-28: cite → claim node → Lean named hypothesis). No `sorry`, no new axiom.

Hence `f(x) + f(1/x) = h ln Σ_k q^{−k²} x^k − h ln (q⁻²; q⁻²)_∞` (probe: `1.7e-65`). The
modular (η) form `2 f(1) + (h / 4 ln q) ln² x + O(e^{−π²/ln q})` and the passage to `Real.log`
are checked numerically in the probe, not here.

Scope note: the corpus `QCalculus.BraidKnot.towerTerm` is built on the opaque
`li2_q_residual`, so this file cannot (and does not) identify `towerTerm` with the product;
that identification is the derived identity `−Li₂^q(−x) = h ln Π(1 + x q^{−1−2m})` of the
M_tower brief, checked numerically in `computations/_li_2_q_util.py`.

Archimedean step: T2 `inversion_dual_product`
-/

namespace QOU.MTowerF3b

open MathlibExt.QPochhammerTheta

/-- Each lattice term of `θ(−x q; q⁻²)` is `q^{−k²} x^k`. -/
theorem jacobiThetaTerm_inversion (x q : ℂ) (hq : q ≠ 0) (k : ℤ) :
    jacobiThetaTerm (-(x * q)) (q⁻¹ ^ 2) k = q⁻¹ ^ (k * k) * x ^ k := by
  have hqi : q⁻¹ ≠ 0 := inv_ne_zero hq
  unfold jacobiThetaTerm
  have e1 : (q⁻¹ ^ 2 : ℂ) ^ tri k = q⁻¹ ^ (k * k + k) := by
    rw [← zpow_natCast, ← zpow_mul, Nat.cast_ofNat, two_mul_tri]
    ring_nf
  have e2 : (-(x * q)) ^ k = (-1) ^ k * (x ^ k * q ^ k) := by
    rw [neg_eq_neg_one_mul, mul_zpow, mul_zpow]
  have e3 : (q⁻¹ : ℂ) ^ (k * k + k) = q⁻¹ ^ (k * k) * q⁻¹ ^ k := zpow_add₀ hqi _ _
  have e4 : ((-1 : ℂ) ^ k) * (-1) ^ k = 1 := by
    rw [← mul_zpow]; norm_num
  have e5 : (q⁻¹ : ℂ) ^ k * q ^ k = 1 := by
    rw [← mul_zpow, inv_mul_cancel₀ hq, one_zpow]
  rw [e1, e2, e3]
  linear_combination (q⁻¹ ^ (k * k) * x ^ k) * (q⁻¹ ^ k * q ^ k) * e4
    + (q⁻¹ ^ (k * k) * x ^ k) * e5

/-- **The inversion dual, product form** (conditional on the Jacobi triple product):
for `x ≠ 0` and `‖q‖ > 1`,
`(−x q⁻¹; q⁻²)_∞ (−x⁻¹ q⁻¹; q⁻²)_∞ (q⁻²; q⁻²)_∞ = Σ_k q^{−k²} x^k`. -/
theorem inversion_dual_product (hJTP : JacobiTripleProduct) (x q : ℂ) (hx : x ≠ 0)
    (hq : q ≠ 0) (hq1 : ‖q⁻¹‖ < 1) :
    qPochInf (-(x * q⁻¹)) (q⁻¹ ^ 2) * qPochInf (-(x⁻¹ * q⁻¹)) (q⁻¹ ^ 2)
        * qPochInf (q⁻¹ ^ 2) (q⁻¹ ^ 2)
      = ∑' k : ℤ, q⁻¹ ^ (k * k) * x ^ k := by
  have ht : -(x * q) ≠ 0 := neg_ne_zero.mpr (mul_ne_zero hx hq)
  have hp0 : (q⁻¹ ^ 2 : ℂ) ≠ 0 := pow_ne_zero _ (inv_ne_zero hq)
  have hp1 : ‖(q⁻¹ ^ 2 : ℂ)‖ < 1 := by
    rw [norm_pow]
    exact pow_lt_one₀ (norm_nonneg _) hq1 (by norm_num)
  have h := hJTP (-(x * q)) (q⁻¹ ^ 2) ht hp0 hp1
  have a1 : q⁻¹ ^ 2 * -(x * q) = -(x * q⁻¹) := by field_simp
  have a2 : (-(x * q))⁻¹ = -(x⁻¹ * q⁻¹) := by rw [inv_neg, mul_inv]
  rw [a1, a2] at h
  rw [← h, jacobiTheta]
  exact tsum_congr fun k => jacobiThetaTerm_inversion x q hq k

end QOU.MTowerF3b
