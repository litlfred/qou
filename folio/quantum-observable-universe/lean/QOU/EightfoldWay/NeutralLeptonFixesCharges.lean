/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant
import QOU.EightfoldWay.NeutralLeptonFixesChargesCleared

/-!
# One neutral lepton fixes every first-generation charge

Bean `qou-h0zz` (per-fermion braid words), epic `qou-x08k`. Owner ruling 2026-11-22:
*"Needs to derive the q_i"*: the quark charges `+2/3`, `−1/3` are not to be adopted from the
Standard Model.

## Setting

`QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant` works on the `5 = K⁵`, colour indices `{0,1,2}`
and isospin indices `{3,4}`. It proves that the traceless commutant of `𝔰𝔩₃ ⊕ 𝔰𝔩₂` there is
spanned by `Y₀ = diag(−2,−2,−2,3,3)`, and it leaves the charge generator `Q(α) = T₃ + α·Y₀` with
the scale `α` free. In this corpus both summands are built objects: the colour triple `C` is the
octonionic `𝟑` (`OctonionColourTripletComplexType`), and the isospin doublet `V` is the
fibre with `Λ²V ≅ 𝟙`.

## What is proved here

* `qWeight5_apply`: the weights of `Q(α)` on the `5` are `(−2α, −2α, −2α, 1/2 + 3α, −1/2 + 3α)`.
* `neutral_lepton_iff`: the isospin doublet of the `5̄` has a **neutral member** if and only if
  `α = 1/6` or `α = −1/6`.
* `neutral_lepton_iff_three_eighths`: the same condition is equivalent to the `5̄ ⊕ 10` trace
  ratio being `3/8`. The two normalisations coincide.
* `charges_at_one_sixth`: at `α = 1/6`, the `5̄` carries `(1/3, 1/3, 1/3, −1, 0)` and the ten
  wedges of `10 = Λ²5` carry `−2/3` (colour–colour), `+2/3` and `−1/3` (colour–isospin) and `+1`
  (isospin–isospin). These are the charges of `d^c, e, ν` and of `u^c, u, d, e^c`.
* `qWeight5_neg`: `α ↦ −α` is the swap of the two isospin indices composed with a sign. So the
  `α = −1/6` root is the same table with the doublet relabelled and all charges negated, i.e.
  charge conjugation, and not a second spectrum.
* `six_mul_qWeight5`, `neutral_lepton_iff_cleared`: six times the field weight is the cleared
  weight `6Q(6α)` of `NeutralLeptonFixesChargesCleared`, which states the neutral-lepton condition,
  the `3/8` ratio and the charge table over any commutative ring. The field statements here are
  that ring statement with `6` inverted.
* `colourSinglet_charges_integer`: at `α = ±1/6`, every colour-singlet weight (the doublet of
  `5̄` and the isospin wedge of `10`) is an integer, and every coloured weight is a third of an odd
  integer.

## Scope

This is representation theory on given objects, and it has exactly two inputs:

1. **The matter content is `5̄ ⊕ Λ²5` on `5 = C ⊕ V`.** This is the Georgi–Glashow /
   Baez–Huerta assignment (`[baez-huerta2010]`, §3). The corpus does not derive it, and this file
   does not claim it does (`rem:su5-hypercharge-n3-gate`).
2. **One lepton is neutral.** This is a datum, not a fit: it is a statement that a charge is
   *zero*, it involves no measured number, and it is the same datum as `nu_framing_is_zero`
   (`ComponentFraming`) takes as its hypothesis.

Given those two, nothing is chosen. In particular the quark charges `+2/3` and `−1/3` are
consequences and are no longer inputs.
-/

namespace QOU.EightfoldWay.NeutralLeptonFixesCharges

open QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant

section RingLevel

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- The weights of `Q(α) = T₃ + α·Y₀` on the `5`, over any commutative ring in which `2` is
invertible. -/
theorem qWeight5_apply_invOf (α : K) :
    qWeight5 α 0 = -2 * α ∧ qWeight5 α 1 = -2 * α ∧ qWeight5 α 2 = -2 * α ∧
      qWeight5 α 3 = ⅟(2 : K) + 3 * α ∧ qWeight5 α 4 = -⅟(2 : K) + 3 * α := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [qWeight5, Q5, T3, Y0, Matrix.add_apply, Matrix.smul_apply] <;> ring

/-- The charge of the `i`-th basis vector of the `5̄`. -/
def qWeight5bar (α : K) (i : Fin 5) : K := -qWeight5 α i

/-- The charge of the wedge `e_i ∧ e_j` of `10 = Λ²5`. -/
def qWeight10 (α : K) (i j : Fin 5) : K := qWeight5 α i + qWeight5 α j

/-- **Bridge to the division-free form.** Six times the weight of `Q(α)` is the cleared weight
`6Q(a) = 6T₃ + a·Y₀` at `a = 6α`. -/
theorem six_mul_qWeight5 (α : K) (i : Fin 5) :
    6 * qWeight5 α i = NeutralLeptonFixesChargesCleared.q6 (6 * α) i := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := qWeight5_apply_invOf α
  have hh : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
  fin_cases i <;>
    simp only [NeutralLeptonFixesChargesCleared.q6, NeutralLeptonFixesChargesCleared.t3x6,
      NeutralLeptonFixesChargesCleared.y0, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      h0, h1, h2, h3, h4]
  · ring
  · ring
  · ring
  · linear_combination 3 * hh
  · linear_combination -3 * hh

/-- The swap of the two isospin indices. -/
def isoSwap : Equiv.Perm (Fin 5) := Equiv.swap 3 4

/-- **The other root is charge conjugation.** `Q(−α)` is `−Q(α)` with the two isospin indices
exchanged, so `α = −1/6` reproduces the `α = 1/6` table up to relabelling the doublet and
reversing every charge. -/
theorem qWeight5_neg (α : K) (i : Fin 5) : qWeight5 (-α) i = -qWeight5 α (isoSwap i) := by
  obtain ⟨a0, a1, a2, a3, a4⟩ := qWeight5_apply_invOf α
  obtain ⟨b0, b1, b2, b3, b4⟩ := qWeight5_apply_invOf (-α)
  fin_cases i
  · have : isoSwap (0 : Fin 5) = 0 := by decide
    simp only [Fin.zero_eta, this, a0, b0]; ring
  · have : isoSwap (1 : Fin 5) = 1 := by decide
    simp only [Fin.mk_one, this, a1, b1]; ring
  · have : isoSwap (2 : Fin 5) = 2 := by decide
    simp only [Fin.reduceFinMk, this, a2, b2]; ring
  · have : isoSwap (3 : Fin 5) = 4 := by decide
    simp only [Fin.reduceFinMk, this, a4, b3]; ring
  · have : isoSwap (4 : Fin 5) = 3 := by decide
    simp only [Fin.reduceFinMk, this, a3, b4]; ring

end RingLevel

/-! ### Unit-ring forms

The statements below name the inverse of `2` (via `[Invertible (2 : K)]`) and a unit `u3 : Kˣ`
representing `3`, so every charge and equivalence holds over any commutative ring in which `2` and
`3` are units (no `[Field]` assumption). -/

section UnitRingForms

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- The weights of `Q(α) = T₃ + α·Y₀` on the `5`, over any commutative ring in which `2` is
invertible. -/
theorem qWeight5_apply (α : K) :
    qWeight5 α 0 = -2 * α ∧ qWeight5 α 1 = -2 * α ∧ qWeight5 α 2 = -2 * α ∧
      qWeight5 α 3 = ⅟(2 : K) + 3 * α ∧ qWeight5 α 4 = -⅟(2 : K) + 3 * α :=
  qWeight5_apply_invOf α

/-- The neutral-lepton condition is equivalent to the cleared condition at `a = 6α`, whenever
`3` is a unit (`u3 : Kˣ`, `(u3 : K) = 3`). -/
theorem neutral_lepton_iff_cleared (u3 : Kˣ) (hu3 : (u3 : K) = 3) (α : K) :
    (qWeight5bar α 3 = 0 ∨ qWeight5bar α 4 = 0) ↔
      (NeutralLeptonFixesChargesCleared.q6 (6 * α) 3 = 0 ∨
        NeutralLeptonFixesChargesCleared.q6 (6 * α) 4 = 0) := by
  have h2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have h3 : (3 : K) * ((u3⁻¹ : Kˣ) : K) = 1 := by rw [← hu3, Units.mul_inv]
  have cancel6 : ∀ x : K, 6 * x = 0 ↔ x = 0 := fun x =>
    ⟨fun h => by linear_combination ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K) * h - x * (3 * ((u3⁻¹ : Kˣ) : K) * h2 + h3),
     fun h => by rw [h, mul_zero]⟩
  simp only [qWeight5bar, neg_eq_zero, ← six_mul_qWeight5, cancel6]

/-- **A neutral lepton fixes the scale.** The isospin doublet of the `5̄` (indices `3`, `4`) has a
member of charge zero if and only if `α = (⅟2) · u3⁻¹` or `α = -(⅟2) · u3⁻¹` (i.e. `α = ±1/6`). -/
theorem neutral_lepton_iff (u3 : Kˣ) (hu3 : (u3 : K) = 3) (α : K) :
    (qWeight5bar α 3 = 0 ∨ qWeight5bar α 4 = 0) ↔
      (α = ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K) ∨ α = -(⅟(2 : K) * ((u3⁻¹ : Kˣ) : K))) := by
  obtain ⟨-, -, -, h3, h4⟩ := qWeight5_apply_invOf α
  have hu3inv : (3 : K) * ((u3⁻¹ : Kˣ) : K) = 1 := by rw [← hu3, Units.mul_inv]
  simp only [qWeight5bar, neg_eq_zero, h3, h4]
  constructor
  · rintro (h | h)
    · right; linear_combination ((u3⁻¹ : Kˣ) : K) * h - α * hu3inv
    · left; linear_combination ((u3⁻¹ : Kˣ) : K) * h - α * hu3inv
  · rintro (h | h)
    · right; rw [h]; linear_combination ⅟(2 : K) * hu3inv
    · left; rw [h]; linear_combination -⅟(2 : K) * hu3inv

/-- Over any integral domain with `2, 3` units, `α² = (⅟2 · u3⁻¹)²` iff `α = ±(⅟2 · u3⁻¹)`. -/
theorem sq_eq_one_thirtysixth_iff [NoZeroDivisors K] (u3 : Kˣ) (α : K) :
    α ^ 2 = (⅟(2 : K) * ((u3⁻¹ : Kˣ) : K)) ^ 2 ↔
      (α = ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K) ∨ α = -(⅟(2 : K) * ((u3⁻¹ : Kˣ) : K))) := by
  constructor
  · intro h
    have : (α - ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K)) * (α + ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K)) = 0 := by
      linear_combination h
    rcases mul_eq_zero.mp this with h' | h'
    · left; linear_combination h'
    · right; linear_combination h'
  · rintro (rfl | rfl) <;> ring

/-- **The neutral-lepton normalisation is the `3/8` normalisation (cleared form).** Over any
integral domain in which `2`, `3`, and `5` are units, the `5̄` doublet has a neutral member if and
only if the cleared `5̄ ⊕ 10` trace ratio holds: `8 · Tr(T₃²) = 3 · Tr(Q(α)²)`. -/
theorem neutral_lepton_iff_three_eighths [NoZeroDivisors K] (u3 u5 : Kˣ)
    (hu3 : (u3 : K) = 3) (hu5 : (u5 : K) = 5) (α : K) :
    (qWeight5bar α 3 = 0 ∨ qWeight5bar α 4 = 0) ↔
      8 * tr5bar10DiagSq (t3Weight5 K) = 3 * tr5bar10DiagSq (qWeight5 α) := by
  rw [neutral_lepton_iff u3 hu3, ← sq_eq_one_thirtysixth_iff u3,
    tr5bar10_T3_sq, tr5bar10_Q_sq]
  have h2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have h3 : (3 : K) * ((u3⁻¹ : Kˣ) : K) = 1 := by rw [← hu3, Units.mul_inv]
  have h5 : (5 : K) * ((u5⁻¹ : Kˣ) : K) = 1 := by rw [← hu5, Units.mul_inv]
  have h4 : (4 : K) * ⅟(2 : K) ^ 2 = 1 := by linear_combination (2 * ⅟(2 : K) + 1) * h2
  have h9 : (9 : K) * ((u3⁻¹ : Kˣ) : K) ^ 2 = 1 := by
    linear_combination (3 * ((u3⁻¹ : Kˣ) : K) + 1) * h3
  have h36 : (36 : K) * (⅟(2 : K) * ((u3⁻¹ : Kˣ) : K)) ^ 2 = 1 := by
    linear_combination (9 * ((u3⁻¹ : Kˣ) : K) ^ 2) * h4 + h9
  have h8 : (8 : K) * ⅟(2 : K) ^ 3 = 1 := by linear_combination (4 * ⅟(2 : K) ^ 2) * h2 + h4
  have h360 : (360 : K) * (⅟(2 : K) ^ 3 * ((u3⁻¹ : Kˣ) : K) ^ 2 * ((u5⁻¹ : Kˣ) : K)) = 1 := by
    have h45 : (45 : K) * (((u3⁻¹ : Kˣ) : K) ^ 2 * ((u5⁻¹ : Kˣ) : K)) = 1 := by
      linear_combination (5 * ((u5⁻¹ : Kˣ) : K)) * h9 + h5
    linear_combination (45 * (((u3⁻¹ : Kˣ) : K) ^ 2 * ((u5⁻¹ : Kˣ) : K))) * h8 + h45
  constructor
  · intro h
    rw [h]
    linear_combination -10 * h36
  · intro h
    have h10 : (10 : K) * (⅟(2 : K) * ((u5⁻¹ : Kˣ) : K)) = 1 := by
      linear_combination (5 * ((u5⁻¹ : Kˣ) : K)) * h2 + h5
    linear_combination -(⅟(2 : K) ^ 3 * ((u3⁻¹ : Kˣ) : K) ^ 2 * ((u5⁻¹ : Kˣ) : K)) * h
      - (α ^ 2) * h360
      + (⅟(2 : K) * ((u3⁻¹ : Kˣ) : K)) ^ 2 * h10

/-- **The charge table at `α = 1/6 = ⅟2 · u3⁻¹`.** The `5̄` carries `(1/3, 1/3, 1/3, −1, 0)`, i.e.
`d^c` (three colours), `e`, `ν`; and the wedges of `10 = Λ²5` carry `−2/3` on colour–colour
(`u^c`), `+2/3` on colour–`3` (`u`), `−1/3` on colour–`4` (`d`) and `+1` on `3 ∧ 4` (`e^c`). -/
theorem charges_at_one_sixth (u3 : Kˣ) (hu3 : (u3 : K) = 3) :
    let α : K := ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K)
    let i3 : K := ((u3⁻¹ : Kˣ) : K)
    (∀ i : Fin 5, i.1 < 3 → qWeight5bar α i = i3) ∧
      qWeight5bar α 3 = -1 ∧ qWeight5bar α 4 = 0 ∧
      (∀ i j : Fin 5, i.1 < 3 → j.1 < 3 → qWeight10 α i j = -(2 * i3)) ∧
      (∀ i : Fin 5, i.1 < 3 → qWeight10 α i 3 = 2 * i3) ∧
      (∀ i : Fin 5, i.1 < 3 → qWeight10 α i 4 = -i3) ∧
      qWeight10 α 3 4 = 1 := by
  intro α i3
  obtain ⟨h0, h1, h2, h3, h4⟩ := qWeight5_apply_invOf α
  have h2inv : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have h3inv : (3 : K) * i3 = 1 := by rw [← hu3, Units.mul_inv]
  have hc : ∀ i : Fin 5, i.1 < 3 → qWeight5 α i = -i3 := by
    intro i hi
    fin_cases i
    · change qWeight5 α 0 = -i3; rw [h0]; change -2 * (⅟(2 : K) * i3) = -i3; linear_combination -i3 * h2inv
    · change qWeight5 α 1 = -i3; rw [h1]; change -2 * (⅟(2 : K) * i3) = -i3; linear_combination -i3 * h2inv
    · change qWeight5 α 2 = -i3; rw [h2]; change -2 * (⅟(2 : K) * i3) = -i3; linear_combination -i3 * h2inv
    all_goals simp at hi
  have h3val : qWeight5 α 3 = 1 := by
    rw [h3]; change ⅟(2 : K) + 3 * (⅟(2 : K) * i3) = 1
    linear_combination ⅟(2 : K) * h3inv + h2inv
  have h4val : qWeight5 α 4 = 0 := by
    rw [h4]; change -⅟(2 : K) + 3 * (⅟(2 : K) * i3) = 0
    linear_combination ⅟(2 : K) * h3inv
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i hi; simp only [qWeight5bar, hc i hi]; ring
  · simp only [qWeight5bar, h3val]
  · simp only [qWeight5bar, h4val, neg_zero]
  · intro i j hi hj; simp only [qWeight10, hc i hi, hc j hj]; ring
  · intro i hi; simp only [qWeight10, hc i hi, h3val]; linear_combination -h3inv
  · intro i hi; simp only [qWeight10, hc i hi, h4val]; ring
  · simp only [qWeight10, h3val, h4val, add_zero]

/-- **Charge quantisation.** At `α = ±(⅟2 · u3⁻¹)` the colour-singlet weights (the `5̄` doublet and
the isospin wedge `3 ∧ 4` of `10`) are integers, and every coloured weight of the `5` satisfies
`3 · Q = ∓1`. -/
theorem colourSinglet_charges_integer (u3 : Kˣ) (hu3 : (u3 : K) = 3) (α : K)
    (hα : α = ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K) ∨ α = -(⅟(2 : K) * ((u3⁻¹ : Kˣ) : K))) :
    (∃ m n k : ℤ, qWeight5bar α 3 = m ∧ qWeight5bar α 4 = n ∧ qWeight10 α 3 4 = k) ∧
      (∀ i : Fin 5, i.1 < 3 → 3 * qWeight5 α i = -1 ∨ 3 * qWeight5 α i = 1) := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := qWeight5_apply_invOf α
  have h2inv : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have h3inv : (3 : K) * ((u3⁻¹ : Kˣ) : K) = 1 := by rw [← hu3, Units.mul_inv]
  have hc : ∀ i : Fin 5, i.1 < 3 → qWeight5 α i = -2 * α := by
    intro i hi
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
    all_goals simp at hi
  rcases hα with h | h
  · refine ⟨⟨-1, 0, 1, ?_, ?_, ?_⟩, fun i hi => Or.inl ?_⟩
    · rw [qWeight5bar, h3, h]; push_cast; linear_combination -⅟(2 : K) * h3inv - h2inv
    · rw [qWeight5bar, h4, h]; push_cast; linear_combination -⅟(2 : K) * h3inv
    · rw [qWeight10, h3, h4, h]; push_cast; linear_combination (2 * ⅟(2 : K)) * h3inv + h2inv
    · rw [hc i hi, h]; linear_combination (-3 * ((u3⁻¹ : Kˣ) : K)) * h2inv - h3inv
  · refine ⟨⟨0, 1, -1, ?_, ?_, ?_⟩, fun i hi => Or.inr ?_⟩
    · rw [qWeight5bar, h3, h]; push_cast; linear_combination ⅟(2 : K) * h3inv
    · rw [qWeight5bar, h4, h]; push_cast; linear_combination ⅟(2 : K) * h3inv + h2inv
    · rw [qWeight10, h3, h4, h]; push_cast; linear_combination (-2 * ⅟(2 : K)) * h3inv - h2inv
    · rw [hc i hi, h]; linear_combination (3 * ((u3⁻¹ : Kˣ) : K)) * h2inv + h3inv

/-- **Strand labels separate the anti-up from the down.** `QuarkBraidChargeObstruction` proves
that the anti-up and the down share the braid element `σᵢ⁻¹`, so no function of the crossing
carries the charge. In `Λ²5` they are different label pairs: the anti-up is a colour–colour wedge
and the down a colour–isospin wedge. Their charges, `−2/3` and `−1/3`, are the sums of the strand
weights. -/
theorem antiUp_ne_down_by_labels [Nontrivial K] (u3 : Kˣ) (hu3 : (u3 : K) = 3) :
    let α : K := ⅟(2 : K) * ((u3⁻¹ : Kˣ) : K)
    let i3 : K := ((u3⁻¹ : Kˣ) : K)
    qWeight10 α 0 1 = -(2 * i3) ∧ qWeight10 α 0 4 = -i3 ∧
      qWeight10 α 0 1 ≠ qWeight10 α 0 4 := by
  intro α i3
  obtain ⟨-, -, -, hcc, -, hc4, -⟩ := charges_at_one_sixth u3 hu3
  have h1 := hcc 0 1 (by decide) (by decide)
  have h2 := hc4 0 (by decide)
  have h3inv : (3 : K) * i3 = 1 := by rw [← hu3, Units.mul_inv]
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2]
  intro h
  have : (1 : K) = 0 := by linear_combination -3 * h - h3inv
  exact one_ne_zero this

end UnitRingForms

end QOU.EightfoldWay.NeutralLeptonFixesCharges
