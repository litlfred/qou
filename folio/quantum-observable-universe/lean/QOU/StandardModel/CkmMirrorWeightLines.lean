/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmVacuumMirrorDeck

/-!
# Mirror maps of the rank-two vacuum algebra are exactly the weight-line swaps

The rank-two vacuum algebra `Vac(V)` is the quantum plane with duality matrix `E_s = (0, 1; -s, 0)`,
`s = q⁻¹`, in the basis of its two weight lines. A linear map `X` of `τ(V)` pulls the relation back to
`Xᵀ E_s X`. This file proves, for `s² ≠ 1` (`q ≠ ±1`) over a domain and invertible `X`:

* `pullback_entries`: `Xᵀ E_s X = ((1-s)ac, ad - s bc; bc - s ad, (1-s)bd)` for `X = (a, b; c, d)`.
* `mirror_iff_swaps_weight_lines`: `X` carries `Vac(V)` onto its orientation reversal
  (`Xᵀ E_s X = μ E_sᵀ`) iff `X` is antidiagonal, i.e. exchanges the two weight lines.
* `automorphism_iff_diagonal`: `X` preserves `Vac(V)` (`Xᵀ E_s X = λ E_s`) iff `X` is diagonal.

This is the linear (degree-one) part of the theorem of Alev and Chamarie (1992) that the graded
automorphisms of the quantum plane at `q ≠ ±1` form the diagonal torus, with the swap of the
generators identifying it with the plane at `q⁻¹`.

For the CKM coupling premise (`VacuumMirrorCouplingPremise`): the mirror clause is equivalent to the
coupling exchanging the two weight lines. In the frame of `two_vacuumE_eq_cup_weight` the weight lines
are the eigenlines of the real structure `σ`, the copies `[2,1,1,1]^±` of `H¹(Bring)`. Holomorphy then
selects `X = r J` among the antidiagonal maps (`antidiagonal_holomorphic_eq_multJ`).
-/

namespace QOU.StandardModel.CkmMirrorWeightLines

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open QOU.StandardModel.CkmCyclicSelectionRuleTexture.PlaneEndo
open QOU.StandardModel.CkmVacuumMirrorDeck

variable {R : Type*} [CommRing R]

/-- The pull-back of `E_s`, entry by entry. -/
theorem pullback_entries (s : R) (X : PlaneEndo R) :
    pullback X (vacuumE s) =
      ⟨(1 - s) * (X.e11 * X.e21), X.e11 * X.e22 - s * (X.e12 * X.e21),
        X.e12 * X.e21 - s * (X.e11 * X.e22), (1 - s) * (X.e12 * X.e22)⟩ := by
  ext <;> simp [pullback, transpose, comp, vacuumE] <;> ring

/-- An antidiagonal map (it exchanges the two weight lines) is a mirror map, for every `s`:
`Xᵀ E_s X = (b c) E_sᵀ`. -/
theorem antidiagonal_is_mirror (s b c : R) :
    pullback (⟨0, b, c, 0⟩ : PlaneEndo R) (vacuumE s) = smul (b * c) (transpose (vacuumE s)) := by
  rw [pullback_entries]
  ext <;> simp [smul, transpose, vacuumE] <;> ring

/-- A diagonal map preserves the vacuum algebra, for every `s`: `Xᵀ E_s X = (a d) E_s`. -/
theorem diagonal_is_automorphism (s a d : R) :
    pullback (⟨a, 0, 0, d⟩ : PlaneEndo R) (vacuumE s) = smul (a * d) (vacuumE s) := by
  rw [pullback_entries]
  ext <;> simp [smul, vacuumE] <;> ring

section Domain

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **Mirror maps are the weight-line swaps.** For `s ≠ 1`, `s * s ≠ 1` and `det X ≠ 0`, if
`Xᵀ E_s X = μ E_sᵀ` then `X` is antidiagonal. -/
theorem mirror_swaps_weight_lines (s μ : R) (hs1 : s ≠ 1) (hss : s * s ≠ 1) (X : PlaneEndo R)
    (hdet : det X ≠ 0) (h : pullback X (vacuumE s) = smul μ (transpose (vacuumE s))) :
    X.e11 = 0 ∧ X.e22 = 0 := by
  rw [pullback_entries] at h
  simp only [smul, transpose, vacuumE, PlaneEndo.mk.injEq] at h
  obtain ⟨h11, h12, h21, h22⟩ := h
  have h1s : (1 - s) ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
  have hss' : (1 - s * s) ≠ 0 := sub_ne_zero.mpr (Ne.symm hss)
  have hac : X.e11 * X.e21 = 0 := (mul_eq_zero.mp (by simpa using h11)).resolve_left h1s
  have hbd : X.e12 * X.e22 = 0 := (mul_eq_zero.mp (by simpa using h22)).resolve_left h1s
  have had : X.e11 * X.e22 = 0 := by
    have : (1 - s * s) * (X.e11 * X.e22) = 0 := by linear_combination h12 + s * h21
    exact (mul_eq_zero.mp this).resolve_left hss'
  have hbc : X.e12 * X.e21 ≠ 0 := by
    intro hbc; apply hdet; simp only [det]; rw [had, hbc]; ring
  have hc : X.e21 ≠ 0 := right_ne_zero_of_mul hbc
  have hb : X.e12 ≠ 0 := left_ne_zero_of_mul hbc
  exact ⟨(mul_eq_zero.mp hac).resolve_right hc, (mul_eq_zero.mp hbd).resolve_left hb⟩

/-- **Automorphisms are diagonal.** For `s ≠ 1`, `s * s ≠ 1` and `det X ≠ 0`, if
`Xᵀ E_s X = λ E_s` then `X` is diagonal. -/
theorem automorphism_diagonal (s l : R) (hs1 : s ≠ 1) (hss : s * s ≠ 1) (X : PlaneEndo R)
    (hdet : det X ≠ 0) (h : pullback X (vacuumE s) = smul l (vacuumE s)) :
    X.e12 = 0 ∧ X.e21 = 0 := by
  rw [pullback_entries] at h
  simp only [smul, vacuumE, PlaneEndo.mk.injEq] at h
  obtain ⟨h11, h12, h21, h22⟩ := h
  have h1s : (1 - s) ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
  have hss' : (1 - s * s) ≠ 0 := sub_ne_zero.mpr (Ne.symm hss)
  have hac : X.e11 * X.e21 = 0 := (mul_eq_zero.mp (by simpa using h11)).resolve_left h1s
  have hbd : X.e12 * X.e22 = 0 := (mul_eq_zero.mp (by simpa using h22)).resolve_left h1s
  have hbc : X.e12 * X.e21 = 0 := by
    have : (1 - s * s) * (X.e12 * X.e21) = 0 := by linear_combination h21 + s * h12
    exact (mul_eq_zero.mp this).resolve_left hss'
  have had : X.e11 * X.e22 ≠ 0 := by
    intro had; apply hdet; simp only [det]; rw [had, hbc]; ring
  have ha : X.e11 ≠ 0 := left_ne_zero_of_mul had
  have hd : X.e22 ≠ 0 := right_ne_zero_of_mul had
  exact ⟨(mul_eq_zero.mp hbd).resolve_right hd, (mul_eq_zero.mp hac).resolve_left ha⟩

/-- **The iff.** For `s ≠ 1`, `s * s ≠ 1` and `det X ≠ 0`: `X` is a mirror map of `Vac(V)` iff it
exchanges the two weight lines. -/
theorem mirror_iff_swaps_weight_lines (s : R) (hs1 : s ≠ 1) (hss : s * s ≠ 1) (X : PlaneEndo R)
    (hdet : det X ≠ 0) :
    (∃ μ : R, pullback X (vacuumE s) = smul μ (transpose (vacuumE s))) ↔
      (X.e11 = 0 ∧ X.e22 = 0) := by
  constructor
  · rintro ⟨μ, h⟩; exact mirror_swaps_weight_lines s μ hs1 hss X hdet h
  · rintro ⟨ha, hd⟩
    refine ⟨X.e12 * X.e21, ?_⟩
    have hX : X = ⟨0, X.e12, X.e21, 0⟩ := by ext <;> simp [ha, hd]
    rw [hX]; exact antidiagonal_is_mirror s X.e12 X.e21

/-- **The iff for automorphisms.** For `s ≠ 1`, `s * s ≠ 1` and `det X ≠ 0`: `X` preserves `Vac(V)`
iff it is diagonal. -/
theorem automorphism_iff_diagonal (s : R) (hs1 : s ≠ 1) (hss : s * s ≠ 1) (X : PlaneEndo R)
    (hdet : det X ≠ 0) :
    (∃ l : R, pullback X (vacuumE s) = smul l (vacuumE s)) ↔ (X.e12 = 0 ∧ X.e21 = 0) := by
  constructor
  · rintro ⟨l, h⟩; exact automorphism_diagonal s l hs1 hss X hdet h
  · rintro ⟨hb, hc⟩
    refine ⟨X.e11 * X.e22, ?_⟩
    have hX : X = ⟨X.e11, 0, 0, X.e22⟩ := by ext <;> simp [hb, hc]
    rw [hX]; exact diagonal_is_automorphism s X.e11 X.e22

end Domain

/-- **Holomorphy picks `r J` among the weight-line swaps.** An antidiagonal map that commutes with
`J` is `r J`. -/
theorem antidiagonal_holomorphic_eq_multJ (b c : R)
    (h : comp (⟨0, b, c, 0⟩ : PlaneEndo R) hodgeJ = comp hodgeJ ⟨0, b, c, 0⟩) :
    (⟨0, b, c, 0⟩ : PlaneEndo R) = multJ c := by
  simp only [comp, hodgeJ, PlaneEndo.mk.injEq] at h
  obtain ⟨h11, -, -, -⟩ := h
  ext <;> simp [multJ]
  linear_combination h11

end QOU.StandardModel.CkmMirrorWeightLines
