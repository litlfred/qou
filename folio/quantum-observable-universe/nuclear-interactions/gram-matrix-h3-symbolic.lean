import HeckeTemperleyLieb.HeckeH3GramNondegeneracy
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.LinearAlgebra.Matrix.Nondegenerate
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# `prop:gram-matrix-h3-symbolic` — ring-first statement and proof

Sibling Lean file for [`prop:gram-matrix-h3-symbolic`](gram-matrix-h3-symbolic.md).

The Gram matrix is `QOU.Machinery.H3.gramMatrix z h` of
`HeckeTemperleyLieb/HeckeH3GramNondegeneracy.lean`, whose entries are tied to
the Markov-trace pairing `tr_M(bᵢ bⱼ)` on the normal-form basis by
`QOU.Machinery.H3.gramMatrix_eq` and whose determinant is
`QOU.Machinery.H3.gramMatrix_det`:
`det G = -(z² - hz - 1)⁵ ((h² + 4)z² - (h³ + 4h)z - 1)`.

Ring form (§7c): `q⁻¹` is `qi` with `q · qi = 1`, `h = q - qi`, and the
canonical weight `z = q³/(q² + 1)` is `z (q² + 1) = q³`. Under these two
relations `q² + 1` is a unit (`(q² + 1)(z qi³) = 1`), so the denominators of
the statement are cleared and then cancelled without a field.

* Item 1: `gram_isSymm`, `gram_top_left` (any `z`, `h`).
* Item 2: `gram_det_factor`, `q⁸ det G = -(z - q)⁵(qz + 1)⁵((q²+1)z - q³)(q³z + qz + 1)`.
* Item 3: `gram_zD_mulVec_radical` (`G v = 0`), `gram_zD_det_eq_zero`,
  `gram_minor5_zD` (the leading `5 × 5` principal minor times `(q² + 1)¹⁰` is
  `-(q⁴ + 1)(q² - q + 1)⁴(q² + q + 1)⁴`), and over a strictly ordered
  commutative ring `gram_zD_radical_line` (every null vector is a multiple of
  `v`, so the rank is exactly 5) and `gram_zD_not_posDef`.
* Item 4: `gram_det_eq_zero_iff` over a domain.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gram-matrix-h3-symbolic.md
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

set_option autoImplicit false

namespace QOU.Nuclear.GramMatrixH3Symbolic

open QOU.Machinery.H3 Matrix

/-- The radical vector `(-q³, q², q², -q, -q, 1)`: `-q³ Σ_w (-q⁻¹)^{ℓ(w)} T_w`,
    the three-strand `q`-antisymmetriser in the normal-form basis. -/
def radicalVec {R : Type*} [CommRing R] (q : R) : Fin 6 → R :=
  ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1]

/-- The leading `5 × 5` principal submatrix (basis elements `b₀ … b₄`). -/
def gramMinor5 {R : Type*} [CommRing R] (z h : R) : Matrix (Fin 5) (Fin 5) R :=
  (gramMatrix z h).submatrix Fin.castSucc Fin.castSucc

section Ring

variable {R : Type*} [CommRing R]

/-- **Item 1.** The Gram matrix is symmetric, for every `z` and `h`. -/
theorem gram_isSymm (z h : R) : (gramMatrix z h).IsSymm := by
  refine Matrix.IsSymm.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;> rfl

/-- **Item 1.** `G[0,0] = tr_M(1) = 1`. -/
theorem gram_top_left (z h : R) : gramMatrix z h 0 0 = 1 := rfl

/-- `z² - hz - 1 = (z - q)(qz + 1)/q`, cleared: `q (z² - (q - qi) z - 1) = (z - q)(qz + 1)`. -/
theorem quad_factor_cleared (q qi z : R) (hqi : q * qi = 1) :
    q * (z ^ 2 - (q - qi) * z - 1) = (z - q) * (q * z + 1) := by
  linear_combination z * hqi

/-- `q³((h² + 4)z² - (h³ + 4h)z - 1) = ((q² + 1)z - q³)(q³z + qz + 1)` at `h = q - qi`. -/
theorem markov_factor_cleared (q qi z : R) (hqi : q * qi = 1) :
    q ^ 3 * (((q - qi) ^ 2 + 4) * z ^ 2 - ((q - qi) ^ 3 + 4 * (q - qi)) * z - 1)
      = ((q ^ 2 + 1) * z - q ^ 3) * (q ^ 3 * z + q * z + 1) := by
  linear_combination
    (-z * (-3 * q ^ 4 + 3 * q ^ 3 * qi + 2 * q ^ 3 * z - q ^ 2 * qi ^ 2 - q ^ 2 * qi * z - q ^ 2
      - q * qi - q * z - 1)) * hqi

/-- **Item 2.** The determinant factorisation with the denominator `q⁸` cleared:
    `q⁸ det G(q, z) = -(z - q)⁵ (qz + 1)⁵ ((q² + 1)z - q³)(q³z + qz + 1)`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gram-matrix-h3-symbolic.md
theorem gram_det_factor (q qi z : R) (hqi : q * qi = 1) :
    q ^ 8 * (gramMatrix z (q - qi)).det
      = -((z - q) ^ 5 * (q * z + 1) ^ 5 * ((q ^ 2 + 1) * z - q ^ 3)
          * (q ^ 3 * z + q * z + 1)) := by
  rw [gramMatrix_det]
  have e1 := quad_factor_cleared q qi z hqi
  have e2 := markov_factor_cleared q qi z hqi
  have : q ^ 8 * (-(z ^ 2 - (q - qi) * z - 1) ^ 5 *
        (((q - qi) ^ 2 + 4) * z ^ 2 - ((q - qi) ^ 3 + 4 * (q - qi)) * z - 1))
      = -((q * (z ^ 2 - (q - qi) * z - 1)) ^ 5 *
        (q ^ 3 * (((q - qi) ^ 2 + 4) * z ^ 2 - ((q - qi) ^ 3 + 4 * (q - qi)) * z - 1))) := by
    ring
  rw [this, e1, e2]; ring

/-- At the canonical weight, `q² + 1` is a unit: `(q² + 1)(z qi³) = 1`. -/
theorem sq_add_one_mul_inv (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 2 + 1) * (z * qi ^ 3) = 1 := by
  linear_combination qi ^ 3 * hz + (q ^ 2 * qi ^ 2 + q * qi + 1) * hqi

/-- Cancel the unit `q^B (q² + 1)^K` at the canonical weight. -/
theorem cancel_units (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (B K : ℕ) (X : R) (key : q ^ B * (q ^ 2 + 1) ^ K * X = 0) : X = 0 := by
  have hw := sq_add_one_mul_inv q qi z hqi hz
  have hX : X = (q * qi) ^ B * ((q ^ 2 + 1) * (z * qi ^ 3)) ^ K * X := by
    rw [hqi, hw]; ring
  rw [hX, mul_pow q qi, mul_pow (q ^ 2 + 1)]
  linear_combination (qi ^ B * (z * qi ^ 3) ^ K) * key

/-- Row form of `G v = 0` at the canonical weight. -/
theorem gram_zD_row_radical (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (i : Fin 6) : (∑ j : Fin 6, gramMatrix z (q - qi) i j * radicalVec q j) = 0 := by
  fin_cases i
  · have key : q ^ 1 * (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrix z (q - qi) 0 j * radicalVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrix, radicalVec, Matrix.of_apply, Matrix.cons_val, Matrix.cons_val_zero]
      linear_combination (-q^4*z^2 - 2*q^2*z^2 - z^2) * hqi + (q^5 - q^4*z + 2*q^3 - 2*q^2*z + q - z) * hz
    exact cancel_units q qi z hqi hz 1 2 _ key
  · have key : q ^ 2 * (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrix z (q - qi) 1 j * radicalVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrix, radicalVec, Matrix.of_apply, Matrix.cons_val, Matrix.cons_val_zero]
      linear_combination (-q^7*z + q^5*qi*z^2 - 3*q^5*z + q^4*z^2 + 2*q^3*qi*z^2 - 3*q^3*z + 2*q^2*z^2 + q*qi*z^2 - q*z + z^2) * hqi + (-q^5 + q^4*z - 2*q^3 + 2*q^2*z - q + z) * hz
    exact cancel_units q qi z hqi hz 2 2 _ key
  · have key : q ^ 2 * (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrix z (q - qi) 2 j * radicalVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrix, radicalVec, Matrix.of_apply, Matrix.cons_val, Matrix.cons_val_zero]
      linear_combination (-q^7*z + q^5*qi*z^2 - 3*q^5*z + q^4*z^2 + 2*q^3*qi*z^2 - 3*q^3*z + 2*q^2*z^2 + q*qi*z^2 - q*z + z^2) * hqi + (-q^5 + q^4*z - 2*q^3 + 2*q^2*z - q + z) * hz
    exact cancel_units q qi z hqi hz 2 2 _ key
  · have key : q ^ 3 * (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrix z (q - qi) 3 j * radicalVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrix, radicalVec, Matrix.of_apply, Matrix.cons_val, Matrix.cons_val_zero]
      linear_combination (-q^8*z^2 + q^7*qi*z^2 + q^7*z - q^6*qi^2*z^2 + q^6*qi*z - 3*q^6*z^2 + q^5*qi*z^2 + 3*q^5*z - 2*q^4*qi^2*z^2 + 2*q^4*qi*z - 4*q^4*z^2 - q^3*qi*z^2 + 3*q^3*z - q^2*qi^2*z^2 + q^2*qi*z - 3*q^2*z^2 - q*qi*z^2 + q*z - z^2) * hqi + (q^5 - q^4*z + 2*q^3 - 2*q^2*z + q - z) * hz
    exact cancel_units q qi z hqi hz 3 2 _ key
  · have key : q ^ 3 * (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrix z (q - qi) 4 j * radicalVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrix, radicalVec, Matrix.of_apply, Matrix.cons_val, Matrix.cons_val_zero]
      linear_combination (-q^8*z^2 + q^7*qi*z^2 + q^7*z - q^6*qi^2*z^2 + q^6*qi*z - 3*q^6*z^2 + q^5*qi*z^2 + 3*q^5*z - 2*q^4*qi^2*z^2 + 2*q^4*qi*z - 4*q^4*z^2 - q^3*qi*z^2 + 3*q^3*z - q^2*qi^2*z^2 + q^2*qi*z - 3*q^2*z^2 - q*qi*z^2 + q*z - z^2) * hqi + (q^5 - q^4*z + 2*q^3 - 2*q^2*z + q - z) * hz
    exact cancel_units q qi z hqi hz 3 2 _ key
  · have key : q ^ 4 * (q ^ 2 + 1) ^ 2 * (∑ j : Fin 6, gramMatrix z (q - qi) 5 j * radicalVec q j) = 0 := by
      rw [Fin.sum_univ_six]
      simp only [gramMatrix, radicalVec, Matrix.of_apply, Matrix.cons_val, Matrix.cons_val_zero]
      linear_combination (-q^10*z^2 + 2*q^9*qi*z^2 - q^9*z - 2*q^8*qi^2*z^2 + q^8*qi*z - 2*q^8*z^2 + q^7*qi^3*z^2 - q^7*qi^2*z + 5*q^7*qi*z^2 - 4*q^7*z - 3*q^6*qi^2*z^2 + q^6*qi*z + 2*q^5*qi^3*z^2 - 2*q^5*qi^2*z + 5*q^5*qi*z^2 - 6*q^5*z - q^4*qi*z + 3*q^4*z^2 + q^3*qi^3*z^2 - q^3*qi^2*z + 3*q^3*qi*z^2 - 4*q^3*z + q^2*qi^2*z^2 - q^2*qi*z + 3*q^2*z^2 + q*qi*z^2 - q*z + z^2) * hqi + (-q^5 + q^4*z - 2*q^3 + 2*q^2*z - q + z) * hz
    exact cancel_units q qi z hqi hz 4 2 _ key

/-- **Item 3.** At `z (q² + 1) = q³` the antisymmetriser spans part of the
    radical: `G v = 0`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gram-matrix-h3-symbolic.md
theorem gram_zD_mulVec_radical (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    gramMatrix z (q - qi) *ᵥ radicalVec q = 0 := by
  funext i
  simp only [Matrix.mulVec, dotProduct, Pi.zero_apply]
  exact gram_zD_row_radical q qi z hqi hz i

theorem radicalVec_last (q : R) : radicalVec q 5 = 1 := rfl

theorem radicalVec_ne_zero [Nontrivial R] (q : R) : radicalVec q ≠ 0 := by
  intro h
  have := congrFun h 5
  rw [radicalVec_last] at this
  exact one_ne_zero this

/-- **Item 3.** `det G = 0` at the canonical weight (from the factorisation:
    the factor `(q² + 1)z - q³` vanishes). -/
theorem gram_zD_det_eq_zero (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (gramMatrix z (q - qi)).det = 0 := by
  have h8 := gram_det_factor q qi z hqi
  have h0 : (q ^ 2 + 1) * z - q ^ 3 = 0 := by linear_combination hz
  rw [h0] at h8
  exact cancel_units q qi z hqi hz 8 0 _ (by rw [pow_zero, mul_one, h8]; ring)

/-- The leading `5 × 5` minor for generic `z, h`:
    `(2z² - 2hz - 1)(z² - hz - 1)⁴`. -/
theorem gramMinor5_det (z h : R) :
    (gramMinor5 z h).det = (2 * z ^ 2 - 2 * h * z - 1) * (z ^ 2 - h * z - 1) ^ 4 := by
  rw [Matrix.det_fin_five]
  simp only [gramMinor5, gramMatrix, Matrix.submatrix_apply, Matrix.of_apply]
  simp [Fin.castSucc]
  ring

/-- At the canonical weight, `(q² + 1)² (z² - hz - 1) = -(q⁴ + q² + 1)`. -/
theorem quad_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * (z ^ 2 - (q - qi) * z - 1) = -(q ^ 4 + q ^ 2 + 1) := by
  linear_combination (q ^ 2 * qi + q ^ 2 * z - q + qi + z) * hz + (q ^ 4 + q ^ 2) * hqi

/-- **Item 3, the minor.** `(q² + 1)¹⁰ · det G₅ = -(q⁴ + 1)(q² - q + 1)⁴(q² + q + 1)⁴`
    at the canonical weight. -/
theorem gram_minor5_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 2 + 1) ^ 10 * (gramMinor5 z (q - qi)).det
      = -((q ^ 4 + 1) * (q ^ 2 - q + 1) ^ 4 * (q ^ 2 + q + 1) ^ 4) := by
  rw [gramMinor5_det]
  have e := quad_zD q qi z hqi hz
  have : (q ^ 2 + 1) ^ 10 * ((2 * z ^ 2 - 2 * (q - qi) * z - 1) * (z ^ 2 - (q - qi) * z - 1) ^ 4)
      = (2 * ((q ^ 2 + 1) ^ 2 * (z ^ 2 - (q - qi) * z - 1)) + (q ^ 2 + 1) ^ 2)
        * ((q ^ 2 + 1) ^ 2 * (z ^ 2 - (q - qi) * z - 1)) ^ 4 := by ring
  rw [this, e]; ring

end Ring

section Domain

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **Item 4.** Over a domain, `det G(q, z) = 0` exactly at the four roots
    `z = q`, `qz + 1 = 0`, `(q² + 1)z = q³`, `(q³ + q)z + 1 = 0`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gram-matrix-h3-symbolic.md
theorem gram_det_eq_zero_iff (q qi z : R) (hqi : q * qi = 1) :
    (gramMatrix z (q - qi)).det = 0 ↔
      z = q ∨ q * z + 1 = 0 ∨ (q ^ 2 + 1) * z = q ^ 3 ∨ q ^ 3 * z + q * z + 1 = 0 := by
  have h8 := gram_det_factor q qi z hqi
  have hq : q ^ 8 ≠ 0 := by
    have : q ≠ 0 := by rintro rfl; simp at hqi
    exact pow_ne_zero _ this
  constructor
  · intro hd
    rw [hd, mul_zero] at h8
    have h8' : (z - q) ^ 5 * (q * z + 1) ^ 5 * ((q ^ 2 + 1) * z - q ^ 3)
        * (q ^ 3 * z + q * z + 1) = 0 := by linear_combination h8
    rcases mul_eq_zero.mp h8' with h | h
    · rcases mul_eq_zero.mp h with h | h
      · rcases mul_eq_zero.mp h with h | h
        · exact Or.inl (sub_eq_zero.mp (pow_eq_zero_iff (by norm_num) |>.mp h))
        · exact Or.inr (Or.inl (pow_eq_zero_iff (by norm_num) |>.mp h))
      · exact Or.inr (Or.inr (Or.inl (sub_eq_zero.mp h)))
    · exact Or.inr (Or.inr (Or.inr h))
  · intro hroots
    have hprod : (z - q) ^ 5 * (q * z + 1) ^ 5 * ((q ^ 2 + 1) * z - q ^ 3)
        * (q ^ 3 * z + q * z + 1) = 0 := by
      rcases hroots with h | h | h | h
      · rw [h, sub_self]; ring
      · rw [h]; ring
      · rw [h, sub_self]; ring
      · rw [h]; ring
    rw [hprod, neg_zero] at h8
    exact (mul_eq_zero.mp h8).resolve_left hq

end Domain

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The leading minor is non-zero at the canonical weight (strictly ordered ring). -/
theorem gram_minor5_zD_ne_zero (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (gramMinor5 z (q - qi)).det ≠ 0 := by
  intro h0
  have hm := gram_minor5_zD q qi z hqi hz
  rw [h0, mul_zero] at hm
  have h1 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (2 * q - 1)]
  have h2 : 0 < q ^ 2 + q + 1 := by nlinarith [sq_nonneg (2 * q + 1)]
  have : 0 < (q ^ 4 + 1) * (q ^ 2 - q + 1) ^ 4 * (q ^ 2 + q + 1) ^ 4 := by positivity
  linarith

/-- **Item 3, rank exactly 5.** Over a strictly ordered commutative ring, at the
    canonical weight every null vector of `G` is a multiple of `v`: the radical
    is the line through the antisymmetriser. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gram-matrix-h3-symbolic.md
theorem gram_zD_radical_line (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (w : Fin 6 → R) (hw : gramMatrix z (q - qi) *ᵥ w = 0) : w = w 5 • radicalVec q := by
  set u : Fin 6 → R := w - w 5 • radicalVec q with hu
  have hGu : gramMatrix z (q - qi) *ᵥ u = 0 := by
    rw [hu, Matrix.mulVec_sub, Matrix.mulVec_smul, hw, gram_zD_mulVec_radical q qi z hqi hz,
      smul_zero, sub_zero]
  have hu5 : u 5 = 0 := by
    simp [hu, radicalVec_last]
  have hmin : gramMinor5 z (q - qi) *ᵥ (fun j : Fin 5 => u (Fin.castSucc j)) = 0 := by
    funext i
    have hi := congrFun hGu (Fin.castSucc i)
    simp only [Matrix.mulVec, dotProduct, Pi.zero_apply] at hi ⊢
    rw [Fin.sum_univ_castSucc] at hi
    have hl : (Fin.last 5 : Fin 6) = 5 := rfl
    rw [hl, hu5, mul_zero, add_zero] at hi
    simpa [gramMinor5] using hi
  have h0 := Matrix.eq_zero_of_mulVec_eq_zero (gram_minor5_zD_ne_zero q qi z hqi hz) hmin
  have hu0 : u = 0 := by
    funext j
    refine Fin.lastCases ?_ (fun k => ?_) j
    · exact hu5
    · exact congrFun h0 k
  have := congrArg (· + w 5 • radicalVec q) hu0
  simpa [hu] using this

/-- **Item 3, not positive definite.** `v ≠ 0` and `vᵀ G v = 0`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gram-matrix-h3-symbolic.md
theorem gram_zD_not_posDef (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    ¬ ∀ w : Fin 6 → R, w ≠ 0 → 0 < w ⬝ᵥ (gramMatrix z (q - qi) *ᵥ w) := by
  intro hpd
  have := hpd (radicalVec q) (radicalVec_ne_zero q)
  rw [gram_zD_mulVec_radical q qi z hqi hz, dotProduct_zero] at this
  exact lt_irrefl _ this

/-- **Package for `prop:gram-matrix-h3-symbolic`.** Items 1–3 at the canonical
    weight over a strictly ordered commutative ring (item 2 and the generic
    parts of 1 hold over any commutative ring; item 4 is
    `gram_det_eq_zero_iff`, over any domain). -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/gram-matrix-h3-symbolic.md
theorem gram_matrix_h3_symbolic_package (q qi z : R) (hqi : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (gramMatrix z (q - qi)).IsSymm ∧ gramMatrix z (q - qi) 0 0 = 1 ∧
    (∀ z' : R, q ^ 8 * (gramMatrix z' (q - qi)).det
      = -((z' - q) ^ 5 * (q * z' + 1) ^ 5 * ((q ^ 2 + 1) * z' - q ^ 3)
          * (q ^ 3 * z' + q * z' + 1))) ∧
    (gramMatrix z (q - qi)).det = 0 ∧
    gramMatrix z (q - qi) *ᵥ radicalVec q = 0 ∧
    (∀ w : Fin 6 → R, gramMatrix z (q - qi) *ᵥ w = 0 → w = w 5 • radicalVec q) ∧
    (q ^ 2 + 1) ^ 10 * (gramMinor5 z (q - qi)).det
      = -((q ^ 4 + 1) * (q ^ 2 - q + 1) ^ 4 * (q ^ 2 + q + 1) ^ 4) ∧
    ¬ (∀ w : Fin 6 → R, w ≠ 0 → 0 < w ⬝ᵥ (gramMatrix z (q - qi) *ᵥ w)) ∧
    (∀ z' : R, (gramMatrix z' (q - qi)).det = 0 ↔
      z' = q ∨ q * z' + 1 = 0 ∨ (q ^ 2 + 1) * z' = q ^ 3 ∨ q ^ 3 * z' + q * z' + 1 = 0) :=
  ⟨gram_isSymm _ _, gram_top_left _ _, fun z' => gram_det_factor q qi z' hqi,
    gram_zD_det_eq_zero q qi z hqi hz, gram_zD_mulVec_radical q qi z hqi hz,
    gram_zD_radical_line q qi z hqi hz, gram_minor5_zD q qi z hqi hz,
    gram_zD_not_posDef q qi z hqi hz, fun z' => gram_det_eq_zero_iff q qi z' hqi⟩

end Ordered

end QOU.Nuclear.GramMatrixH3Symbolic
