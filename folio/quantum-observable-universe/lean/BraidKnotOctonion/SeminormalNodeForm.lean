import HeckeTemperleyLieb.SeminormalParam
import MathlibExt.LagrangeCoeffSum
import BraidKnotOctonion.SchurPrincipalBetaForm
import HeckeTemperleyLieb.TableauContent

/-!
# QOU.SchurWeyl.SeminormalNodeForm — the seminormal entry in node coordinates

`sum_prod_qratio_weighted` proves the arithmetic the Markov property needs, with the seminormal
(Hoefsmit) entry appearing as the weight `Q·x_a/(Q·x_a − x_b)`.  This file is the translation: that
weight **is** `seminormalParam`, once the axial distance is written in terms of the nodes
`x_i = Q^{β_i}`.

| | |
|---|---|
| `seminormalParam_node_form` | `a(d) = (q − q⁻¹)·Q·x_a/(Q·x_a − x_b)` when `Q^d·x_b = Q·x_a` |
| `seminormalParam_one'` | the `d = 1` value `q`, in the form the `a = b` term uses |
| `rowLen_of_isCornerCell` | a removable corner sits at `(b, μ_b − 1)` |
| `axialDistance_corner_addable` | **`axialDistance = β_a − β_b + 1`** — the content-to-β dictionary |
| `zpow_node_dictionary` | and hence `Q^d · x_b = Q · x_a` |

**The hypothesis `Q^d·x_b = Q·x_a` is the content-to-β dictionary**, and it is where `d = β_a − β_b + 1`
enters: an addable cell in row `a` has content `β_a − (r−1)`, a removable corner in row `b` has
content `β_b − r`, and their difference is `β_a − β_b + 1`.

## Base ring (§7c)

Generic `[CommRing K]` with explicit `IsUnit` hypotheses.  Nothing archimedean: the proof is a short rewrite.

LaTeX label: `lem:seminormal-node-form`
-/

namespace QOU.SchurWeyl

variable {K : Type*} [CommRing K]

open Seminormal

/-- **The seminormal entry, in node coordinates.**

With `x_a`, `x_b` the nodes and `d` the axial distance, `Q^d·x_b = Q·x_a` turns

`a(d) = (q − q⁻¹) · (1 − q^{−2d})⁻¹`  into  `(q − q⁻¹) · (Q·x_a) · (Q·x_a − x_b)⁻¹`,

which is exactly the weight in `LagrangeCoeffSum.sum_prod_qratio_weighted`. -/
theorem seminormalParam_node_form (q : K) (hq : IsUnit q) (xa xb : K) (hxb : IsUnit xb) (d : ℤ)
    (hd : GenericParameter.rzpow (q ^ 2) d * xb = q ^ 2 * xa)
    (hden : IsUnit (q ^ 2 * xa - xb)) :
    seminormalParam q d = (q - Ring.inverse q) * (q ^ 2 * xa) * Ring.inverse (q ^ 2 * xa - xb) := by
  have hq2 : IsUnit (q ^ 2) := hq.pow 2
  have hzp : IsUnit (GenericParameter.rzpow (q ^ 2) d) := GenericParameter.rzpow_isUnit hq2 d
  have hxa : IsUnit (q ^ 2 * xa) := hd ▸ hzp.mul hxb
  have hneg : GenericParameter.rzpow q (-2 * d) = Ring.inverse (GenericParameter.rzpow (q ^ 2) d) := by
    have h1 : GenericParameter.rzpow (q ^ 2) d = GenericParameter.rzpow q (2 * d) := by
      rw [GenericParameter.rzpow_eq_units hq2, GenericParameter.rzpow_eq_units hq]
      have hu : hq2.unit = hq.unit ^ 2 := Units.ext (by simp)
      rw [hu, ← zpow_natCast, ← zpow_mul]
      rfl
    have hmul : GenericParameter.rzpow (q ^ 2) d * GenericParameter.rzpow q (-2 * d) = 1 := by
      rw [h1, ← GenericParameter.rzpow_add hq, show 2 * d + -2 * d = 0 by ring, GenericParameter.rzpow_zero]
    exact (GenericParameter.inverse_eq_of_mul_eq_one hmul).symm
  have hinv : Ring.inverse (GenericParameter.rzpow (q ^ 2) d) = xb * Ring.inverse (q ^ 2 * xa) := by
    have e1 := Ring.inverse_mul_cancel _ hzp
    have e2 := Ring.mul_inverse_cancel _ hxa
    linear_combination (-Ring.inverse (GenericParameter.rzpow (q ^ 2) d) * Ring.inverse (q ^ 2 * xa)) * hd
      + (xb * Ring.inverse (q ^ 2 * xa)) * e1 - Ring.inverse (GenericParameter.rzpow (q ^ 2) d) * e2
  have hpole_eq : (1 - GenericParameter.rzpow q (-2 * d)) * (q ^ 2 * xa) = q ^ 2 * xa - xb := by
    rw [hneg, hinv]
    linear_combination -xb * Ring.inverse_mul_cancel _ hxa
  have hpole_inv : Ring.inverse (1 - GenericParameter.rzpow q (-2 * d))
      = (q ^ 2 * xa) * Ring.inverse (q ^ 2 * xa - xb) := by
    have h1 : (1 - GenericParameter.rzpow q (-2 * d)) * ((q ^ 2 * xa) * Ring.inverse (q ^ 2 * xa - xb)) = 1 := by
      rw [← mul_assoc, hpole_eq, Ring.mul_inverse_cancel _ hden]
    exact GenericParameter.inverse_eq_of_mul_eq_one h1
  rw [seminormalParam, hpole_inv]
  ring

/-- The `d = 1` value in the shape the `a = b` term of the corner identity produces:
`(q − q⁻¹)·Q·(Q − 1)⁻¹ = q`. -/
theorem seminormalParam_one' (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    (q - Ring.inverse q) * q ^ 2 * Ring.inverse (q ^ 2 - 1) = q := by
  have eq1 := Ring.mul_inverse_cancel q hq
  have eq2 := Ring.mul_inverse_cancel _ hq2
  linear_combination (-q * (q ^ 2 * Ring.inverse (q ^ 2 - 1) - 1)) * eq1
    + (q ^ 2 * Ring.inverse q) * eq2

/-! ## The content-to-β dictionary

`seminormalParam_node_form`'s hypothesis `Q^d · x_b = Q · x_a` is a statement about the axial
distance between the addable cell and the removable corner.  These three lemmas supply it. -/

open QOU.Mathlib _root_.LagrangeCoeffSum YoungDiagram
open _root_.LagrangeCoeffSum

/-- A removable corner sits at the end of its row: `c = (b, μ_b − 1)`. -/
theorem rowLen_of_isCornerCell {ν : YoungDiagram} {c : ℕ × ℕ} (hc : IsCornerCell ν c) :
    c.2 + 1 = ν.rowLen c.1 := by
  obtain ⟨hin, -, hright⟩ := hc
  have h1 : c.2 < ν.rowLen c.1 := mem_iff_lt_rowLen.mp (by simpa using hin)
  have h2 : ¬ (c.2 + 1 < ν.rowLen c.1) := fun h => hright (by simpa using mem_iff_lt_rowLen.mpr h)
  omega

/-- **The content-to-β dictionary.**

For an addable cell in row `a` and a removable corner in row `b` of the same diagram, both rows
below `r`,

`axialDistance corner cell = β_a − β_b + 1`.

An addable cell has content `β_a − (r−1)`; a removable corner has content `β_b − r`. -/
theorem axialDistance_corner_addable (r : ℕ) (ν : YoungDiagram) {s c : ℕ × ℕ}
    (hs : IsAddableCell ν s) (hc : IsCornerCell ν c) (hsr : s.1 < r) (hcr : c.1 < r) :
    QOU.BraidKnot.TableauContent.axialDistance c s
      = (betaR r ν s.1 : ℤ) - (betaR r ν c.1 : ℤ) + 1 := by
  have hs2 : s.2 = ν.rowLen s.1 := rowLen_of_isAddableCell hs
  have hc2 : c.2 + 1 = ν.rowLen c.1 := rowLen_of_isCornerCell hc
  simp only [QOU.BraidKnot.TableauContent.axialDistance, QOU.BraidKnot.TableauContent.content,
    betaR]
  push_cast
  omega

/-- The dictionary in the form `seminormalParam_node_form` consumes. -/
theorem zpow_node_dictionary {Q : K} (hQ : IsUnit Q) (ba bb : ℕ) :
    GenericParameter.rzpow Q ((ba : ℤ) - (bb : ℤ) + 1) * Q ^ bb = Q * Q ^ ba := by
  rw [← GenericParameter.rzpow_natCast Q bb, ← GenericParameter.rzpow_add hQ,
    show ((ba : ℤ) - (bb : ℤ) + 1) + (bb : ℤ) = (ba : ℤ) + ((1 : ℕ) : ℤ) from by ring,
    GenericParameter.rzpow_add hQ]
  simp only [GenericParameter.rzpow_natCast, pow_one]
  ring

end QOU.SchurWeyl
