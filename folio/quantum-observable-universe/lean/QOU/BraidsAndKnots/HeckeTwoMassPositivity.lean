import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Int.Even
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The mass of `σᵏ` on two strands, and when it is positive

`H₂(q)` is spanned by `1, σ` with `(σ - q)(σ + q⁻¹) = 0`. For `q² + 1 ≠ 0` the two eigenvalues are
distinct, so `σ ↦ (q, -q⁻¹)` identifies `H₂(q)` with `K × K`, and `σᵏ ↦ (qᵏ, (-q⁻¹)ᵏ)` for every
`k ∈ ℤ`.

* `markov_two_eq` — an additive, `K`-homogeneous functional on `K × K` with `t(1, 1) = 1` and
  `t(q, -q⁻¹) = z_D = q³/(q² + 1)` (the two Markov conditions at `n = 2`, convention D) is forced to
  be `t(a, b) = ([3]·a + b)/[2]²`, with `[3] = q² + 1 + q⁻²`, `[2] = q + q⁻¹`. No uniqueness
  theorem is assumed: on two strands the two conditions determine the functional.
* `mass_sigma_zpow` — so the framed mass `𝔪(σᵏ) = [2]² · q^{-2k} · tr(σᵏ)` (`def:mass-identity`,
  writhe `k`) is `q^{-2k} · ([3]·qᵏ + (-q⁻¹)ᵏ)`.
* `mass_pos_iff` — **the `n = 2` positivity rule.** For `q > 0`, `𝔪(σᵏ) > 0` iff `k` is even or
  `[3]·q^{2k} > 1`. So every even power and every positive power at `q ≥ 1` is positive, and an odd
  negative power `σ^{-m}` is positive iff `[3] > q^{2m}`.

Bean `qou-078y` (positivity of `𝔪`, direction 2). The `n ≥ 3` characterisation is open.

Base ring (§7c): Stage `T2` over any commutative ring with `q : Kˣ` and `[2]_q` a unit (zero
`LinearMap`/`Module`); the positivity rule needs a strictly ordered commutative ring
(`[LinearOrder K] [IsStrictOrderedRing K]`), and nothing archimedean.
-/

namespace QOU.Braiding.HeckeTwoMass

variable {K : Type*} [CommRing K]

/-- `[3]_q = q² + 1 + q⁻²`. -/
def q3 (q : Kˣ) : K := (q : K) ^ 2 + 1 + ((q⁻¹ : Kˣ) : K) ^ 2

/-- **The Markov trace on two strands is forced.** Here `[2]_q = q + q⁻¹` is a unit and
`/` is `Ring.inverse`. -/
theorem markov_two_eq (q : Kˣ) (hs : IsUnit ((q : K) + ((q⁻¹ : Kˣ) : K)))
    (t : K × K → K)
    (ht_add : ∀ x y : K × K, t (x.1 + y.1, x.2 + y.2) = t x + t y)
    (ht_smul : ∀ (c : K) (x : K × K), t (c * x.1, c * x.2) = c * t x)
    (h1 : t (1, 1) = 1)
    (hσ : t ((q : K), -((q⁻¹ : Kˣ) : K)) = (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1))
    (a b : K) :
    t (a, b) = (q3 q * a + b) * Ring.inverse (((q : K) + ((q⁻¹ : Kˣ) : K)) ^ 2) := by
  set qi : K := ((q⁻¹ : Kˣ) : K) with hqi
  set IS : K := Ring.inverse ((q : K) + qi) with hIS
  have hqq : (q : K) * qi = 1 := Units.mul_inv q
  have hS : ((q : K) + qi) * IS = 1 := Ring.mul_inverse_cancel _ hs
  have hq21 : (q : K) ^ 2 + 1 = (q : K) * ((q : K) + qi) := by
    linear_combination (-1 : K) * hqq
  have hI2 : Ring.inverse ((q : K) ^ 2 + 1) = IS * qi := by
    rw [hq21, Ring.mul_inverse_rev' (Commute.all _ _), Ring.inverse_unit]
  have hIS2 : Ring.inverse (((q : K) + qi) ^ 2) = IS ^ 2 := (Ring.inverse_pow _ 2).symm
  let c₁ : K := a - (a - b) * IS * q
  let c₂ : K := (a - b) * IS
  have hdec : (a, b) = (c₁ * (1 : K) + c₂ * (q : K), c₁ * (1 : K) + c₂ * (-qi)) := by
    ext
    · dsimp [c₁, c₂]; ring
    · dsimp [c₁, c₂]; linear_combination (a - b) * hS
  rw [hdec, ht_add (c₁ * 1, c₁ * 1) (c₂ * (q : K), c₂ * (-qi)),
    ht_smul c₁ (1, 1), ht_smul c₂ ((q : K), -qi), h1, hσ, hI2, hIS2, q3]
  dsimp [c₁, c₂]
  linear_combination (-(a - b) * IS ^ 2 + (a - b) * IS ^ 2 * (q : K) ^ 2 + 2 * a * IS ^ 2) * hqq
    + ((a - b) * (q : K) * IS - a * (((q : K) + qi) * IS + 1)) * hS

/-- **The framed mass of `σᵏ` on two strands.** Integer powers are taken in `Kˣ`. -/
theorem mass_sigma_zpow (q : Kˣ) (hs : IsUnit ((q : K) + ((q⁻¹ : Kˣ) : K)))
    (t : K × K → K)
    (ht_add : ∀ x y : K × K, t (x.1 + y.1, x.2 + y.2) = t x + t y)
    (ht_smul : ∀ (c : K) (x : K × K), t (c * x.1, c * x.2) = c * t x)
    (h1 : t (1, 1) = 1)
    (hσ : t ((q : K), -((q⁻¹ : Kˣ) : K)) = (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1))
    (k : ℤ) :
    ((q : K) + ((q⁻¹ : Kˣ) : K)) ^ 2 * ((q ^ (-2 * k) : Kˣ) : K) *
        t (((q ^ k : Kˣ) : K), (((-q⁻¹) ^ k : Kˣ) : K))
      = ((q ^ (-2 * k) : Kˣ) : K) * (q3 q * ((q ^ k : Kˣ) : K) + (((-q⁻¹) ^ k : Kˣ) : K)) := by
  have hS := Ring.mul_inverse_cancel _ hs
  rw [markov_two_eq q hs t ht_add ht_smul h1 hσ, ← Ring.inverse_pow]
  linear_combination ((q ^ (-2 * k) : Kˣ) : K) *
      (q3 q * ((q ^ k : Kˣ) : K) + (((-q⁻¹) ^ k : Kˣ) : K)) *
      (((q : K) + ((q⁻¹ : Kˣ) : K)) * Ring.inverse ((q : K) + ((q⁻¹ : Kˣ) : K)) + 1) * hS

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem q3_pos (q : Kˣ) : 0 < q3 q := by
  unfold q3
  have h1 := sq_nonneg (q : K)
  have h2 := sq_nonneg ((q⁻¹ : Kˣ) : K)
  linarith

/-- The inverse of a positive unit is positive. -/
theorem val_inv_pos {u : Kˣ} (hu : 0 < (u : K)) : 0 < ((u⁻¹ : Kˣ) : K) := by
  have hm : (u : K) * ((u⁻¹ : Kˣ) : K) = 1 := Units.mul_inv u
  by_contra h
  have hle : ((u⁻¹ : Kˣ) : K) ≤ 0 := le_of_not_gt h
  have : (u : K) * ((u⁻¹ : Kˣ) : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu.le hle
  linarith

/-- Integer powers of a positive unit are positive. -/
theorem val_zpow_pos {u : Kˣ} (hu : 0 < (u : K)) (k : ℤ) : 0 < ((u ^ k : Kˣ) : K) := by
  rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
  · rw [zpow_natCast, Units.val_pow_eq_pow_val]; exact pow_pos hu m
  · rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
    exact pow_pos (val_inv_pos hu) m

/-- **The `n = 2` positivity rule.** -/
theorem mass_pos_iff (q : Kˣ) (hq : 0 < (q : K)) (k : ℤ) :
    0 < ((q ^ (-2 * k) : Kˣ) : K) * (q3 q * ((q ^ k : Kˣ) : K) + (((-q⁻¹) ^ k : Kˣ) : K)) ↔
      Even k ∨ 1 < q3 q * ((q ^ (2 * k) : Kˣ) : K) := by
  have hk : 0 < ((q ^ k : Kˣ) : K) := val_zpow_pos hq k
  have hpre : 0 < ((q ^ (-2 * k) : Kˣ) : K) := val_zpow_pos hq _
  have hsplit : (-q⁻¹ : Kˣ) ^ k = (-1) ^ k * (q ^ k)⁻¹ := by
    rw [neg_eq_neg_one_mul, mul_zpow, inv_zpow]
  have h2k : ((q ^ (2 * k) : Kˣ) : K) = ((q ^ k : Kˣ) : K) * ((q ^ k : Kˣ) : K) := by
    rw [two_mul, zpow_add, Units.val_mul]
  have hinv : (((q ^ k)⁻¹ : Kˣ) : K) * ((q ^ k : Kˣ) : K) = 1 := Units.inv_mul _
  have key : (q3 q * ((q ^ k : Kˣ) : K) + (((-q⁻¹) ^ k : Kˣ) : K)) * ((q ^ k : Kˣ) : K) =
      q3 q * ((q ^ (2 * k) : Kˣ) : K) + (((-1) ^ k : Kˣ) : K) := by
    rw [hsplit, h2k, Units.val_mul]
    linear_combination (((-1) ^ k : Kˣ) : K) * hinv
  rw [mul_pos_iff_of_pos_left hpre, ← mul_pos_iff_of_pos_right hk, key]
  rcases Int.even_or_odd k with he | ho
  · rw [he.neg_one_zpow, Units.val_one]
    have : 0 < q3 q * ((q ^ (2 * k) : Kˣ) : K) := mul_pos (q3_pos q) (val_zpow_pos hq _)
    exact ⟨fun _ => Or.inl he, fun _ => by linarith⟩
  · have hm1 : ((-1 : Kˣ) ^ k) = -1 := by
      obtain ⟨m, rfl⟩ := ho
      rw [zpow_add, zpow_mul, zpow_one, show ((-1 : Kˣ) ^ (2 : ℤ)) = 1 by
        rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) by rfl, zpow_natCast, neg_one_sq], one_zpow, one_mul]
    rw [hm1, Units.val_neg, Units.val_one]
    have hne : ¬ Even k := Int.not_even_iff_odd.mpr ho
    constructor
    · intro h; exact Or.inr (by linarith)
    · rintro (h | h)
      · exact absurd h hne
      · linarith

end QOU.Braiding.HeckeTwoMass
