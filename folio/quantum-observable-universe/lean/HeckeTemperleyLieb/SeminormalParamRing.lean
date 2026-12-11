import Mathlib.Tactic

/-!
# The seminormal axial-distance parameter over a commutative ring

`SeminormalParam.lean` defines `seminormalParam q d = (q - q⁻¹) / (1 - q ^ (-2 * d))` over a
field.  Nothing in that formula needs a field: it needs an inverse `qi` of `q` and an inverse of
`1 - q ^ (-2 * d)`.  This file states it over any commutative ring `K`, with `qi` a chosen inverse
of `q` (`q * qi = 1`) and the quotient read as multiplication by `Ring.inverse`:

  `seminormalParamR q qi d = (q - qi) * Ring.inverse (1 - qpow q qi (-2 * d))`,

where `qpow q qi m` is the integer power of `q` with `qi` standing in for `q⁻¹`.  Over a field,
with `qi = q⁻¹`, it is `seminormalParam` itself (`SeminormalRep.seminormalParam_eq_ring`).

The genericity hypothesis is `Generic q qi`: `q * qi = 1` and `1 - q ^ m` is a unit for every
`m ≠ 0`.  Over a field this is `q ≠ 0` and `q` not a root of unity (`Generic.of_field`).

Delivered, each under the unit hypotheses it actually uses:
* `seminormalParamR_one`, `seminormalParamR_neg_one` — `a(1) = q`, `a(-1) = -qi`;
* `seminormalParamR_add_neg` — `a(d) + a(-d) = q - qi`;
* `seminormalParamR_mul_neg_one` — `a(1)·a(-1) = -1`;
* `seminormalParamR_rel` — `a(p+r)·(a(p) + a(r) - (q - qi)) = a(p)·a(r)`.

Pure algebra; no measured values.
-/

namespace QOU.SchurWeyl

namespace SeminormalRing

variable {K : Type*} [CommRing K] (q qi : K)

/-- The integer power of `q`, with `qi` standing in for `q⁻¹`. -/
def qpow (m : ℤ) : K := if 0 ≤ m then q ^ m.toNat else qi ^ (-m).toNat

/-- `q` as a unit, from a chosen inverse. -/
def unitOf (hqi : q * qi = 1) : Kˣ := ⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩

theorem qpow_eq_units (hqi : q * qi = 1) (m : ℤ) :
    qpow q qi m = ((unitOf q qi hqi ^ m : Kˣ) : K) := by
  unfold qpow
  split_ifs with h
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h
    simp [unitOf]
  · obtain ⟨n, hn⟩ := Int.exists_eq_neg_ofNat (le_of_lt (not_le.mp h))
    subst hn
    simp only [neg_neg, Int.toNat_natCast, zpow_neg, zpow_natCast, Units.val_inv_eq_inv_val]
    rw [← inv_pow, Units.val_pow_eq_pow_val]
    rfl

theorem qpow_add (hqi : q * qi = 1) (a b : ℤ) :
    qpow q qi (a + b) = qpow q qi a * qpow q qi b := by
  rw [qpow_eq_units q qi hqi, qpow_eq_units q qi hqi, qpow_eq_units q qi hqi, zpow_add,
    Units.val_mul]

theorem qpow_zero : qpow q qi 0 = 1 := by simp [qpow]

theorem qpow_mul_neg (hqi : q * qi = 1) (m : ℤ) : qpow q qi m * qpow q qi (-m) = 1 := by
  rw [← qpow_add q qi hqi, add_neg_cancel, qpow_zero]

theorem qpow_neg_two : qpow q qi (-2) = qi ^ 2 := by simp [qpow]

theorem qpow_two : qpow q qi 2 = q ^ 2 := by simp [qpow]

/-- **The seminormal parameter over a commutative ring.** -/
noncomputable def seminormalParamR (d : ℤ) : K :=
  (q - qi) * Ring.inverse (1 - qpow q qi (-2 * d))

/-- **Genericity over a ring**: `qi` inverts `q`, and `1 - q ^ m` is a unit for every `m ≠ 0`. -/
structure Generic : Prop where
  mul_inv : q * qi = 1
  unit_sub : ∀ m : ℤ, m ≠ 0 → IsUnit (1 - qpow q qi m)

variable {q qi}

/-- **Same-row orbit**: `a(1) = q`. -/
theorem seminormalParamR_one (hg : Generic q qi) : seminormalParamR q qi 1 = q := by
  have hu := hg.unit_sub (-2) (by norm_num)
  rw [qpow_neg_two] at hu
  have e := Ring.mul_inverse_cancel _ hu
  have hqi := hg.mul_inv
  unfold seminormalParamR
  rw [show (-2 : ℤ) * 1 = -2 by norm_num, qpow_neg_two]
  · linear_combination (q) * e + (qi*Ring.inverse (1 - qi ^ 2)) * hqi

/-- **Same-column orbit**: `a(-1) = -qi`. -/
theorem seminormalParamR_neg_one (hg : Generic q qi) : seminormalParamR q qi (-1) = -qi := by
  have hu := hg.unit_sub 2 (by norm_num)
  rw [qpow_two] at hu
  have e := Ring.mul_inverse_cancel _ hu
  have hqi := hg.mul_inv
  unfold seminormalParamR
  rw [show (-2 : ℤ) * -1 = 2 by norm_num, qpow_two]
  · linear_combination (-qi) * e + (-q*Ring.inverse (1 - q ^ 2)) * hqi

/-- **Size-two orbit trace**: `a(d) + a(-d) = q - qi`, given that `1 - q^(-2d)` is a unit. -/
theorem seminormalParamR_add_neg (hqi : q * qi = 1) (d : ℤ)
    (hu : IsUnit (1 - qpow q qi (-2 * d))) :
    seminormalParamR q qi d + seminormalParamR q qi (-d) = q - qi := by
  have hxy : qpow q qi (-2 * d) * qpow q qi (-2 * -d) = 1 := by
    rw [show (-2 : ℤ) * -d = -(-2 * d) by ring]; exact qpow_mul_neg q qi hqi _
  unfold seminormalParamR
  generalize qpow q qi (-2 * d) = x at hu hxy ⊢
  generalize qpow q qi (-2 * -d) = y at hxy ⊢
  have e1 := Ring.mul_inverse_cancel _ hu
  have hv : IsUnit (1 - y) := by
    refine isUnit_of_mul_eq_one _ (-(x * Ring.inverse (1 - x))) ?_
    linear_combination (Ring.inverse (1 - x)) * hxy + e1
  have e2 := Ring.mul_inverse_cancel _ hv
  · linear_combination (-Ring.inverse (1 - x)*Ring.inverse (1 - y)*(q - qi)) * hxy
      + (-(q - qi)*(y*Ring.inverse (1 - x)*Ring.inverse (1 - y) - Ring.inverse (1
      - x)*Ring.inverse (1 - y) + Ring.inverse (1 - x) + Ring.inverse (1 - y) - 1)) * e1
      + (Ring.inverse (1 - x)*(q - qi)*(x - 1)*(Ring.inverse (1 - x) - 1)) * e2

/-- **At a scalar distance the block degenerates: `a(1)·a(-1) = -1`.** -/
theorem seminormalParamR_mul_neg_one (hg : Generic q qi) :
    seminormalParamR q qi 1 * seminormalParamR q qi (-1) = -1 := by
  rw [seminormalParamR_one hg, seminormalParamR_neg_one hg]
  linear_combination -hg.mul_inv

/-- **The three-parameter relation** across a `⟨s_k, s_{k+1}⟩`-orbit. -/
theorem seminormalParamR_rel (hqi : q * qi = 1) (p r : ℤ)
    (hp : IsUnit (1 - qpow q qi (-2 * p))) (hr : IsUnit (1 - qpow q qi (-2 * r)))
    (hpr : IsUnit (1 - qpow q qi (-2 * (p + r)))) :
    seminormalParamR q qi (p + r) *
        (seminormalParamR q qi p + seminormalParamR q qi r - (q - qi))
      = seminormalParamR q qi p * seminormalParamR q qi r := by
  have hsplit : qpow q qi (-2 * (p + r)) = qpow q qi (-2 * p) * qpow q qi (-2 * r) := by
    rw [← qpow_add q qi hqi]; congr 1; ring
  rw [hsplit] at hpr
  have e1 := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ hr
  have e3 := Ring.mul_inverse_cancel _ hpr
  unfold seminormalParamR
  rw [hsplit]
  clear hsplit
  · linear_combination ((q - qi)^2*((qpow q qi (-2 * p))*(qpow q qi (-2 * r))*Ring.inverse (1
      - qpow q qi (-2 * p))*Ring.inverse (1 - qpow q qi (-2 * r))*Ring.inverse (1
      - qpow q qi (-2 * p) * qpow q qi (-2 * r)) - (qpow q qi (-2 * r))*Ring.inverse (1
      - qpow q qi (-2 * p))*Ring.inverse (1 - qpow q qi (-2 * r))*Ring.inverse (1
      - qpow q qi (-2 * p) * qpow q qi (-2 * r))
      + Ring.inverse (1 - qpow q qi (-2 * p))*Ring.inverse (1 - qpow q qi (-2 * r))
      - Ring.inverse (1 - qpow q qi (-2 * p))*Ring.inverse (1
      - qpow q qi (-2 * p) * qpow q qi (-2 * r)) - Ring.inverse (1
      - qpow q qi (-2 * r))*Ring.inverse (1 - qpow q qi (-2 * p) * qpow q qi (-2 * r))
      + Ring.inverse (1 - qpow q qi (-2 * p) * qpow q qi (-2 * r)))) * e1
      + (-Ring.inverse (1 - qpow q qi (-2 * p))*(q - qi)^2*((qpow q qi (-2 * p))
      - 1)*((qpow q qi (-2 * p))*(qpow q qi (-2 * r))*Ring.inverse (1
      - qpow q qi (-2 * p))*Ring.inverse (1 - qpow q qi (-2 * r))*Ring.inverse (1
      - qpow q qi (-2 * p) * qpow q qi (-2 * r)) - Ring.inverse (1
      - qpow q qi (-2 * p))*Ring.inverse (1 - qpow q qi (-2 * r))*Ring.inverse (1
      - qpow q qi (-2 * p) * qpow q qi (-2 * r))
      + Ring.inverse (1 - qpow q qi (-2 * p))*Ring.inverse (1 - qpow q qi (-2 * r))
      - Ring.inverse (1 - qpow q qi (-2 * p))*Ring.inverse (1
      - qpow q qi (-2 * p) * qpow q qi (-2 * r))
      + Ring.inverse (1 - qpow q qi (-2 * p) * qpow q qi (-2 * r)))) * e2
      + (Ring.inverse (1 - qpow q qi (-2 * p))^2*Ring.inverse (1 - qpow q qi (-2 * r))^2*(q
      - qi)^2*((qpow q qi (-2 * p)) - 1)*((qpow q qi (-2 * r)) - 1)) * e3

end SeminormalRing

end QOU.SchurWeyl
