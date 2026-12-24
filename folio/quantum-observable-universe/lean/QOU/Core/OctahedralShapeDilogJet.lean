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

-- Ref: [andersen-kashaev2011] J. E. Andersen, R. Kashaev, A TQFT from quantum Teichmüller theory, arXiv:1109.6295.
-- Ref: [garoufalidis-kashaev2021] S. Garoufalidis, R. Kashaev, Resurgence of Faddeev's quantum dilogarithm, arXiv:2008.12465.
-- Ref: [thurston1979] W. P. Thurston, The Geometry and Topology of Three-Manifolds, ch. 6 (Whitehead link and Borromean rings as octahedra).
-- Ref: [oeis-A000111] Euler zigzag numbers, https://oeis.org/A000111
-/

set_option linter.unusedSectionVars false

namespace QOU.Core.OctahedralShapeDilogJet

open Polynomial
open QOU.Core.FourOneShapeDilogJet

variable {R : Type*} [Field R] [CharZero R] {ι : R}

/-! ## The three shape parameters of the `ζ₄` tetrahedron -/

section Shapes

variable (hι : ι ^ 2 + 1 = 0)
include hι

/-- `z′ = (1 + i)/2` is `1/(1 − z)` for `z = i`. -/
theorem shape_prime : (1 - ι) * ((1 + ι) / 2) = 1 := by
  linear_combination (-1 / 2 : R) * hι

/-- `z″ = 1 + i` is `1 − 1/z` for `z = i`, i.e. `z·(1 − z″) = 1`. -/
theorem shape_double_prime : ι * (1 - (1 + ι)) = 1 := by
  linear_combination (-1 : R) * hι

/-- `z·z′·z″ = −1`. -/
theorem shape_product : ι * ((1 + ι) / 2) * (1 + ι) = -1 := by
  linear_combination ((ι + 2) / 2) * hι

/-- `1 − z″ = −i` is a unit with inverse `i`. -/
theorem oneSub_zpp_mul : (1 - (1 + ι)) * ι = 1 := by
  linear_combination (-1 : R) * hι

/-- `1 − z′ = (1 − i)/2` has inverse `1 + i`. -/
theorem oneSub_zp_mul : (1 - (1 + ι) / 2) * (1 + ι) = 1 := by
  linear_combination (-1 / 2 : R) * hι

end Shapes

/-! ## `Li_{−m}` at the three shape parameters, denominators cleared -/

/-- `Li_{−m}(i) = P_m(i)/(1 − i)^{m+1}`, with `(1 − i)⁻¹ = (1 + i)/2`. -/
noncomputable def negPolylogAtI (m : ℕ) (ι : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) ι * ((1 + ι) / 2) ^ (m + 1)

/-- `Li_{−m}(1 + i) = P_m(1 + i)/(−i)^{m+1} = P_m(1 + i)·i^{m+1}`. -/
noncomputable def negPolylogAtZpp (m : ℕ) (ι : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) (1 + ι) * ι ^ (m + 1)

/-- `Li_{−m}((1 + i)/2) = P_m((1 + i)/2)·(1 + i)^{m+1}`. -/
noncomputable def negPolylogAtZp (m : ℕ) (ι : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) ((1 + ι) / 2) * (1 + ι) ^ (m + 1)

section Specs

variable (hι : ι ^ 2 + 1 = 0)
include hι

/-- `(1 − i)^{m+1} · Li_{−m}(i) = P_m(i)`. -/
theorem negPolylogAtI_spec (m : ℕ) :
    (1 - ι) ^ (m + 1) * negPolylogAtI m ι = (negPolylogNum m).eval₂ (Int.castRingHom R) ι := by
  unfold negPolylogAtI
  rw [mul_comm, mul_assoc, ← mul_pow, mul_comm _ (1 - ι), shape_prime hι, one_pow, mul_one]

/-- `(1 − (1 + i))^{m+1} · Li_{−m}(1 + i) = P_m(1 + i)`. -/
theorem negPolylogAtZpp_spec (m : ℕ) :
    (1 - (1 + ι)) ^ (m + 1) * negPolylogAtZpp m ι
      = (negPolylogNum m).eval₂ (Int.castRingHom R) (1 + ι) := by
  unfold negPolylogAtZpp
  rw [mul_comm, mul_assoc, ← mul_pow, mul_comm ι, oneSub_zpp_mul hι, one_pow, mul_one]

/-- `(1 − (1 + i)/2)^{m+1} · Li_{−m}((1 + i)/2) = P_m((1 + i)/2)`. -/
theorem negPolylogAtZp_spec (m : ℕ) :
    (1 - (1 + ι) / 2) ^ (m + 1) * negPolylogAtZp m ι
      = (negPolylogNum m).eval₂ (Int.castRingHom R) ((1 + ι) / 2) := by
  unfold negPolylogAtZp
  rw [mul_comm, mul_assoc, ← mul_pow, mul_comm (1 + ι), oneSub_zp_mul hι, one_pow, mul_one]

end Specs

/-! ## Values at `z = i`: Euler zigzag numbers -/

section ValuesI

variable (hι : ι ^ 2 + 1 = 0)
include hι

theorem negPolylogAtI_zero : negPolylogAtI 0 ι = ι/2 - 1/2 := by
  simp [negPolylogAtI, negPolylogNum_zero]
  linear_combination (1/2) * hι

theorem negPolylogAtI_one : negPolylogAtI 1 ι = -1/2 := by
  simp [negPolylogAtI, negPolylogNum_one]
  linear_combination (ι/4 + 1/2) * hι

theorem negPolylogAtI_two : negPolylogAtI 2 ι = -ι/2 := by
  simp [negPolylogAtI, negPolylogNum_two]
  linear_combination (ι^3/8 + ι^2/2 + 5*ι/8) * hι

theorem negPolylogAtI_three : negPolylogAtI 3 ι = 1 := by
  simp [negPolylogAtI, negPolylogNum_three]
  linear_combination (ι^5/16 + ι^4/2 + 11*ι^3/8 + 3*ι^2/2 + ι/16 - 1) * hι

theorem negPolylogAtI_four : negPolylogAtI 4 ι = 5*ι/2 := by
  simp [negPolylogAtI, negPolylogNum_four]
  linear_combination (ι^7/32 + ι^6/2 + 75*ι^5/32 + 5*ι^4 + 155*ι^3/32 + ι^2/2 - 79*ι/32) * hι

theorem negPolylogAtI_five : negPolylogAtI 5 ι = -8 := by
  simp [negPolylogAtI, negPolylogNum_five]
  linear_combination (ι^9/64 + ι^8/2 + 59*ι^7/16 + 25*ι^6/2 + 723*ι^5/32 + 41*ι^4/2 + 59*ι^3/16 - 15*ι^2/2 + ι/64 + 8) * hι

theorem negPolylogAtI_six : negPolylogAtI 6 ι = -61*ι/2 := by
  simp [negPolylogAtI, negPolylogNum_six]
  linear_combination (ι^11/128 + ι^10/2 + 721*ι^9/128 + 28*ι^8 + 4911*ι^7/64 + 123*ι^6 + 6863*ι^5/64 + 28*ι^4 - 3183*ι^3/128 + ι^2/2 + 3905*ι/128) * hι

theorem negPolylogAtI_seven : negPolylogAtI 7 ι = 136 := by
  simp [negPolylogAtI, negPolylogNum_seven]
  linear_combination (ι^13/256 + ι^12/2 + 1089*ι^11/128 + 119*ι^10/2 + 58479*ι^9/256 + 536*ι^8 + 50311*ι^7/64 + 672*ι^6 + 58479*ι^5/256 - 153*ι^4/2 + 1089*ι^3/128 + 273*ι^2/2 + ι/256 - 136) * hι

theorem negPolylogAtI_eight : negPolylogAtI 8 ι = 1385*ι/2 := by
  simp [negPolylogAtI, negPolylogNum_eight]
  linear_combination (ι^15/512 + ι^14/2 + 6551*ι^13/512 + 123*ι^12 + 325061*ι^11/512 + 4047*ι^10/2 + 2160227*ι^9/512 + 5786*ι^8 + 2514787*ι^7/512 + 4047*ι^6/2 - 29499*ι^5/512 + 123*ι^4 + 361111*ι^3/512 + ι^2/2 - 354559*ι/512) * hι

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

variable (hι : ι ^ 2 + 1 = 0)
include hι

theorem negPolylogAtZp_zero : negPolylogAtZp 0 ι = ι := by
  simp [negPolylogAtZp, negPolylogNum_zero]
  linear_combination (1/2) * hι

theorem negPolylogAtZp_one : negPolylogAtZp 1 ι = ι - 1 := by
  simp [negPolylogAtZp, negPolylogNum_one]
  linear_combination (ι/2 + 3/2) * hι

theorem negPolylogAtZp_two : negPolylogAtZp 2 ι = -ι - 3 := by
  simp [negPolylogAtZp, negPolylogNum_two]
  linear_combination (ι^3/4 + 7*ι^2/4 + 17*ι/4 + 15/4) * hι

theorem negPolylogAtZp_three : negPolylogAtZp 3 ι = -11*ι - 1 := by
  simp [negPolylogAtZp, negPolylogNum_three]
  linear_combination (ι^5/8 + 15*ι^4/8 + 9*ι^3 + 20*ι^2 + 163*ι/8 + 21/8) * hι

theorem negPolylogAtZp_four : negPolylogAtZp 4 ι = 45 - 25*ι := by
  simp [negPolylogAtZp, negPolylogNum_four]
  linear_combination (ι^7/16 + 31*ι^6/16 + 255*ι^5/16 + 985*ι^4/16 + 2075*ι^3/16 + 2341*ι^2/16 + 941*ι/16 - 645/16) * hι

theorem negPolylogAtZp_five : negPolylogAtZp 5 ι = 181*ι + 239 := by
  simp [negPolylogAtZp, negPolylogNum_five]
  linear_combination (ι^9/32 + 63*ι^8/32 + 419*ι^7/16 + 2513*ι^6/16 + 4229*ι^5/8 + 8617*ι^4/8 + 20949*ι^3/16 + 12583*ι^2/16 - 1109*ι/32 - 7107/32) * hι

theorem negPolylogAtZp_six : negPolylogAtZp 6 ι = 2039*ι - 483 := by
  simp [negPolylogAtZp, negPolylogNum_six]
  linear_combination (ι^11/64 + 127*ι^10/64 + 2653*ι^9/64 + 23387*ι^8/64 + 57327*ι^7/32 + 175305*ι^6/32 + 349499*ι^5/32 + 449701*ι^4/32 + 676209*ι^3/64 + 180895*ι^2/64 - 83203*ι/64 + 35595/64) * hι

theorem negPolylogAtZp_seven : negPolylogAtZp 7 ι = 3109*ι - 16801 := by
  simp [negPolylogAtZp, negPolylogNum_seven]
  linear_combination (ι^13/128 + 255*ι^12/128 + 2057*ι^11/32 + 25825*ι^10/32 + 703081*ι^9/128 + 2991551*ι^8/128 + 1065921*ι^7/16 + 2093981*ι^6/16 + 22537131*ι^5/128 + 19623621*ι^4/128 + 2291253*ι^3/32 + 173637*ι^2/32 + 147883*ι/128 + 2197821/128) * hι

theorem negPolylogAtZp_eight : negPolylogAtZp 8 ι = -131545*ι - 89715 := by
  simp [negPolylogAtZp, negPolylogNum_eight]
  linear_combination (ι^15/256 + 511*ι^14/256 + 25211*ι^13/256 + 441981*ι^12/256 + 4056101*ι^11/256 + 23033307*ι^10/256 + 88193207*ι^9/256 + 238299937*ι^8/256 + 463357027*ι^7/256 + 646056477*ι^6/256 + 624519921*ι^5/256 + 382189431*ι^4/256 + 117129271*ι^3/256 + 19154761*ι^2/256 + 40762781*ι/256 + 23512875/256) * hι

end ValuesZp

/-! ## The per-tetrahedron jet at shape `z = i`, orders `ħ³ … ħ⁹` -/

/-- The Faddeev coefficient `B_{2n}(1/2)/(2n)!` for `n = 2, 3, 4, 5`
(`7/5760, −31/967680, 127/154828800, −73/3503554560`); cited values of the Bernoulli
polynomial at `1/2`, `B_{2n}(1/2) = (2^{1−2n} − 1)·B_{2n}`. Other `n` are not used here. -/
def faddeevCoeff : ℕ → ℚ
  | 2 => 7 / 5760
  | 3 => -31 / 967680
  | 4 => 127 / 154828800
  | 5 => -73 / 3503554560
  | _ => 0

/-- The per-tetrahedron coefficient of `ħ^{2n−1}` at shape parameter `z = i`:
`B_{2n}(1/2)/(2n)! · Li_{2−2n}(i)`. -/
noncomputable def jetAtI (n : ℕ) (ι : R) : R := (faddeevCoeff n : R) * negPolylogAtI (2 * n - 2) ι

section Jets

variable (hι : ι ^ 2 + 1 = 0)
include hι

theorem jetAtI_two : jetAtI 2 ι = -7 / 11520 * ι := by
  rw [jetAtI, show 2 * 2 - 2 = 2 from rfl, negPolylogAtI_two hι]
  simp [faddeevCoeff]; ring

theorem jetAtI_three : jetAtI 3 ι = -31 / 387072 * ι := by
  rw [jetAtI, show 2 * 3 - 2 = 4 from rfl, negPolylogAtI_four hι]
  simp [faddeevCoeff]; ring

theorem jetAtI_four : jetAtI 4 ι = -7747 / 309657600 * ι := by
  rw [jetAtI, show 2 * 4 - 2 = 6 from rfl, negPolylogAtI_six hι]
  simp [faddeevCoeff]; ring

theorem jetAtI_five : jetAtI 5 ι = -20221 / 1401421824 * ι := by
  rw [jetAtI, show 2 * 5 - 2 = 8 from rfl, negPolylogAtI_eight hι]
  simp [faddeevCoeff]; ring

end Jets

end QOU.Core.OctahedralShapeDilogJet
