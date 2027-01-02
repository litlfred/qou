import QOU.Core.FourOneShapeDilogJet

/-!
# The per-tetrahedron quantum-dilogarithm jet at the octahedral shape `ζ₄`: closed forms

Companion to `QOU.Core.FourOneShapeDilogJet` (the 4₁ shape `ζ₆`). The Whitehead link complement
is one regular ideal octahedron and the Borromean rings complement is two; each regular ideal
octahedron splits into four ideal tetrahedra of shape `i = ζ₄` (Thurston's notes, ch. 6). So the
Whitehead link carries **4** and the Borromean rings **8** tetrahedra of shape `ζ₄`, and
`Vol = 4G`, resp. `8G`, with `G = Im Li₂(i)` Catalan's constant (one `G` per tetrahedron).

Each tetrahedron carries one Faddeev quantum dilogarithm, whose `ħ`-expansion is (cited, not
formalised; Andersen–Kashaev arXiv:1109.6295, Garoufalidis–Kashaev arXiv:2008.12465)

  `log Φ ~ Σ_{n ≥ 0} ħ^{2n−1} · B_{2n}(1/2)/(2n)! · Li_{2−2n}(x)`.

Unlike `ζ₆`, the three shape parameters of a `ζ₄` tetrahedron are **different**:
`z = i`, `z′ = 1/(1 − z) = (1 + i)/2`, `z″ = 1 − 1/z = 1 + i` (`shape_prime`,
`shape_double_prime`, `shape_product`). Which one enters a given tetrahedron's dilogarithm depends
on the quad choice of the state integral, so this file gives the closed forms at **all three**.

Results (no `ℝ`, no limit, no `ε–δ`; any field of characteristic zero containing a square root
`ι` of `−1`, for instance `ℂ` with `ι = Complex.I`):

* `z = i`: `Li_{−m}(i) = i^{m+1} · A_m / 2` for `1 ≤ m ≤ 8`, where
  `A_m = 1, 1, 2, 5, 16, 61, 272, 1385` are the **Euler zigzag numbers** (alternating
  permutations of `m` letters; `Σ A_m x^m/m! = sec x + tan x`): odd `m` gives the tangent numbers
  (real values `−1/2, 1, −8, 136`), even `m` the secant numbers (values `−i/2, 5i/2, −61i/2,
  1385i/2`). The only denominator is `2`, from `1 − i` having norm `2`.
* `z″ = 1 + i`: `1 − z″ = −i` is a unit, so `Li_{−m}(1 + i) ∈ ℤ[i]` (`negPolylogAtZpp_*`).
* `z′ = (1 + i)/2`: `(1 − z′)⁻¹ = 1 + i`, and again `Li_{−m}((1 + i)/2) ∈ ℤ[i]`
  (`negPolylogAtZp_*`). The values are `(−1)^{m+1}` times the complex conjugates of those at
  `z″`: the inversion relation of `inversion_parity`, since `1/z″ = conj z′`.

Consequence (with the cited expansion): every per-tetrahedron correction of order `ħ^{2n−1}`,
`n ≥ 2`, at the octahedral shape is an exact element of `ℚ(i)`; with shape parameter `z = i` it
lies in `ℚ·i` and equals `B_{2n}(1/2)/(2n)! · (−1)^{n−1} A_{2n−2}/2 · i`
(`jetAtI_two … _five`: `−7i/11520`, `−31i/387072`, `−7747i/309657600`,
`−20221i/1401421824`). The jets of the Whitehead (4 tetrahedra) and Borromean (8 tetrahedra)
state integrals are signed sums of these per-tetrahedron closed forms; the signs and the
shape-parameter choice per tetrahedron come from the gluing and are not derived here.

-- Ref: [andersen-kashaev2014] J. E. Andersen, R. Kashaev, A TQFT from quantum Teichmüller theory, arXiv:1109.6295.
-- Ref: [garoufalidis-kashaev2021] S. Garoufalidis, R. Kashaev, Resurgence of Faddeev's quantum dilogarithm, arXiv:2008.12465.
-- Ref: [thurston1978] W. P. Thurston, The Geometry and Topology of Three-Manifolds, ch. 6 (Whitehead link and Borromean rings as octahedra).
-- Ref: [oeis-A000111] Euler zigzag numbers, https://oeis.org/A000111
-/

set_option linter.unusedSectionVars false

namespace QOU.Core.OctahedralShapeDilogJet

open Polynomial
open QOU.Core.FourOneShapeDilogJet

variable {R : Type*} [CommRing R] {ι : R}

/-! ## The three shape parameters of the `ζ₄` tetrahedron -/

private theorem two_mul_inv_u2 (u2 : Rˣ) (hu2 : (u2 : R) = 2) :
    (2 : R) * ((u2⁻¹ : Rˣ) : R) = 1 := by
  rw [← hu2, ← Units.val_mul, mul_inv_cancel, Units.val_one]

private theorem pow_two_mul_inv_u2 (u2 : Rˣ) (hu2 : (u2 : R) = 2) (n : ℕ) :
    (2 : R) ^ n * ((u2⁻¹ : Rˣ) : R) ^ n = 1 := by
  rw [← mul_pow, two_mul_inv_u2 u2 hu2, one_pow]

section Shapes

variable (u2 : Rˣ) (hu2 : (u2 : R) = 2) (hι : ι ^ 2 + 1 = 0)
include hu2 hι

/-- `z′ = (1 + i)/2` is `1/(1 − z)` for `z = i`. -/
theorem shape_prime : (1 - ι) * ((1 + ι) * ((u2⁻¹ : Rˣ) : R)) = 1 := by
  have h2 := two_mul_inv_u2 u2 hu2
  linear_combination (-((u2⁻¹ : Rˣ) : R)) * hι + h2

omit hu2 in
/-- `z″ = 1 + i` is `1 − 1/z` for `z = i`, i.e. `z·(1 − z″) = 1`. -/
theorem shape_double_prime : ι * (1 - (1 + ι)) = 1 := by
  linear_combination (-1 : R) * hι

/-- `z·z′·z″ = −1`. -/
theorem shape_product : ι * ((1 + ι) * ((u2⁻¹ : Rˣ) : R)) * (1 + ι) = -1 := by
  have h2 := two_mul_inv_u2 u2 hu2
  linear_combination ((ι + 2) * ((u2⁻¹ : Rˣ) : R)) * hι - h2

omit hu2 in
/-- `1 − z″ = −i` is a unit with inverse `i`. -/
theorem oneSub_zpp_mul : (1 - (1 + ι)) * ι = 1 := by
  linear_combination (-1 : R) * hι

/-- `1 − z′ = (1 − i)/2` has inverse `1 + i`. -/
theorem oneSub_zp_mul : (1 - (1 + ι) * ((u2⁻¹ : Rˣ) : R)) * (1 + ι) = 1 := by
  have h2 := two_mul_inv_u2 u2 hu2
  linear_combination (-((u2⁻¹ : Rˣ) : R)) * hι - ι * h2

end Shapes

/-! ## `Li_{−m}` at the three shape parameters, denominators cleared -/

/-- `Li_{−m}(i) = P_m(i)/(1 − i)^{m+1}`, with `(1 − i)⁻¹ = (1 + i) · u2⁻¹`. -/
noncomputable def negPolylogAtI (m : ℕ) (u2 : Rˣ) (ι : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) ι * ((1 + ι) * ((u2⁻¹ : Rˣ) : R)) ^ (m + 1)

/-- `Li_{−m}(1 + i) = P_m(1 + i)/(−i)^{m+1} = P_m(1 + i)·i^{m+1}`. -/
noncomputable def negPolylogAtZpp (m : ℕ) (ι : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) (1 + ι) * ι ^ (m + 1)

/-- `Li_{−m}((1 + i)/2) = P_m((1 + i)/2)·(1 + i)^{m+1}`. -/
noncomputable def negPolylogAtZp (m : ℕ) (u2 : Rˣ) (ι : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) ((1 + ι) * ((u2⁻¹ : Rˣ) : R)) * (1 + ι) ^ (m + 1)

section Specs

variable (u2 : Rˣ) (hu2 : (u2 : R) = 2) (hι : ι ^ 2 + 1 = 0)
include hu2 hι

/-- `(1 − i)^{m+1} · Li_{−m}(i) = P_m(i)`. -/
theorem negPolylogAtI_spec (m : ℕ) :
    (1 - ι) ^ (m + 1) * negPolylogAtI m u2 ι = (negPolylogNum m).eval₂ (Int.castRingHom R) ι := by
  unfold negPolylogAtI
  rw [mul_comm, mul_assoc, ← mul_pow, mul_comm _ (1 - ι), shape_prime u2 hu2 hι, one_pow, mul_one]

omit hu2 in
/-- `(1 − (1 + i))^{m+1} · Li_{−m}(1 + i) = P_m(1 + i)`. -/
theorem negPolylogAtZpp_spec (m : ℕ) :
    (1 - (1 + ι)) ^ (m + 1) * negPolylogAtZpp m ι
      = (negPolylogNum m).eval₂ (Int.castRingHom R) (1 + ι) := by
  unfold negPolylogAtZpp
  rw [mul_comm, mul_assoc, ← mul_pow, mul_comm ι, oneSub_zpp_mul hι, one_pow, mul_one]

/-- `(1 − (1 + i)/2)^{m+1} · Li_{−m}((1 + i)/2) = P_m((1 + i)/2)`. -/
theorem negPolylogAtZp_spec (m : ℕ) :
    (1 - (1 + ι) * ((u2⁻¹ : Rˣ) : R)) ^ (m + 1) * negPolylogAtZp m u2 ι
      = (negPolylogNum m).eval₂ (Int.castRingHom R) ((1 + ι) * ((u2⁻¹ : Rˣ) : R)) := by
  unfold negPolylogAtZp
  rw [mul_comm, mul_assoc, ← mul_pow,
    show (1 + ι) * (1 - (1 + ι) * ((u2⁻¹ : Rˣ) : R)) = (1 - (1 + ι) * ((u2⁻¹ : Rˣ) : R)) * (1 + ι) by ring,
    oneSub_zp_mul u2 hu2 hι, one_pow, mul_one]

end Specs

/-! ## Values at `z = i`: Euler zigzag numbers -/

section ValuesI

variable (u2 : Rˣ) (hu2 : (u2 : R) = 2) (hι : ι ^ 2 + 1 = 0)
include hu2 hι

theorem negPolylogAtI_zero : negPolylogAtI 0 u2 ι = (ι - 1) * ((u2⁻¹ : Rˣ) : R) := by
  have h0 : (negPolylogNum 0).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 1 = ι - 1 := by
    simp [negPolylogNum_zero]; linear_combination hι
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]; ring

theorem negPolylogAtI_one : negPolylogAtI 1 u2 ι = -((u2⁻¹ : Rˣ) : R) := by
  have h0 : (negPolylogNum 1).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 2 = -2 := by
    simp [negPolylogNum_one]; linear_combination (ι + 2) * hι
  have h2 := two_mul_inv_u2 u2 hu2
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination -((u2⁻¹ : Rˣ) : R) * h2

theorem negPolylogAtI_two : negPolylogAtI 2 u2 ι = -ι * ((u2⁻¹ : Rˣ) : R) := by
  have h0 : (negPolylogNum 2).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 3 = -4 * ι := by
    simp [negPolylogNum_two]; linear_combination (ι ^ 3 + 4 * ι ^ 2 + 5 * ι) * hι
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination -ι * ((u2⁻¹ : Rˣ) : R) * h4

theorem negPolylogAtI_three : negPolylogAtI 3 u2 ι = 1 := by
  have h0 : (negPolylogNum 3).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 4 = 16 := by
    simp [negPolylogNum_three]
    linear_combination (ι ^ 5 + 8 * ι ^ 4 + 22 * ι ^ 3 + 24 * ι ^ 2 + ι - 16) * hι
  have h16 := pow_two_mul_inv_u2 u2 hu2 4
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination h16

theorem negPolylogAtI_four : negPolylogAtI 4 u2 ι = 5 * ι * ((u2⁻¹ : Rˣ) : R) := by
  have h0 : (negPolylogNum 4).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 5 = 80 * ι := by
    simp [negPolylogNum_four]
    linear_combination (ι ^ 7 + 16 * ι ^ 6 + 75 * ι ^ 5 + 160 * ι ^ 4 + 155 * ι ^ 3 + 16 * ι ^ 2 - 79 * ι) * hι
  have h16 := pow_two_mul_inv_u2 u2 hu2 4
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination 5 * ι * ((u2⁻¹ : Rˣ) : R) * h16

theorem negPolylogAtI_five : negPolylogAtI 5 u2 ι = -8 := by
  have h0 : (negPolylogNum 5).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 6 = -512 := by
    simp [negPolylogNum_five]
    linear_combination (ι ^ 9 + 32 * ι ^ 8 + 236 * ι ^ 7 + 800 * ι ^ 6 + 1446 * ι ^ 5 + 1312 * ι ^ 4 + 236 * ι ^ 3 - 480 * ι ^ 2 + ι + 512) * hι
  have h64 := pow_two_mul_inv_u2 u2 hu2 6
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination -8 * h64

theorem negPolylogAtI_six : negPolylogAtI 6 u2 ι = -61 * ι * ((u2⁻¹ : Rˣ) : R) := by
  have h0 : (negPolylogNum 6).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 7 = -3904 * ι := by
    simp [negPolylogNum_six]
    linear_combination (ι ^ 11 + 64 * ι ^ 10 + 721 * ι ^ 9 + 3584 * ι ^ 8 + 9822 * ι ^ 7 + 15744 * ι ^ 6 + 13726 * ι ^ 5 + 3584 * ι ^ 4 - 3183 * ι ^ 3 + 64 * ι ^ 2 + 3905 * ι) * hι
  have h64 := pow_two_mul_inv_u2 u2 hu2 6
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination -61 * ι * ((u2⁻¹ : Rˣ) : R) * h64

theorem negPolylogAtI_seven : negPolylogAtI 7 u2 ι = 136 := by
  have h0 : (negPolylogNum 7).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 8 = 34816 := by
    simp [negPolylogNum_seven]
    linear_combination (ι ^ 13 + 128 * ι ^ 12 + 2178 * ι ^ 11 + 15232 * ι ^ 10 + 58479 * ι ^ 9 + 137216 * ι ^ 8 + 201244 * ι ^ 7 + 172032 * ι ^ 6 + 58479 * ι ^ 5 - 19584 * ι ^ 4 + 2178 * ι ^ 3 + 34944 * ι ^ 2 + ι - 34816) * hι
  have h256 := pow_two_mul_inv_u2 u2 hu2 8
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination 136 * h256

theorem negPolylogAtI_eight : negPolylogAtI 8 u2 ι = 1385 * ι * ((u2⁻¹ : Rˣ) : R) := by
  have h0 : (negPolylogNum 8).eval₂ (Int.castRingHom R) ι * (1 + ι) ^ 9 = 354560 * ι := by
    simp [negPolylogNum_eight]
    linear_combination (ι ^ 15 + 256 * ι ^ 14 + 6551 * ι ^ 13 + 62976 * ι ^ 12 + 325061 * ι ^ 11 + 1036032 * ι ^ 10 + 2160227 * ι ^ 9 + 2962432 * ι ^ 8 + 2514787 * ι ^ 7 + 1036032 * ι ^ 6 - 29499 * ι ^ 5 + 62976 * ι ^ 4 + 361111 * ι ^ 3 + 256 * ι ^ 2 - 354559 * ι) * hι
  have h256 := pow_two_mul_inv_u2 u2 hu2 8
  simp only [negPolylogAtI, mul_pow, ← mul_assoc, h0]
  linear_combination 1385 * ι * ((u2⁻¹ : Rˣ) : R) * h256

end ValuesI

/-! ## Values at `z″ = 1 + i`: Gaussian integers -/

section ValuesZpp

variable (hι : ι ^ 2 + 1 = 0)
include hι

theorem negPolylogAtZpp_zero : negPolylogAtZpp 0 ι = ι - 1 := by
  simp [negPolylogAtZpp, negPolylogNum_zero]
  linear_combination (1) * hι

theorem negPolylogAtZpp_one : negPolylogAtZpp 1 ι = -ι - 1 := by
  simp [negPolylogAtZpp, negPolylogNum_one]
  linear_combination (ι + 1) * hι

theorem negPolylogAtZpp_two : negPolylogAtZpp 2 ι = 3 - ι := by
  simp [negPolylogAtZpp, negPolylogNum_two]
  linear_combination (ι^3 + 3*ι^2 + ι - 3) * hι

theorem negPolylogAtZpp_three : negPolylogAtZpp 3 ι = 11*ι - 1 := by
  simp [negPolylogAtZpp, negPolylogNum_three]
  linear_combination (ι^5 + 7*ι^4 + 11*ι^3 - ι^2 - 11*ι + 1) * hι

theorem negPolylogAtZpp_four : negPolylogAtZpp 4 ι = -25*ι - 45 := by
  simp [negPolylogAtZpp, negPolylogNum_four]
  linear_combination (ι^7 + 15*ι^6 + 49*ι^5 + 45*ι^4 - 25*ι^3 - 45*ι^2 + 25*ι + 45) * hι

theorem negPolylogAtZpp_five : negPolylogAtZpp 5 ι = 239 - 181*ι := by
  simp [negPolylogAtZpp, negPolylogNum_five]
  linear_combination (ι^9 + 31*ι^8 + 179*ι^7 + 359*ι^6 + 181*ι^5 - 239*ι^4 - 181*ι^3 + 239*ι^2 + 181*ι - 239) * hι

theorem negPolylogAtZpp_six : negPolylogAtZpp 6 ι = 2039*ι + 483 := by
  simp [negPolylogAtZpp, negPolylogNum_six]
  linear_combination (ι^11 + 63*ι^10 + 601*ι^9 + 2037*ι^8 + 2759*ι^7 + 483*ι^6 - 2039*ι^5 - 483*ι^4 + 2039*ι^3 + 483*ι^2 - 2039*ι - 483) * hι

theorem negPolylogAtZpp_seven : negPolylogAtZpp 7 ι = -3109*ι - 16801 := by
  simp [negPolylogAtZpp, negPolylogNum_seven]
  linear_combination (ι^13 + 127*ι^12 + 1931*ι^11 + 10079*ι^10 + 23269*ι^9 + 21841*ι^8 - 3109*ι^7 - 16801*ι^6 + 3109*ι^5 + 16801*ι^4 - 3109*ι^3 - 16801*ι^2 + 3109*ι + 16801) * hι

theorem negPolylogAtZpp_eight : negPolylogAtZpp 8 ι = 89715 - 131545*ι := by
  simp [negPolylogAtZpp, negPolylogNum_eight]
  linear_combination (ι^15 + 255*ι^14 + 6049*ι^13 + 46365*ι^12 + 160775*ι^11 + 271155*ι^10 + 171865*ι^9 - 89715*ι^8 - 131545*ι^7 + 89715*ι^6 + 131545*ι^5 - 89715*ι^4 - 131545*ι^3 + 89715*ι^2 + 131545*ι - 89715) * hι

end ValuesZpp

/-! ## Values at `z′ = (1 + i)/2`: Gaussian integers, conjugate-inverse to `z″` -/

section ValuesZp

variable (u2 : Rˣ) (hu2 : (u2 : R) = 2) (hι : ι ^ 2 + 1 = 0)
include hu2 hι

omit hι in
private theorem cancel_pow_two (n : ℕ) {a b : R}
    (h : (2 : R) ^ n * a = (2 : R) ^ n * b) : a = b := by
  have hn := pow_two_mul_inv_u2 u2 hu2 n
  linear_combination ((u2⁻¹ : Rˣ) : R) ^ n * h + (b - a) * hn

theorem negPolylogAtZp_zero : negPolylogAtZp 0 u2 ι = ι := by
  apply cancel_pow_two u2 hu2 1
  have h2 := two_mul_inv_u2 u2 hu2
  simp only [negPolylogAtZp, negPolylogNum_zero, Polynomial.eval₂_X, pow_one]
  linear_combination (1 + ι) ^ 2 * h2 + hι

theorem negPolylogAtZp_one : negPolylogAtZp 1 u2 ι = ι - 1 := by
  apply cancel_pow_two u2 hu2 1
  have h2 := two_mul_inv_u2 u2 hu2
  simp only [negPolylogAtZp, negPolylogNum_one, Polynomial.eval₂_X, pow_one]
  linear_combination (1 + ι) ^ 2 * (1 + ι) * h2 + (ι + 3) * hι

theorem negPolylogAtZp_two : negPolylogAtZp 2 u2 ι = -ι - 3 := by
  apply cancel_pow_two u2 hu2 2
  have h2 := two_mul_inv_u2 u2 hu2
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  simp only [negPolylogAtZp, negPolylogNum_two]
  simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
    Polynomial.eval₂_X, Polynomial.eval₂_one, Polynomial.eval₂_ofNat]
  linear_combination ((1 + ι) ^ 5) * h4 + (2 * (1 + ι) ^ 4) * h2 + (ι ^ 3 + 7 * ι ^ 2 + 17 * ι + 15) * hι

theorem negPolylogAtZp_three : negPolylogAtZp 3 u2 ι = -11 * ι - 1 := by
  apply cancel_pow_two u2 hu2 3
  have h2 := two_mul_inv_u2 u2 hu2
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  simp only [negPolylogAtZp, negPolylogNum_three]
  simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
    Polynomial.eval₂_X, Polynomial.eval₂_one, Polynomial.eval₂_ofNat]
  linear_combination ((1 + ι) ^ 7) * h8 + (8 * (1 + ι) ^ 6) * h4 + (4 * (1 + ι) ^ 5) * h2
    + (ι ^ 5 + 15 * ι ^ 4 + 72 * ι ^ 3 + 160 * ι ^ 2 + 163 * ι + 21) * hι

theorem negPolylogAtZp_four : negPolylogAtZp 4 u2 ι = 45 - 25 * ι := by
  apply cancel_pow_two u2 hu2 4
  have h2 := two_mul_inv_u2 u2 hu2
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  have h16 := pow_two_mul_inv_u2 u2 hu2 4
  simp only [negPolylogAtZp, negPolylogNum_four]
  simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
    Polynomial.eval₂_X, Polynomial.eval₂_one, Polynomial.eval₂_ofNat]
  linear_combination ((1 + ι) ^ 9) * h16 + (22 * (1 + ι) ^ 8) * h8 + (44 * (1 + ι) ^ 7) * h4
    + (8 * (1 + ι) ^ 6) * h2
    + (ι ^ 7 + 31 * ι ^ 6 + 255 * ι ^ 5 + 985 * ι ^ 4 + 2075 * ι ^ 3 + 2341 * ι ^ 2 + 941 * ι - 645) * hι

theorem negPolylogAtZp_five : negPolylogAtZp 5 u2 ι = 181 * ι + 239 := by
  apply cancel_pow_two u2 hu2 5
  have h2 := two_mul_inv_u2 u2 hu2
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  have h16 := pow_two_mul_inv_u2 u2 hu2 4
  have h32 := pow_two_mul_inv_u2 u2 hu2 5
  simp only [negPolylogAtZp, negPolylogNum_five]
  simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
    Polynomial.eval₂_X, Polynomial.eval₂_one, Polynomial.eval₂_ofNat]
  linear_combination ((1 + ι) ^ 11) * h32 + (52 * (1 + ι) ^ 10) * h16 + (264 * (1 + ι) ^ 9) * h8
    + (208 * (1 + ι) ^ 8) * h4 + (16 * (1 + ι) ^ 7) * h2
    + (ι ^ 9 + 63 * ι ^ 8 + 838 * ι ^ 7 + 5026 * ι ^ 6 + 16916 * ι ^ 5 + 34468 * ι ^ 4 + 41898 * ι ^ 3 + 25166 * ι ^ 2 - 1109 * ι - 7107) * hι

theorem negPolylogAtZp_six : negPolylogAtZp 6 u2 ι = 2039 * ι - 483 := by
  apply cancel_pow_two u2 hu2 6
  have h2 := two_mul_inv_u2 u2 hu2
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  have h16 := pow_two_mul_inv_u2 u2 hu2 4
  have h32 := pow_two_mul_inv_u2 u2 hu2 5
  have h64 := pow_two_mul_inv_u2 u2 hu2 6
  simp only [negPolylogAtZp, negPolylogNum_six]
  simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
    Polynomial.eval₂_X, Polynomial.eval₂_one, Polynomial.eval₂_ofNat]
  linear_combination ((1 + ι) ^ 13) * h64 + (114 * (1 + ι) ^ 12) * h32 + (1208 * (1 + ι) ^ 11) * h16
    + (2416 * (1 + ι) ^ 10) * h8 + (912 * (1 + ι) ^ 9) * h4 + (32 * (1 + ι) ^ 8) * h2
    + (ι ^ 11 + 127 * ι ^ 10 + 2653 * ι ^ 9 + 23387 * ι ^ 8 + 114654 * ι ^ 7 + 350610 * ι ^ 6 + 698998 * ι ^ 5 + 899402 * ι ^ 4 + 676209 * ι ^ 3 + 180895 * ι ^ 2 - 83203 * ι + 35595) * hι

theorem negPolylogAtZp_seven : negPolylogAtZp 7 u2 ι = 3109 * ι - 16801 := by
  apply cancel_pow_two u2 hu2 7
  have h2 := two_mul_inv_u2 u2 hu2
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  have h16 := pow_two_mul_inv_u2 u2 hu2 4
  have h32 := pow_two_mul_inv_u2 u2 hu2 5
  have h64 := pow_two_mul_inv_u2 u2 hu2 6
  have h128 := pow_two_mul_inv_u2 u2 hu2 7
  simp only [negPolylogAtZp, negPolylogNum_seven]
  simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
    Polynomial.eval₂_X, Polynomial.eval₂_one, Polynomial.eval₂_ofNat]
  linear_combination ((1 + ι) ^ 15) * h128 + (240 * (1 + ι) ^ 14) * h64
    + (4764 * (1 + ι) ^ 13) * h32 + (19328 * (1 + ι) ^ 12) * h16 + (19056 * (1 + ι) ^ 11) * h8
    + (3840 * (1 + ι) ^ 10) * h4 + (64 * (1 + ι) ^ 9) * h2
    + (ι ^ 13 + 255 * ι ^ 12 + 8228 * ι ^ 11 + 103300 * ι ^ 10 + 703081 * ι ^ 9 + 2991551 * ι ^ 8 + 8527368 * ι ^ 7 + 16751848 * ι ^ 6 + 22537131 * ι ^ 5 + 19623621 * ι ^ 4 + 9165012 * ι ^ 3 + 694548 * ι ^ 2 + 147883 * ι + 2197821) * hι

theorem negPolylogAtZp_eight : negPolylogAtZp 8 u2 ι = -131545 * ι - 89715 := by
  apply cancel_pow_two u2 hu2 8
  have h2 := two_mul_inv_u2 u2 hu2
  have h4 := pow_two_mul_inv_u2 u2 hu2 2
  have h8 := pow_two_mul_inv_u2 u2 hu2 3
  have h16 := pow_two_mul_inv_u2 u2 hu2 4
  have h32 := pow_two_mul_inv_u2 u2 hu2 5
  have h64 := pow_two_mul_inv_u2 u2 hu2 6
  have h128 := pow_two_mul_inv_u2 u2 hu2 7
  have h256 := pow_two_mul_inv_u2 u2 hu2 8
  simp only [negPolylogAtZp, negPolylogNum_eight]
  simp only [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
    Polynomial.eval₂_X, Polynomial.eval₂_one, Polynomial.eval₂_ofNat]
  linear_combination ((1 + ι) ^ 17) * h256 + (494 * (1 + ι) ^ 16) * h128
    + (17172 * (1 + ι) ^ 15) * h64 + (124952 * (1 + ι) ^ 14) * h32 + (249904 * (1 + ι) ^ 13) * h16
    + (137376 * (1 + ι) ^ 12) * h8 + (15808 * (1 + ι) ^ 11) * h4 + (128 * (1 + ι) ^ 10) * h2
    + (ι ^ 15 + 511 * ι ^ 14 + 25211 * ι ^ 13 + 441981 * ι ^ 12 + 4056101 * ι ^ 11 + 23033307 * ι ^ 10 + 88193207 * ι ^ 9 + 238299937 * ι ^ 8 + 463357027 * ι ^ 7 + 646056477 * ι ^ 6 + 624519921 * ι ^ 5 + 382189431 * ι ^ 4 + 117129271 * ι ^ 3 + 19154761 * ι ^ 2 + 40762781 * ι + 23512875) * hι

end ValuesZp

/-! ## The per-tetrahedron jet at shape `z = i`, orders `ħ³ … ħ⁹` -/

/-- Numerator of the Faddeev coefficient `B_{2n}(1/2)/(2n)!` for `n = 2, 3, 4, 5`
(`7/5760, −31/967680, 127/154828800, −73/3503554560`). -/
def faddeevCoeffNum : ℕ → ℤ
  | 2 => 7
  | 3 => -31
  | 4 => 127
  | 5 => -73
  | _ => 0

/-- Denominator of the Faddeev coefficient `B_{2n}(1/2)/(2n)!` for `n = 2, 3, 4, 5`. -/
def faddeevCoeffDen : ℕ → ℕ
  | 2 => 5760
  | 3 => 967680
  | 4 => 154828800
  | 5 => 3503554560
  | _ => 1

/-- The per-tetrahedron coefficient of `ħ^{2n−1}` at shape parameter `z = i`,
parametrized by a unit `uDen : Rˣ` representing `faddeevCoeffDen n`:
`faddeevCoeffNum n · uDen⁻¹ · Li_{2−2n}(i)`. -/
noncomputable def jetAtI (n : ℕ) (u2 uDen : Rˣ) (ι : R) : R :=
  (faddeevCoeffNum n : R) * ((uDen⁻¹ : Rˣ) : R) * negPolylogAtI (2 * n - 2) u2 ι

section Jets

variable (u2 : Rˣ) (hu2 : (u2 : R) = 2) (hι : ι ^ 2 + 1 = 0)
include hu2 hι

theorem jetAtI_two (uDen : Rˣ) (hDen : (uDen : R) = faddeevCoeffDen 2) :
    (11520 : R) * jetAtI 2 u2 uDen ι = -7 * ι := by
  rw [jetAtI, show 2 * 2 - 2 = 2 from rfl, negPolylogAtI_two u2 hu2 hι]
  have h2 := two_mul_inv_u2 u2 hu2
  have hd : (5760 : R) * ((uDen⁻¹ : Rˣ) : R) = 1 := by
    rw [show (5760 : R) = (faddeevCoeffDen 2 : R) by norm_num [faddeevCoeffDen],
      ← hDen, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  simp only [faddeevCoeffNum, Int.cast_ofNat]
  linear_combination (-7 * ι) * hd + (-7 * ι * (5760 * ((uDen⁻¹ : Rˣ) : R))) * h2

theorem jetAtI_three (uDen : Rˣ) (hDen : (uDen : R) = faddeevCoeffDen 3) :
    (387072 : R) * jetAtI 3 u2 uDen ι = -31 * ι := by
  rw [jetAtI, show 2 * 3 - 2 = 4 from rfl, negPolylogAtI_four u2 hu2 hι]
  have h2 := two_mul_inv_u2 u2 hu2
  have hd : (967680 : R) * ((uDen⁻¹ : Rˣ) : R) = 1 := by
    rw [show (967680 : R) = (faddeevCoeffDen 3 : R) by norm_num [faddeevCoeffDen],
      ← hDen, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  simp only [faddeevCoeffNum, Int.cast_neg, Int.cast_ofNat]
  linear_combination (-31 * ι) * hd + (-31 * ι * (967680 * ((uDen⁻¹ : Rˣ) : R))) * h2

theorem jetAtI_four (uDen : Rˣ) (hDen : (uDen : R) = faddeevCoeffDen 4) :
    (309657600 : R) * jetAtI 4 u2 uDen ι = -7747 * ι := by
  rw [jetAtI, show 2 * 4 - 2 = 6 from rfl, negPolylogAtI_six u2 hu2 hι]
  have h2 := two_mul_inv_u2 u2 hu2
  have hd : (154828800 : R) * ((uDen⁻¹ : Rˣ) : R) = 1 := by
    rw [show (154828800 : R) = (faddeevCoeffDen 4 : R) by norm_num [faddeevCoeffDen],
      ← hDen, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  simp only [faddeevCoeffNum, Int.cast_ofNat]
  linear_combination (-7747 * ι) * hd + (-7747 * ι * (154828800 * ((uDen⁻¹ : Rˣ) : R))) * h2

theorem jetAtI_five (uDen : Rˣ) (hDen : (uDen : R) = faddeevCoeffDen 5) :
    (1401421824 : R) * jetAtI 5 u2 uDen ι = -20221 * ι := by
  rw [jetAtI, show 2 * 5 - 2 = 8 from rfl, negPolylogAtI_eight u2 hu2 hι]
  have h2 := two_mul_inv_u2 u2 hu2
  have hd : (3503554560 : R) * ((uDen⁻¹ : Rˣ) : R) = 1 := by
    rw [show (3503554560 : R) = (faddeevCoeffDen 5 : R) by norm_num [faddeevCoeffDen],
      ← hDen, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  simp only [faddeevCoeffNum, Int.cast_neg, Int.cast_ofNat]
  linear_combination (-20221 * ι) * hd + (-20221 * ι * (3503554560 * ((uDen⁻¹ : Rˣ) : R))) * h2

end Jets

end QOU.Core.OctahedralShapeDilogJet
