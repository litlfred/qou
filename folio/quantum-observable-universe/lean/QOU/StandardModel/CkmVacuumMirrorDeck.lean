/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-!
# The CKM mirror map is the deck `q ↦ q⁻¹` on the rank-two vacuum algebra

`conj:ckm-hodge-dual-coupling` (§14 of `CkmCyclicSelectionRuleTexture`) asks the down→up coupling
`X` to carry the vacuum algebra `Vac(V) = R⟨τ(V)⟩/(τ(coev))`, with duality matrix
`E_s = (0, 1; -s, 0)` (`s = q⁻¹`), onto its orientation reversal: `Xᵀ E_s X = μ E_sᵀ`.
This file identifies the orientation reversal with the deck `s ↦ s⁻¹` of the parameter.

* `transpose_vacuumE_eq`: if `u s = 1` then `E_sᵀ = -s E_u`. Since `-s` is a unit, the
  two-sided ideals `(E_sᵀ)` and `(E_u)` agree, so the reversed vacuum algebra is the vacuum algebra at
  the inverse parameter (`Vac(q)ᵒᵖ ≅ Vac(q⁻¹)`, the quantum-plane statement of Manin 1988, §4).
* `mirror_iff_deck`: for unit `s`, `X` is a mirror map (`Xᵀ E_s X ∈ R·E_sᵀ`) iff `X` pulls `E_s`
  back into `R·E_u`, i.e. `X` is a morphism `Vac(s) ← Vac(s⁻¹)` of fibre presentations.
* `hodgeJ_pulls_to_deck`: `Jᵀ E_s J = s E_u`. So the rotation `J` realises the deck on the fibre.
* `vacuumMirrorCoupling_is_deck`: under `VacuumMirrorCouplingPremise`, the coupling is `r J` and
  pulls `E_s` back to `(s r²) E_u`: the down→up coupling is the deck isomorphism.
* `deck_blind_to_orientation`: `r J` and `-r J` pull `E_s` back to the same multiple of `E_u`.
  So the deck fixes the coupling up to the sign of `r`; the sign of the CKM phase (the field
  `oriented_nonzero`) is not supplied by the vacuum algebra.

All statements are over a commutative ring; no field, order or limit is used except where the
premise class itself carries them.
-/

namespace QOU.StandardModel.CkmVacuumMirrorDeck

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open QOU.StandardModel.CkmCyclicSelectionRuleTexture.PlaneEndo

variable {R : Type*} [CommRing R]

/-- **The reversed cup is the cup at the inverse parameter.** If `u s = 1` then
`E_sᵀ = -s E_u`. -/
theorem transpose_vacuumE_eq (s u : R) (hus : u * s = 1) :
    transpose (vacuumE s) = smul (-s) (vacuumE u) := by
  ext <;> simp [transpose, vacuumE, smul]
  linear_combination (-1 : R) * hus

/-- Multiples of `E_sᵀ` and of `E_u` are the same set when `u s = 1`. -/
theorem smul_transpose_iff (s u : R) (hus : u * s = 1) (Y : PlaneEndo R) :
    (∃ μ : R, Y = smul μ (transpose (vacuumE s))) ↔ (∃ ν : R, Y = smul ν (vacuumE u)) := by
  rw [transpose_vacuumE_eq s u hus]
  constructor
  · rintro ⟨μ, rfl⟩
    exact ⟨μ * -s, by ext <;> simp [smul] <;> ring⟩
  · rintro ⟨ν, rfl⟩
    refine ⟨-(ν * u), ?_⟩
    ext <;> simp [smul, vacuumE] <;>
      first | ring1 | linear_combination ν * hus | linear_combination (-ν) * hus |
        linear_combination (ν * u) * hus | linear_combination (-(ν * u)) * hus

/-- **Mirror maps are deck maps.** For `u s = 1`, `X` carries `Vac(s)` onto its orientation
reversal iff it pulls `E_s` back to a multiple of `E_u`. -/
theorem mirror_iff_deck (s u : R) (hus : u * s = 1) (X : PlaneEndo R) :
    (∃ μ : R, pullback X (vacuumE s) = smul μ (transpose (vacuumE s))) ↔
      (∃ ν : R, pullback X (vacuumE s) = smul ν (vacuumE u)) :=
  smul_transpose_iff s u hus _

/-- **`J` realises the deck.** `Jᵀ E_s J = s E_u` when `u s = 1`. -/
theorem hodgeJ_pulls_to_deck (s u : R) (hus : u * s = 1) :
    pullback hodgeJ (vacuumE s) = smul s (vacuumE u) := by
  ext <;> simp [pullback, transpose, comp, hodgeJ, vacuumE, smul]
  linear_combination (-1 : R) * hus

/-- `r J` pulls `E_s` back to `(s r²) E_u`. -/
theorem multJ_pulls_to_deck (s u r : R) (hus : u * s = 1) :
    pullback (multJ r) (vacuumE s) = smul (s * (r * r)) (vacuumE u) := by
  ext <;> simp [pullback, transpose, comp, multJ, vacuumE, smul]
  · ring
  · linear_combination (-(r * r)) * hus

/-- **The deck does not see the sign of the coupling.** `r J` and `-r J` have the same pull-back. -/
theorem deck_blind_to_orientation (s r : R) :
    pullback (multJ r) (vacuumE s) = pullback (multJ (-r)) (vacuumE s) := by
  ext <;> simp [pullback, transpose, comp, multJ, vacuumE]

/-- **Under the vacuum-algebra premise, the down→up coupling is the deck isomorphism.** With
`u s = 1`, the coupling is `r J` (`r = X.e21`) and pulls `E_s` back to `(s r²) E_u`. -/
theorem vacuumMirrorCoupling_is_deck {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (s u a b : R) (hus : u * s = 1) (X : PlaneEndo R)
    (cu12 cu23 yd12 yd23 phid : R) (w12 w23 z12 z23 : CkmGauss R)
    [VacuumMirrorCouplingPremise s a b X cu12 cu23 yd12 yd23 phid w12 w23 z12 z23] :
    X = multJ X.e21 ∧
      pullback X (vacuumE s) = smul (s * (X.e21 * X.e21)) (vacuumE u) := by
  have hJ := (vacuum_mirror_coupling_gives_phase_shape s a b X cu12 cu23 yd12 yd23 phid
    w12 w23 z12 z23).1
  refine ⟨hJ, ?_⟩
  rw [hJ]
  simpa [multJ] using multJ_pulls_to_deck s u X.e21 hus

/-! ## Bridge 2: Bring's intersection form is the classical cup

On the `S₅`-multiplicity plane `M` of `H¹(Bring; R)` (`H¹ ≅ (W ⊗ sgn) ⊗ M`, `BringH1Standard`),
the intersection form restricts to `B ⊗ ω` with `ω` alternating, so in a basis it is `E_1`
(Schur's lemma for the real-type irreducible `W ⊗ sgn`). The lemmas below are about the plane.

* `deformed_cup_not_congruent_to_intersection`: if `Xᵀ E_s X = c E_1` then
  `(1 - s)² (det X)² = 0`. Over a domain with `s ≠ 1`, no invertible identification of the
  fibre `τ(V)` with `M` carries the transcribed cup `E_s` to (a multiple of) the intersection form.
  The intersection form is the cup at the classical point only.
* `two_vacuumE_eq_cup_weight`: `2 E_s = E_1 · P_s` with `P_s = (1 + s) + (s - 1) σ₀`, `σ₀ = diag(1, -1)`:
  the deformed cup is the intersection form with the `σ₀`-even line weighted by `s = q⁻¹`.
* `hodgeJ_conj_weight`: `J P_s = s P_u J` when `u s = 1`; `J` exchanges the two weights, which is the
  deck of `hodgeJ_pulls_to_deck` read on the weight. -/

/-- Determinant of a plane endomorphism. -/
def det (X : PlaneEndo R) : R := X.e11 * X.e22 - X.e12 * X.e21

/-- **The transcribed cup is not congruent to the intersection form off the classical point.** -/
theorem deformed_cup_not_congruent_to_intersection (s c : R) (X : PlaneEndo R)
    (h : pullback X (vacuumE s) = smul c (vacuumE 1)) :
    (1 - s) ^ 2 * det X ^ 2 = 0 := by
  simp only [pullback, transpose, comp, vacuumE, smul, PlaneEndo.mk.injEq] at h
  obtain ⟨h11, h12, h21, h22⟩ := h
  -- the symmetric part of `Xᵀ E_s X` vanishes: entries of `(1 - s) Xᵀ H X`
  have a : (1 - s) * (2 * (X.e11 * X.e21)) = 0 := by linear_combination 2 * h11
  have b : (1 - s) * (2 * (X.e12 * X.e22)) = 0 := by linear_combination 2 * h22
  have m : (1 - s) * (X.e11 * X.e22 + X.e12 * X.e21) = 0 := by linear_combination h12 + h21
  have key : (1 - s) ^ 2 * det X ^ 2 =
      ((1 - s) * (X.e11 * X.e22 + X.e12 * X.e21)) ^ 2 -
        ((1 - s) * (2 * (X.e11 * X.e21))) * ((1 - s) * (2 * (X.e12 * X.e22))) := by
    simp only [det]; ring
  rw [key, a, m]; ring

/-- Over a domain: off the classical point every such identification is singular. -/
theorem deformed_cup_congruence_singular {R : Type*} [CommRing R] [IsDomain R] (s c : R)
    (hs : s ≠ 1) (X : PlaneEndo R) (h : pullback X (vacuumE s) = smul c (vacuumE 1)) :
    det X = 0 := by
  have h0 := deformed_cup_not_congruent_to_intersection s c X h
  rcases mul_eq_zero.mp h0 with h1 | h1
  · exact absurd (by linear_combination (-1 : R) * (pow_eq_zero_iff (n := 2) (by norm_num)).mp h1)
      hs
  · exact (pow_eq_zero_iff (n := 2) (by norm_num)).mp h1

/-- At the classical point `J` preserves the intersection form (`det J = 1`). -/
theorem hodgeJ_preserves_intersection :
    pullback (hodgeJ : PlaneEndo R) (vacuumE 1) = vacuumE 1 := by
  ext <;> simp [pullback, transpose, comp, hodgeJ, vacuumE]

/-- At the classical point a reflection reverses the intersection form. -/
theorem reflection_reverses_intersection (a b : R) (hab : a * a + b * b = 1) :
    pullback (reflection a b) (vacuumE 1) = neg (vacuumE 1) := by
  ext <;> simp [pullback, transpose, comp, reflection, vacuumE, neg] <;>
    first | linear_combination hab | linear_combination (-1 : R) * hab | ring

/-- The weight `P_s = (1 + s) + (s - 1) σ₀`, `σ₀ = diag(1, -1)`. -/
def cupWeight (s : R) : PlaneEndo R := ⟨(1 + s) + (s - 1), 0, 0, (1 + s) - (s - 1)⟩

/-- **The deformed cup is the intersection form weighted on the `σ₀`-even line.**
`2 E_s = E_1 P_s`. -/
theorem two_vacuumE_eq_cup_weight (s : R) :
    smul 2 (vacuumE s) = comp (vacuumE 1) (cupWeight s) := by
  ext <;> simp [smul, comp, vacuumE, cupWeight] <;> ring

/-- `J` exchanges the two weights: `J P_s = s P_u J` when `u s = 1`. -/
theorem hodgeJ_conj_weight (s u : R) (hus : u * s = 1) :
    comp hodgeJ (cupWeight s) = comp (smul s (cupWeight u)) hodgeJ := by
  ext <;> simp [comp, hodgeJ, cupWeight, smul] <;>
    first | ring1 | linear_combination (2 : R) * hus

end QOU.StandardModel.CkmVacuumMirrorDeck
