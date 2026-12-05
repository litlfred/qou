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
   convention), `6 yQ = 1`, so `Y = 2 yQ` satisfies `3 Y = 1`, the coefficient `6 Q̄ = 1` and
   `3 (1 + 2 Q̄) = 4`.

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

/-- **The quark hypercharge `Y = 1/3`** under the sign convention `Qℓ = −1`: `6 yQ = 1`, so with
`Y = 2 yQ`, `3 Y = 1`, the box coefficient `6 Q̄ = 1`, and `3 (1 + 2 Q̄) = 4`. -/
theorem quark_hypercharge_of_electron_negative {yV yW h : K} [hin : HyperchargeInputs yV yW h]
    (he : chargedLepton yV yW = -1) :
    6 * yQ yV yW = 1 ∧ 3 * (2 * yQ yV yW) = 1 ∧ 3 * (1 + 2 * yQ yV yW) = 4 := by
  have h1 := chargedLepton_eq hin.det_trivial
  have h6 : 6 * yQ yV yW = 1 := by linear_combination h1 - he
  exact ⟨h6, by linear_combination h6, by linear_combination h6⟩

end QOU.StandardModel.QuarkHyperchargeFromDeterminant
