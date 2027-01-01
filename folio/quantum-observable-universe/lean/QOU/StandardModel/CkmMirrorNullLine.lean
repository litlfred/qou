/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-!
# The CKM phase needs no holomorphy: null lines of the transcribed cup

`conj:ckm-hodge-dual-coupling` asks the up/down flip `X` of the rank-two fibre `τ(V)` to be
holomorphic (`X J = J X`) and to carry the vacuum algebra onto its orientation reversal
(`Xᵀ E_s X = μ E_sᵀ`, `E_s = (0, 1; -s, 0)`). The up steps are `X` applied to real vectors
`(x, 0)`, so they use only the first column of `X`.

* `cup_self`: the cup pairs `v = (x, y)` with itself to `(1 - s) x y`.
* `cup_null_iff`: for `s ≠ 1` (over a domain) the null vectors of the cup are the two axes. These
  two lines are fixed by `E_s` alone.
* `mirror_first_column_null`: the `(1,1)` entry of `Xᵀ E_s X` is the cup of `X e₁` with itself, so
  a mirror map sends the down line `e₁` to a null vector.
* `mirror_gives_imaginary_up_step`: if `s ≠ 1` and `X e₁` is off the down line (`X₂₁ ≠ 0`), then
  `X₁₁ = 0`: the up step `X (x, 0) = (0, X₂₁ x)` is purely imaginary. No holomorphy is used.
* `null_pair_gives_imaginary`: the same, stated symmetrically: two null vectors of the cup on
  different lines, one on `e₁`, put the other on `e₂`.
* `nonholomorphic_mirror_example`: `X = (0, 2; 1, 0)` is a mirror map, is not holomorphic, and
  gives the same up step as `J`.
-/

namespace QOU.StandardModel.CkmMirrorNullLine

variable {R : Type*} [CommRing R]

/-- The cup pairing `vᵀ E_s w` with `E_s = (0, 1; -s, 0)`. -/
def cup (s : R) (v w : R × R) : R := v.1 * w.2 - s * v.2 * w.1

/-- **The cup pairs a vector with itself to `(1 - s) x y`.** -/
theorem cup_self (s : R) (v : R × R) : cup s v v = (1 - s) * v.1 * v.2 := by
  simp [cup]; ring

/-- **The null lines of the transcribed cup are the two axes (`s ≠ 1`).** -/
theorem cup_null_iff [IsDomain R] (s : R) (hs : s ≠ 1) (v : R × R) :
    cup s v v = 0 ↔ v.1 = 0 ∨ v.2 = 0 := by
  rw [cup_self]
  have h1 : (1 - s) ≠ 0 := sub_ne_zero.mpr (Ne.symm hs)
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · exact Or.inl ((mul_eq_zero.mp h).resolve_left h1)
    · exact Or.inr h
  · rintro (h | h) <;> simp [h]

/-- The `(1,1)` entry of `Xᵀ E_s X`, for `X = (a, b; c, d)`. -/
def pull11 (s a c : R) : R := a * c - s * c * a

/-- **A mirror map sends the down line to a null vector.** The `(1,1)` entry of `Xᵀ E_s X` is the
cup of the first column `(a, c)` with itself, and the `(1,1)` entry of `μ E_sᵀ` is `0`. -/
theorem mirror_first_column_null (s a c : R) :
    pull11 s a c = cup s (a, c) (a, c) := by
  simp [pull11, cup]

/-- **A mirror map makes the up step purely imaginary (`s ≠ 1`, no holomorphy).** If the `(1,1)`
entry of `Xᵀ E_s X` vanishes, as it does for every `X` with `Xᵀ E_s X = μ E_sᵀ`, and `c ≠ 0`,
then `a = 0`, so `X (x, 0) = (0, c x)`. -/
theorem mirror_gives_imaginary_up_step [IsDomain R] (s a c x : R) (hs : s ≠ 1) (hc : c ≠ 0)
    (h11 : pull11 s a c = 0) : a = 0 ∧ (a * x, c * x) = (0, c * x) := by
  rw [mirror_first_column_null] at h11
  have ha : a = 0 := ((cup_null_iff s hs (a, c)).1 h11).resolve_right hc
  exact ⟨ha, by simp [ha]⟩

/-- **The full mirror equation, entry by entry**, for `X = (a, b; c, d)`: `Xᵀ E_s X = μ E_sᵀ`
gives `(1 - s) a c = 0`, hence (`s ≠ 1`, `c ≠ 0`) `a = 0`. -/
theorem mirror_eq_gives_imaginary [IsDomain R] (s a b c d μ : R) (hs : s ≠ 1) (hc : c ≠ 0)
    (h : a * c - s * c * a = μ * 0 ∧ a * d - s * c * b = μ * (-s) ∧
      b * c - s * d * a = μ * 1 ∧ b * d - s * d * b = μ * 0) : a = 0 := by
  have h11 : pull11 s a c = 0 := by simpa [pull11] using h.1
  exact (mirror_gives_imaginary_up_step s a c 1 hs hc h11).1

/-- **Symmetric form.** Two null vectors of the cup, the down coupling on the line `e₁` and the up
coupling off it, put the up coupling on `e₂`: real down steps, purely imaginary up steps. -/
theorem null_pair_gives_imaginary [IsDomain R] (s : R) (hs : s ≠ 1) (dn up : R × R)
    (hdn : dn.2 = 0) (_hdn0 : dn.1 ≠ 0) (_hdnull : cup s dn dn = 0)
    (hup : cup s up up = 0) (hoff : up.2 ≠ 0) : up.1 = 0 ∧ dn.2 = 0 :=
  ⟨((cup_null_iff s hs up).1 hup).resolve_right hoff, hdn⟩

/-- **Holomorphy is not needed.** `X = (0, 2; 1, 0)` satisfies `Xᵀ E_s X = 2 E_sᵀ` for every `s`,
does not commute with `J = (0, -1; 1, 0)` (`X J = (2, 0; 0, -1)`, `J X = (-1, 0; 0, 2)`), and sends
`(x, 0)` to `(0, x)`, as `J` does. -/
theorem nonholomorphic_mirror_example [Nontrivial R] (s x : R) (h3 : (3 : R) ≠ 0) :
    -- the four entries of `Xᵀ E_s X` against `2 E_sᵀ = (0, -2 s; 2, 0)`
    ((0 : R) * 1 - s * 1 * 0 = 2 * 0 ∧ (0 : R) * 0 - s * 1 * 2 = 2 * (-s) ∧
      (2 : R) * 1 - s * 0 * 0 = 2 * 1 ∧ (2 : R) * 0 - s * 0 * 2 = 2 * 0) ∧
    -- `X J ≠ J X`: compare the `(1,1)` entries `2` and `-1`
    (2 : R) ≠ -1 ∧
    -- the up step
    ((0 : R) * x + 2 * 0, 1 * x + 0 * 0) = (0, x) := by
  refine ⟨⟨by ring, by ring, by ring, by ring⟩, ?_, by simp⟩
  intro h
  apply h3
  linear_combination h

/-! ## The premise without the holomorphy clause

`VacuumOrientationReversalPremise` is `VacuumMirrorCouplingPremise` with the field `holomorphic`
removed. It still gives the whole CKM phase shape, and the old premise implies it. -/

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-- **`[Conditional]` `VacuumOrientationReversalPremise` (zero instances).** The up/down flip `X` of
the rank-two fibre carries the vacuum algebra onto its orientation reversal (`Xᵀ E_s X = μ E_sᵀ`) at
a deformed point `0 < s ≠ 1`. No holomorphy is asked. Orientation, positivity and hop data are as in
`VacuumMirrorCouplingPremise`. The scalar `μ` is non-zero: `X` is an isomorphism onto the reversal. -/
class VacuumOrientationReversalPremise {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (s : S) (X : PlaneEndo S) (cu12 cu23 yd12 yd23 phid : S)
    (w12 w23 z12 z23 : CkmGauss S) : Prop where
  deformed : 0 < s ∧ s ≠ 1
  mirror : ∃ μ : S, μ ≠ 0 ∧ PlaneEndo.pullback X (PlaneEndo.vacuumE s) =
    PlaneEndo.smul μ (PlaneEndo.transpose (PlaneEndo.vacuumE s))
  oriented_nonzero : 0 < X.e21 * cu12
  phid_pos : 0 < phid
  yd_pos : 0 < yd12 ∧ 0 < yd23
  up_hops : w12 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu12 * phid, 0⟩ ∧
    w23 = CkmGauss.mul ⟨X.e11, X.e21⟩ ⟨cu23 * phid, 0⟩
  down_hops : z12 = ⟨yd12 * phid, 0⟩ ∧ z23 = ⟨yd23 * phid, 0⟩

/-- **A mirror map has zero `(1,1)` entry (`s ≠ 1`, `X₂₁ ≠ 0`).** -/
theorem mirror_e11_eq_zero {S : Type*} [CommRing S] [IsDomain S] (s : S) (hs : s ≠ 1)
    (X : PlaneEndo S) (hc : X.e21 ≠ 0)
    (h : ∃ μ : S, PlaneEndo.pullback X (PlaneEndo.vacuumE s) =
      PlaneEndo.smul μ (PlaneEndo.transpose (PlaneEndo.vacuumE s))) : X.e11 = 0 := by
  obtain ⟨μ, hμ⟩ := h
  have h11 := congrArg PlaneEndo.e11 hμ
  simp only [PlaneEndo.pullback, PlaneEndo.comp, PlaneEndo.transpose, PlaneEndo.vacuumE,
    PlaneEndo.smul] at h11
  have hp : pull11 s X.e11 X.e21 = 0 := by
    simp only [pull11]; linear_combination h11
  exact (mirror_gives_imaginary_up_step s X.e11 X.e21 1 hs hc hp).1

/-- **The premise without holomorphy gives the CKM phase shape.** Up steps `i a_u`, `i c_u` with
`a_u > 0`, down steps positive reals. -/
theorem vacuum_orientation_reversal_gives_phase_shape {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (s : S) (X : PlaneEndo S) (cu12 cu23 yd12 yd23 phid : S)
    (w12 w23 z12 z23 : CkmGauss S)
    [h : VacuumOrientationReversalPremise s X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    X.e11 = 0 ∧
    w12 = ⟨0, X.e21 * cu12 * phid⟩ ∧ 0 < X.e21 * cu12 * phid ∧
    w23 = ⟨0, X.e21 * cu23 * phid⟩ ∧
    z12 = ⟨yd12 * phid, 0⟩ ∧ 0 < yd12 * phid ∧
    z23 = ⟨yd23 * phid, 0⟩ ∧ 0 < yd23 * phid := by
  have hc : X.e21 ≠ 0 := by
    intro h0; have := h.oriented_nonzero; rw [h0, zero_mul] at this; exact lt_irrefl _ this
  have ha := mirror_e11_eq_zero s h.deformed.2 X hc
    (let ⟨μ, _, hμ⟩ := h.mirror; ⟨μ, hμ⟩)
  obtain ⟨hw12, hw23⟩ := h.up_hops
  obtain ⟨hz12, hz23⟩ := h.down_hops
  refine ⟨ha, ?_, mul_pos h.oriented_nonzero h.phid_pos, ?_, hz12,
    mul_pos h.yd_pos.1 h.phid_pos, hz23, mul_pos h.yd_pos.2 h.phid_pos⟩
  · rw [hw12]; simp [CkmGauss.mul, ha]; ring
  · rw [hw23]; simp [CkmGauss.mul, ha]; ring

/-- **The old premise implies the new one** (forget `holomorphic` and the real structure). -/
theorem vacuumMirrorCoupling_gives_orientationReversal {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (s a b : S) (X : PlaneEndo S) (cu12 cu23 yd12 yd23 phid : S)
    (w12 w23 z12 z23 : CkmGauss S)
    [h : VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    VacuumOrientationReversalPremise s X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23 := by
  have hJ := (vacuum_mirror_coupling_gives_phase_shape s a b X cu12 cu23 yd12 yd23 phid
    w12 w23 z12 z23).1
  have hc : X.e21 ≠ 0 := by
    intro h0; have := h.oriented_nonzero; rw [h0, zero_mul] at this; exact lt_irrefl _ this
  exact
    { deformed := h.deformed
      mirror := ⟨-(X.e21 * X.e21), neg_ne_zero.mpr (mul_ne_zero hc hc), by
        rw [hJ]
        ext <;> simp [PlaneEndo.pullback, PlaneEndo.transpose, PlaneEndo.comp,
          PlaneEndo.vacuumE, PlaneEndo.smul, PlaneEndo.multJ]
        all_goals ring⟩
      oriented_nonzero := h.oriented_nonzero, phid_pos := h.phid_pos, yd_pos := h.yd_pos,
      up_hops := h.up_hops, down_hops := h.down_hops }

/-- **The premise makes the flip antidiagonal, i.e. odd under `σ₀ = diag(1, -1)`.** With `μ ≠ 0`
the `(2,2)` entry gives `(1 - s) X₁₂ X₂₂ = 0` and the `(2,1)` entry gives `μ = X₁₂ X₂₁` once
`X₁₁ = 0`; so `X₂₂ = 0`. No holomorphy is used. -/
theorem orientation_reversal_sigma_odd {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (s : S) (X : PlaneEndo S) (cu12 cu23 yd12 yd23 phid : S)
    (w12 w23 z12 z23 : CkmGauss S)
    [h : VacuumOrientationReversalPremise s X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    X.e11 = 0 ∧ X.e22 = 0 ∧
    PlaneEndo.comp (PlaneEndo.reflection 1 0) (PlaneEndo.comp X (PlaneEndo.reflection 1 0)) =
      PlaneEndo.neg X := by
  have ha := (vacuum_orientation_reversal_gives_phase_shape s X cu12 cu23 yd12 yd23 phid
    w12 w23 z12 z23).1
  obtain ⟨μ, hμ0, hμ⟩ := h.mirror
  have h21 := congrArg PlaneEndo.e21 hμ
  have h22 := congrArg PlaneEndo.e22 hμ
  simp only [PlaneEndo.pullback, PlaneEndo.comp, PlaneEndo.transpose, PlaneEndo.vacuumE,
    PlaneEndo.smul, ha] at h21 h22
  have hs1 : (1 - s) ≠ 0 := sub_ne_zero.mpr (Ne.symm h.deformed.2)
  have hbd : X.e12 * X.e22 = 0 := by
    have : (1 - s) * (X.e12 * X.e22) = 0 := by linear_combination h22
    exact (mul_eq_zero.mp this).resolve_left hs1
  have hb : X.e12 ≠ 0 := by
    intro hb0; apply hμ0; rw [hb0] at h21; linear_combination -h21
  have hd : X.e22 = 0 := (mul_eq_zero.mp hbd).resolve_left hb
  refine ⟨ha, hd, ?_⟩
  ext <;> simp [PlaneEndo.comp, PlaneEndo.reflection, PlaneEndo.neg, ha, hd]

/-- **Strictly weaker.** `X = (0, 2; 1, 0)` satisfies the new premise over `ℤ` at `s = 2` and is not
holomorphic, so it satisfies no instance of the old one. -/
theorem orientationReversal_witness_nonholomorphic :
    VacuumOrientationReversalPremise (S := ℤ) 2 ⟨0, 2, 1, 0⟩ 1 1 2 3 1
      ⟨0, 1⟩ ⟨0, 1⟩ ⟨2, 0⟩ ⟨3, 0⟩ ∧
    PlaneEndo.comp (⟨0, 2, 1, 0⟩ : PlaneEndo ℤ) PlaneEndo.hodgeJ ≠
      PlaneEndo.comp PlaneEndo.hodgeJ ⟨0, 2, 1, 0⟩ := by
  refine ⟨{ deformed := by norm_num
            mirror := ⟨2, by norm_num, by
              ext <;> simp [PlaneEndo.pullback, PlaneEndo.transpose, PlaneEndo.comp,
                PlaneEndo.vacuumE, PlaneEndo.smul]⟩
            oriented_nonzero := by norm_num
            phid_pos := by norm_num
            yd_pos := by norm_num
            up_hops := by constructor <;> simp [CkmGauss.mul]
            down_hops := by constructor <;> simp }, ?_⟩
  intro h
  have := congrArg PlaneEndo.e11 h
  simp [PlaneEndo.comp, PlaneEndo.hodgeJ] at this

end QOU.StandardModel.CkmMirrorNullLine
