/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.MajoranaCondensateScale

set_option autoImplicit false

/-!
# Which exponent the full-twist condensate supplies, and why no invariant at `q = 1` supplies one

The scale premise `MR · (q² - 1)^k = MZ` (`MajoranaCondensateScalePremise`) leaves `k` free. Two
questions are settled here.

* §1. The condensate is one full twist `Δ² = g²`. Its difference from the vacuum is
  `Δ² - 1 = h g` (`full_twist_sub_one`). On the two eigenlines of `g` it acts by `q² - 1` and by
  `-q⁻² (q² - 1)`, a unit times `q² - 1` (`full_twist_sub_one_eigen_plus`,
  `full_twist_sub_one_eigen_minus`). So one full twist supplies the first power of `q² - 1`, and
  `m` insertions of `Δ² - 1` supply the `m`-th power (`full_twist_sub_one_pow_eigen_plus`): the
  exponent counts insertions, and one condensate is one insertion.
* §2. If `MR` and `MZ` lie in a ring with a specialisation `q ↦ 1` under which `MZ` stays nonzero,
  the premise forces `k = 0` (`exponent_eq_zero_of_specialisation`). A trace, a closure or a
  power of the twist is a Laurent polynomial in `q`, so none of them is such an `MR` for `k > 0`.

Neither result fixes the exponent used in the comparison remark. It stays an input.

Ring-first, no fractions, no measured values.

## References

- [birman-lin-1993] J. Birman, X.-S. Lin, *Knot polynomials and Vassiliev's invariants*,
  Invent. Math. 111 (1993) 225–270 (a quantum invariant on `m` double points is divisible by the
  `m`-th power of the deformation parameter)
- [leitner2026] `def:majorana-condensate-scale`, `prop:majorana-exponent-free`
-/

namespace QOU.StandardModel.MajoranaExponentOrder

open QOU.StandardModel.BringA4SeesawPMNSAudit
open QOU.StandardModel.MajoranaCondensateScale

/-! ## §1. One full twist supplies one power -/

/-- Condensate minus vacuum: `Δ² - 1 = h g` in `H₂`, in coordinates `(0, h)`. -/
theorem full_twist_sub_one {R : Type*} [CommRing R] (h : R) :
    hecke2Mul h (0, 1) (0, 1) - (1, 0) = (0, h) := by
  rw [full_twist_coords]
  simp

/-- `Δ² - 1` acts on the eigenline `g + q⁻¹ = (qi, 1)` by `q² - 1`. -/
theorem full_twist_sub_one_eigen_plus {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    hecke2Mul (q - qi) (0, q - qi) (qi, 1) = ((q ^ 2 - 1) * qi, q ^ 2 - 1) := by
  simp only [hecke2Mul, Prod.mk.injEq]
  constructor
  · linear_combination (-q) * hq
  · linear_combination (-1 : R) * hq

/-- `Δ² - 1` acts on the eigenline `g - q = (-q, 1)` by `-q⁻² (q² - 1)`. -/
theorem full_twist_sub_one_eigen_minus {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    hecke2Mul (q - qi) (0, q - qi) (-q, 1) =
      (-(qi ^ 2 * (q ^ 2 - 1)) * (-q), -(qi ^ 2 * (q ^ 2 - 1))) := by
  simp only [hecke2Mul, Prod.mk.injEq]
  constructor
  · linear_combination (qi - q * (q * qi + 1)) * hq
  · linear_combination (q * qi) * hq

/-- `m` insertions of `Δ² - 1` act on the eigenline `(qi, 1)` by `(q² - 1)^m`. -/
theorem full_twist_sub_one_pow_eigen_plus {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1)
    (m : ℕ) :
    (fun x => hecke2Mul (q - qi) (0, q - qi) x)^[m] (qi, 1) =
      ((q ^ 2 - 1) ^ m * qi, (q ^ 2 - 1) ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih]
    have e := hecke2Mul_smul_right (q - qi) ((q ^ 2 - 1) ^ m) (0, q - qi) (qi, 1)
    simp only [mul_one] at e
    rw [e, full_twist_sub_one_eigen_plus q qi hq]
    simp only [Prod.mk.injEq]
    constructor <;> ring

/-! ## §2. No invariant defined at `q = 1` satisfies the premise with `k > 0` -/

/-- If a specialisation `φ` sends `q` to `1` and keeps `MZ` nonzero, the scale premise holds only
with exponent `0`. -/
theorem exponent_eq_zero_of_specialisation {R S : Type*} [CommRing R] [CommRing S]
    (φ : R →+* S) (q MZ MR : R) (k : ℕ) (hq : φ q = 1) (hZ : φ MZ ≠ 0)
    [hP : MajoranaCondensateScalePremise R q MZ MR k] : k = 0 := by
  by_contra hk
  apply hZ
  rw [← hP.scale_lock, map_mul, map_pow, map_sub, map_pow, hq, map_one, one_pow, sub_self,
    zero_pow hk, mul_zero]

/-- The ring relations do not fix the exponent. If `q² - 1` and `MZ` are invertible, every `k` has
a heavy mass and a light mass satisfying the scale relation and the seesaw relation. If `q` is sent
to `1` and `MZ` stays nonzero, only `k = 0` satisfies the scale relation. -/
theorem majorana_exponent_free {R : Type*} [CommRing R] (q MZ mD : R) :
    (∀ ri MZi : R, (q ^ 2 - 1) * ri = 1 → MZ * MZi = 1 → ∀ k : ℕ, ∃ MR mν : R,
      MR * (q ^ 2 - 1) ^ k = MZ ∧ MR * mν = mD ^ 2) ∧
    (∀ {S : Type*} [CommRing S] (φ : R →+* S) (MR : R) (k : ℕ), φ q = 1 → φ MZ ≠ 0 →
      MR * (q ^ 2 - 1) ^ k = MZ → k = 0) := by
  refine ⟨fun ri MZi hr hZ k => ?_, fun {S} _ φ MR k hq hZ h => ?_⟩
  · obtain ⟨h1, h2⟩ := seesaw_scale_exponent_free q ri MZ MZi mD hr hZ k
    exact ⟨_, _, h1.scale_lock, h2⟩
  · have : MajoranaCondensateScalePremise R q MZ MR k := ⟨h⟩
    exact exponent_eq_zero_of_specialisation φ q MZ MR k hq hZ

end QOU.StandardModel.MajoranaExponentOrder
