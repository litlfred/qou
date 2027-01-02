import QOU.Core.FourOneShapeDilogJet
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.Degree.Lemmas

/-!
# The quantum-dilogarithm jet at the 5₂ shape: plastic exceptional units, no denominators, folding

The 4₁ file `QOU.Core.FourOneShapeDilogJet` shows that every higher-order coefficient of the
per-tetrahedron Faddeev jet at the 4₁ shape `ζ₆` is a closed form in `ℤ[ζ₆]`, because `1 − ζ₆` is a
unit. This file does the same for `5₂`, where the shape field is **cubic** (discriminant `−23`).

**The caveat dissolves.** One might expect `1 − z` to fail to be a unit in a cubic field. It does
not fail at any of the five arguments of Ohtsuki's potential. Put `t = y₀ − 1`, where `y₀` is
Ohtsuki's shape, `(y₀ − 1)³ = y₀`. Then

  `t³ = t + 1`,

the minimal polynomial of the **plastic number**, and Ohtsuki's five dilogarithm arguments
`xy, 1/(xy), y, 1/y, 1/x` (with `x = 1 − 1/y`) are exactly

  `t, t⁻¹, t³, t⁻³, t²`  (`ohtsuki_args_*`),

and every one of them, *and one minus every one of them*, is `±` a power of `t`
(`oneSub_t … oneSub_tSq`):

  `1 − t = −t⁻⁴`, `1 − t⁻¹ = t⁻⁵`, `1 − t³ = −t`, `1 − t⁻³ = t⁻²`, `1 − t² = −t⁻¹`.

These are **exceptional units** (solutions of the unit equation `u + v = 1`) of `ℤ[t]`. So
`Li_{−m}(z) = P_m(z)/(1 − z)^{m+1}` has **no denominator** at any slot (`negPolylogUnit_spec`):
every coefficient lies in `ℤ[t]`, and the explicit values for `m ≤ 8` are below (`liT_*` …).

**Folding = inversion parity.** The slot pairs `(t, t⁻¹)` and `(t³, t⁻³)` are inversion pairs,
the 5₂ analogue of the folded pair of 4₁ tetrahedra. For `m ≥ 1`,
`Li_{−m}(z⁻¹) = (−1)^{m+1} Li_{−m}(z)` for **every** `m` (`negPolylogUnit_inv`, from the Eulerian
palindromy `reflect_eq`; explicit instances `liTInv_parity_*` for `m ≤ 8`). Ohtsuki's potential enters the
pairs with signs `(+, +)` and `(+, −)`, so

* at **even** `m ≥ 2` (the indices `m = 2n − 2` of the Faddeev orders `ħ^{2n−1}`, `n ≥ 2`) the pair
  `(t, t⁻¹)` **cancels exactly** and the pair `(t³, t⁻³)` doubles:
  `jet_m = 2·Li_{−m}(t³) − Li_{−m}(t²)` (`ohtsukiJet_even`, all even `m ≥ 2`);
* at **odd** `m` the roles swap: `jet_m = 2·Li_{−m}(t) − Li_{−m}(t²)` (`ohtsukiJet_odd`, all odd `m`).

**The Hessian prime.** The only other denominator in Ohtsuki's `κ_i` is the Hessian factor
`2y₀ + 1 = 2t + 3`, of norm `23` (`hessian_norm`): `(2t + 3)(4t² − 6t + 5) = 23`. It is the
ramified prime above the discriminant `−23`, and it accounts for the `23²` in
`κ₁ = (1650y₀² − 3498y₀ + 2197)/12696 + 1`, `12696 = 24·23²`.

## What is and is not claimed

Everything in this file is algebra over an arbitrary commutative ring with `t³ = t + 1`: no `ℝ`,
no limit, no `ε–δ`, no measured value. The Faddeev expansion
`log Φ ~ Σ_n ħ^{2n−1}·B_{2n}(1/2)/(2n)!·Li_{2−2n}(z)` is **cited** (Andersen–Kashaev,
Garoufalidis–Kashaev), not formalised. The *five-slot jet* `ohtsukiJet m` is the vertex part of
the jet of Ohtsuki's potential: it is **not** claimed to equal Ohtsuki's `κ_i`, which also carry
the Gaussian (Hessian) Feynman contributions. What the file pins down is the arithmetic of the
vertex part: it lies in `ℤ[t]`, and folding kills one pair at every order. The analytic input
`OhtsukiAsymptotic` (`QOU/Transcendental/MassTheory/FiveTwoOhtsukiBridge.lean`) is unchanged.

Numerical cross-checks (evidence, not proof): `computations/probes/five_two_exact_jet/`.

-- Ref: [ohtsuki2016] T. Ohtsuki, On the asymptotic expansion of the Kashaev invariant of the 5₂ knot, Quantum Topol. 7 (2016), doi:10.4171/QT/83.
-- Ref: [andersen-kashaev2014] J. E. Andersen, R. Kashaev, A TQFT from quantum Teichmüller theory, arXiv:1109.6295.
-- Ref: [garoufalidis-kashaev2021] S. Garoufalidis, R. Kashaev, Resurgence of Faddeev's quantum dilogarithm, arXiv:2008.12465.
-/

namespace QOU.Core.FiveTwoShapeDilogJet

open Polynomial QOU.Core.FourOneShapeDilogJet

/-! ## `Li_{−m}` at any argument with `1 − z` a unit -/

section Generic

variable {R : Type*} [CommRing R]

/-- `Li_{−m}(z)` when `u` inverts `1 − z`: the numerator `P_m(z)` times `u^{m+1}`. -/
noncomputable def negPolylogUnit (m : ℕ) (z u : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) z * u ^ (m + 1)

/-- **No denominators.** If `(1 − z)·u = 1` then `(1 − z)^{m+1}·Li_{−m}(z) = P_m(z)`. -/
theorem negPolylogUnit_spec {z u : R} (h : (1 - z) * u = 1) (m : ℕ) :
    (1 - z) ^ (m + 1) * negPolylogUnit m z u = (negPolylogNum m).eval₂ (Int.castRingHom R) z := by
  unfold negPolylogUnit
  rw [mul_comm, mul_assoc, ← mul_pow, mul_comm u, h, one_pow, mul_one]

/-- The value does not depend on which inverse is used (inverses are unique). -/
theorem negPolylogUnit_unique {z u u' : R} (h : (1 - z) * u = 1) (h' : (1 - z) * u' = 1)
    (m : ℕ) : negPolylogUnit m z u = negPolylogUnit m z u' := by
  have : u = u' := by
    calc u = u * ((1 - z) * u') := by rw [h', mul_one]
      _ = ((1 - z) * u) * u' := by ring
      _ = u' := by rw [h, one_mul]
  rw [this]

end Generic

/-! ## Eulerian palindromy, for every `m`

`P_{m+1}`'s coefficients satisfy `p_{m+1}(k+1) = (k+1)·p_m(k+1) + (m+1−k)·p_m(k)`
(`coeff_succ_succ`), `P_m` has degree `≤ m + 1`, and for `m ≥ 1` the coefficients are symmetric,
`p_m(m+1−i) = p_m(i)` (`coeff_symm`). So `X^{m+1}·P_m(1/X) = P_m(X)` (`reflect_eq`), which is the
inversion relation `Li_{−m}(1/z) = (−1)^{m+1} Li_{−m}(z)` at every order. -/

section Palindromy

theorem coeff_succ_zero (m : ℕ) : (negPolylogNum (m + 1)).coeff 0 = 0 := by
  rw [negPolylogNum, coeff_X_mul_zero]

theorem coeff_succ_succ (m k : ℕ) : (negPolylogNum (m + 1)).coeff (k + 1)
    = (k + 1 : ℤ) * (negPolylogNum m).coeff (k + 1) + ((m : ℤ) + 1 - k) * (negPolylogNum m).coeff k := by
  rw [negPolylogNum, coeff_X_mul, sub_mul, one_mul, add_mul, coeff_add, coeff_sub, coeff_derivative]
  rcases k with _ | k
  · simp [mul_comm]
  · rw [coeff_X_mul, coeff_derivative, ← Polynomial.C_eq_natCast, coeff_C_mul]
    push_cast; ring

/-- `P_m` has degree at most `m + 1`. -/
theorem coeff_eq_zero_of_lt : ∀ (m i : ℕ), m + 1 < i → (negPolylogNum m).coeff i = 0
  | 0, i, h => by
    rw [negPolylogNum_zero, coeff_X]; exact if_neg (by omega)
  | m + 1, i, h => by
    obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    rw [coeff_succ_succ, coeff_eq_zero_of_lt m (k + 1) (by omega),
      coeff_eq_zero_of_lt m k (by omega)]
    ring

/-- **Eulerian palindromy.** For `m ≥ 1`, `p_m(m + 1 − i) = p_m(i)` for `i ≤ m + 1`. -/
theorem coeff_symm : ∀ (m : ℕ), 1 ≤ m → ∀ i, i ≤ m + 1 →
    (negPolylogNum m).coeff (m + 1 - i) = (negPolylogNum m).coeff i
  | 0, h, _, _ => absurd h (by norm_num)
  | 1, _, i, hi => by
    rw [negPolylogNum_one]
    rcases i with _ | _ | _ | i
    · simp [coeff_X]
    · simp [coeff_X]
    · simp [coeff_X]
    · omega
  | m + 2, _, i, hi => by
    have S := coeff_symm (m + 1) (by omega)
    have V := coeff_eq_zero_of_lt (m + 1)
    have R := coeff_succ_succ (m + 1)
    have R0 := coeff_succ_zero (m + 1)
    have top : (negPolylogNum (m + 2)).coeff (m + 2 + 1) = 0 := by
      rw [R (m + 2), V (m + 2 + 1) (by omega)]; push_cast; ring
    rcases i with _ | k
    · rw [Nat.sub_zero, top, R0]
    · rcases Nat.lt_or_ge k (m + 2) with hk | hk
      · obtain ⟨j, hjk⟩ : ∃ j, j + k = m + 1 := ⟨m + 1 - k, by omega⟩
        rw [show m + 2 + 1 - (k + 1) = j + 1 by omega, R j, R k]
        have h1 := S k (by omega)
        have h2 := S (k + 1) (by omega)
        rw [show m + 1 + 1 - k = j + 1 by omega] at h1
        rw [show m + 1 + 1 - (k + 1) = j by omega] at h2
        rw [h1, h2]
        have hz : (j : ℤ) + k = m + 1 := by exact_mod_cast hjk
        push_cast
        linear_combination ((negPolylogNum (m + 1)).coeff k - (negPolylogNum (m + 1)).coeff (k + 1)) * hz
      · have hk' : k = m + 2 := by omega
        subst hk'
        rw [show m + 2 + 1 - (m + 2 + 1) = 0 by omega, R0, top]

theorem reflect_eq (m : ℕ) (hm : 1 ≤ m) : reflect (m + 1) (negPolylogNum m) = negPolylogNum m := by
  ext i
  rw [coeff_reflect]
  rcases Nat.lt_or_ge (m + 1) i with h | h
  · rw [revAt_eq_self_of_lt h]
  · rw [revAt_le h, coeff_symm m hm i h]

theorem natDegree_le (m : ℕ) : (negPolylogNum m).natDegree ≤ m + 1 :=
  natDegree_le_iff_coeff_eq_zero.mpr fun i hi => coeff_eq_zero_of_lt m i (by exact_mod_cast hi)

/-- **Palindromy, evaluated.** If `z·w = 1` then `z^{m+1}·P_m(w) = P_m(z)` for `m ≥ 1`. -/
theorem eval_inv_mul_pow {R : Type*} [CommRing R] {z w : R} (hzw : z * w = 1) (m : ℕ) (hm : 1 ≤ m) :
    (negPolylogNum m).eval₂ (Int.castRingHom R) w * z ^ (m + 1)
      = (negPolylogNum m).eval₂ (Int.castRingHom R) z := by
  letI : Invertible z := ⟨w, by rw [mul_comm]; exact hzw, hzw⟩
  have hw : w = ⅟z := rfl
  have := eval₂_reflect_mul_pow (Int.castRingHom R) z (m + 1) (negPolylogNum m) (natDegree_le m)
  rw [reflect_eq m hm, ← hw] at this
  exact this

end Palindromy

section GenericInv

variable {R : Type*} [CommRing R]

/-- **Inversion parity at every order.** If `z·w = 1` and both `1 − z`, `1 − w` are units, then
`Li_{−m}(w) = (−1)^{m+1}·Li_{−m}(z)` for every `m ≥ 1` (from `eval_inv_mul_pow`). -/
theorem negPolylogUnit_inv {z w u u' : R} (hzw : z * w = 1) (hu : (1 - z) * u = 1)
    (hu' : (1 - w) * u' = 1) (m : ℕ) (hm : 1 ≤ m) :
    negPolylogUnit m w u' = (-1) ^ (m + 1) * negPolylogUnit m z u := by
  have hu'' : (1 - w) * (-z * u) = 1 := by linear_combination hu + u * hzw
  rw [negPolylogUnit_unique hu' hu'' m]
  unfold negPolylogUnit
  rw [← eval_inv_mul_pow hzw m hm]
  ring

end GenericInv

/-! ## The plastic unit and Ohtsuki's five arguments -/

section Plastic

variable {R : Type*} [CommRing R] {t : R} (ht : t ^ 3 - t - 1 = 0)
include ht

/-- `t` is a unit: `t⁻¹ = t² − 1`. -/
theorem t_mul_inv : t * (t ^ 2 - 1) = 1 := by linear_combination ht

/-- `t³ = t + 1`. -/
theorem t_cube : t ^ 3 = t + 1 := by linear_combination ht

/-- `t⁻³ = t² − t`. -/
theorem tCube_mul_inv : (t + 1) * (t ^ 2 - t) = 1 := by linear_combination ht

/-! ### The exceptional units: `1 − z = ±tᵏ` at every slot -/

theorem oneSub_t : (1 - t) * t ^ 4 = -1 := by linear_combination (-t ^ 2 + t - 1) * ht
theorem oneSub_tInv : (1 - (t ^ 2 - 1)) * t ^ 5 = 1 := by
  linear_combination (-t ^ 4 + t ^ 2 - t + 1) * ht
omit ht in
theorem oneSub_tCube : 1 - (t + 1) = -t := by ring
theorem oneSub_tCubeInv : (1 - (t ^ 2 - t)) * t ^ 2 = 1 := by linear_combination (-t + 1) * ht
theorem oneSub_tSq : (1 - t ^ 2) * t = -1 := by linear_combination -ht

/-! ### The five inverses of `1 − z`, as elements of `ℤ[t]` -/

theorem unit_t : (1 - t) * (-t ^ 2 - t) = 1 := by linear_combination ht
theorem unit_tInv : (1 - (t ^ 2 - 1)) * (t ^ 2 + t + 1) = 1 := by linear_combination (-t - 1) * ht
theorem unit_tCube : (1 - (t + 1)) * (1 - t ^ 2) = 1 := by linear_combination ht
theorem unit_tCubeInv : (1 - (t ^ 2 - t)) * t ^ 2 = 1 := oneSub_tCubeInv ht
theorem unit_tSq : (1 - t ^ 2) * (-t) = 1 := by linear_combination ht

/-- **The Hessian prime.** `2y₀ + 1 = 2t + 3` has norm `23`. -/
theorem hessian_norm : (2 * t + 3) * (4 * t ^ 2 - 6 * t + 5) = 23 := by
  linear_combination 8 * ht

end Plastic

/-! ## Ohtsuki's arguments are the plastic slots

Over any commutative ring `R`, with `y` a root of Ohtsuki's cubic `y³ − 3y² + 2y − 1` and
`t = y − 1`: `t` is plastic, `y` is automatically a unit with inverse `yInv = t² − t`, and with
`x = 1 − yInv`, we have `xy = t`, `(xy)⁻¹ = t² − 1`, `y = t + 1`, `y⁻¹ = t² − t`, `x⁻¹ = t²`. -/

section Ohtsuki

variable {R : Type*} [CommRing R] {y : R} (hy : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0)
include hy

theorem ohtsuki_ne_zero [Nontrivial R] : y ≠ 0 := by
  rintro rfl
  have h1 : (-1 : R) = 0 := by simpa using hy
  exact one_ne_zero (neg_eq_zero.mp h1)

theorem ohtsuki_plastic : (y - 1) ^ 3 - (y - 1) - 1 = 0 := by linear_combination hy

/-- Explicit inverse `y⁻¹ = (y - 1)² - (y - 1)` of a root of Ohtsuki's cubic. -/
theorem ohtsuki_y_mul_inv : y * ((y - 1) ^ 2 - (y - 1)) = 1 := by
  have := tCube_mul_inv (ohtsuki_plastic hy)
  simpa using this

/-- The unit `y : Rˣ` witnessing invertibility of any root of Ohtsuki's cubic over `[CommRing R]`. -/
def ohtsukiUnit : Rˣ :=
  ⟨y, (y - 1) ^ 2 - (y - 1), ohtsuki_y_mul_inv hy, by rw [mul_comm]; exact ohtsuki_y_mul_inv hy⟩

theorem ohtsuki_args_xy : (1 - ((ohtsukiUnit hy)⁻¹ : Rˣ)) * y = y - 1 := by
  change (1 - ((y - 1) ^ 2 - (y - 1))) * y = y - 1
  linear_combination -hy

theorem ohtsuki_args_xy_inv :
    ((1 - ((ohtsukiUnit hy)⁻¹ : Rˣ)) * y) * ((y - 1) ^ 2 - 1) = 1 := by
  rw [ohtsuki_args_xy hy]
  exact t_mul_inv (ohtsuki_plastic hy)

theorem ohtsuki_args_y_inv : (((ohtsukiUnit hy)⁻¹ : Rˣ) : R) = (y - 1) ^ 2 - (y - 1) := rfl

theorem ohtsuki_args_x_inv : (1 - ((ohtsukiUnit hy)⁻¹ : Rˣ)) * (y - 1) ^ 2 = 1 := by
  change (1 - ((y - 1) ^ 2 - (y - 1))) * (y - 1) ^ 2 = 1
  linear_combination (-(y - 1) + 1) * hy

end Ohtsuki

/-! ## The five slots and their explicit `Li_{−m}` values (`m ≤ 8`) -/

section Slots

variable {R : Type*} [CommRing R]

/-- `Li_{−m}(t)`. -/
noncomputable def liT (m : ℕ) (t : R) : R := negPolylogUnit m t (-t ^ 2 - t)
/-- `Li_{−m}(t⁻¹)`, `t⁻¹ = t² − 1`. -/
noncomputable def liTInv (m : ℕ) (t : R) : R := negPolylogUnit m (t ^ 2 - 1) (t ^ 2 + t + 1)
/-- `Li_{−m}(t³)`, `t³ = t + 1`. -/
noncomputable def liTCube (m : ℕ) (t : R) : R := negPolylogUnit m (t + 1) (1 - t ^ 2)
/-- `Li_{−m}(t⁻³)`, `t⁻³ = t² − t`. -/
noncomputable def liTCubeInv (m : ℕ) (t : R) : R := negPolylogUnit m (t ^ 2 - t) (t ^ 2)
/-- `Li_{−m}(t²)`. -/
noncomputable def liTSq (m : ℕ) (t : R) : R := negPolylogUnit m (t ^ 2) (-t)

/-- The five-slot jet of Ohtsuki's potential at index `m`, with the potential's signs
`Li(xy) + Li(1/(xy)) + Li(y) − Li(1/y) − Li(1/x)`. -/
noncomputable def ohtsukiJet (m : ℕ) (t : R) : R :=
  liT m t + liTInv m t + liTCube m t - liTCubeInv m t - liTSq m t

variable {t : R} (ht : t ^ 3 - t - 1 = 0)
include ht

theorem liT_zero : liT 0 t = -t ^ 2 - t - 1 := by
  simp [liT, negPolylogUnit, negPolylogNum_zero]
  linear_combination (-1) * ht

theorem liT_one : liT 1 t = 3 * t ^ 2 + 4 * t + 2 := by
  simp [liT, negPolylogUnit, negPolylogNum_one]
  linear_combination (t ^ 2 + 2 * t + 2) * ht

theorem liT_two : liT 2 t = -21 * t ^ 2 - 28 * t - 16 := by
  simp [liT, negPolylogUnit, negPolylogNum_two]
  linear_combination (-t ^ 5 - 4 * t ^ 4 - 7 * t ^ 3 - 9 * t ^ 2 - 12 * t - 16) * ht

theorem liT_three : liT 3 t = 225 * t ^ 2 + 298 * t + 170 := by
  simp [liT, negPolylogUnit, negPolylogNum_three]
  linear_combination (t ^ 8 + 8 * t ^ 7 + 24 * t ^ 6 + 41 * t ^ 5 + 55 * t ^ 4 + 73 * t ^ 3 + 97 * t ^ 2 + 128 * t + 170) * ht

theorem liT_four : liT 4 t = -3201 * t ^ 2 - 4240 * t - 2416 := by
  simp [liT, negPolylogUnit, negPolylogNum_four]
  linear_combination (-t ^ 11 - 16 * t ^ 10 - 77 * t ^ 9 - 193 * t ^ 8 - 323 * t ^ 7 - 446 * t ^ 6 - 592 * t ^ 5 - 785 * t ^ 4 - 1039 * t ^ 3 - 1377 * t ^ 2 - 1824 * t - 2416) * ht

theorem liT_five : liT 5 t = 56913 * t ^ 2 + 75394 * t + 42962 := by
  simp [liT, negPolylogUnit, negPolylogNum_five]
  linear_combination (t ^ 14 + 32 * t ^ 13 + 238 * t ^ 12 + 865 * t ^ 11 + 1952 * t ^ 10 + 3215 * t ^ 9 + 4499 * t ^ 8 + 5999 * t ^ 7 + 7951 * t ^ 6 + 10530 * t ^ 5 + 13951 * t ^ 4 + 18481 * t ^ 3 + 24481 * t ^ 2 + 32432 * t + 42962) * ht

theorem liT_six : liT 6 t = -1214361 * t ^ 2 - 1608688 * t - 916696 := by
  simp [liT, negPolylogUnit, negPolylogNum_six]
  linear_combination (-t ^ 17 - 64 * t ^ 16 - 723 * t ^ 15 - 3713 * t ^ 14 - 11330 * t ^ 13 - 23764 * t ^ 12 - 38591 * t ^ 11 - 54422 * t ^ 10 - 72898 * t ^ 9 - 96661 * t ^ 8 - 128042 * t ^ 7 - 169623 * t ^ 6 - 224704 * t ^ 5 - 297665 * t ^ 4 - 394327 * t ^ 3 - 522369 * t ^ 2 - 691992 * t - 916696) * ht

theorem liT_seven : liT 7 t = 30229545 * t ^ 2 + 40045618 * t + 22819610 := by
  simp [liT, negPolylogUnit, negPolylogNum_seven]
  linear_combination (t ^ 20 + 128 * t ^ 19 + 2180 * t ^ 18 + 15489 * t ^ 17 + 62965 * t ^ 16 + 170117 * t ^ 15 + 338177 * t ^ 14 + 542330 * t ^ 13 + 768017 * t ^ 12 + 1032955 * t ^ 11 + 1371004 * t ^ 10 + 1816332 * t ^ 9 + 2406138 * t ^ 8 + 3187464 * t ^ 7 + 4222471 * t ^ 6 + 5593602 * t ^ 5 + 7409935 * t ^ 4 + 9816073 * t ^ 3 + 13003537 * t ^ 2 + 17226008 * t + 22819610) * ht

theorem liT_eight : liT 8 t = -860016801 * t ^ 2 - 1139279680 * t - 649207456 := by
  simp [liT, negPolylogUnit, negPolylogNum_eight]
  linear_combination (-t ^ 23 - 256 * t ^ 22 - 6553 * t ^ 21 - 63489 * t ^ 20 - 338421 * t ^ 19 - 1169050 * t ^ 18 - 2887198 * t ^ 17 - 5505935 * t ^ 16 - 8731262 * t ^ 15 - 12391597 * t ^ 14 - 16722485 * t ^ 13 - 22221867 * t ^ 12 - 29445694 * t ^ 11 - 39007584 * t ^ 10 - 51674113 * t ^ 9 - 68453534 * t ^ 8 - 90681698 * t ^ 7 - 120127647 * t ^ 6 - 159135232 * t ^ 5 - 210809345 * t ^ 4 - 279262879 * t ^ 3 - 369944577 * t ^ 2 - 490072224 * t - 649207456) * ht

theorem liTInv_zero : liTInv 0 t = t ^ 2 + t := by
  simp [liTInv, negPolylogUnit, negPolylogNum_zero]
  linear_combination (t + 1) * ht

theorem liTInv_one : liTInv 1 t = 3 * t ^ 2 + 4 * t + 2 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_one]
  linear_combination (t ^ 3 + 2 * t ^ 2 + 3 * t + 3) * ht

theorem liTInv_two : liTInv 2 t = 21 * t ^ 2 + 28 * t + 16 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_two]
  linear_combination (t ^ 7 + 3 * t ^ 6 + 6 * t ^ 5 + 8 * t ^ 4 + 9 * t ^ 3 + 10 * t ^ 2 + 12 * t + 16) * ht

theorem liTInv_three : liTInv 3 t = 225 * t ^ 2 + 298 * t + 170 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_three]
  linear_combination (t ^ 11 + 4 * t ^ 10 + 12 * t ^ 9 + 25 * t ^ 8 + 41 * t ^ 7 + 53 * t ^ 6 + 57 * t ^ 5 + 58 * t ^ 4 + 65 * t ^ 3 + 87 * t ^ 2 + 122 * t + 168) * ht

theorem liTInv_four : liTInv 4 t = 3201 * t ^ 2 + 4240 * t + 2416 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_four]
  linear_combination (t ^ 15 + 5 * t ^ 14 + 23 * t ^ 13 + 71 * t ^ 12 + 162 * t ^ 11 + 275 * t ^ 10 + 361 * t ^ 9 + 384 * t ^ 8 + 366 * t ^ 7 + 384 * t ^ 6 + 496 * t ^ 5 + 713 * t ^ 4 + 1007 * t ^ 3 + 1369 * t ^ 2 + 1824 * t + 2416) * ht

theorem liTInv_five : liTInv 5 t = 56913 * t ^ 2 + 75394 * t + 42962 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_five]
  linear_combination (t ^ 19 + 6 * t ^ 18 + 43 * t ^ 17 + 183 * t ^ 16 + 552 * t ^ 15 + 1234 * t ^ 14 + 2152 * t ^ 13 + 3002 * t ^ 12 + 3419 * t ^ 11 + 3310 * t ^ 10 + 3036 * t ^ 9 + 3285 * t ^ 8 + 4586 * t ^ 7 + 7019 * t ^ 6 + 10292 * t ^ 5 + 14169 * t ^ 4 + 18801 * t ^ 3 + 24689 * t ^ 2 + 32512 * t + 42978) * ht

theorem liTInv_six : liTInv 6 t = 1214361 * t ^ 2 + 1608688 * t + 916696 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_six]
  linear_combination (t ^ 23 + 7 * t ^ 22 + 80 * t ^ 21 + 442 * t ^ 20 + 1708 * t ^ 19 + 4939 * t ^ 18 + 11258 * t ^ 17 + 20578 * t ^ 16 + 30353 * t ^ 15 + 36101 * t ^ 14 + 34695 * t ^ 13 + 28441 * t ^ 12 + 25247 * t ^ 11 + 33730 * t ^ 10 + 56937 * t ^ 9 + 91270 * t ^ 8 + 131402 * t ^ 7 + 176099 * t ^ 6 + 229872 * t ^ 5 + 300249 * t ^ 4 + 395143 * t ^ 3 + 522505 * t ^ 2 + 691992 * t + 916696) * ht

theorem liTInv_seven : liTInv 7 t = 30229545 * t ^ 2 + 40045618 * t + 22819610 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_seven]
  linear_combination (t ^ 27 + 8 * t ^ 26 + 150 * t ^ 25 + 1025 * t ^ 24 + 4984 * t ^ 23 + 18271 * t ^ 22 + 52789 * t ^ 21 + 122135 * t ^ 20 + 228839 * t ^ 19 + 348604 * t ^ 18 + 430197 * t ^ 17 + 425891 * t ^ 16 + 338383 * t ^ 15 + 244368 * t ^ 14 + 260422 * t ^ 13 + 470119 * t ^ 12 + 871011 * t ^ 11 + 1390309 * t ^ 10 + 1956463 * t ^ 9 + 2565128 * t ^ 8 + 3292392 * t ^ 7 + 4258055 * t ^ 6 + 5585042 * t ^ 5 + 7389167 * t ^ 4 + 9800841 * t ^ 3 + 12996737 * t ^ 2 + 17224104 * t + 22819338) * ht

theorem liTInv_eight : liTInv 8 t = 860016801 * t ^ 2 + 1139279680 * t + 649207456 := by
  simp [liTInv, negPolylogUnit, negPolylogNum_eight]
  linear_combination (t ^ 31 + 9 * t ^ 30 + 285 * t ^ 29 + 2317 * t ^ 28 + 14055 * t ^ 27 + 64096 * t ^ 26 + 228504 * t ^ 25 + 650533 * t ^ 24 + 1507985 * t ^ 23 + 2877824 * t ^ 22 + 4532070 * t ^ 21 + 5841534 * t ^ 20 + 6020397 * t ^ 19 + 4744374 * t ^ 18 + 2741447 * t ^ 17 + 1740989 * t ^ 16 + 3536828 * t ^ 15 + 8769905 * t ^ 14 + 16487453 * t ^ 13 + 24981748 * t ^ 12 + 33263421 * t ^ 11 + 41936497 * t ^ 10 + 52885633 * t ^ 9 + 68292126 * t ^ 8 + 89972194 * t ^ 7 + 119495839 * t ^ 6 + 158786048 * t ^ 5 + 210678401 * t ^ 4 + 279231135 * t ^ 3 + 369940609 * t ^ 2 + 490072224 * t + 649207456) * ht

theorem liTCube_zero : liTCube 0 t = -t ^ 2 := by
  simp [liTCube, negPolylogUnit, negPolylogNum_zero]
  linear_combination (-1) * ht

theorem liTCube_one : liTCube 1 t = t := by
  simp [liTCube, negPolylogUnit, negPolylogNum_one]
  linear_combination (t ^ 2 + t - 1) * ht

theorem liTCube_two : liTCube 2 t = -t - 2 := by
  simp [liTCube, negPolylogUnit, negPolylogNum_two]
  linear_combination (-t ^ 5 - 3 * t ^ 4 + 5 * t ^ 2 - 4) * ht

theorem liTCube_three : liTCube 3 t = 6 * t ^ 2 + t := by
  simp [liTCube, negPolylogUnit, negPolylogNum_three]
  linear_combination (t ^ 8 + 7 * t ^ 7 + 9 * t ^ 6 - 14 * t ^ 5 - 26 * t ^ 4 + 13 * t ^ 3 + 28 * t ^ 2 - 5 * t - 6) * ht

theorem liTCube_four : liTCube 4 t = -12 * t ^ 2 - 25 * t - 2 := by
  simp [liTCube, negPolylogUnit, negPolylogNum_four]
  linear_combination (-t ^ 11 - 15 * t ^ 10 - 46 * t ^ 9 - t ^ 8 + 155 * t ^ 7 + 103 * t ^ 6 - 216 * t ^ 5 - 192 * t ^ 4 + 142 * t ^ 3 + 117 * t ^ 2 - 59 * t - 26) * ht

theorem liTCube_five : liTCube 5 t = 30 * t ^ 2 + 121 * t + 120 := by
  simp [liTCube, negPolylogUnit, negPolylogNum_five]
  linear_combination (t ^ 14 + 31 * t ^ 13 + 175 * t ^ 12 + 236 * t ^ 11 - 499 * t ^ 10 - 1344 * t ^ 9 + 257 * t ^ 8 + 2667 * t ^ 7 + 728 * t ^ 6 - 2611 * t ^ 5 - 1111 * t ^ 4 + 1381 * t ^ 3 + 599 * t ^ 2 - 239 * t) * ht

theorem liTCube_six : liTCube 6 t = -780 * t ^ 2 - 481 * t - 362 := by
  simp [liTCube, negPolylogUnit, negPolylogNum_six]
  linear_combination (-t ^ 17 - 63 * t ^ 16 - 596 * t ^ 15 - 1723 * t ^ 14 + 174 * t ^ 13 + 8538 * t ^ 12 + 8644 * t ^ 11 - 15543 * t ^ 10 - 27303 * t ^ 9 + 11476 * t ^ 8 + 38585 * t ^ 7 + 196 * t ^ 6 - 29704 * t ^ 5 - 5760 * t ^ 4 + 11639 * t ^ 3 + 2819 * t ^ 2 - 1919 * t - 1082) * ht

theorem liTCube_seven : liTCube 7 t = 5166 * t ^ 2 + 6721 * t + 1680 := by
  simp [liTCube, negPolylogUnit, negPolylogNum_seven]
  linear_combination (t ^ 20 + 127 * t ^ 19 + 1925 * t ^ 18 + 9318 * t ^ 17 + 11824 * t ^ 16 - 34929 * t ^ 15 - 106258 * t ^ 14 + 5231 * t ^ 13 + 295011 * t ^ 12 + 189767 * t ^ 11 - 411294 * t ^ 10 - 454314 * t ^ 9 + 305349 * t ^ 8 + 518572 * t ^ 7 - 94877 * t ^ 6 - 326047 * t ^ 5 - 15120 * t ^ 4 + 109075 * t ^ 3 + 23645 * t ^ 2 - 10079 * t - 3360) * ht

theorem liTCube_eight : liTCube 8 t = -30492 * t ^ 2 - 66025 * t - 45362 := by
  simp [liTCube, negPolylogUnit, negPolylogNum_eight]
  linear_combination (-t ^ 23 - 255 * t ^ 22 - 6042 * t ^ 21 - 44581 * t ^ 20 - 118707 * t ^ 19 + 42257 * t ^ 18 + 787772 * t ^ 17 + 942890 * t ^ 16 - 1714121 * t ^ 15 - 4183148 * t ^ 14 + 867651 * t ^ 13 + 8400581 * t ^ 12 + 2917135 * t ^ 11 - 9645628 * t ^ 10 - 6696384 * t ^ 9 + 6510687 * t ^ 8 + 6694883 * t ^ 7 - 2319912 * t ^ 6 - 3704655 * t ^ 5 + 145406 * t ^ 4 + 1068227 * t ^ 3 + 161531 * t ^ 2 - 161783 * t - 85682) * ht

theorem liTCubeInv_zero : liTCubeInv 0 t = t ^ 2 - 1 := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_zero]
  linear_combination (t - 1) * ht

theorem liTCubeInv_one : liTCubeInv 1 t = t := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_one]
  linear_combination (t ^ 3 - t ^ 2 + t) * ht

theorem liTCubeInv_two : liTCubeInv 2 t = t + 2 := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_two]
  linear_combination (t ^ 7 - 2 * t ^ 6 + 3 * t ^ 5 - 2 * t ^ 4 + t ^ 3 + t ^ 2 - t + 2) * ht

theorem liTCubeInv_three : liTCubeInv 3 t = 6 * t ^ 2 + t := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_three]
  linear_combination (t ^ 11 - 3 * t ^ 10 + 8 * t ^ 9 - 11 * t ^ 8 + 10 * t ^ 7 - 4 * t ^ 6 - t ^ 5 + 6 * t ^ 4 - 5 * t ^ 3 + 5 * t ^ 2 + t) * ht

theorem liTCubeInv_four : liTCubeInv 4 t = 12 * t ^ 2 + 25 * t + 2 := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_four]
  linear_combination (t ^ 15 - 4 * t ^ 14 + 18 * t ^ 13 - 40 * t ^ 12 + 59 * t ^ 11 - 55 * t ^ 10 + 31 * t ^ 9 + 3 * t ^ 8 - 24 * t ^ 7 + 34 * t ^ 6 - 21 * t ^ 5 + 10 * t ^ 4 + 13 * t ^ 3 - 11 * t ^ 2 + 23 * t + 2) * ht

theorem liTCubeInv_five : liTCubeInv 5 t = 30 * t ^ 2 + 121 * t + 120 := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_five]
  linear_combination (t ^ 19 - 5 * t ^ 18 + 37 * t ^ 17 - 118 * t ^ 16 + 259 * t ^ 15 - 384 * t ^ 14 + 391 * t ^ 13 - 243 * t ^ 12 + 34 * t ^ 11 + 147 * t ^ 10 - 209 * t ^ 9 + 181 * t ^ 8 - 62 * t ^ 7 - 28 * t ^ 6 + 119 * t ^ 5 - 90 * t ^ 4 + 91 * t ^ 3 + 29 * t ^ 2 + t + 120) * ht

theorem liTCubeInv_six : liTCubeInv 6 t = 780 * t ^ 2 + 481 * t + 362 := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_six]
  linear_combination (t ^ 23 - 6 * t ^ 22 + 73 * t ^ 21 - 310 * t ^ 20 + 954 * t ^ 19 - 2021 * t ^ 18 + 3044 * t ^ 17 - 3238 * t ^ 16 + 2288 * t ^ 15 - 610 * t ^ 14 - 892 * t ^ 13 + 1677 * t ^ 12 - 1502 * t ^ 11 + 785 * t ^ 10 + 175 * t ^ 9 - 717 * t ^ 8 + 960 * t ^ 7 - 542 * t ^ 6 + 243 * t ^ 5 + 418 * t ^ 4 - 299 * t ^ 3 + 661 * t ^ 2 + 119 * t + 362) * ht

theorem liTCubeInv_seven : liTCubeInv 7 t = 5166 * t ^ 2 + 6721 * t + 1680 := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_seven]
  linear_combination (t ^ 27 - 7 * t ^ 26 + 142 * t ^ 25 - 761 * t ^ 24 + 3161 * t ^ 23 - 8995 * t ^ 22 + 18533 * t ^ 21 - 28129 * t ^ 20 + 31300 * t ^ 19 - 24024 * t ^ 18 + 9280 * t ^ 17 + 5845 * t ^ 16 - 14623 * t ^ 15 + 15124 * t ^ 14 - 8778 * t ^ 13 + 501 * t ^ 12 + 6346 * t ^ 11 - 8277 * t ^ 10 + 6847 * t ^ 9 - 1931 * t ^ 8 - 1430 * t ^ 7 + 4916 * t ^ 6 - 3361 * t ^ 5 + 3486 * t ^ 4 + 1555 * t ^ 3 + 125 * t ^ 2 + 5041 * t + 1680) * ht

theorem liTCubeInv_eight : liTCubeInv 8 t = 30492 * t ^ 2 + 66025 * t + 45362 := by
  simp [liTCubeInv, negPolylogUnit, negPolylogNum_eight]
  linear_combination (t ^ 31 - 8 * t ^ 30 + 276 * t ^ 29 - 1792 * t ^ 28 + 9818 * t ^ 27 - 35975 * t ^ 26 + 96713 * t ^ 25 - 195307 * t ^ 24 + 298672 * t ^ 23 - 343265 * t ^ 22 + 283760 * t ^ 21 - 135567 * t ^ 20 - 30760 * t ^ 19 + 143406 * t ^ 18 - 166079 * t ^ 17 + 112645 * t ^ 16 - 22673 * t ^ 15 - 53434 * t ^ 14 + 89972 * t ^ 13 - 76107 * t ^ 12 + 36538 * t ^ 11 + 13865 * t ^ 10 - 39569 * t ^ 9 + 50403 * t ^ 8 - 25704 * t ^ 7 + 10834 * t ^ 6 + 24699 * t ^ 5 - 14870 * t ^ 4 + 35533 * t ^ 3 + 9829 * t ^ 2 + 20663 * t + 45362) * ht

theorem liTSq_zero : liTSq 0 t = -t - 1 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_zero]
  linear_combination (-1) * ht

theorem liTSq_one : liTSq 1 t = t ^ 2 + t := by
  simp [liTSq, negPolylogUnit, negPolylogNum_one]
  linear_combination (t) * ht

theorem liTSq_two : liTSq 2 t = -3 * t ^ 2 - 3 * t - 2 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_two]
  linear_combination (-t ^ 4 - 2 * t ^ 2 - t - 2) * ht

theorem liTSq_three : liTSq 3 t = 13 * t ^ 2 + 19 * t + 12 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_three]
  linear_combination (t ^ 7 + 5 * t ^ 5 + t ^ 4 + 6 * t ^ 3 + 6 * t ^ 2 + 7 * t + 12) * ht

theorem liTSq_four : liTSq 4 t = -99 * t ^ 2 - 135 * t - 74 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_four]
  linear_combination (-t ^ 10 - 12 * t ^ 8 - t ^ 7 - 23 * t ^ 6 - 13 * t ^ 5 - 25 * t ^ 4 - 36 * t ^ 3 - 38 * t ^ 2 - 61 * t - 74) * ht

theorem liTSq_five : liTSq 5 t = 901 * t ^ 2 + 1171 * t + 660 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_five]
  linear_combination (t ^ 13 + 27 * t ^ 11 + t ^ 10 + 93 * t ^ 9 + 28 * t ^ 8 + 120 * t ^ 7 + 121 * t ^ 6 + 149 * t ^ 5 + 241 * t ^ 4 + 270 * t ^ 3 + 390 * t ^ 2 + 511 * t + 660) * ht

theorem liTSq_six : liTSq 6 t = -9483 * t ^ 2 - 12543 * t - 7202 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_six]
  linear_combination (-t ^ 16 - 58 * t ^ 14 - t ^ 13 - 360 * t ^ 12 - 59 * t ^ 11 - 663 * t ^ 10 - 419 * t ^ 9 - 779 * t ^ 8 - 1082 * t ^ 7 - 1199 * t ^ 6 - 1861 * t ^ 5 - 2281 * t ^ 4 - 3060 * t ^ 3 - 4142 * t ^ 2 - 5341 * t - 7202) * ht

theorem liTSq_seven : liTSq 7 t = 117853 * t ^ 2 + 156619 * t + 89292 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_seven]
  linear_combination (t ^ 19 + 121 * t ^ 17 + t ^ 16 + 1312 * t ^ 15 + 122 * t ^ 14 + 3729 * t ^ 13 + 1434 * t ^ 12 + 5042 * t ^ 11 + 5163 * t ^ 10 + 6596 * t ^ 9 + 10205 * t ^ 8 + 11760 * t ^ 7 + 16801 * t ^ 6 + 21965 * t ^ 5 + 28561 * t ^ 4 + 38766 * t ^ 3 + 50526 * t ^ 2 + 67327 * t + 89292) * ht

theorem liTSq_eight : liTSq 8 t = -1680339 * t ^ 2 - 2225415 * t - 1266554 := by
  simp [liTSq, negPolylogUnit, negPolylogNum_eight]
  linear_combination (-t ^ 22 - 248 * t ^ 20 - t ^ 19 - 4541 * t ^ 18 - 249 * t ^ 17 - 20161 * t ^ 16 - 4790 * t ^ 15 - 36029 * t ^ 14 - 24951 * t ^ 13 - 45112 * t ^ 12 - 60980 * t ^ 11 - 70310 * t ^ 10 - 106092 * t ^ 9 - 131291 * t ^ 8 - 176402 * t ^ 7 - 237383 * t ^ 6 - 307693 * t ^ 5 - 413785 * t ^ 4 - 545076 * t ^ 3 - 721478 * t ^ 2 - 958861 * t - 1266554) * ht

/-! ## Folding: inversion parity at the two slot pairs -/

theorem liTInv_parity_one : liTInv 1 t = liT 1 t := by
  rw [liTInv_one ht, liT_one ht]

theorem liTCubeInv_parity_one : liTCubeInv 1 t = liTCube 1 t := by
  rw [liTCubeInv_one ht, liTCube_one ht]

theorem liTInv_parity_two : liTInv 2 t = -liT 2 t := by
  rw [liTInv_two ht, liT_two ht]; ring

theorem liTCubeInv_parity_two : liTCubeInv 2 t = -liTCube 2 t := by
  rw [liTCubeInv_two ht, liTCube_two ht]; ring

theorem liTInv_parity_three : liTInv 3 t = liT 3 t := by
  rw [liTInv_three ht, liT_three ht]

theorem liTCubeInv_parity_three : liTCubeInv 3 t = liTCube 3 t := by
  rw [liTCubeInv_three ht, liTCube_three ht]

theorem liTInv_parity_four : liTInv 4 t = -liT 4 t := by
  rw [liTInv_four ht, liT_four ht]; ring

theorem liTCubeInv_parity_four : liTCubeInv 4 t = -liTCube 4 t := by
  rw [liTCubeInv_four ht, liTCube_four ht]; ring

theorem liTInv_parity_five : liTInv 5 t = liT 5 t := by
  rw [liTInv_five ht, liT_five ht]

theorem liTCubeInv_parity_five : liTCubeInv 5 t = liTCube 5 t := by
  rw [liTCubeInv_five ht, liTCube_five ht]

theorem liTInv_parity_six : liTInv 6 t = -liT 6 t := by
  rw [liTInv_six ht, liT_six ht]; ring

theorem liTCubeInv_parity_six : liTCubeInv 6 t = -liTCube 6 t := by
  rw [liTCubeInv_six ht, liTCube_six ht]; ring

theorem liTInv_parity_seven : liTInv 7 t = liT 7 t := by
  rw [liTInv_seven ht, liT_seven ht]

theorem liTCubeInv_parity_seven : liTCubeInv 7 t = liTCube 7 t := by
  rw [liTCubeInv_seven ht, liTCube_seven ht]

theorem liTInv_parity_eight : liTInv 8 t = -liT 8 t := by
  rw [liTInv_eight ht, liT_eight ht]; ring

theorem liTCubeInv_parity_eight : liTCubeInv 8 t = -liTCube 8 t := by
  rw [liTCubeInv_eight ht, liTCube_eight ht]; ring

/-! ## The five-slot jet, exactly -/

theorem ohtsukiJet_zero : ohtsukiJet 0 t = -2 * t ^ 2 + t + 1 := by
  rw [ohtsukiJet, liT_zero ht, liTInv_zero ht, liTCube_zero ht, liTCubeInv_zero ht,
    liTSq_zero ht]
  ring

theorem ohtsukiJet_one : ohtsukiJet 1 t = 5 * t ^ 2 + 7 * t + 4 := by
  rw [ohtsukiJet, liT_one ht, liTInv_one ht, liTCube_one ht, liTCubeInv_one ht,
    liTSq_one ht]
  ring

theorem ohtsukiJet_two : ohtsukiJet 2 t = 3 * t ^ 2 + t - 2 := by
  rw [ohtsukiJet, liT_two ht, liTInv_two ht, liTCube_two ht, liTCubeInv_two ht,
    liTSq_two ht]
  ring

theorem ohtsukiJet_three : ohtsukiJet 3 t = 437 * t ^ 2 + 577 * t + 328 := by
  rw [ohtsukiJet, liT_three ht, liTInv_three ht, liTCube_three ht, liTCubeInv_three ht,
    liTSq_three ht]
  ring

theorem ohtsukiJet_four : ohtsukiJet 4 t = 75 * t ^ 2 + 85 * t + 70 := by
  rw [ohtsukiJet, liT_four ht, liTInv_four ht, liTCube_four ht, liTCubeInv_four ht,
    liTSq_four ht]
  ring

theorem ohtsukiJet_five : ohtsukiJet 5 t = 112925 * t ^ 2 + 149617 * t + 85264 := by
  rw [ohtsukiJet, liT_five ht, liTInv_five ht, liTCube_five ht, liTCubeInv_five ht,
    liTSq_five ht]
  ring

theorem ohtsukiJet_six : ohtsukiJet 6 t = 7923 * t ^ 2 + 11581 * t + 6478 := by
  rw [ohtsukiJet, liT_six ht, liTInv_six ht, liTCube_six ht, liTCubeInv_six ht,
    liTSq_six ht]
  ring

theorem ohtsukiJet_seven : ohtsukiJet 7 t = 60341237 * t ^ 2 + 79934617 * t + 45549928 := by
  rw [ohtsukiJet, liT_seven ht, liTInv_seven ht, liTCube_seven ht, liTCubeInv_seven ht,
    liTSq_seven ht]
  ring

theorem ohtsukiJet_eight : ohtsukiJet 8 t = 1619355 * t ^ 2 + 2093365 * t + 1175830 := by
  rw [ohtsukiJet, liT_eight ht, liTInv_eight ht, liTCube_eight ht, liTCubeInv_eight ht,
    liTSq_eight ht]
  ring

/-! ## Folding at every computed order: one pair cancels, the other doubles -/

/-- Even index `2`: the folded pair `(t, t⁻¹)` cancels exactly. -/
theorem ohtsukiJet_even_two : ohtsukiJet 2 t = 2 * liTCube 2 t - liTSq 2 t := by
  rw [ohtsukiJet, liTInv_parity_two ht, liTCubeInv_parity_two ht]; ring

/-- Even index `4`: the folded pair `(t, t⁻¹)` cancels exactly. -/
theorem ohtsukiJet_even_four : ohtsukiJet 4 t = 2 * liTCube 4 t - liTSq 4 t := by
  rw [ohtsukiJet, liTInv_parity_four ht, liTCubeInv_parity_four ht]; ring

/-- Even index `6`: the folded pair `(t, t⁻¹)` cancels exactly. -/
theorem ohtsukiJet_even_six : ohtsukiJet 6 t = 2 * liTCube 6 t - liTSq 6 t := by
  rw [ohtsukiJet, liTInv_parity_six ht, liTCubeInv_parity_six ht]; ring

/-- Even index `8`: the folded pair `(t, t⁻¹)` cancels exactly. -/
theorem ohtsukiJet_even_eight : ohtsukiJet 8 t = 2 * liTCube 8 t - liTSq 8 t := by
  rw [ohtsukiJet, liTInv_parity_eight ht, liTCubeInv_parity_eight ht]; ring

/-- Odd index `1`: the pair `(t³, t⁻³)` cancels exactly. -/
theorem ohtsukiJet_odd_one : ohtsukiJet 1 t = 2 * liT 1 t - liTSq 1 t := by
  rw [ohtsukiJet, liTInv_parity_one ht, liTCubeInv_parity_one ht]; ring

/-- Odd index `3`: the pair `(t³, t⁻³)` cancels exactly. -/
theorem ohtsukiJet_odd_three : ohtsukiJet 3 t = 2 * liT 3 t - liTSq 3 t := by
  rw [ohtsukiJet, liTInv_parity_three ht, liTCubeInv_parity_three ht]; ring

/-- Odd index `5`: the pair `(t³, t⁻³)` cancels exactly. -/
theorem ohtsukiJet_odd_five : ohtsukiJet 5 t = 2 * liT 5 t - liTSq 5 t := by
  rw [ohtsukiJet, liTInv_parity_five ht, liTCubeInv_parity_five ht]; ring

/-- Odd index `7`: the pair `(t³, t⁻³)` cancels exactly. -/
theorem ohtsukiJet_odd_seven : ohtsukiJet 7 t = 2 * liT 7 t - liTSq 7 t := by
  rw [ohtsukiJet, liTInv_parity_seven ht, liTCubeInv_parity_seven ht]; ring


/-! ## Folding at every order -/

/-- `Li_{−m}(t⁻¹) = (−1)^{m+1} Li_{−m}(t)` for every `m ≥ 1`. -/
theorem liTInv_parity (m : ℕ) (hm : 1 ≤ m) : liTInv m t = (-1) ^ (m + 1) * liT m t :=
  negPolylogUnit_inv (t_mul_inv ht) (unit_t ht) (unit_tInv ht) m hm

/-- `Li_{−m}(t⁻³) = (−1)^{m+1} Li_{−m}(t³)` for every `m ≥ 1`. -/
theorem liTCubeInv_parity (m : ℕ) (hm : 1 ≤ m) : liTCubeInv m t = (-1) ^ (m + 1) * liTCube m t :=
  negPolylogUnit_inv (tCube_mul_inv ht) (unit_tCube ht) (unit_tCubeInv ht) m hm

/-- **Every even order:** the folded pair `(t, t⁻¹)` cancels exactly. -/
theorem ohtsukiJet_even (m : ℕ) (he : Even m) (hm : 2 ≤ m) :
    ohtsukiJet m t = 2 * liTCube m t - liTSq m t := by
  have hs : (-1 : R) ^ (m + 1) = -1 := by rw [pow_succ, he.neg_one_pow, one_mul]
  rw [ohtsukiJet, liTInv_parity ht m (by omega), liTCubeInv_parity ht m (by omega), hs]
  ring

/-- **Every odd order:** the pair `(t³, t⁻³)` cancels exactly. -/
theorem ohtsukiJet_odd (m : ℕ) (ho : Odd m) :
    ohtsukiJet m t = 2 * liT m t - liTSq m t := by
  have hm : 1 ≤ m := by obtain ⟨k, rfl⟩ := ho; omega
  have hs : (-1 : R) ^ (m + 1) = 1 := ho.add_one.neg_one_pow
  rw [ohtsukiJet, liTInv_parity ht m hm, liTCubeInv_parity ht m hm, hs]
  ring

end Slots

end QOU.Core.FiveTwoShapeDilogJet
