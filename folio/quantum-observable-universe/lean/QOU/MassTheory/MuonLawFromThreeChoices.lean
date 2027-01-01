/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.MuonPoleFromVacuumRing
import QOU.MassTheory.MuonVolumeFromAdditivity
import QOU.MassTheory.MuonLevelRatio

/-!
# The muon law is a choice of unit, once its other assumptions are made

The lepton relation `ħ² · m_μ = Vol(4₁) · m_e`, `ħ = 1 − q⁻¹`, is settled in three steps.

* `relation_iff_unit`: suppose a mass is additive, a vacuum letter weighs `q⁻¹`, and the muon is its undressed state dressed freely by the
  two-letter vacuum ring. Then the relation holds exactly when the undressed mass is `m_e` times the volume.
* `exists_dressing`: those assumptions can be met with any undressed mass, so the unit is free.
* `muonLeptonRelation_of_choices`: if moreover the undressed mass is additive over geometric pieces, never falls when the volume grows, and is
  `m_e` times the volume on one piece, the relation holds.
* `not_muonLeptonRelation_ringMass`: for the ring masses of the two lepton words the relation is false at every `q > 1`, because their ratio is
  at most 1 while `v / ħ² > 1` for a volume `v ≥ 1`.

So the relation is no consequence of the mass already defined in the paper; it is equivalent to a choice of unit for a second mass.
No measured value enters.
-/

namespace QOU.MassTheory.MuonLawFromThreeChoices

open QOU.MassTheory.MuonRelation QOU.MassTheory.MuonPoleFromVacuumRing

section Dressing

variable {M R : Type*} [AddCommGroup M] [CommRing R]

/-- **The relation is the choice of unit.** `s` shifts by one letter and `m` is an additive mass in which a letter weighs `q⁻¹`. `A` is the
dressed state, `B` the undressed one and `K` the part of `A` with at least one letter. -/
theorem relation_iff_unit {q v mE : R} (hu : IsUnit (hbarQ q)) (s : M →+ M) (m : M →+ R)
    (hs : ∀ x, m (s x) = Ring.inverse q * m x) {A K B : M} (hA : A = K + B) (hK : (2 : ℤ) • s A = s (s A) + K) :
    MuonLeptonRelation q v (m A) mE ↔ m B = mE * v := by
  have hpole : hbarQ q ^ 2 * m A = m B := by
    rw [← pole_of_resolution s m hs hA hK, hbarQ]
    push_cast
    ring
  constructor
  · intro h
    rw [← hpole, hbar_sq_mul_mMu (h := h), mul_comm]
  · intro h
    refine ⟨hu, ?_⟩
    have e := Ring.inverse_mul_cancel _ (hu.pow 2)
    linear_combination (-(m A)) * e + Ring.inverse (hbarQ q ^ 2) * (hpole.trans h)

/-- The assumptions of `relation_iff_unit` can be met for every undressed mass `b`, so they fix no unit. -/
theorem exists_dressing {q : R} (hu : IsUnit (hbarQ q)) (b : R) :
    ∃ (s m : R →+ R) (A K B : R), (∀ x, m (s x) = Ring.inverse q * m x) ∧ A = K + B ∧
      (2 : ℤ) • s A = s (s A) + K ∧ m B = b := by
  have e := Ring.mul_inverse_cancel _ (hu.pow 2)
  refine ⟨AddMonoidHom.mulLeft (Ring.inverse q), AddMonoidHom.id R, Ring.inverse (hbarQ q ^ 2) * b,
    Ring.inverse (hbarQ q ^ 2) * b - b, b, fun x => rfl, (sub_add_cancel _ _).symm, ?_, rfl⟩
  simp only [AddMonoidHom.coe_mulLeft, zsmul_eq_mul]
  push_cast
  unfold hbarQ at e ⊢
  linear_combination (-b) * e

end Dressing

section Ordered

variable {M G R : Type*} [AddCommGroup M] [AddCommGroup G] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The relation from the three choices.** `bare` is the mass of a geometric piece. It is additive, does not fall when the volume grows, and
is `m_e` times the volume on one piece `y`. The undressed state `B` has the mass of the connector `x`. -/
theorem muonLeptonRelation_of_choices [Archimedean R] {q mE : R} (hu : IsUnit (hbarQ q)) (s : M →+ M) (m : M →+ R)
    (hs : ∀ x, m (s x) = Ring.inverse q * m x) {A K B : M} (hA : A = K + B) (hK : (2 : ℤ) • s A = s (s A) + K)
    (vol bare : G →+ R) (hmono : ∀ x y, vol x ≤ vol y → bare x ≤ bare y) {x y : G} (hx : 0 < vol x) (hy : 0 < vol y)
    (hunit : bare y = mE * vol y) (hB : m B = bare x) : MuonLeptonRelation q (vol x) (m A) mE := by
  refine (relation_iff_unit hu s m hs hA hK).2 (hB.trans (mul_right_cancel₀ hy.ne' ?_))
  rw [MuonVolumeFromAdditivity.mass_proportional_volume vol bare hmono hx hy, hunit]
  ring

/-- **The relation fails for the ring masses.** With `m_μ = R(q) · m_e`, `R` the ratio of the ring masses of the muon and electron words, the
relation is false for every `q > 1` and every volume `v ≥ 1`. -/
theorem not_muonLeptonRelation_ringMass {q v mE : R} (hq : 1 < q) (hqu : IsUnit q) (hD : IsUnit (q ^ 6 * (q ^ 4 + 1)))
    (hv : 1 ≤ v) (hE : 0 < mE) : ¬ MuonLeptonRelation q v (MuonLevelRatio.ringRatio q * mE) mE := by
  intro h
  have hrel := hbar_sq_mul_mMu (h := h)
  have hq0 : 0 < q := one_pos.trans hq
  have hi : 0 < Ring.inverse q := MuonLevelRatio.inverse_pos hq0 hqu
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hqu
  have hi1 : Ring.inverse q < 1 := by nlinarith
  have hb0 : 0 < hbarQ q := sub_pos.2 hi1
  have hb1 : hbarQ q < 1 := sub_lt_self _ hi
  have hb2 : hbarQ q ^ 2 < 1 := pow_lt_one₀ hb0.le hb1 two_ne_zero
  have hR := MuonLevelRatio.ringRatio_le_one hq.le hD
  have h1 : hbarQ q ^ 2 * (MuonLevelRatio.ringRatio q * mE) ≤ hbarQ q ^ 2 * mE :=
    mul_le_mul_of_nonneg_left (mul_le_of_le_one_left hE.le hR) (sq_nonneg _)
  have h2 : hbarQ q ^ 2 * mE < mE := mul_lt_of_lt_one_left hE hb2
  have h3 : mE ≤ v * mE := le_mul_of_one_le_left hE.le hv
  linarith

end Ordered

universe u v w

/-- **The muon law and its unit**, the four items of `prop:muon-law-and-its-unit` in one statement: the law is equivalent to the choice of
unit; the unit is free; three assumptions give the law; the ring masses do not satisfy it. -/
theorem muon_law_and_its_unit :
    (∀ (M : Type u) (R : Type v) [AddCommGroup M] [CommRing R] (q v mE : R), IsUnit (hbarQ q) →
      ∀ (s : M →+ M) (m : M →+ R), (∀ x, m (s x) = Ring.inverse q * m x) →
      ∀ A K B : M, A = K + B → (2 : ℤ) • s A = s (s A) + K → (MuonLeptonRelation q v (m A) mE ↔ m B = mE * v)) ∧
    (∀ (R : Type v) [CommRing R] (q : R), IsUnit (hbarQ q) → ∀ b : R,
      ∃ (s m : R →+ R) (A K B : R), (∀ x, m (s x) = Ring.inverse q * m x) ∧ A = K + B ∧ (2 : ℤ) • s A = s (s A) + K ∧ m B = b) ∧
    (∀ (M : Type u) (G : Type w) (R : Type v) [AddCommGroup M] [AddCommGroup G] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      [Archimedean R] (q mE : R), IsUnit (hbarQ q) →
      ∀ (s : M →+ M) (m : M →+ R), (∀ x, m (s x) = Ring.inverse q * m x) →
      ∀ A K B : M, A = K + B → (2 : ℤ) • s A = s (s A) + K →
      ∀ vol bare : G →+ R, (∀ x y, vol x ≤ vol y → bare x ≤ bare y) →
      ∀ x y : G, 0 < vol x → 0 < vol y → bare y = mE * vol y → m B = bare x → MuonLeptonRelation q (vol x) (m A) mE) ∧
    (∀ (R : Type v) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q v mE : R), 1 < q → IsUnit q →
      IsUnit (q ^ 6 * (q ^ 4 + 1)) → 1 ≤ v → 0 < mE → ¬ MuonLeptonRelation q v (MuonLevelRatio.ringRatio q * mE) mE) :=
  ⟨fun _ _ _ _ _ _ _ hu s m hs _ _ _ hA hK => relation_iff_unit hu s m hs hA hK,
   fun _ _ _ hu b => exists_dressing hu b,
   fun _ _ _ _ _ _ _ _ _ _ _ hu s m hs _ _ _ hA hK vol bare hmono _ _ hx hy hunit hB =>
     muonLeptonRelation_of_choices hu s m hs hA hK vol bare hmono hx hy hunit hB,
   fun _ _ _ _ _ _ _ hq hqu hD hv hE => not_muonLeptonRelation_ringMass hq hqu hD hv hE⟩

end QOU.MassTheory.MuonLawFromThreeChoices
