import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.AxialDistanceBound

/-!
# QOU.SchurWeyl.OffDiagNonvanishing — `offDiag` vanishes only at the scalar distances

The second of the two lemmas the irreducibility half of SW-5 needs (bean `qou-jfr8`).

`offDiag q (-1) = 0` is a `@[simp]` lemma, so the generator matrix genuinely has vanishing
off-diagonal entries — that is what makes the size-`1` orbits coherent.  The question the
matrix-unit chain asks is whether it can vanish **anywhere else**, because a chain step whose
entry is `0` cannot be promoted by `single_mem_range_of_entry_ne_zero`.

It cannot.  `offDiag q d = 0` forces `d = ±1`, so with
`TableauCells.two_le_natAbs_axialDist` every *admissible* swap has a nonzero entry in at least the
direction its sign allows.

## The identity that does it

On the negative branch `offDiag q d = 1 + a(d)·a(−d)`, and clearing denominators turns
`offDiag q d = 0` into `q^{2d} + q^{−2d} = q^2 + q^{−2}` — the statement that `q^{2d}` and `q^2`
have the same value under `x ↦ x + x⁻¹`.  That map is two-to-one, and the two preimages are
visible as a factorisation:

`A(q²−1)² − q²(A−1)² = −(A − q²)(A·q² − 1)`,  where `A = q^{2d}`.

So either `q^{2d} = q^2` or `q^{2d+2} = 1`, and `zpow_ne_one` turns each into a statement about the
exponent: `d = 1` or `d = −1`.  Nothing about the *size* of `d` is used — the bound `|d| ≥ 2` is
only how the caller rules both out — and no `d ≠ 0` hypothesis is needed either: at `d = 0` the
`else` branch gives `offDiag q 0 = 1`, so the implication is vacuous there.

§7c note: `ℝ` here is genuine — `offDiag` and `seminormalParam` are archimedean by construction.
-/

namespace QOU.SchurWeyl

open TableauCells Seminormal

namespace SeminormalRep

section RingForm

variable {R : Type*} [CommRing R]

/-- **`offDiag` is a unit away from `d = -1`**, over a commutative ring with `q` a unit and
`GenericUnits q`.  On the negative branch, with `P = q^{−2d}`,
`offDiag q d · (1 − P)(1 − P⁻¹)·P·q² = −(P − q²)(P·q² − 1)`, and both factors on the right are
units for `d ≤ −2`. -/
theorem isUnit_offDiag (q : R) (hq : IsUnit q) (hq2 : GenericParameter.GenericUnits q) {d : ℤ}
    (hd : d ≠ -1) : IsUnit (offDiag q d) := by
  rcases le_or_gt 0 d with hpos | hneg
  · rw [offDiag_of_not_neg q (by omega)]; exact isUnit_one
  obtain ⟨e, rfl⟩ : ∃ e : ℕ, d = -((e + 2 : ℕ) : ℤ) := ⟨(-d).toNat - 2, by omega⟩
  rw [offDiag, if_pos hneg]
  unfold seminormalParam
  have h1 : -2 * -((e + 2 : ℕ) : ℤ) = ((2 * (e + 2) : ℕ) : ℤ) := by push_cast; ring
  have h2 : -2 * - -((e + 2 : ℕ) : ℤ) = -((2 * (e + 2) : ℕ) : ℤ) := by push_cast; ring
  rw [h1, h2, GenericParameter.rzpow_natCast, GenericParameter.rzpow_neg_natCast]
  have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hPN : q ^ (2 * (e + 2)) * Ring.inverse q ^ (2 * (e + 2)) = 1 := by
    rw [← mul_pow, hqq, one_pow]
  have hPu : IsUnit (1 - q ^ (2 * (e + 2))) := by
    have := hq2.isUnit (m := ((2 * (e + 2) : ℕ) : ℤ)) (by omega)
    rwa [GenericParameter.rzpow_natCast] at this
  have hNu : IsUnit (1 - Ring.inverse q ^ (2 * (e + 2))) := by
    have := hq2.isUnit (m := -((2 * (e + 2) : ℕ) : ℤ)) (by omega)
    rwa [GenericParameter.rzpow_neg_natCast] at this
  have hA : IsUnit (q ^ (2 * (e + 2)) - q ^ 2) := by
    have := hq2.isUnit (m := ((2 * (e + 1) : ℕ) : ℤ)) (by omega)
    rw [GenericParameter.rzpow_natCast] at this
    have e' : q ^ (2 * (e + 2)) - q ^ 2 = -(q ^ 2 * (1 - q ^ (2 * (e + 1)))) := by ring
    rw [e']; exact ((hq.pow 2).mul this).neg
  have hB : IsUnit (q ^ (2 * (e + 2)) * q ^ 2 - 1) := by
    have := hq2.isUnit (m := ((2 * (e + 3) : ℕ) : ℤ)) (by omega)
    rw [GenericParameter.rzpow_natCast] at this
    have e' : q ^ (2 * (e + 2)) * q ^ 2 - 1 = -(1 - q ^ (2 * (e + 3))) := by ring
    rw [e']; exact this.neg
  have hu := Ring.mul_inverse_cancel _ hPu
  have hv := Ring.mul_inverse_cancel _ hNu
  generalize Ring.inverse (1 - q ^ (2 * (e + 2))) = u at hu ⊢
  generalize Ring.inverse (1 - Ring.inverse q ^ (2 * (e + 2))) = v at hv ⊢
  generalize Ring.inverse q ^ (2 * (e + 2)) = N at hPN hv ⊢
  generalize Ring.inverse q = iq at hqq ⊢
  generalize q ^ (2 * (e + 2)) = P at hPN hu hA hB ⊢
  have key : (1 + (q - iq) * u * ((q - iq) * v)) * ((1 - P) * (1 - N) * P * q ^ 2)
      = -((P - q ^ 2) * (P * q ^ 2 - 1)) := by
    · linear_combination (-q^2*P*u*(q - iq)^2*(P - 1)) * hv
        + (P*u*(P - 1)*(2*q^2 - q*iq - 1)) * hqq + (q^2*(P - 1)) * hPN + (P*(q - 1)^2*(q
        + 1)^2) * hu
  have hR : IsUnit (-((P - q ^ 2) * (P * q ^ 2 - 1))) := (hA.mul hB).neg
  rw [← key] at hR
  exact isUnit_of_mul_isUnit_left hR

/-- **Admissible swaps carry a unit off-diagonal entry**, over a commutative ring. -/
theorem isUnit_offDiag_axialDist {μ : YoungDiagram} (q : R) (hq : IsUnit q)
    (hq2 : GenericParameter.GenericUnits q) (T : QOU.Mathlib.StandardYoungTableau μ) {k : ℕ}
    (hk : k ∈ Set.Icc 1 μ.cells.card) (hk' : k + 1 ∈ Set.Icc 1 μ.cells.card)
    (hadm : TableauCells.SwapAdmissible T k) :
    IsUnit (offDiag q (TableauCells.axialDist T k)) := by
  have hbound := TableauCells.two_le_natAbs_axialDist T hk hk' hadm
  exact isUnit_offDiag q hq hq2 (by omega)

end RingForm

variable {K : Type*} [Field K] (q : K)

/-- **`offDiag` vanishes only at `d = ±1`.**  Equivalently: away from the scalar (same-row /
same-column) distances the off-diagonal entry of the generator matrix is nonzero. -/
theorem eq_one_or_neg_one_of_offDiag_eq_zero (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) {d : ℤ} :
    offDiag q d = 0 → d = 1 ∨ d = -1 := by
  intro hzero
  rcases lt_or_ge d 0 with hneg | hpos
  · -- the interesting branch
    rw [offDiag, if_pos hneg] at hzero
    set A : K := q ^ (2 * d) with hAdef
    have hA0 : A ≠ 0 := zpow_ne_zero _ hq0
    have hA1 : A ≠ 1 := by rw [hAdef]; exact zpow_ne_one hq2 (by omega)
    have hinv : q ^ (-2 * d) = A⁻¹ := by
      rw [hAdef, ← zpow_neg]; congr 1; ring
    have hnegd : q ^ (-2 * -d) = A := by rw [hAdef]; congr 1; ring
    rw [seminormalParam_eq_div, seminormalParam_eq_div, hinv, hnegd] at hzero
    have hd1 : (1 : K) - A⁻¹ ≠ 0 := by
      intro h
      apply hA1
      linear_combination A * h + mul_inv_cancel₀ hA0
    have hd2 : (1 : K) - A ≠ 0 := sub_ne_zero.mpr (Ne.symm hA1)
    have hd2' : A - (1 : K) ≠ 0 := sub_ne_zero.mpr hA1
    -- clear denominators and factor
    have key : (A - q ^ 2) * (A * q ^ 2 - 1) = 0 := by
      have e := mul_inv_cancel₀ hq0
      have ea := mul_inv_cancel₀ hA0
      have eu := mul_inv_cancel₀ hd1
      have ev := mul_inv_cancel₀ hd2
      simp only [div_eq_mul_inv] at hzero
      generalize (1 - A⁻¹)⁻¹ = u at eu hzero
      generalize (1 - A)⁻¹ = v at ev hzero
      generalize A⁻¹ = a at ea eu hzero
      generalize q⁻¹ = r at e hzero
      have h' : (1 - a) * (1 - A) + (q - r) ^ 2 = 0 := by
        linear_combination (1 - a) * (1 - A) * hzero - (q - r) ^ 2 * ((1 - A) * v * eu + ev)
      linear_combination (-A * q ^ 2) * h' - q ^ 2 * (1 - A) * ea - 2 * A * (q ^ 2 - 1) * e
        + A * (q * r - 1) * e
    rcases mul_eq_zero.mp key with h | h
    · left
      have : q ^ (2 * d) = q ^ (2 : ℤ) := by rw [← hAdef]; rw [zpow_two, ← pow_two]; linear_combination h
      have hexp : 2 * d = 2 := by
        by_contra hne
        exact zpow_ne_one hq2 (sub_ne_zero_of_ne hne)
          (by rw [zpow_sub₀ hq0, this, div_self (zpow_ne_zero _ hq0)])
      omega
    · right
      have hpow : q ^ (2 * d + 2) = 1 := by
        rw [zpow_add₀ hq0, ← hAdef]
        rw [show ((2 : ℤ)) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast]
        linear_combination h
      have := zpow_ne_one hq2 (m := 2 * d + 2)
      by_contra hne
      exact this (by omega) hpow
  · rw [offDiag_of_not_neg q (by omega)] at hzero
    exact absurd hzero one_ne_zero

/-- **`offDiag` vanishes exactly at `d = -1`** — the biconditional, and it is *stronger* than
the disjunction `eq_one_or_neg_one_of_offDiag_eq_zero` concludes.

The `d = 1` disjunct is never realised: `offDiag` takes the plain branch for every `d ≥ 0`
(`offDiag_of_not_neg`), so `offDiag q 1 = 1 ≠ 0` in any field. Only the negative branch can
vanish, and there the two-to-one argument leaves `d = -1` alone.

This is the honest `_iff_` for this entry, and it is **not** the one the declaration's old name
`offDiag_eq_zero_iff` promised. That name suggested `offDiag q d = 0 ↔ d = 1 ∨ d = -1`, whose
reverse direction is **false** at `d = 1` — so no amount of work could have produced it. Bean
`qou-y4ca` asked whether that converse was true; it is not, and this is what the corpus licenses
instead. -/
theorem offDiag_eq_zero_iff_eq_neg_one (hq0 : q ≠ 0)
    (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) {d : ℤ} :
    offDiag q d = 0 ↔ d = -1 := by
  constructor
  · intro hzero
    rcases eq_one_or_neg_one_of_offDiag_eq_zero q hq0 hq2 hzero with h | h
    · subst h
      rw [offDiag_one] at hzero
      exact absurd hzero one_ne_zero
    · exact h
  · intro h
    subst h
    exact offDiag_neg_one q hq0 hq2

/-- **Admissible swaps carry a nonzero off-diagonal entry.**  Combines
`TableauCells.two_le_natAbs_axialDist` with `offDiag_eq_zero_iff_eq_neg_one`: an admissible swap
is at distance `|d| ≥ 2`, and `offDiag` vanishes only at `d = -1`.

Retargeted from `eq_one_or_neg_one_of_offDiag_eq_zero` (bean `qou-y4ca`). The disjunction
obliged this proof to dispatch a `d = 1` case that cannot occur — `offDiag q 1 = 1 ≠ 0` — so
the `rcases … <;> omega` discharged one real case and one vacuous one. The biconditional
supplies `d = -1` directly. -/
theorem offDiag_axialDist_ne_zero {μ : YoungDiagram} (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q)
    (T : QOU.Mathlib.StandardYoungTableau μ) {k : ℕ}
    (hk : k ∈ Set.Icc 1 μ.cells.card) (hk' : k + 1 ∈ Set.Icc 1 μ.cells.card)
    (hadm : TableauCells.SwapAdmissible T k) :
    offDiag q (TableauCells.axialDist T k) ≠ 0 := by
  intro hzero
  have hbound := TableauCells.two_le_natAbs_axialDist T hk hk' hadm
  have h : TableauCells.axialDist T k = -1 :=
    (offDiag_eq_zero_iff_eq_neg_one q hq0 hq2).mp hzero
  omega

end SeminormalRep

end QOU.SchurWeyl
