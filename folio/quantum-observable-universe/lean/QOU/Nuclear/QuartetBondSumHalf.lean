import Mathlib.Tactic

/-!
# Six bonds on four strands: the quartet's half-bond share from the bond algebra

Bean `qou-h1e0`. Audit `docs/audits/2026-12-27-quartet-bond-sum-half.md`. Builds on `BondEnergyPerContact`
(#20274: two bonds sharing a strand sum to `0, d ∓ 1`, never `2d`) and `QuartetLoopHalf`.

Four strands of one rank-two fibre close to the vacuum in a module with two generators (Temperley–Lieb, diagram basis
`a = (12)(34)`, `b = (14)(23)`); an element is a pair of coefficients `(x, y)` = `x a + y b`. The bonds of neighbouring
strands act as `e₁, e₂, e₃` (`eᵢ² = d eᵢ`, `eᵢ e_{i±1} eᵢ = eᵢ`, `d = q + q⁻¹`), and the bond of two non-neighbouring
strands is a neighbouring bond carried across by the braid `σ = q − e` (the corpus bond `e = q − σ`), with
`σ⁻¹ = q⁻¹ − e`, all crossings the same way: `e₁₃ = σ₂ e₁ σ₂⁻¹`, `e₂₄ = σ₃ e₂ σ₃⁻¹`, `e₁₄ = σ₃ σ₂ e₁ σ₂⁻¹ σ₃⁻¹`.

* `tl_e1_sq`, `tl_e2_sq`, `tl_121`, `tl_212`: the Temperley–Lieb relations on every element.
* `braid_inverse_e1`, `braid_inverse_e2`: `σ σ⁻¹ = 1` when `q q⁻¹ = 1`.
* `six_bond_sum`: the six bonds send `(x, y)` to `(3d x − (q − q⁻¹)² y, −(q − q⁻¹)² x + 3d y)`.
* `six_bond_sum_classical`: at `q = 1` they send every element to `6 = 3d` times itself: each of the six bonds carries
  half of a full bond `d`, against the whole bond of two strands. This is the `½` of the quartet cell
  (`QuartetLoopHalf`) read from the bond algebra.
* `six_bond_sum_top`: in `q` the element `a − b` is sent to `3d + (q − q⁻¹)²` times itself.

`q` is a unit of a commutative ring (`q * qi = 1`); pairs of ring elements only, no matrices, no division, no measured
value. One fibre only: the nucleon's spin and isospin fibres (`QuartetFromRankTwo`) each carry this module.
-/

namespace QOU.Nuclear.QuartetBondSumHalf

variable {R : Type*} [CommRing R] (q qi : R)

/-- Loop value `d = q + q⁻¹`. -/
def d : R := q + qi

/-- Neighbouring bonds on the four-strand vacuum module, on coefficients `(x, y)` of `a = (12)(34)`, `b = (14)(23)`. -/
def e₁ (v : R × R) : R × R := (d q qi * v.1 + v.2, 0)
def e₂ (v : R × R) : R × R := (0, v.1 + d q qi * v.2)
def e₃ (v : R × R) : R × R := (d q qi * v.1 + v.2, 0)

/-- Braid and inverse braid from a bond: `σ = q − e`, `σ⁻¹ = q⁻¹ − e`. -/
def br (e : R × R → R × R) (v : R × R) : R × R := (q * v.1 - (e v).1, q * v.2 - (e v).2)
def bri (e : R × R → R × R) (v : R × R) : R × R := (qi * v.1 - (e v).1, qi * v.2 - (e v).2)

/-- The six bonds of four strands, non-neighbouring ones carried across by the braid. -/
def bondSum (v : R × R) : R × R :=
  e₁ q qi v + e₂ q qi v + e₃ q qi v
    + br q (e₂ q qi) (e₁ q qi (bri qi (e₂ q qi) v))
    + br q (e₃ q qi) (e₂ q qi (bri qi (e₃ q qi) v))
    + br q (e₃ q qi) (br q (e₂ q qi) (e₁ q qi (bri qi (e₂ q qi) (bri qi (e₃ q qi) v))))

theorem tl_e1_sq (v : R × R) : e₁ q qi (e₁ q qi v) = (d q qi * (e₁ q qi v).1, d q qi * (e₁ q qi v).2) := by
  simp [e₁]

theorem tl_e2_sq (v : R × R) : e₂ q qi (e₂ q qi v) = (d q qi * (e₂ q qi v).1, d q qi * (e₂ q qi v).2) := by
  simp [e₂]

theorem tl_121 (v : R × R) : e₁ q qi (e₂ q qi (e₁ q qi v)) = e₁ q qi v := by
  simp [e₁, e₂]

theorem tl_212 (v : R × R) : e₂ q qi (e₁ q qi (e₂ q qi v)) = e₂ q qi v := by
  simp [e₁, e₂]

theorem braid_inverse_e1 (hq : q * qi = 1) (v : R × R) : br q (e₁ q qi) (bri qi (e₁ q qi) v) = v := by
  simp only [br, bri, e₁, d]
  ext
  · simp; linear_combination v.1 * hq
  · simp; linear_combination v.2 * hq

theorem braid_inverse_e2 (hq : q * qi = 1) (v : R × R) : br q (e₂ q qi) (bri qi (e₂ q qi) v) = v := by
  simp only [br, bri, e₂, d]
  ext
  · simp; linear_combination v.1 * hq
  · simp; linear_combination v.2 * hq

theorem six_bond_sum (hq : q * qi = 1) (v : R × R) :
    bondSum q qi v = (3 * d q qi * v.1 - (q - qi) ^ 2 * v.2, -((q - qi) ^ 2 * v.1) + 3 * d q qi * v.2) := by
  obtain ⟨x, y⟩ := v
  simp only [bondSum, br, bri, e₁, e₂, e₃, d, Prod.mk_add_mk]
  ext
  · linear_combination
      (q ^ 2 * qi * x + q * qi ^ 2 * x + 2 * q * qi * y + qi ^ 2 * y + qi * x - 4 * y) * hq
  · linear_combination (q ^ 2 * x + q * qi * x + 3 * q * y + 2 * qi * y - 2 * x) * hq

/-- At `q = 1` the six bonds send every element to `6 = 3d` times itself: half a full bond each. -/
theorem six_bond_sum_classical (v : R × R) : bondSum (1 : R) 1 v = (6 * v.1, 6 * v.2) := by
  rw [six_bond_sum (1 : R) 1 (by ring)]
  simp only [d]; ext <;> simp <;> ring

/-- In `q`, `a − b` is sent to `3d + (q − q⁻¹)²` times itself. -/
theorem six_bond_sum_top (hq : q * qi = 1) :
    bondSum q qi (1, -1) = ((3 * d q qi + (q - qi) ^ 2) * 1, (3 * d q qi + (q - qi) ^ 2) * (-1)) := by
  rw [six_bond_sum q qi hq]
  ext <;> simp

end QOU.Nuclear.QuartetBondSumHalf
