/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-!
# The sign of the CKM phase is the orientation field of the coupling premise

`conj:ckm-hodge-dual-coupling` is stated as `VacuumMirrorCouplingPremise`
(`CkmCyclicSelectionRuleTexture` §14). Under it the down→up coupling is `X = r J` and the Jarlskog
plaquette is odd in `r` (`plaquette_odd_under_orientation_flip`). This file asks which datum of the
premise, of the vacuum algebra or of Bring's surface fixes the sign of `r`, following the
preregistration `computations/probes/ckm_cp_sign_fixer/PREREGISTRATION.md` (candidates F1–F7).

Results (all standard, over a commutative ring unless the premise class carries an order):

* F2, F4: `scalar_comm_multJ`, `hodgeJ_comm_multJ`: `S₅` (scalars on the multiplicity plane) and
  conjugation by the Hodge star `J` fix `r J`; they cannot tell `r` from `-r`.
* F1, F3: `pullback_multJ_eq`: `(r J)ᵀ E_s (r J) = -r² E_sᵀ`. The mirror condition, the deck
  `q ↦ q⁻¹` and the deformation parameter `s` see `r` only through `r²`.
* F5: `reflection_conj_multJ`: conjugation by the real structure `σ` (the orientation reversal of
  Bring) sends `r J` to `-r J`. It is the swap itself.
* `reversed_coupling_data` (the main statement): if the premise holds for `X`, then the
  orientation-reversed coupling `X' = σ X σ = -r J`, with the up hops conjugated, satisfies every
  field of the premise except one: the orientation field `0 < r c^u₁₂` becomes `r' c^u₁₂ < 0`. The
  Jarlskog plaquette changes sign. So `oriented_nonzero` (F7) is not implied by the other fields;
  it is where the sign of CP violation enters.
* F6: `hodge_image_coefficient_is_orientation`: if `J v = λ w` then `λ det(v, w) = |v|²`. Reading
  `r` against an eigenbasis `(v₊, v₋)` of `σ` (the copies `[2,1,1,1]^±`) gives the sign of `r`
  relative to the orientation of that basis, i.e. relative to the orientation of Bring. So the
  hypercharge orientation fixes only the relative sign `sign(J_CKM)·sign(Y)`, as the block says.
* `plaquette_witness_int`: at the consistency point of `vacuumMirrorCouplingPremise_consistent_int`
  the plaquette is `-96768`, and `96768` for the reversed data.

No field, order or limit is used beyond the ordered ring the premise class itself carries.

-- Ref: [dine-leigh-macintire1992]
-- Ref: [choi-kaplan-nelson1993]
-- Ref: [novichkov-penedo-petcov-titov2019-gcp]
-/

set_option autoImplicit false

namespace QOU.StandardModel.CkmPhaseSignOrientationField

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open QOU.StandardModel.CkmCyclicSelectionRuleTexture.PlaneEndo

section Ring

variable {R : Type*} [CommRing R]

/-- **F2: scalars commute with `r J`.** The `S₅` action on the multiplicity plane is by scalars. -/
theorem scalar_comm_multJ (c r : R) : comp (scalar c) (multJ r) = comp (multJ r) (scalar c) := by
  ext <;> simp [comp, scalar, multJ, mul_comm]

/-- **F4: the Hodge star commutes with `r J`.** -/
theorem hodgeJ_comm_multJ (r : R) : comp hodgeJ (multJ r) = comp (multJ r) hodgeJ := by
  ext <;> simp [comp, hodgeJ, multJ]

/-- **F1, F3: the mirror condition sees `r` only through `r²`.**
`(r J)ᵀ E_s (r J) = -r² E_sᵀ`. -/
theorem pullback_multJ_eq (s r : R) :
    pullback (multJ r) (vacuumE s) = smul (-(r * r)) (transpose (vacuumE s)) := by
  ext <;> simp [pullback, transpose, comp, multJ, vacuumE, smul]
  ring

/-- `r J` and `-r J` have the same pull-back of `E_s`. -/
theorem pullback_multJ_neg (s r : R) :
    pullback (multJ (-r)) (vacuumE s) = pullback (multJ r) (vacuumE s) := by
  rw [pullback_multJ_eq, pullback_multJ_eq]
  congr 1
  ring

/-- **F5: the real structure reverses `r J`.** `σ (r J) σ = (-r) J`. -/
theorem reflection_conj_multJ (a b r : R) (hab : a * a + b * b = 1) :
    comp (reflection a b) (comp (multJ r) (reflection a b)) = multJ (-r) := by
  rw [multJ_orientation_odd a b r hab]
  ext <;> simp [neg, multJ]

/-- **F6: the coefficient of the Hodge image is the orientation of the basis.** If `J v = λ w`
then `λ (v₁ w₂ - v₂ w₁) = v₁² + v₂²`. -/
theorem hodge_image_coefficient_is_orientation (v1 v2 w1 w2 l : R)
    (h1 : -v2 = l * w1) (h2 : v1 = l * w2) :
    l * (v1 * w2 - v2 * w1) = v1 * v1 + v2 * v2 := by
  linear_combination (-v1) * h2 + v2 * h1

end Ring

/-- **The orientation-reversed coupling satisfies every field but the orientation field.**
Under `VacuumMirrorCouplingPremise` with `r = X.e21`, the reversed coupling `X' = (-r) J`, which is
`σ X σ`, with up hops `w̄₁₂, w̄₂₃`:

1. `X' = σ X σ`, and `X'` is holomorphic and carries `E_s` to a multiple of `E_sᵀ`;
2. the up hops are the images of the same Clebsches under `X'`;
3. the orientation field fails strictly: `X'.e21 · c^u₁₂ < 0`;
4. the Jarlskog plaquette is negated.

All other fields (`deformed`, `real_structure`, `phid_pos`, `yd_pos`, `down_hops`) do not mention
`X` or the up hops, so they hold unchanged. -/
theorem reversed_coupling_data {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s a b : R) (X : PlaneEndo R) (cu12 cu23 yd12 yd23 phid : R)
    (w12 w23 z12 z23 : CkmGauss R)
    [h : VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    let X' := multJ (-X.e21)
    X' = comp (reflection a b) (comp X (reflection a b)) ∧
    comp X' hodgeJ = comp hodgeJ X' ∧
    (∃ μ : R, pullback X' (vacuumE s) = smul μ (transpose (vacuumE s))) ∧
    CkmGauss.conj w12 = CkmGauss.mul ⟨X'.e11, X'.e21⟩ ⟨cu12 * phid, 0⟩ ∧
    CkmGauss.conj w23 = CkmGauss.mul ⟨X'.e11, X'.e21⟩ ⟨cu23 * phid, 0⟩ ∧
    X'.e21 * cu12 < 0 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (CkmGauss.conj w12) (CkmGauss.conj w23) z12 z23) =
      - jarlskogPlaquette1122 (ckmTwoSectorNumer w12 w23 z12 z23) := by
  obtain ⟨hX, hw12, -, hw23, hz12, -, hz23, -⟩ :=
    vacuum_mirror_coupling_gives_phase_shape s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23
  have hor := h.oriented_nonzero
  refine ⟨?_, ?_, ⟨-(X.e21 * X.e21), ?_⟩, ?_, ?_, ?_, ?_⟩
  · conv_rhs => rw [hX]
    exact (reflection_conj_multJ a b X.e21 h.real_structure).symm
  · exact hodgeJ_comm_multJ (-X.e21) |>.symm
  · rw [pullback_multJ_eq]
    congr 1
    ring
  · rw [hw12]
    ext <;> simp [CkmGauss.conj, CkmGauss.mul, multJ, mul_assoc]
  · rw [hw23]
    ext <;> simp [CkmGauss.conj, CkmGauss.mul, multJ, mul_assoc]
  · show -X.e21 * cu12 < 0
    linarith
  · rw [hw12, hw23, hz12, hz23]
    have hflip := plaquette_odd_under_orientation_flip (X.e21 * cu12 * phid)
      (X.e21 * cu23 * phid) (yd12 * phid) (yd23 * phid)
    simpa [CkmGauss.conj] using hflip

/-- **The two orientations at the integer consistency point.** With `w = (i, i)` and `z = (2, 3)`
(the data of `vacuumMirrorCouplingPremise_consistent_int`) the plaquette is `-96768`; for the
reversed data `w̄ = (-i, -i)` it is `96768`. -/
theorem plaquette_witness_int :
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, 1⟩ ⟨0, 1⟩ ⟨2, 0⟩ ⟨3, 0⟩) = -96768 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, -1⟩ ⟨0, -1⟩ ⟨2, 0⟩ ⟨3, 0⟩) = 96768 := by
  constructor <;> rfl

end QOU.StandardModel.CkmPhaseSignOrientationField
