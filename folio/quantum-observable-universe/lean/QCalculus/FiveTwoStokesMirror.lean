/-
Copyright (c) 2027 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FiveTwoStokesSource
import QCalculus.FigureEightStokesMirror

/-!
# The Stokes matrices of `5₂` and of its mirror image

The perturbative series of the mirror image are those of the knot at `-τ`. So the Borel plane turns by half a turn,
and the upper Stokes matrix of the mirror image is the lower one of the knot, `S⁻`. Its geometric branch is the
complex conjugate one, so the first two branches are exchanged by `perm`. This analytic statement is the reason to
call `P S⁻ P` the upper Stokes matrix of the mirror image. It is not proved here, and the theorems are identities
between the matrices of `q`-series.

`S⁺ = U · shear 4`, where `shear 4` belongs to the positive real axis and `U` to the open upper half plane.

* `mirror`: `P S⁻ P = Uᵀ · shear (-4)`. So the mirror image transposes `U` and changes the sign of the constant `4`.
* `reflection`: `(P U)² = 1`.
* `stokesMinus_eq_lower`, `constants`: the same factors for `S⁻`, and all Stokes constants at `q = 0`.
* `fiveTwo_mirror_stokes`: the statements together.
* `not_diagonal`: no change of normalisation of the three series turns `S⁺` into `P S⁻ P`.

-- Ref: [garoufalidis-gu-marino2023peacock] 2012.00062, eqs. (33), (95)-(101)
-/

namespace QCalculus.FiveTwoStokesQSeries

open PowerSeries Finset QDifferenceDuality ArrayThree Mat3
open QCalculus.FigureEightStokesQSeries (invQPoch invQPoch_succ_mul constantCoeff_invQPoch)

variable (R : Type*) [CommRing R]

/-- The exchange of the first two branches. -/
def perm (S : Type*) [CommRing S] : Mat3 S := ⟨0, 1, 0, 1, 0, 0, 0, 0, 1⟩

/-- The factor of a singularity between the branches `1` and `2` with the constant `c`. -/
def shear {S : Type*} [CommRing S] (c : S) : Mat3 S := ⟨1, c, 0, 0, 1, 0, 0, 0, 1⟩

/-- The part of `S⁺` that belongs to the open upper half plane. -/
noncomputable def upper : Mat3 R⟦X⟧ := mul (stokesPlus R) (shear (-4))

theorem stokesPlus_eq_upper : stokesPlus R = mul (upper R) (shear 4) := by
  have h : mul (shear (-4 : R⟦X⟧)) (shear 4) = one := by
    apply Mat3.ext <;> simp only [mul, shear, one] <;> ring1
  rw [upper, ArrayThree.Mat3.mul_assoc, h]
  apply Mat3.ext <;> simp [mul, one]

/-- **`P S⁻ P` is the transpose of `U` times `shear (-4)`**, to all orders in `q`. -/
theorem mirror : mul (perm _) (mul (stokesMinus R) (perm _)) = mul (tr (upper R)) (shear (-4)) := by
  have hf : tr (stokesForm R) = stokesForm R := rfl
  have hfl : tr (flip R) = flip R := rfl
  have h1 : mul (perm R⟦X⟧) (leftMinus R) = smul (-1) (mul (tr (shear (-4))) (tr (rightPlus R))) := by
    apply Mat3.ext <;> simp only [mul, smul, tr, perm, leftMinus, rightPlus, shear] <;> ring1
  have h2 : mul (rightMinus R) (perm R⟦X⟧) = smul (-1) (mul (tr (leftPlus R)) (shear (-4))) := by
    apply Mat3.ext <;> simp only [mul, smul, tr, perm, rightMinus, leftPlus, shear] <;> ring1
  have e : mul (perm _) (mul (stokesMinus R) (perm _)) = mul (mul (perm _) (leftMinus R)) (mul (A R 0)
      (mul (stokesForm R) (mul (tr (B R 0)) (mul (flip R) (mul (rightMinus R) (perm _)))))) := by
    simp only [stokesMinus, ArrayThree.Mat3.mul_assoc]
  rw [e, h1, h2]
  simp only [upper, stokesPlus, tr_mul, tr_tr, hf, hfl, ArrayThree.Mat3.mul_assoc,
    ArrayThree.Mat3.smul_mul, ArrayThree.Mat3.mul_smul]
  apply Mat3.ext <;> simp [smul]

/-- `P U P = U⁻¹`. -/
theorem reflection : mul (mul (perm _) (upper R)) (mul (perm _) (upper R)) = one := by
  have h := tr_stokesPlus_mul_stokesMinus R
  have hp : mul (perm R⟦X⟧) (perm _) = one := by apply Mat3.ext <;> simp [mul, perm, one]
  have one_mul3 : ∀ a : Mat3 R⟦X⟧, mul one a = a := fun a => by apply Mat3.ext <;> simp [mul, one]
  have mul_one3 : ∀ a : Mat3 R⟦X⟧, mul a one = a := fun a => by apply Mat3.ext <;> simp [mul, one]
  have h1 : mul (tr (shear (-4 : R⟦X⟧))) (tr (shear 4)) = one := by
    apply Mat3.ext <;> simp [mul, shear, tr, one]
  have h2 : mul (shear (-4 : R⟦X⟧)) (mul (mul (perm _) (perm _)) (shear 4)) = one := by
    rw [hp]; apply Mat3.ext <;> simp [mul, shear, one]
  have h3 : mul (tr (shear (-4 : R⟦X⟧))) (mul (perm _) (shear 4)) = perm _ := by
    apply Mat3.ext <;> simp [mul, perm, shear, tr]
  have hm : stokesMinus R = mul (perm _) (mul (mul (tr (upper R)) (shear (-4))) (perm _)) := by
    rw [← mirror]
    simp only [ArrayThree.Mat3.mul_assoc, hp, mul_one3]
    rw [← ArrayThree.Mat3.mul_assoc, hp, one_mul3]
  rw [hm, stokesPlus_eq_upper, tr_mul] at h
  have k : mul (tr (upper R)) (mul (perm _) (tr (upper R))) = perm _ := by
    have k1 := congrArg (fun a => mul (tr (shear (-4 : R⟦X⟧))) (mul a (mul (perm _) (shear 4)))) h
    beta_reduce at k1
    rw [one_mul3, h3] at k1
    refine Eq.trans ?_ k1
    simp only [ArrayThree.Mat3.mul_assoc] at h2 ⊢
    rw [h2, mul_one3, ← ArrayThree.Mat3.mul_assoc (tr (shear (-4))), h1, one_mul3]
  have k2 := congrArg tr k
  rw [tr_mul, tr_mul, tr_tr, show tr (perm R⟦X⟧) = perm _ from rfl, ArrayThree.Mat3.mul_assoc] at k2
  rw [ArrayThree.Mat3.mul_assoc, k2, hp]

/-! ### The first two coefficients -/

local notation "c₁" => PowerSeries.coeff (R := R) 1

lemma c1_mul (a b : R⟦X⟧) : c₁ (a * b) = c₁ a * constantCoeff b + constantCoeff a * c₁ b := by
  rw [PowerSeries.coeff_mul, show antidiagonal 1 = {(0, 1), (1, 0)} from rfl]
  simp; ring

lemma c1_qSum (f : ℕ → R⟦X⟧) : c₁ (qSum f) = c₁ (f 0) + c₁ (f 1) + c₁ (f 2) := by
  rw [qSum, coeff_mk, sum_range_succ, sum_range_succ, sum_range_succ]; simp

lemma c1_of_dvd {f : R⟦X⟧} {n : ℕ} (h : X ^ (n + 2) ∣ f) : c₁ f = 0 :=
  X_pow_dvd_iff.1 h 1 (by omega)

lemma cc_geom (j : ℕ) : constantCoeff (geom R j) = 1 := by
  simpa using congrArg constantCoeff (geom_mul R j)

lemma c1_geom : c₁ (geom R 0) = 1 := by
  have h := congrArg c₁ (geom_mul R 0)
  rw [c1_mul] at h
  simp [cc_geom, PowerSeries.coeff_one] at h
  linear_combination h

lemma c1_E1 : c₁ (E1 R 0) = 1 := by
  rw [E1, c1_qSum]; simp [c1_mul, cc_geom, PowerSeries.coeff_X_pow]

lemma c1_E2 : c₁ (E2 R 0) = 1 := by
  rw [E2, c1_qSum]; simp [c1_mul, cc_geom, PowerSeries.coeff_X_pow]

lemma c1_T : c₁ (T R 0) = 1 := by
  rw [T, c1_qSum]; simp [c1_mul, cc_geom, PowerSeries.coeff_X_pow, cc_of_dvd (dvd_E1 R _)]

lemma c1_inv : c₁ (invQPoch R 1) = 1 := by
  have h := congrArg c₁ (invQPoch_succ_mul R 0)
  rw [c1_mul] at h
  simp [invQPoch_zero, constantCoeff_invQPoch, PowerSeries.coeff_one] at h
  linear_combination h

lemma c1_nat (n : ℕ) : c₁ (n : R⟦X⟧) = 0 := by
  rw [← map_natCast (C (R := R)), PowerSeries.coeff_C]; simp

lemma c1_weight (k ν : ℕ) : c₁ (weight R k 0 ν) =
    match k with | 0 => 0 | 1 => -3 | _ => -3 * ν := by
  rcases k with _ | _ | k <;>
    simp [weight, pow_two, c1_mul, c1_E1, c1_T, c1_nat, cc_of_dvd (dvd_E1 R 0), PowerSeries.coeff_one, map_ofNat]

lemma c1_weight_succ (k n ν : ℕ) : c₁ (weight R k (n + 1) ν) = 0 := by
  rcases k with _ | _ | k <;>
    simp [weight, pow_two, c1_mul, c1_of_dvd R (dvd_E1 R (n + 1)), c1_of_dvd R (dvd_T R (n + 1)),
      c1_nat, cc_of_dvd (dvd_E1 R (n + 1)),
      PowerSeries.coeff_one, map_ofNat]

lemma c1_z_zero (k : ℕ) : c₁ (z R k 0) = c₁ (weight R k 0 0) - 3 * constantCoeff (weight R k 1 1)
    + constantCoeff (weight R k 2 2) := by
  rw [z, c1_qSum]
  simp [minusTerm, invQPoch_zero, c1_mul, c1_inv, c1_weight_succ, pow_succ, constantCoeff_invQPoch]
  ring

lemma c1_z_one (k : ℕ) : c₁ (z R k 1) = c₁ (weight R k 0 1) - constantCoeff (weight R k 1 2) := by
  rw [z, c1_qSum]
  simp [minusTerm, invQPoch_zero, c1_mul, pow_succ, constantCoeff_invQPoch]
  ring

lemma c1_y_succ (k μ : ℕ) : c₁ (y R k (μ + 1)) = c₁ (weight R k 0 (μ + 1)) := by
  rw [y, c1_qSum]
  simp [plusTerm, invQPoch_zero, c1_mul, PowerSeries.coeff_X_pow, pow_succ, constantCoeff_invQPoch]
  omega

/-- The coefficients of `q` in the left upper corner of `S⁺`. -/
lemma c1_stokesPlus : c₁ (stokesPlus R).a00 = -12 ∧ c₁ (stokesPlus R).a01 = -33 ∧ c₁ (stokesPlus R).a10 = -12 := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp [stokesPlus, mul, leftPlus, flip, B, stokesForm, tr, A, rightPlus, c1_mul, c1_y_succ, c1_z_zero,
      c1_z_one, c1_weight, cc_y, cc_z_zero, cc_z_succ, cc_weight, cc_of_dvd (dvd_E2 R 0),
      c1_E2, map_ofNat]
    norm_num

/-! ### The mirror image is not a change of normalisation -/

/-- The part of `S⁻` that belongs to the open lower half plane. -/
noncomputable def lower : Mat3 R⟦X⟧ := mul (perm _) (mul (tr (upper R)) (perm _))

theorem stokesMinus_eq_lower : stokesMinus R = mul (lower R) (tr (shear (-4))) := by
  have hp : mul (perm R⟦X⟧) (perm _) = one := by apply Mat3.ext <;> simp [mul, perm, one]
  have hs : mul (perm R⟦X⟧) (tr (shear (-4))) = mul (shear (-4)) (perm _) := by
    apply Mat3.ext <;> simp [mul, perm, shear, tr]
  have h := congrArg (fun a => mul (perm _) (mul a (perm _))) (mirror R)
  simp only [ArrayThree.Mat3.mul_assoc, hp, ArrayThree.Mat3.mul_one] at h
  rw [← ArrayThree.Mat3.mul_assoc, hp, ArrayThree.Mat3.one_mul] at h
  simp only [h, lower, ArrayThree.Mat3.mul_assoc, hs]

/-- The other Stokes matrix, `P S⁺ P`, has the factors `P U P` and `shear 4` transposed. -/
theorem mirror_lower : mul (perm _) (mul (stokesPlus R) (perm _)) =
    mul (mul (perm _) (mul (upper R) (perm _))) (tr (shear 4)) := by
  have hs : mul (perm R⟦X⟧) (tr (shear 4)) = mul (shear 4) (perm _) := by
    apply Mat3.ext <;> simp [mul, perm, shear, tr]
  rw [stokesPlus_eq_upper]
  simp only [ArrayThree.Mat3.mul_assoc, hs]

/-- **The Stokes constants at `q = 0`.** For `S⁺` and `S⁻` they are `-3, 3` in `U` and `3, -3` in the lower factor.
Together with `4` on the positive and `-4` on the negative real axis they are the entries of the antisymmetric matrix
`[[0,4,3],[-4,0,-3],[-3,3,0]]`. For `P S⁻ P` and `P S⁺ P` the factors are `Uᵀ` and `P U P`, and all signs change. -/
theorem constants : Mat3.map constantCoeff (upper R) = ⟨1, 0, 0, 0, 1, 0, -3, 3, 1⟩ ∧
    Mat3.map constantCoeff (lower R) = ⟨1, 0, 3, 0, 1, -3, 0, 0, 1⟩ ∧
    Mat3.map constantCoeff (tr (upper R)) = ⟨1, 0, -3, 0, 1, 3, 0, 0, 1⟩ ∧
    Mat3.map constantCoeff (mul (perm _) (mul (upper R) (perm _))) = ⟨1, 0, 0, 0, 1, 0, 3, -3, 1⟩ := by
  have h : Mat3.map constantCoeff (upper R) = ⟨1, 0, 0, 0, 1, 0, -3, 3, 1⟩ := by
    rw [upper, map_mul3, stokesPlus_zero]
    apply Mat3.ext <;> simp [Mat3.map, mul, shear, map_ofNat]
    norm_num
  have h' := h
  simp only [Mat3.map, Mat3.mk.injEq] at h'
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h'
  refine ⟨h, ?_, ?_, ?_⟩ <;> apply Mat3.ext <;>
    simp [lower, Mat3.map, mul, tr, perm, h0, h1, h2, h3, h4, h5, h6, h7, h8]

/-- **No normalisation of the three series turns `S⁺` into `P S⁻ P`.** The factors `d₁, d₂, d₃` may be power series
in `q`, and the ring is any domain in which `12 ≠ 0`. The product of the entries `(1,2)` and `(2,1)` does not depend on
the factors. It is `-48 q + …` for `S⁺` and `-60 q + …` for `P S⁻ P`. -/
theorem not_diagonal [IsDomain R] (h12 : (12 : R) ≠ 0) (d₁ d₂ d₃ : R⟦X⟧)
    (h : mul ⟨d₁, 0, 0, 0, d₂, 0, 0, 0, d₃⟩ (stokesPlus R) =
      mul (mul (perm _) (mul (stokesMinus R) (perm _))) ⟨d₁, 0, 0, 0, d₂, 0, 0, 0, d₃⟩) :
    d₁ = 0 ∨ d₂ = 0 := by
  rw [mirror] at h
  have b := congrArg Mat3.a01 h
  have c := congrArg Mat3.a10 h
  simp only [mul, shear, tr, upper] at b c
  have hz := stokesPlus_zero (R := R)
  simp only [Mat3.map, Mat3.mk.injEq] at hz
  obtain ⟨z0, z1, -, z3, -⟩ := hz
  obtain ⟨e0, e1, e3⟩ := c1_stokesPlus R
  generalize (stokesPlus R).a00 = s at *
  generalize (stokesPlus R).a01 = t at *
  generalize (stokesPlus R).a10 = u at *
  have m4 : c₁ 4 = 0 := c1_nat R 4
  have k : t * u - (u - 4 * s) * (t - 4 * s) ≠ 0 := fun h => h12 <| by
    have := congrArg c₁ h
    simp only [map_sub, c1_mul, map_mul, map_ofNat, z0, z1, z3, e0, e1, e3, m4, map_zero] at this
    linear_combination this
  have p : d₁ * d₂ * (t * u - (u - 4 * s) * (t - 4 * s)) = 0 := by
    linear_combination d₂ * u * b + (u - 4 * s) * d₂ * c
  exact mul_eq_zero.1 ((mul_eq_zero.1 p).resolve_right k)

/-- The coefficient of `q` in the product of the entries `(1,2)` and `(2,1)`. -/
theorem product_coeff : c₁ ((stokesPlus R).a01 * (stokesPlus R).a10) = -48 ∧
    c₁ ((mul (perm _) (mul (stokesMinus R) (perm _))).a01 * (mul (perm _) (mul (stokesMinus R) (perm _))).a10) =
      -60 := by
  have hz := stokesPlus_zero (R := R)
  simp only [Mat3.map, Mat3.mk.injEq] at hz
  obtain ⟨z0, z1, -, z3, -⟩ := hz
  obtain ⟨e0, e1, e3⟩ := c1_stokesPlus R
  have m4 : c₁ 4 = 0 := c1_nat R 4
  rw [mirror]
  constructor <;>
  · simp only [mul, tr, shear, upper, map_add, map_neg, c1_mul, map_mul, map_ofNat, map_zero, map_one, z0, z1, z3, e0,
      e1, e3, m4, PowerSeries.coeff_one]
    norm_num

/-- **The mirror image of `5₂` and its Stokes matrices.** The factors, the reflection, the constants at `q = 0`, the
product that separates `S⁺` from `P S⁻ P`, and the contrast with `4₁`. -/
theorem fiveTwo_mirror_stokes :
    (stokesPlus R = mul (upper R) (shear 4) ∧ stokesMinus R = mul (lower R) (tr (shear (-4))) ∧
      mul (perm _) (mul (stokesMinus R) (perm _)) = mul (tr (upper R)) (shear (-4)) ∧
      mul (perm _) (mul (stokesPlus R) (perm _)) =
        mul (mul (perm _) (mul (upper R) (perm _))) (tr (shear 4)) ∧
      mul (mul (perm _) (upper R)) (mul (perm _) (upper R)) = one) ∧
    (Mat3.map constantCoeff (upper R) = ⟨1, 0, 0, 0, 1, 0, -3, 3, 1⟩ ∧
      Mat3.map constantCoeff (lower R) = ⟨1, 0, 3, 0, 1, -3, 0, 0, 1⟩ ∧
      Mat3.map constantCoeff (tr (upper R)) = ⟨1, 0, -3, 0, 1, 3, 0, 0, 1⟩ ∧
      Mat3.map constantCoeff (mul (perm _) (mul (upper R) (perm _))) = ⟨1, 0, 0, 0, 1, 0, 3, -3, 1⟩) ∧
    (c₁ ((stokesPlus R).a01 * (stokesPlus R).a10) = -48 ∧
      c₁ ((mul (perm _) (mul (stokesMinus R) (perm _))).a01 *
        (mul (perm _) (mul (stokesMinus R) (perm _))).a10) = -60 ∧
      ∀ d₁ d₂ d₃ : ℤ⟦X⟧, mul ⟨d₁, 0, 0, 0, d₂, 0, 0, 0, d₃⟩ (stokesPlus ℤ) =
        mul (mul (perm _) (mul (stokesMinus ℤ) (perm _))) ⟨d₁, 0, 0, 0, d₂, 0, 0, 0, d₃⟩ → d₁ = 0 ∨ d₂ = 0) ∧
    FigureEightStokesQSeries.SignChange R :=
  ⟨⟨stokesPlus_eq_upper R, stokesMinus_eq_lower R, mirror R, mirror_lower R, reflection R⟩, constants R,
    ⟨(product_coeff R).1, (product_coeff R).2, not_diagonal ℤ (by norm_num)⟩,
    FigureEightStokesQSeries.mirror_is_sign_change R⟩

end QCalculus.FiveTwoStokesQSeries
