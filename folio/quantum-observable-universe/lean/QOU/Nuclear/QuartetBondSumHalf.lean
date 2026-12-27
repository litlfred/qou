import Mathlib.Tactic

/-!
# Six bonds on four strands: the quartet's half-bond share from the bond algebra

Bean `qou-h1e0`. Audit `docs/audits/2026-12-27-quartet-bond-sum-half.md`. Builds on `BondEnergyPerContact`
(#20274: two bonds sharing a strand sum to `0, d ∓ 1`, never `2d`) and `QuartetLoopHalf`.

Four strands of one rank-two fibre close to the vacuum in a two-dimensional module (Temperley–Lieb, diagram basis
`a = (12)(34)`, `b = (14)(23)`). The bonds of neighbouring strands act as `e₁, e₂, e₃` (`eᵢ² = d eᵢ`,
`eᵢ e_{i±1} eᵢ = eᵢ`, `d = q + q⁻¹`), and the bond of two non-neighbouring strands is a neighbouring bond carried
across by the braid `σ = q − e` (the corpus bond `e = q − σ`), with `σ⁻¹ = q⁻¹ − e`, all crossings the same way:
`e₁₃ = σ₂ e₁ σ₂⁻¹`, `e₂₄ = σ₃ e₂ σ₃⁻¹`, `e₁₄ = σ₃ σ₂ e₁ σ₂⁻¹ σ₃⁻¹`.

* `tl_relations`, `braid_inverse`: the matrices satisfy the Temperley–Lieb relations and `σ σ⁻¹ = 1`.
* `six_bond_sum`: the six bonds sum to `3d · 1 − (q − q⁻¹)² · J`, `J` the swap of `a` and `b`.
* `six_bond_sum_classical`: at `q = 1` the sum is `3d · 1 = 6 · 1`: each of the six bonds carries half of a full bond
  `d`, against the whole bond of two strands. This is the `½` of the quartet cell (`QuartetLoopHalf`) read from the
  bond algebra.
* `six_bond_sum_top`: in `q` the larger value is `3d + (q − q⁻¹)²`, on `a − b`.

`q` is a unit of a commutative ring (`q * qi = 1`); no field, no division, no measured value. One fibre only: the
nucleon's spin and isospin fibres (`QuartetFromRankTwo`) each carry this module.
-/

namespace QOU.Nuclear.QuartetBondSumHalf

open Matrix

variable {R : Type*} [CommRing R] (q qi : R)

/-- Loop value `d = q + q⁻¹`. -/
def d : R := q + qi

/-- Neighbouring bonds on the four-strand vacuum module, basis `a = (12)(34)`, `b = (14)(23)`. -/
def e₁ : Matrix (Fin 2) (Fin 2) R := !![d q qi, 1; 0, 0]
def e₂ : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, d q qi]
def e₃ : Matrix (Fin 2) (Fin 2) R := !![d q qi, 1; 0, 0]

/-- Braid and inverse braid from a bond: `σ = q − e`, `σ⁻¹ = q⁻¹ − e`. -/
def br (e : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R := q • 1 - e
def bri (e : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R := qi • 1 - e

/-- The six bonds of four strands, non-neighbouring ones carried across by the braid. -/
def bondSum : Matrix (Fin 2) (Fin 2) R :=
  e₁ q qi + e₂ q qi + e₃ q qi
    + br q (e₂ q qi) * e₁ q qi * bri qi (e₂ q qi)
    + br q (e₃ q qi) * e₂ q qi * bri qi (e₃ q qi)
    + br q (e₃ q qi) * br q (e₂ q qi) * e₁ q qi * bri qi (e₂ q qi) * bri qi (e₃ q qi)

theorem tl_relations :
    e₁ q qi * e₁ q qi = d q qi • e₁ q qi ∧ e₂ q qi * e₂ q qi = d q qi • e₂ q qi ∧
    e₁ q qi * e₂ q qi * e₁ q qi = e₁ q qi ∧ e₂ q qi * e₁ q qi * e₂ q qi = e₂ q qi ∧
    e₂ q qi * e₃ q qi * e₂ q qi = e₂ q qi ∧ e₃ q qi * e₂ q qi * e₃ q qi = e₃ q qi := by
  unfold e₁ e₂ e₃ d
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem braid_inverse (hq : q * qi = 1) (e : Matrix (Fin 2) (Fin 2) R)
    (he : e * e = d q qi • e) : br q e * bri qi e = 1 := by
  unfold br bri
  rw [sub_mul, mul_sub, mul_sub, he]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, mul_comm qi q, hq, one_smul]
  unfold d; rw [add_smul]; abel

theorem six_bond_sum (hq : q * qi = 1) :
    bondSum q qi = !![3 * d q qi, -(q - qi) ^ 2; -(q - qi) ^ 2, 3 * d q qi] := by
  unfold bondSum br bri e₁ e₂ e₃ d
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply, Matrix.one_apply]
  · linear_combination (q ^ 2 * qi + q * qi ^ 2 + qi) * hq
  · linear_combination (2 * q * qi + qi ^ 2 - 4) * hq
  · linear_combination (q ^ 2 + q * qi - 2) * hq
  · linear_combination (3 * q + 2 * qi) * hq

/-- At `q = 1` the six bonds sum to `3d = 6`: half a full bond each. -/
theorem six_bond_sum_classical : bondSum (1 : R) 1 = (6 : R) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  rw [six_bond_sum (1 : R) 1 (by ring)]
  unfold d
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num

/-- In `q`, the larger value `3d + (q − q⁻¹)²` sits on `a − b`. -/
theorem six_bond_sum_top (hq : q * qi = 1) :
    bondSum q qi *ᵥ ![1, -1] = (3 * d q qi + (q - qi) ^ 2) • ![1, -1] := by
  rw [six_bond_sum q qi hq]
  ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

end QOU.Nuclear.QuartetBondSumHalf
