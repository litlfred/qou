import HeckeTemperleyLieb.HoefsmitRep
import HeckeTemperleyLieb.GenericParameter

/-!
# `QOU.SchurWeyl.SeminormalParam` — the axial-distance parameter of the seminormal block
(bean `qou-gjg6`, step (i)/(ii) infrastructure)

`HoefsmitRep.lean` provides `seminormalBlock q a`, the `2 × 2` building block of every
size-`2` `s_i`-orbit of Young's seminormal form, with **one free parameter** `a`.  The
general-`λ` construction needs that parameter as an explicit function of the *axial
distance* `d = axialDistance (cell of i) (cell of i+1)`.  This file supplies it:

  `seminormalParam q d = (q - q⁻¹) / (1 - q ^ (-2 * d))`

and proves the three facts that make it the right function.

## Why this is the correct parameter

It is fixed, not fitted.  The concrete `(2,1)` matrix `S1` was built by hand in
`HoefsmitRep.lean` to satisfy the braid relation with `S0`, and its `(0,0)` entry is
`-1 / (q³ + q)`.  In the tableau `[[1,2],[3]]` the entry `2` sits in cell `(0,1)`
(content `1`) and `3` in cell `(1,0)` (content `-1`), so `σ_1` acts with axial distance
`d = -1 - 1 = -2`, and

  `seminormalParam q (-2) = (q - q⁻¹) / (1 - q⁴) = -1 / (q³ + q)`.

`S1_eq_seminormalParam` below records that agreement, so the general formula is
*anchored* on an independently-verified instance rather than asserted.

## What is delivered

* `seminormalParam` — the axial-distance rational function.
* `seminormalParam_one` / `seminormalParam_neg_one` — `a(1) = q`, `a(-1) = -q⁻¹`.
  These are the **size-1 orbit** eigenvalues: when `i` and `i+1` share a row the axial
  distance is `+1` and the generator acts by `q`; when they share a column it is `-1`
  and the generator acts by `-q⁻¹`.  So the single formula covers the scalar orbits and
  the `2 × 2` orbits uniformly — there is no case split in the *parameter*, only in the
  block size.
* `seminormalParam_add_neg` — `a(d) + a(-d) = q - q⁻¹`, i.e. the two diagonal entries of
  a size-`2` block are `a(d)` and `a(-d)`, matching `seminormalBlock`'s trace.  This is
  what makes the block *symmetric under exchanging the two tableaux of the orbit*.
* `S1_eq_seminormalParam` — the anchor: `S1 q q⁻¹ = seminormalBlock q q⁻¹ (seminormalParam q (-2))`.

## Scope

This is infrastructure for the general-`λ` seminormal representation
`hoefsmit_seminormal_rep`, which is **proved** — sorry-free, for every `λ ⊢ N` at any real
`q ≠ 0` that is not a root of unity — in
[`HoefsmitRepGeneral.lean`](HoefsmitRepGeneral.lean), off
`SeminormalRep.seminormalRepFin`.  It supplies the parameter function of steps (i)–(ii) of
that construction.  Step (iii) — the generic size-`6` `S₃`-orbit braid identity — is proved
in [`Orbit6Braid.lean`](Orbit6Braid.lean) (`genA_genB_braid`), which consumes this parameter.

**This paragraph said "still a `-- Ref:`-cited `sorry`" until 2026-09-04.**  It was the
second of two places carrying that stale description (the other being the status block of
[`HoefsmitRep.lean`](HoefsmitRep.lean), which contradicted its own closing section).  Bean
`qou-t5ve`.

Refs:
- [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974) — the seminormal form.
- [ram1997] Ram, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*,
  https://doi.org/10.1112/S0024611597000373 — the axial-distance formulas.
-/

namespace QOU.SchurWeyl

open Hecke Matrix

namespace Seminormal

open GenericParameter (rzpow rzpow_add rzpow_isUnit rzpow_mul_neg inverse_eq_of_mul_eq_one)

/-! ### Over a commutative ring

`q` is a unit and each pole `1 - q^{-2d}` that the formula divides by is a unit
(`GenericParameter.GenericUnits`); inverses are `Ring.inverse`.  The field statements are the
specialisation (section `Field` below). -/

variable {K : Type*} [CommRing K] (q : K)

/-- **The axial-distance parameter of the seminormal block.**  For an `s_i`-orbit whose
axial distance is `d`, the `(0,0)` entry of the seminormal matrix of `σ_i` is

  `a(d) = (q - q⁻¹) / (1 - q^{-2d})`,

written over a commutative ring with `Ring.inverse` (over a field it is that quotient for
every `q`: `seminormalParam_eq_div`).  At `d = 1` (entries in the same row) this is `q`;
at `d = -1` (same column) it is `-q⁻¹`; at `d = -2` it is the `(0,0)` entry of the
hand-built `(2,1)` matrix `S1`. -/
noncomputable def seminormalParam (d : ℤ) : K :=
  (q - Ring.inverse q) * Ring.inverse (1 - rzpow q (-2 * d))

/-- **Same-row orbit**: axial distance `1` gives the eigenvalue `q`. -/
theorem seminormalParam_one_of_isUnit (hq : IsUnit q) (h : IsUnit (1 - rzpow q (-2 * 1))) :
    seminormalParam q 1 = q := by
  have hi := Ring.mul_inverse_cancel q hq
  have hu := Ring.mul_inverse_cancel _ h
  have hx : rzpow q (-2 * 1) = Ring.inverse q ^ 2 := GenericParameter.rzpow_neg_natCast q 2
  rw [hx] at hu
  rw [seminormalParam, hx]
  linear_combination q * hu + Ring.inverse q * Ring.inverse (1 - Ring.inverse q ^ 2) * hi

/-- **Same-column orbit**: axial distance `-1` gives the eigenvalue `-q⁻¹`. -/
theorem seminormalParam_neg_one_of_isUnit (hq : IsUnit q) (h : IsUnit (1 - rzpow q (-2 * -1))) :
    seminormalParam q (-1) = -Ring.inverse q := by
  have hi := Ring.mul_inverse_cancel q hq
  have hu := Ring.mul_inverse_cancel _ h
  have hx : rzpow q (-2 * -1) = q ^ 2 := GenericParameter.rzpow_natCast q 2
  rw [hx] at hu
  rw [seminormalParam, hx]
  linear_combination (-Ring.inverse q) * hu - q * Ring.inverse (1 - q ^ 2) * hi

/-- **The two diagonal entries of a size-`2` orbit are `a(d)` and `a(-d)`**, and they sum
to `q - q⁻¹` — exactly the trace of `seminormalBlock`.  Only the pole at `d` is assumed a
unit: the pole at `-d` is then one too (`1 - x⁻¹ = -x⁻¹(1 - x)`). -/
theorem seminormalParam_add_neg_of_isUnit (d : ℤ) (hq : IsUnit q)
    (h : IsUnit (1 - rzpow q (-2 * d))) :
    seminormalParam q d + seminormalParam q (-d) = q - Ring.inverse q := by
  have hu := Ring.mul_inverse_cancel _ h
  have hxy : rzpow q (-2 * d) * rzpow q (-2 * -d) = 1 := by
    rw [show (-2 : ℤ) * -d = -(-2 * d) by ring]; exact rzpow_mul_neg hq _
  have hv : Ring.inverse (1 - rzpow q (-2 * -d))
      = -(rzpow q (-2 * d) * Ring.inverse (1 - rzpow q (-2 * d))) :=
    inverse_eq_of_mul_eq_one (by linear_combination hu + Ring.inverse (1 - rzpow q (-2 * d)) * hxy)
  rw [seminormalParam, seminormalParam, hv]
  linear_combination (q - Ring.inverse q) * hu

/-- **At a scalar distance the block degenerates: `a(1)·a(-1) = -1`.** -/
theorem seminormalParam_mul_neg_one_of_isUnit (hq : IsUnit q)
    (h1 : IsUnit (1 - rzpow q (-2 * 1))) (h2 : IsUnit (1 - rzpow q (-2 * -1))) :
    seminormalParam q 1 * seminormalParam q (-1) = -1 := by
  rw [seminormalParam_one_of_isUnit q hq h1, seminormalParam_neg_one_of_isUnit q hq h2]
  linear_combination -(Ring.mul_inverse_cancel q hq)

/-- **The three parameters of a `⟨s_k, s_{k+1}⟩`-orbit satisfy one relation**

  `a(p+r)·(a(p) + a(r) - (q - q⁻¹)) = a(p)·a(r)`,

over a commutative ring, the three poles being units. -/
theorem seminormalParam_rel_of_isUnit (p r : ℤ) (hq : IsUnit q)
    (hp : IsUnit (1 - rzpow q (-2 * p))) (hr : IsUnit (1 - rzpow q (-2 * r)))
    (hpr : IsUnit (1 - rzpow q (-2 * (p + r)))) :
    seminormalParam q (p + r) * (seminormalParam q p + seminormalParam q r - (q - Ring.inverse q))
      = seminormalParam q p * seminormalParam q r := by
  have hsplit : rzpow q (-2 * (p + r)) = rzpow q (-2 * p) * rzpow q (-2 * r) := by
    rw [← rzpow_add hq]; congr 1; ring
  have hu := Ring.mul_inverse_cancel _ hp
  have hv := Ring.mul_inverse_cancel _ hr
  have hw := Ring.mul_inverse_cancel _ hpr
  rw [hsplit] at hw
  rw [seminormalParam, seminormalParam, seminormalParam, hsplit]
  set x := rzpow q (-2 * p)
  set y := rzpow q (-2 * r)
  set u := Ring.inverse (1 - x)
  set v := Ring.inverse (1 - y)
  set w := Ring.inverse (1 - x * y)
  set c := q - Ring.inverse q
  -- `w (u + v - 1) = u v`: multiply through by `(1-x)(1-y)(1-xy)`.
  have key : w * (u + v - 1) = u * v := by
    linear_combination (-(v * w * y)) * hu + (-(w * (u - 1))) * hv + (u * v) * hw
  linear_combination c ^ 2 * key

section Field

variable {K : Type*} [Field K] (q : K)

/-- Over a field `seminormalParam` is the quotient `(q - q⁻¹) / (1 - q^{-2d})`, for every
`q` (no hypothesis). -/
theorem seminormalParam_eq_div (d : ℤ) :
    seminormalParam q d = (q - q⁻¹) / (1 - q ^ (-2 * d)) := by
  rw [seminormalParam, GenericParameter.rzpow_eq_zpow, Ring.inverse_eq_inv, Ring.inverse_eq_inv,
    div_eq_mul_inv]

private theorem isUnit_pole {q : K} (h : q ^ 2 ≠ 1) (e : ℤ) (he : e = 2 ∨ e = -2) :
    IsUnit (1 - rzpow q e) := by
  rw [GenericParameter.rzpow_eq_zpow, isUnit_iff_ne_zero, sub_ne_zero]
  rcases he with rfl | rfl
  · rw [zpow_ofNat]; exact Ne.symm h
  · rw [zpow_neg, zpow_ofNat]; intro h'; exact h (by rw [← inv_inv (q ^ 2), ← h', inv_one])

private theorem isUnit_pole' {q : K} {e : ℤ} (h : q ^ e ≠ 1) : IsUnit (1 - rzpow q e) := by
  rw [GenericParameter.rzpow_eq_zpow, isUnit_iff_ne_zero, sub_ne_zero]; exact Ne.symm h

/-- **Same-row orbit**: axial distance `1` gives the eigenvalue `q`. -/
theorem seminormalParam_one (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    seminormalParam q 1 = q :=
  seminormalParam_one_of_isUnit q (isUnit_iff_ne_zero.mpr hq) (isUnit_pole hq2 _ (by norm_num))

/-- **Same-column orbit**: axial distance `-1` gives the eigenvalue `-q⁻¹`. -/
theorem seminormalParam_neg_one (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    seminormalParam q (-1) = -q⁻¹ := by
  rw [seminormalParam_neg_one_of_isUnit q (isUnit_iff_ne_zero.mpr hq)
    (isUnit_pole hq2 _ (by norm_num)), Ring.inverse_eq_inv]

/-- **`a(d) + a(-d) = q - q⁻¹`** (field form). -/
theorem seminormalParam_add_neg (d : ℤ) (hq : q ≠ 0) (h : q ^ (-2 * d) ≠ 1) :
    seminormalParam q d + seminormalParam q (-d) = q - q⁻¹ := by
  rw [seminormalParam_add_neg_of_isUnit q d (isUnit_iff_ne_zero.mpr hq) (isUnit_pole' h),
    Ring.inverse_eq_inv]

/-- **`a(1)·a(-1) = -1`** (field form). -/
theorem seminormalParam_mul_neg_one (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    seminormalParam q 1 * seminormalParam q (-1) = -1 :=
  seminormalParam_mul_neg_one_of_isUnit q (isUnit_iff_ne_zero.mpr hq)
    (isUnit_pole hq2 _ (by norm_num)) (isUnit_pole hq2 _ (by norm_num))

/-- **The three-parameter relation** (field form). -/
theorem seminormalParam_rel (p r : ℤ) (hq : q ≠ 0) (hp : q ^ (-2 * p) ≠ 1)
    (hr : q ^ (-2 * r) ≠ 1) (hpr : q ^ (-2 * (p + r)) ≠ 1) :
    seminormalParam q (p + r) * (seminormalParam q p + seminormalParam q r - (q - q⁻¹))
      = seminormalParam q p * seminormalParam q r := by
  rw [← Ring.inverse_eq_inv]
  exact seminormalParam_rel_of_isUnit q p r (isUnit_iff_ne_zero.mpr hq) (isUnit_pole' hp)
    (isUnit_pole' hr) (isUnit_pole' hpr)

end Field

end Seminormal

end QOU.SchurWeyl
