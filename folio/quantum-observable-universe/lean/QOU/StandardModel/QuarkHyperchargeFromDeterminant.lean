/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic

/-!
# The quark-doublet hypercharge from the two volume forms and one neutral lepton

Beans `qou-serz`, `qou-jbnv` (the neutron inner `γW` box needs `6 Q̄ = 1`), `qou-h0zz` (sign of
hypercharge), PR #11766 (`NeutronInnerRadiativeBox`), PR #11648 (`HyperchargeWittClass`).

## Setting

The axiom data carry a rank-two object `V` with `Λ²V ≅ 𝟙` and the flavour object `W` with
`Λ³W ≅ 𝟙` (owner ruling 2026-11-27). So `Λ⁵(V ⊕ W*) ≅ Λ²V ⊗ (Λ³W)* ≅ 𝟙` carries a trivialisation.
A diagonal abelian charge commuting with `SU(V) × SU(W)` is constant on the two `V` lines (`yV`)
and on the three `W*` lines (`yW`) (Schur). It acts on `Λ⁵` by the sum of the line charges,
`detCharge = 2 yV + 3 yW`, so it preserves the trivialisation iff `detCharge = 0`.
Only the product of the two volume forms is preserved: a charge preserving `Λ²V ≅ 𝟙` and `Λ³W ≅ 𝟙`
separately leaves no lepton neutral (`QOU.PreTranscription.T2ColourDeterminantCharacter.charge_not_neutral`).

Matter is `Λ^even(V ⊕ W*) = 1 ⊕ 10 ⊕ 5̄` (convention of `OddExteriorAnomalyFreedom`):

* the quark doublet `Q` is a `Λ²` state with one `V` line and one `W*` line: `yQ = yV + yW`;
* the lepton doublet `L` is a `Λ⁴` state omitting one `V` line: `yL = yV + 3 yW`.

Electric charge on `L` is `± h + yL` with `2 h = 1` (`Q = T₃ + Y`). `Q̄` of
`NeutronInnerRadiativeBox` (the mean quark-doublet charge) is `yQ`, since `T₃` is traceless.

## Results

1. `yL_eq_neg_three_yQ`: the trivialised determinant alone gives `yL = −3 yQ`. This is the
   `[SU(2)]² U(1)` anomaly condition of `AnomalyFreeHypercharge`, here derived, not assumed.
2. `chargedLepton_eq`: the charged lepton `Qℓ` (the member of `L` that is not neutral; it equals
   the doublet sum `2 yL` because the other member is `0`) satisfies `Qℓ = −6 yQ`, i.e.
   `6 Q̄ = −Qℓ`.
3. `chargedLepton_sq`: one neutral lepton forces `Qℓ² = 1`.
4. `box_coefficient_invariant`: `−6 Q̄ · Qℓ = 1`. This is the convention-free form of the
   coefficient `6 Q̄` of `ln(M_Z/m_A)` in `Δ_R^V`: the box couples the photon to the quarks and
   to the charged lepton, so only the product is physical.
5. `sign_flip_preserves_inputs`, `sign_flip_negates_charges`: `(yV, yW) ↦ (−yV, −yW)` keeps every
   input and negates every electric charge (with the two `L` members exchanged, the `SU(2)` Weyl
   element). So the sign of `Y` is the overall sign convention of electric charge. This is why
   every structural test of the sign (Witt class, `ℤ/16`, braid chirality, Bring orientation) is
   blind to it: there is nothing to see.
6. `quark_hypercharge_of_electron_negative`: with the convention `Qℓ = −1` (the electron is
   matter, positive crossings, owner ruling 2026-12-03; its charge is `−1` by the usual sign
   convention), `6 yQ = 1`, so the quark-doublet hypercharge is `Y_Q = yQ = 1/6` (`Q = T₃ + Y`), the coefficient `6 Q̄ = 1` and
   `3 (1 + 2 Q̄) = 4`.

7. `neutral_lepton_iff_neutral_vLine`: the neutral-lepton input is the same as electric charge
   vanishing on a line of `V` (`L` is `Λ⁴` omitting a `V` line, so its charges are minus the
   `V`-line charges).
8. `yLodd_eq_neg_three_yQodd`, `box_coefficient_invariant_of_relation`: the odd half `Λ^odd` gives
   the same relation and the same invariant, so which half is matter is not an input of `Y`
   (only of its sign, which is result 5 again).
9. `nucleon_charges`: one nucleon triple is neutral and the other has charge exactly `−Qℓ`
   (hydrogen is neutral), for either sign of `Y`. What the sign convention cannot change is
   every relative sign.

## Scope (named inputs)

* The axiom data `Λ²V ≅ 𝟙`, `Λ³W ≅ 𝟙` (`W` is an axiom datum, so this is a consequence of the
  extended axioms), and that the abelian charge preserves the trivialisation of `Λ⁵(V ⊕ W*)`.
* Matter is `Λ^even(V ⊕ W*)` (open: bean `qou-qvpl`).
* `Q = T₃ + Y` with `T₃ = ± 1/2` on `V`, and one neutral member of `L`.
* The sign convention `Q_e = −1`; any other choice is result 5 applied once.

The cubic and gravitational anomalies are not used (they follow, `OddExteriorAnomalyFreedom`).
No measured value enters. Literature: charge quantisation from anomalies with one neutral lepton
(Geng–Marshak 1989; Babu–Mohapatra 1989; Foot–Joshi–Lew–Volkas 1990); `Q̄ = 1/6` in the box
(Marciano–Sirlin 2006).
-/

namespace QOU.StandardModel.QuarkHyperchargeFromDeterminant

variable {K : Type*} [CommRing K]

/-- Line charges of `V ⊕ W*`: two `V` lines with `yV`, three `W*` lines with `yW`. -/
def lineCharge (yV yW : K) : Fin 5 → K := ![yV, yV, yW, yW, yW]

/-- Charge of the top exterior power `Λ⁵(V ⊕ W*)`: the sum of the five line charges. -/
def detCharge (yV yW : K) : K := ∑ i, lineCharge yV yW i

theorem detCharge_eq (yV yW : K) : detCharge yV yW = 2 * yV + 3 * yW := by
  simp [detCharge, lineCharge, Fin.sum_univ_five]; ring

/-- Quark doublet `Q`: the `Λ²` state on `V` line `0` and `W*` line `2`. -/
def yQ (yV yW : K) : K := lineCharge yV yW 0 + lineCharge yV yW 2

/-- Lepton doublet `L`: the `Λ⁴` state omitting `V` line `0`. -/
def yL (yV yW : K) : K :=
  lineCharge yV yW 1 + lineCharge yV yW 2 + lineCharge yV yW 3 + lineCharge yV yW 4

theorem yQ_eq (yV yW : K) : yQ yV yW = yV + yW := by simp [yQ, lineCharge]

theorem yL_eq (yV yW : K) : yL yV yW = yV + 3 * yW := by
  simp [yL, lineCharge]; ring

/-- **The trivialised determinant gives the `[SU(2)]² U(1)` relation** `yL = −3 yQ`. -/
theorem yL_eq_neg_three_yQ {yV yW : K} (hdet : detCharge yV yW = 0) :
    yL yV yW = -3 * yQ yV yW := by
  rw [detCharge_eq] at hdet
  rw [yL_eq, yQ_eq]; linear_combination 2 * hdet

/-- The two members of `L` have electric charges `h + yL` and `−h + yL`. -/
def leptonCharge (yV yW h : K) : Fin 2 → K := ![h + yL yV yW, -h + yL yV yW]

/-- The charged lepton: the doublet sum, equal to the non-neutral member when one is neutral. -/
def chargedLepton (yV yW : K) : K := 2 * yL yV yW

/-- **Inputs (conjecture class, no instance).** The charge preserves the trivialisation of
`Λ⁵(V ⊕ W*)`, `T₃ = ± h` with `2 h = 1`, and `L` has a neutral member. -/
class HyperchargeInputs (yV yW h : K) : Prop where
  det_trivial : detCharge yV yW = 0
  half : 2 * h = 1
  neutral_lepton : ∃ i, leptonCharge yV yW h i = 0

theorem chargedLepton_is_other_member {yV yW h : K} {i : Fin 2}
    (hi : leptonCharge yV yW h i = 0) :
    leptonCharge yV yW h (1 - i) = chargedLepton yV yW := by
  fin_cases i <;> simp_all [leptonCharge, chargedLepton] <;> linear_combination -hi

/-- **`6 Q̄ = −Qℓ`** from the trivialised determinant alone. -/
theorem chargedLepton_eq {yV yW : K} (hdet : detCharge yV yW = 0) :
    chargedLepton yV yW = -6 * yQ yV yW := by
  rw [chargedLepton, yL_eq_neg_three_yQ hdet]; ring

/-- **One neutral lepton gives unit charge:** `Qℓ² = 1`. -/
theorem chargedLepton_sq {yV yW h : K} [hin : HyperchargeInputs yV yW h] :
    chargedLepton yV yW ^ 2 = 1 := by
  obtain ⟨i, hi⟩ := hin.neutral_lepton
  have hh := hin.half
  fin_cases i <;> simp [leptonCharge] at hi <;> rw [chargedLepton]
  · have : yL yV yW = -h := by linear_combination hi
    rw [this]; linear_combination (2 * h + 1) * hh
  · have : yL yV yW = h := by linear_combination hi
    rw [this]; linear_combination (2 * h + 1) * hh

/-- **The convention-free box coefficient:** `−6 Q̄ · Qℓ = 1`. -/
theorem box_coefficient_invariant {yV yW h : K} [hin : HyperchargeInputs yV yW h] :
    -6 * yQ yV yW * chargedLepton yV yW = 1 := by
  have h1 := chargedLepton_eq hin.det_trivial
  have h2 := chargedLepton_sq (yV := yV) (yW := yW) (h := h)
  rw [h1] at h2 ⊢; linear_combination h2

/-- `6 yQ = ± 1` over a domain: the magnitude is forced, the sign is not. -/
theorem six_yQ_eq_pm [IsDomain K] {yV yW h : K} [hin : HyperchargeInputs yV yW h] :
    6 * yQ yV yW = 1 ∨ 6 * yQ yV yW = -1 := by
  have h2 := chargedLepton_sq (yV := yV) (yW := yW) (h := h)
  rw [chargedLepton_eq hin.det_trivial] at h2
  have : (6 * yQ yV yW - 1) * (6 * yQ yV yW + 1) = 0 := by linear_combination h2
  rcases mul_eq_zero.mp this with h | h
  · left; linear_combination h
  · right; linear_combination h

/-- **The sign of `Y` is a convention (1/2):** negating the charge keeps every input. -/
theorem sign_flip_preserves_inputs {yV yW h : K} [hin : HyperchargeInputs yV yW h] :
    HyperchargeInputs (-yV) (-yW) h := by
  obtain ⟨hdet, hh, i, hi⟩ := hin
  refine ⟨?_, hh, 1 - i, ?_⟩
  · rw [detCharge_eq] at hdet ⊢; linear_combination -hdet
  · fin_cases i <;> simp_all [leptonCharge, yL_eq] <;> linear_combination -hi

/-- **The sign of `Y` is a convention (2/2):** negating the charge negates every electric
charge, with the two `L` members exchanged (the `SU(2)` Weyl element). -/
theorem sign_flip_negates_charges (yV yW h : K) :
    yQ (-yV) (-yW) = -yQ yV yW ∧ chargedLepton (-yV) (-yW) = -chargedLepton yV yW ∧
      ∀ i : Fin 2, leptonCharge (-yV) (-yW) h (1 - i) = -leptonCharge yV yW h i := by
  refine ⟨by simp [yQ_eq]; ring, by simp [chargedLepton, yL_eq]; ring, ?_⟩
  intro i; fin_cases i <;> simp [leptonCharge, yL_eq] <;> ring

/-- **The quark hypercharge `Y_Q = yQ = 1/6`** (`Q = T₃ + Y`) under the sign convention `Qℓ = −1`:
`6 yQ = 1`, hence `3 (2 yQ) = 1`, the box coefficient `6 Q̄ = 1`, and `3 (1 + 2 Q̄) = 4`. -/
theorem quark_hypercharge_of_electron_negative {yV yW h : K} [hin : HyperchargeInputs yV yW h]
    (he : chargedLepton yV yW = -1) :
    6 * yQ yV yW = 1 ∧ 3 * (2 * yQ yV yW) = 1 ∧ 3 * (1 + 2 * yQ yV yW) = 4 := by
  have h1 := chargedLepton_eq hin.det_trivial
  have h6 : 6 * yQ yV yW = 1 := by linear_combination h1 - he
  exact ⟨h6, by linear_combination h6, by linear_combination h6⟩

/-! ## Upstream: the neutral lepton is a neutral line of `V`, and either half of `Λ(V ⊕ W*)` works -/

/-- Electric charges of the two lines of `V`: `± h + yV`. -/
def vLineCharge (yV h : K) : Fin 2 → K := ![h + yV, -h + yV]

/-- With a trivialised determinant, the lepton doublet charges are minus the `V`-line charges,
members exchanged: `L` is `Λ⁴` omitting a `V` line, and the total charge of `Λ⁵` is zero. -/
theorem leptonCharge_eq_neg_vLine {yV yW : K} (hdet : detCharge yV yW = 0) (h : K) (i : Fin 2) :
    leptonCharge yV yW h i = -vLineCharge yV h (1 - i) := by
  rw [detCharge_eq] at hdet
  fin_cases i <;> simp [leptonCharge, vLineCharge, yL_eq] <;> linear_combination hdet

/-- **The neutral-lepton input is a neutral line of `V`:** `L` has a neutral member iff electric
charge vanishes on a line of `V` (the line an electroweak vacuum in `V` would occupy). -/
theorem neutral_lepton_iff_neutral_vLine {yV yW : K} (hdet : detCharge yV yW = 0) (h : K) :
    (∃ i, leptonCharge yV yW h i = 0) ↔ (∃ j, vLineCharge yV h j = 0) := by
  constructor
  · rintro ⟨i, hi⟩
    exact ⟨1 - i, by rw [leptonCharge_eq_neg_vLine hdet] at hi; exact neg_eq_zero.mp hi⟩
  · rintro ⟨j, hj⟩
    refine ⟨1 - j, ?_⟩
    rw [leptonCharge_eq_neg_vLine hdet, sub_sub_cancel, hj, neg_zero]

/-- Quark doublet in the odd half `Λ^odd`: the `Λ³` state on one `V` line and two `W*` lines. -/
def yQodd (yV yW : K) : K := lineCharge yV yW 0 + lineCharge yV yW 3 + lineCharge yV yW 4

/-- Lepton doublet in the odd half: the `Λ¹` state on one `V` line. -/
def yLodd (yV yW : K) : K := lineCharge yV yW 0

/-- **The odd half gives the same relation** `yL = −3 yQ`, so every result above holds for
either half of `Λ(V ⊕ W*)`: which half is matter is not an input of `Y`. -/
theorem yLodd_eq_neg_three_yQodd {yV yW : K} (hdet : detCharge yV yW = 0) :
    yLodd yV yW = -3 * yQodd yV yW := by
  rw [detCharge_eq] at hdet
  simp [yLodd, yQodd, lineCharge]; linear_combination 2 * hdet

/-- The box invariant for either half: if `yL = −3 yQ`, `2 h = 1` and one member `± h + yL` of `L`
is neutral, then `−6 yQ · (2 yL) = 1`. -/
theorem box_coefficient_invariant_of_relation {yQ' yL' h : K} (hrel : yL' = -3 * yQ')
    (hh : 2 * h = 1) (hn : h + yL' = 0 ∨ -h + yL' = 0) : -6 * yQ' * (2 * yL') = 1 := by
  rcases hn with hn | hn
  · have : yQ' * 6 = 2 * h := by linear_combination -2 * hn + 2 * hrel
    linear_combination (-2 * yL') * this - 4 * h * hn + (2 * h + 1) * hh
  · have : yQ' * 6 = -2 * h := by linear_combination -2 * hn + 2 * hrel
    linear_combination (-2 * yL') * this + 4 * h * hn + (2 * h + 1) * hh

/-! ## What the sign does fix: every relative sign (hydrogen is neutral) -/

/-- Charge of the `T₃ = +½, +½, −½` quark triple (`uud`, with `u` the upper member of `Q`). -/
def chargeUUD (yV yW h : K) : K := 2 * (h + yQ yV yW) + (-h + yQ yV yW)

/-- Charge of the `T₃ = +½, −½, −½` quark triple (`udd`). -/
def chargeUDD (yV yW h : K) : K := (h + yQ yV yW) + 2 * (-h + yQ yV yW)

/-- **Hydrogen is neutral, for either sign of `Y`:** of the two nucleon triples, one is neutral
and the other has charge exactly `−Qℓ`. The labels swap with the sign (the Weyl element
exchanges `u` and `d`), the physics does not. -/
theorem nucleon_charges {yV yW h : K} [hin : HyperchargeInputs yV yW h] :
    (chargeUUD yV yW h = -chargedLepton yV yW ∧ chargeUDD yV yW h = 0) ∨
      (chargeUUD yV yW h = 0 ∧ chargeUDD yV yW h = -chargedLepton yV yW) := by
  obtain ⟨hdet, hh, i, hi⟩ := hin
  have hrel := yL_eq_neg_three_yQ hdet
  fin_cases i <;> simp [leptonCharge] at hi <;> simp only [chargeUUD, chargeUDD, chargedLepton]
  · exact Or.inl ⟨by linear_combination hi + hrel, by linear_combination -hi + hrel⟩
  · exact Or.inr ⟨by linear_combination -hi + hrel, by linear_combination hi + hrel⟩

/-! ## The neutral-lepton input is exactly `6 yQ = ± 1` -/

/-- **Converse of `six_yQ_eq_pm`:** with a trivialised determinant and `2 h = 1`, `L` has a neutral
member iff `6 yQ = ± 1`. Under the normalisation `n = 30 Y_Q` of `HyperchargeWittClass`, `6 yQ = ± 1`
is `n = ± 5`, which `HyperchargeWittClass.glue_iff` shows is the isotropy of the diagonal `ℤ/6` at
U(1) level one. So "one neutral lepton" and "the `ℤ/6` glue at level one" are one input. -/
theorem neutral_lepton_iff_six_yQ [IsDomain K] {yV yW h : K} (hdet : detCharge yV yW = 0)
    (hh : 2 * h = 1) :
    (∃ i, leptonCharge yV yW h i = 0) ↔ (6 * yQ yV yW = 1 ∨ 6 * yQ yV yW = -1) := by
  constructor
  · intro hn
    haveI : HyperchargeInputs yV yW h := ⟨hdet, hh, hn⟩
    exact six_yQ_eq_pm (h := h)
  · have hrel := yL_eq_neg_three_yQ hdet
    rintro (h6 | h6)
    · refine ⟨0, ?_⟩
      simp only [leptonCharge, Matrix.cons_val_zero]
      linear_combination hrel - h * h6 + 3 * yQ yV yW * hh
    · refine ⟨1, ?_⟩
      simp only [leptonCharge, Matrix.cons_val_one, Matrix.cons_val_zero]
      linear_combination hrel - h * h6 + 3 * yQ yV yW * hh

end QOU.StandardModel.QuarkHyperchargeFromDeterminant
