/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.BringMirrorCohomology
import QOU.StandardModel.BringMultiplicityPlane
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

/-! ## Bundled package for `prop:ckm-fibre-is-h1-multiplicity-plane` (`qou-6nsn`) -/

/-- Standard quarter-turn rotation `(x, y) ↦ (-y, x)` on `R² = (Fin 2 → R)`. -/
def planeRot (v : Fin 2 → R) : Fin 2 → R :=
  fun i => if i = 0 then -v 1 else v 0

/-- Two-way characterization of the centraliser of `J` on `PlaneEndo R`: the maps commuting with
`hodgeJ` are **exactly** `p + r J = ⟨p, -r, r, p⟩`. -/
theorem hodgeJ_centraliser_iff (X : PlaneEndo R) :
    comp X hodgeJ = comp hodgeJ X ↔ ∃ p r : R, X = ⟨p, -r, r, p⟩ := by
  constructor
  · intro h
    exact ⟨X.e11, X.e21, QOU.StandardModel.BringMultiplicityPlane.hodgeJ_centraliser X h⟩
  · rintro ⟨p, r, rfl⟩
    ext <;> simp [comp, hodgeJ]

private theorem planeEndo_comp_assoc (A B C : PlaneEndo R) :
    comp (comp A B) C = comp A (comp B C) := by
  ext <;> simp [comp] <;> ring

private theorem planeEndo_scalar_one_comp (A : PlaneEndo R) :
    comp (scalar 1) A = A ∧ comp A (scalar 1) = A := by
  constructor <;> (ext <;> simp [comp, scalar])

/-- Any `R`-linear endomorphism of `R² = (Fin 2 → R)` commuting with `planeRot` acts as `p + r J`. -/
private theorem coord_map_of_planeRot_comm (ψ : (Fin 2 → R) → (Fin 2 → R))
    (hadd : ∀ x y, ψ (x + y) = ψ x + ψ y)
    (hsmul : ∀ (t : R) x, ψ (t • x) = t • ψ x)
    (hrot : ∀ x, ψ (planeRot x) = planeRot (ψ x)) :
    let b0 : Fin 2 → R := fun i => if i = 0 then 1 else 0
    ∀ w : Fin 2 → R,
      ψ w 0 = ψ b0 0 * w 0 - ψ b0 1 * w 1 ∧
      ψ w 1 = ψ b0 1 * w 0 + ψ b0 0 * w 1 := by
  intro b0 w
  let b1 : Fin 2 → R := fun i => if i = 1 then 1 else 0
  have hb1 : planeRot b0 = b1 := by
    funext i; fin_cases i <;> simp [planeRot, b0, b1]
  have hw : w = w 0 • b0 + w 1 • b1 := by
    funext i; fin_cases i <;> simp [b0, b1]
  have hψ1 : ψ b1 = planeRot (ψ b0) := by
    rw [← hb1, hrot]
  have hψw : ψ w = w 0 • ψ b0 + w 1 • planeRot (ψ b0) := by
    conv_lhs => rw [hw]
    rw [hadd, hsmul, hsmul, hψ1]
  constructor
  · have h0 := congrFun hψw 0
    have hr0 : planeRot (ψ b0) 0 = -ψ b0 1 := rfl
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hr0] at h0
    rw [h0]; ring
  · have h1 := congrFun hψw 1
    have hr1 : planeRot (ψ b0) 1 = ψ b0 0 := rfl
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hr1] at h1
    rw [h1]; ring

/-- Uniqueness up to invertible `p + r J` of the `J`-intertwining isomorphism `P → R²` for any
rank-2 free `R`-plane `(P, J_P)` admitting a rotation basis. -/
theorem plane_rotation_iso_unique {P : Type*}
    (addP : P → P → P) (smulP : R → P → P) (J_P : P → P)
    (φ₁ φ₂ : P ≃ (Fin 2 → R))
    (h1_add : ∀ u v, φ₁ (addP u v) = φ₁ u + φ₁ v)
    (h1_smul : ∀ (t : R) v, φ₁ (smulP t v) = t • φ₁ v)
    (h1_J : ∀ v, φ₁ (J_P v) = planeRot (φ₁ v))
    (h2_add : ∀ u v, φ₂ (addP u v) = φ₂ u + φ₂ v)
    (h2_smul : ∀ (t : R) v, φ₂ (smulP t v) = t • φ₂ v)
    (h2_J : ∀ v, φ₂ (J_P v) = planeRot (φ₂ v)) :
    ∃ p r p' r' : R,
      comp (⟨p, -r, r, p⟩ : PlaneEndo R) ⟨p', -r', r', p'⟩ = scalar 1 ∧
      comp (⟨p', -r', r', p'⟩ : PlaneEndo R) ⟨p, -r, r, p⟩ = scalar 1 ∧
      ∀ v : P,
        φ₂ v 0 = p * φ₁ v 0 - r * φ₁ v 1 ∧
        φ₂ v 1 = r * φ₁ v 0 + p * φ₁ v 1 := by
  let ψ : (Fin 2 → R) → (Fin 2 → R) := fun w => φ₂ (φ₁.symm w)
  let ψ' : (Fin 2 → R) → (Fin 2 → R) := fun w => φ₁ (φ₂.symm w)
  have h1_symm_add : ∀ x y, φ₁.symm (x + y) = addP (φ₁.symm x) (φ₁.symm y) := by
    intro x y
    apply φ₁.injective
    rw [φ₁.apply_symm_apply, h1_add, φ₁.apply_symm_apply, φ₁.apply_symm_apply]
  have h1_symm_smul : ∀ (t : R) x, φ₁.symm (t • x) = smulP t (φ₁.symm x) := by
    intro t x
    apply φ₁.injective
    rw [φ₁.apply_symm_apply, h1_smul, φ₁.apply_symm_apply]
  have h1_symm_rot : ∀ x, φ₁.symm (planeRot x) = J_P (φ₁.symm x) := by
    intro x
    apply φ₁.injective
    rw [φ₁.apply_symm_apply, h1_J, φ₁.apply_symm_apply]
  have h2_symm_add : ∀ x y, φ₂.symm (x + y) = addP (φ₂.symm x) (φ₂.symm y) := by
    intro x y
    apply φ₂.injective
    rw [φ₂.apply_symm_apply, h2_add, φ₂.apply_symm_apply, φ₂.apply_symm_apply]
  have h2_symm_smul : ∀ (t : R) x, φ₂.symm (t • x) = smulP t (φ₂.symm x) := by
    intro t x
    apply φ₂.injective
    rw [φ₂.apply_symm_apply, h2_smul, φ₂.apply_symm_apply]
  have h2_symm_rot : ∀ x, φ₂.symm (planeRot x) = J_P (φ₂.symm x) := by
    intro x
    apply φ₂.injective
    rw [φ₂.apply_symm_apply, h2_J, φ₂.apply_symm_apply]
  have hψ := coord_map_of_planeRot_comm ψ
    (fun x y => by dsimp [ψ]; rw [h1_symm_add, h2_add])
    (fun t x => by dsimp [ψ]; rw [h1_symm_smul, h2_smul])
    (fun x => by dsimp [ψ]; rw [h1_symm_rot, h2_J])
  have hψ' := coord_map_of_planeRot_comm ψ'
    (fun x y => by dsimp [ψ']; rw [h2_symm_add, h1_add])
    (fun t x => by dsimp [ψ']; rw [h2_symm_smul, h1_smul])
    (fun x => by dsimp [ψ']; rw [h2_symm_rot, h1_J])
  let b0 : Fin 2 → R := fun i => if i = 0 then 1 else 0
  set p := ψ b0 0
  set r := ψ b0 1
  set p' := ψ' b0 0
  set r' := ψ' b0 1
  have h_id : ψ' (ψ b0) = b0 := by
    dsimp [ψ, ψ']
    rw [φ₂.symm_apply_apply, φ₁.apply_symm_apply]
  have hb0_0 : b0 0 = 1 := rfl
  have hb0_1 : b0 1 = 0 := rfl
  have hψ_b0_0 : ψ b0 0 = p := rfl
  have hψ_b0_1 : ψ b0 1 = r := rfl
  have h_inv0 : p' * p - r' * r = 1 := by
    have h0 := (hψ' (ψ b0)).1
    rw [h_id, hb0_0, hψ_b0_0, hψ_b0_1] at h0
    exact h0.symm
  have h_inv1 : r' * p + p' * r = 0 := by
    have h1 := (hψ' (ψ b0)).2
    rw [h_id, hb0_1, hψ_b0_0, hψ_b0_1] at h1
    exact h1.symm
  refine ⟨p, r, p', r', ?_, ?_, ?_⟩
  · ext <;> simp [comp, scalar] <;>
      first | linear_combination h_inv0 | linear_combination h_inv1 | linear_combination -h_inv1
  · ext <;> simp [comp, scalar] <;>
      first | linear_combination h_inv0 | linear_combination h_inv1 | linear_combination -h_inv1
  · intro v
    have hv := hψ (φ₁ v)
    simpa [ψ, φ₁.symm_apply_apply] using hv

/-- Transporting any reflection `σ = reflection a b` (`a² + b² = 1`) along an invertible
`J`-commuting plane automorphism `U` (`comp U hodgeJ = comp hodgeJ U`) yields a reflection
`σ' = U⁻¹ σ U` satisfying `(σ')² = 1`, `σ' J = -J σ'`, and `σ' = reflection σ'.e11 σ'.e12` with
`(σ'.e11)² + (σ'.e12)² = 1`. -/
theorem transport_reflection_by_invertible_hodgeJ_comm (a b : R) (hab : a * a + b * b = 1)
    (U U_inv : PlaneEndo R) (hU : comp U U_inv = scalar 1) (hU' : comp U_inv U = scalar 1)
    (hUJ : comp U hodgeJ = comp hodgeJ U) :
    let σ' := comp U_inv (comp (reflection a b) U)
    comp σ' σ' = scalar 1 ∧
    comp σ' hodgeJ = neg (comp hodgeJ σ') ∧
    σ' = reflection σ'.e11 σ'.e12 ∧
    σ'.e11 * σ'.e11 + σ'.e12 * σ'.e12 = 1 := by
  intro σ'
  have hσ_sq : comp (reflection a b) (reflection a b) = scalar 1 := by
    ext <;> simp [comp, reflection, scalar] <;> first | linear_combination hab | ring
  have hσ_anti : comp (reflection a b) hodgeJ = neg (comp hodgeJ (reflection a b)) :=
    (hodgeJ_sq_and_reflection_anticomm a b).2
  have hUinvJ : comp U_inv hodgeJ = comp hodgeJ U_inv := by
    calc comp U_inv hodgeJ
        = comp U_inv (comp hodgeJ (scalar 1)) := by rw [(planeEndo_scalar_one_comp hodgeJ).2]
      _ = comp U_inv (comp hodgeJ (comp U U_inv)) := by rw [hU]
      _ = comp U_inv (comp (comp hodgeJ U) U_inv) := by rw [planeEndo_comp_assoc]
      _ = comp U_inv (comp (comp U hodgeJ) U_inv) := by rw [hUJ]
      _ = comp (comp U_inv U) (comp hodgeJ U_inv) := by
          simp only [planeEndo_comp_assoc]
      _ = comp (scalar 1) (comp hodgeJ U_inv) := by rw [hU']
      _ = comp hodgeJ U_inv := (planeEndo_scalar_one_comp _).1
  have hsq : comp σ' σ' = scalar 1 := by
    dsimp only [σ']
    calc comp (comp U_inv (comp (reflection a b) U)) (comp U_inv (comp (reflection a b) U))
        = comp U_inv (comp (reflection a b) (comp (comp U U_inv) (comp (reflection a b) U))) := by
          simp only [planeEndo_comp_assoc]
      _ = comp U_inv (comp (reflection a b) (comp (scalar 1) (comp (reflection a b) U))) := by
          rw [hU]
      _ = comp U_inv (comp (reflection a b) (comp (reflection a b) U)) := by
          rw [(planeEndo_scalar_one_comp _).1]
      _ = comp U_inv (comp (comp (reflection a b) (reflection a b)) U) := by
          rw [planeEndo_comp_assoc]
      _ = comp U_inv (comp (scalar 1) U) := by rw [hσ_sq]
      _ = comp U_inv U := by rw [(planeEndo_scalar_one_comp _).1]
      _ = scalar 1 := hU'
  have hanti : comp σ' hodgeJ = neg (comp hodgeJ σ') := by
    dsimp only [σ']
    have hneg_r : ∀ A B : PlaneEndo R, comp A (neg B) = neg (comp A B) := by
      intro A B; ext <;> simp [comp, neg] <;> ring
    have hneg_l : ∀ A B : PlaneEndo R, comp (neg A) B = neg (comp A B) := by
      intro A B; ext <;> simp [comp, neg] <;> ring
    calc comp (comp U_inv (comp (reflection a b) U)) hodgeJ
        = comp U_inv (comp (reflection a b) (comp U hodgeJ)) := by
          simp only [planeEndo_comp_assoc]
      _ = comp U_inv (comp (reflection a b) (comp hodgeJ U)) := by rw [hUJ]
      _ = comp U_inv (comp (comp (reflection a b) hodgeJ) U) := by
          simp only [planeEndo_comp_assoc]
      _ = comp U_inv (comp (neg (comp hodgeJ (reflection a b))) U) := by rw [hσ_anti]
      _ = neg (comp U_inv (comp (comp hodgeJ (reflection a b)) U)) := by rw [hneg_l, hneg_r]
      _ = neg (comp (comp U_inv hodgeJ) (comp (reflection a b) U)) := by
          simp only [planeEndo_comp_assoc]
      _ = neg (comp (comp hodgeJ U_inv) (comp (reflection a b) U)) := by rw [hUinvJ]
      _ = neg (comp hodgeJ (comp U_inv (comp (reflection a b) U))) := by
          rw [planeEndo_comp_assoc]
  have hnf := QOU.StandardModel.BringMultiplicityPlane.reflection_normal_form σ' hsq hanti
  exact ⟨hsq, hanti, hnf.1, hnf.2⟩

/-- **Bundled algebraic statement of `prop:ckm-fibre-is-h1-multiplicity-plane` (`qou-6nsn`).**
Over any commutative ring `R` in which `30` is a unit (`(30 : R) * inv30 = 1`), combining
`MathlibExt.BringMirrorCohomology`, `QOU.StandardModel.BringMultiplicityPlane`, and
`QOU.StandardModel.CkmVacuumMirrorDeck`:
1. (*`H¹(B; R)` decomposition, Schur centraliser, and mirror involution.*) `H¹(B; R)` is
   `R`-linearly and `S₅`-equivariantly isomorphic to `R² ⊗ (W ⊗ sgn)` (`Fin 2 × Fin 4 → R`);
   every `R`-linear `S₅`-endomorphism of `H¹(B; R)` acts as `X ⊗ 1` for a plane map `X`; and the
   mirror `c* = mirH R` commutes with `S₅`, squares to `1`, and acts as `σ ⊗ 1` with `σ² = 1`.
2. (*Complex structures `J` on `H¹(B; R)` and centraliser `p + r J`.*) `S₅`-equivariant `R`-linear
   endomorphisms `J` with `J² = -1` and `c* J = -J c*` exist on `H¹(B; R)`; for every such `J`,
   `H¹(B; R)` admits `S₅`-equivariant coordinates in which `J = (0, -1; 1, 0) ⊗ 1` and
   `c* = (1, 0; 0, -1) ⊗ 1`, every `S₅`- and `J`-commuting endomorphism is `p + r J` with
   `c* (p + r J) c* = p - r J`, and the plane maps commuting with `hodgeJ` are **exactly**
   `p + r J` (`↔`).
3. (*Identification `P ≃ M` unique up to invertible `p + r J` and reflection transport.*) Every
   rank-2 free `R`-plane `(P, J_P)` with a rotation basis `bP : P ≃ (Fin 2 → R)` admits a
   `J`-intertwining `R`-linear bijection onto `R²`, unique up to composition with an invertible
   `p + r J`; transporting `σ₀ = diag(1, -1)` along any invertible `p + r J` yields an involution
   `σ'` anticommuting with `hodgeJ` (`σ' = reflection a b`, `a² + b² = 1`), and any two reflections
   are intertwined by `P = 1 + σ σ₀` (with `hodgeJ` covering the opposite reflection).
4. (*Transpose under `σ` and `σ`-weighted deformed cup.*) For every reflection `σ = reflection a b`
   (`a² + b² = 1`), `σ (p + r J) σ = p - r J = (p + r J)ᵀ`; and in the basis where
   `σ₀ = diag(1, -1) = reflection 1 0`, `P_s = (1 + s) + (s - 1) σ₀` satisfies `2 E_s = E_1 P_s`. -/
theorem ckm_fibre_is_h1_multiplicity_plane.{u} {R : Type u} [CommRing R] {inv30 : R}
    (h30 : (30 : R) * inv30 = 1) :
    -- Item 1
    (∃ e0 : QOU.BringsSurface.BringH1Standard.H1 R ≃ (Fin 2 × Fin 4 → R),
      (∀ x y, e0 (x + y) = e0 x + e0 y) ∧
      (∀ (t : R) x, e0 (t • x) = t • e0 x) ∧
      (∀ g x, e0 (QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g x) =
        QOU.BringsSurface.BringH1Standard.tgt g (e0 x)) ∧
      (∀ L : QOU.BringsSurface.BringH1Standard.H1 R → QOU.BringsSurface.BringH1Standard.H1 R,
        (∀ x y, L (x + y) = L x + L y) →
        (∀ (t : R) x, L (t • x) = t • L x) →
        (∀ g x, L (QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g x) =
          QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g (L x)) →
        ∃ X : PlaneEndo R, ∀ x i,
          e0 (L x) (0, i) = X.e11 * e0 x (0, i) + X.e12 * e0 x (1, i) ∧
          e0 (L x) (1, i) = X.e21 * e0 x (0, i) + X.e22 * e0 x (1, i)) ∧
      (∀ g x, MathlibExt.BringMirrorCohomology.mirH R
          (QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g x) =
        QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g
          (MathlibExt.BringMirrorCohomology.mirH R x)) ∧
      (∀ x, MathlibExt.BringMirrorCohomology.mirH R
          (MathlibExt.BringMirrorCohomology.mirH R x) = x) ∧
      (∃ σ : PlaneEndo R, comp σ σ = scalar 1 ∧ ∀ x i,
        e0 (MathlibExt.BringMirrorCohomology.mirH R x) (0, i) =
          σ.e11 * e0 x (0, i) + σ.e12 * e0 x (1, i) ∧
        e0 (MathlibExt.BringMirrorCohomology.mirH R x) (1, i) =
          σ.e21 * e0 x (0, i) + σ.e22 * e0 x (1, i))) ∧
    -- Item 2
    ((∃ J : QOU.BringsSurface.BringH1Standard.H1 R → QOU.BringsSurface.BringH1Standard.H1 R,
        (∀ x y, J (x + y) = J x + J y) ∧
        (∀ (t : R) x, J (t • x) = t • J x) ∧
        (∀ g x, J (QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g x) =
          QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g (J x)) ∧
        (∀ x, J (J x) = -x) ∧
        (∀ x, MathlibExt.BringMirrorCohomology.mirH R (J x) =
          -J (MathlibExt.BringMirrorCohomology.mirH R x))) ∧
      (∀ J : QOU.BringsSurface.BringH1Standard.H1 R → QOU.BringsSurface.BringH1Standard.H1 R,
        (∀ x y, J (x + y) = J x + J y) →
        (∀ (t : R) x, J (t • x) = t • J x) →
        (∀ g x, J (QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g x) =
          QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g (J x)) →
        (∀ x, J (J x) = -x) →
        (∀ x, MathlibExt.BringMirrorCohomology.mirH R (J x) =
          -J (MathlibExt.BringMirrorCohomology.mirH R x)) →
        (∃ e : QOU.BringsSurface.BringH1Standard.H1 R ≃ (Fin 2 × Fin 4 → R),
          (∀ x y, e (x + y) = e x + e y) ∧
          (∀ (t : R) x, e (t • x) = t • e x) ∧
          (∀ g x, e (QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g x) =
            QOU.BringsSurface.BringH1Standard.tgt g (e x)) ∧
          (∀ x i, e (J x) (0, i) = -e x (1, i) ∧ e (J x) (1, i) = e x (0, i)) ∧
          (∀ x i, e (MathlibExt.BringMirrorCohomology.mirH R x) (0, i) = e x (0, i) ∧
            e (MathlibExt.BringMirrorCohomology.mirH R x) (1, i) = -e x (1, i))) ∧
        (∀ X : QOU.BringsSurface.BringH1Standard.H1 R → QOU.BringsSurface.BringH1Standard.H1 R,
          (∀ x y, X (x + y) = X x + X y) →
          (∀ (t : R) x, X (t • x) = t • X x) →
          (∀ g x, X (QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g x) =
            QOU.BringsSurface.BringH1Standard.h1Rep (R := R) g (X x)) →
          (∀ x, X (J x) = J (X x)) →
          ∃ p r : R, ∀ x, X x = p • x + r • J x ∧
            MathlibExt.BringMirrorCohomology.mirH R
              (X (MathlibExt.BringMirrorCohomology.mirH R x)) = p • x - r • J x)) ∧
      (∀ X : PlaneEndo R, comp X hodgeJ = comp hodgeJ X ↔ ∃ p r : R, X = ⟨p, -r, r, p⟩)) ∧
    -- Item 3
    ((∀ {P : Type u} (addP : P → P → P) (smulP : R → P → P) (J_P : P → P)
        (bP : P ≃ (Fin 2 → R)),
        (∀ u v, bP (addP u v) = bP u + bP v) →
        (∀ (t : R) v, bP (smulP t v) = t • bP v) →
        (∀ v, bP (J_P v) = planeRot (bP v)) →
        (∃ φ : P ≃ (Fin 2 → R),
          (∀ u v, φ (addP u v) = φ u + φ v) ∧
          (∀ (t : R) v, φ (smulP t v) = t • φ v) ∧
          (∀ v, φ (J_P v) = planeRot (φ v))) ∧
        (∀ φ : P ≃ (Fin 2 → R),
          (∀ u v, φ (addP u v) = φ u + φ v) →
          (∀ (t : R) v, φ (smulP t v) = t • φ v) →
          (∀ v, φ (J_P v) = planeRot (φ v)) →
          ∃ p r p' r' : R,
            comp (⟨p, -r, r, p⟩ : PlaneEndo R) ⟨p', -r', r', p'⟩ = scalar 1 ∧
            comp (⟨p', -r', r', p'⟩ : PlaneEndo R) ⟨p, -r, r, p⟩ = scalar 1 ∧
            ∀ v : P,
              φ v 0 = p * bP v 0 - r * bP v 1 ∧
              φ v 1 = r * bP v 0 + p * bP v 1)) ∧
      (∀ (p r : R) (U_inv : PlaneEndo R),
        comp (⟨p, -r, r, p⟩ : PlaneEndo R) U_inv = scalar 1 →
        comp U_inv ⟨p, -r, r, p⟩ = scalar 1 →
        let σ' := comp U_inv (comp (reflection 1 0) ⟨p, -r, r, p⟩)
        comp σ' σ' = scalar 1 ∧
        comp σ' hodgeJ = neg (comp hodgeJ σ') ∧
        σ' = reflection σ'.e11 σ'.e12 ∧
        σ'.e11 * σ'.e11 + σ'.e12 * σ'.e12 = 1) ∧
      (∀ σ : PlaneEndo R, comp σ σ = scalar 1 → comp σ hodgeJ = neg (comp hodgeJ σ) →
        σ = reflection σ.e11 σ.e12 ∧ σ.e11 * σ.e11 + σ.e12 * σ.e12 = 1) ∧
      (∀ a b c d : R, a * a + b * b = 1 → c * c + d * d = 1 →
        let P : PlaneEndo R :=
          ⟨1 + (a * c + b * d), a * d - b * c, b * c - a * d, 1 + (a * c + b * d)⟩
        comp P hodgeJ = comp hodgeJ P ∧
        comp P (reflection c d) = comp (reflection a b) P ∧
        det P = 2 * (1 + (a * c + b * d)) ∧
        comp hodgeJ (reflection c d) = comp (reflection (-c) (-d)) hodgeJ)) ∧
    -- Item 4
    ((∀ a b p r : R, a * a + b * b = 1 →
        comp (reflection a b) (comp ⟨p, -r, r, p⟩ (reflection a b)) = ⟨p, r, -r, p⟩ ∧
        transpose ⟨p, -r, r, p⟩ = ⟨p, r, -r, p⟩) ∧
      (∀ s : R,
        cupWeight s =
          ⟨(1 + s) + (s - 1) * (reflection 1 0).e11, (s - 1) * (reflection 1 0).e12,
            (s - 1) * (reflection 1 0).e21, (1 + s) + (s - 1) * (reflection 1 0).e22⟩ ∧
        smul 2 (vacuumE s) = comp (vacuumE 1) (cupWeight s))) := by
  have hmp := MathlibExt.BringMirrorCohomology.multiplicity_plane h30
  refine ⟨?_, ?_, ?_, ?_⟩
  -- Item 1
  · refine ⟨(QOU.BringsSurface.BringH1Standard.h1Equiv inv30 h30).toEquiv,
      (QOU.BringsSurface.BringH1Standard.h1Equiv inv30 h30).map_add,
      fun t x => (QOU.BringsSurface.BringH1Standard.h1Equiv inv30 h30).map_smul t x,
      fun g x => QOU.BringsSurface.BringH1Standard.h1Equiv_equivariant inv30 h30 g x,
      ?_, fun g x => MathlibExt.BringMirrorCohomology.mirH_act g x,
      MathlibExt.BringMirrorCohomology.mirH_mirH, ?_⟩
    · intro L hLa hLs hLg
      obtain ⟨p, q, r, s, h⟩ := MathlibExt.BringMirrorCohomology.exists_plane h30
        (X := { toFun := L, map_add' := hLa, map_smul' := fun t x => by simpa using hLs t x })
        hLg
      exact ⟨⟨p, q, r, s⟩, h⟩
    · refine ⟨⟨1, 0, -1, -1⟩, by ext <;> simp [comp, scalar], fun x i => ?_⟩
      obtain ⟨h0, h1⟩ := MathlibExt.BringMirrorCohomology.h1Equiv_mirH h30 x i
      have hc : ∀ y, ((QOU.BringsSurface.BringH1Standard.h1Equiv inv30 h30).toEquiv y) =
          QOU.BringsSurface.BringH1Standard.h1Equiv inv30 h30 y := fun _ => rfl
      rw [hc, hc, h0, h1]
      exact ⟨by ring, by ring⟩
  -- Item 2
  · refine ⟨?_, ?_, hodgeJ_centraliser_iff⟩
    · obtain ⟨JL, hJg, hJ2, hJm⟩ := hmp.1
      exact ⟨JL, JL.map_add, fun t x => JL.map_smul t x, hJg, hJ2, hJm⟩
    · intro J hJa hJs hJg hJ2 hJm
      have hJmp := hmp.2
        { toFun := J, map_add' := hJa, map_smul' := fun t x => by simpa using hJs t x }
        hJg hJ2 hJm
      refine ⟨?_, ?_⟩
      · obtain ⟨eL, heg, heJ, hec⟩ := hJmp.1
        exact ⟨eL.toEquiv, eL.map_add, fun t x => eL.map_smul t x, heg, heJ, hec⟩
      · intro X hXa hXs hXg hXJ
        exact hJmp.2
          { toFun := X, map_add' := hXa, map_smul' := fun t x => by simpa using hXs t x }
          hXg hXJ
  -- Item 3
  · refine ⟨?_, ?_,
      fun σ hsq hJ => QOU.StandardModel.BringMultiplicityPlane.reflection_normal_form σ hsq hJ,
      ?_⟩
    · intro P addP smulP J_P bP hb_add hb_smul hb_J
      refine ⟨⟨bP, hb_add, hb_smul, hb_J⟩, fun φ hφ_add hφ_smul hφ_J => ?_⟩
      exact plane_rotation_iso_unique addP smulP J_P bP φ hb_add hb_smul hb_J
        hφ_add hφ_smul hφ_J
    · intro p r U_inv hU hU'
      have h10 : (1 : R) * 1 + 0 * 0 = 1 := by ring
      have hUJ : comp (⟨p, -r, r, p⟩ : PlaneEndo R) hodgeJ = comp hodgeJ ⟨p, -r, r, p⟩ := by
        ext <;> simp [comp, hodgeJ]
      exact transport_reflection_by_invertible_hodgeJ_comm 1 0 h10 ⟨p, -r, r, p⟩ U_inv hU hU' hUJ
    · intro a b c d hab hcd
      have hri := QOU.StandardModel.BringMultiplicityPlane.reflection_intertwiner a b c d hab hcd
      exact ⟨hri.2.1, hri.2.2.1, hri.2.2.2,
        QOU.StandardModel.BringMultiplicityPlane.hodgeJ_intertwines_opposite c d⟩
  -- Item 4
  · refine ⟨?_, ?_⟩
    · intro a b p r hab
      refine ⟨?_, by rfl⟩
      ext <;> simp [comp, reflection] <;>
        first | linear_combination p * hab | linear_combination r * hab |
          linear_combination (-r) * hab
    · intro s
      refine ⟨?_, two_vacuumE_eq_cup_weight s⟩
      ext <;> simp [cupWeight, reflection]; ring

end QOU.StandardModel.CkmVacuumMirrorDeck
