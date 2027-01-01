/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.LeptonEquipartitionIndependence
import QOU.MassTheory.ThirdLepton

/-!
# Lepton equipartition is a choice of the tau mass

Equipartition says that the root masses `(x, y, t)` of the three charged leptons have equal norm in the singlet and in the doublet.

* `three_mul_add_lt`: equipartition makes the largest root more than three times the sum of the other two.
* `not_koideBalance_ringMass`: so the masses that the mass definition gives to the three lepton words do not satisfy it for
  `1 ≤ q`, `q² ≤ 8`: there the electron is at most nine times as heavy as the muon.
* `equipartition_is_a_choice`: given the electron and the muon, every tau above the muon satisfies the other premises, exactly one satisfies
  equipartition, and the ring masses do not. So equipartition neither follows from the paper's mass nor from the other premises; it
  chooses the tau mass.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.LeptonReading

open QOU.MassTheory.MuonRelation QOU.MassTheory.ThirdLepton
open QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Equipartition needs one dominant mass.** If `a` is the largest of three nonnegative roots, and `a > 0`, then
`3 (b + c) < a`. -/
theorem three_mul_add_lt {a b c : K} (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hba : b ≤ a) (hca : c ≤ a)
    (h : KoideBalance ![a, b, c]) : 3 * (b + c) < a := by
  have e : 12 * (a ^ 2 + b ^ 2 + c ^ 2 - 4 * (a * b + b * c + c * a)) = 0 := by
    have h' := h
    simp only [KoideBalance, normSq3, threeDoubletVec, threeSingletVec] at h'
    simp at h'
    linear_combination h'
  have e' : a ^ 2 + b ^ 2 + c ^ 2 - 4 * (a * b + b * c + c * a) = 0 :=
    (mul_eq_zero.mp e).resolve_left (by positivity)
  by_contra hle
  have hle := not_lt.mp hle
  have h1 := mul_nonneg ha.le (sub_nonneg.2 hle)
  have h2 := mul_nonneg hb (sub_nonneg.2 hba)
  have h3 := mul_nonneg hc (sub_nonneg.2 hca)
  have h4 := mul_nonneg hb hc
  have h5 := mul_pos ha ha
  nlinarith

/-- **The ring masses of the three lepton words are not in equipartition** for `1 ≤ q` and `q² ≤ 8`. Here `x`, `y`, `z` are nonnegative
square roots of the three masses. -/
theorem not_koideBalance_ringMass {q p x y z : K} (hq : q * p = 1) (hq1 : 1 ≤ q) (hq8 : q ^ 2 ≤ 8)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hxm : x ^ 2 = leptonMass q p 1) (hym : y ^ 2 = leptonMass q p 2)
    (hzm : z ^ 2 = leptonMass q p 3) : ¬ KoideBalance ![x, y, z] := by
  intro h
  have hp : 0 < p := by
    by_contra hn
    have := mul_nonneg (zero_le_one.trans hq1) (neg_nonneg.2 (not_lt.1 hn))
    linarith
  have hp1 : p ≤ 1 := by nlinarith
  have mono : ∀ g, leptonMass q p (g + 1) ≤ leptonMass q p g := by
    intro g
    rw [leptonMass_eq hq, leptonMass_eq hq]
    have a : p ^ (2 * (g + 1)) ≤ p ^ (2 * g) := pow_le_pow_of_le_one hp.le hp1 (by omega)
    have b : p ^ (6 * (g + 1)) ≤ p ^ (6 * g) := pow_le_pow_of_le_one hp.le hp1 (by omega)
    have t : 0 ≤ q ^ 2 + 1 + p ^ 2 := by positivity
    have := mul_le_mul_of_nonneg_left a t
    linarith
  have h21 := mono 1
  have h32 := mono 2
  have hx0 : 0 < x := by
    have : 0 < x ^ 2 := by rw [hxm, leptonMass_eq hq]; positivity
    exact lt_of_le_of_ne hx fun h0 => by rw [← h0] at this; simp at this
  have hyx : y ≤ x := (sq_le_sq₀ hy hx).1 (by rw [hxm, hym]; exact h21)
  have hzx : z ≤ x := (sq_le_sq₀ hz hx).1 (by rw [hxm, hzm]; exact h32.trans h21)
  have hdom := three_mul_add_lt hx0 hy hz hyx hzx h
  have h3 : 3 * y < x := by linarith
  have h9 : 9 * y ^ 2 < x ^ 2 := by nlinarith
  rw [hxm, hym, leptonMass_eq hq, leptonMass_eq hq] at h9
  have hqp2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have key : (q ^ 2 + 1 + p ^ 2) * p ^ (2 * 1) + p ^ (6 * 1) ≤ 9 * ((q ^ 2 + 1 + p ^ 2) * p ^ (2 * 2)) := by
    have e : 9 * ((q ^ 2 + 1 + p ^ 2) * p ^ (2 * 2)) - ((q ^ 2 + 1 + p ^ 2) * p ^ (2 * 1) + p ^ (6 * 1)) =
        p ^ 4 * ((q ^ 2 + 1 + p ^ 2) * (8 - q ^ 2) + (q ^ 2 + 1)) := by
      linear_combination (-(p ^ 2) * (q ^ 2 + 1 + p ^ 2)) * (-hqp2)
    have : 0 ≤ p ^ 4 * ((q ^ 2 + 1 + p ^ 2) * (8 - q ^ 2) + (q ^ 2 + 1)) :=
      mul_nonneg (by positivity) (add_nonneg (mul_nonneg (by positivity) (sub_nonneg.2 hq8)) (by positivity))
    linarith
  have : 0 ≤ p ^ (6 * 2) := by positivity
  linarith

universe u

/-- **Lepton equipartition is a choice**, the three items of `prop:equipartition-chooses-the-tau` in one statement: with the electron and the
muon given, the other premises hold for every tau above the muon and equipartition for exactly one; it makes the largest root more than three
times the sum of the other two; the ring masses fall with the generation for `q > 1`, and are not in equipartition for `q² ≤ 8`. -/
theorem equipartition_is_a_choice (K : Type u) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    ((∀ a : K, 0 < a → IsUnit a) → ∀ q v x y r : K, 0 < x → x < y → MuonLeptonRelation q v (y ^ 2) (x ^ 2) →
      0 < r → r ^ 2 = 3 * (x ^ 2 + 4 * x * y + y ^ 2) →
      y < 2 * (x + y) + r ∧ ∀ t, y < t → PremisesWithoutBalance q v ![x, y, t] ∧
        (KoideBalance ![x, y, t] ↔ t = 2 * (x + y) + r)) ∧
    (∀ a b c : K, 0 < a → 0 ≤ b → 0 ≤ c → b ≤ a → c ≤ a → KoideBalance ![a, b, c] → 3 * (b + c) < a) ∧
    (∀ q p : K, q * p = 1 → 1 < q → (∀ g, leptonMass q p (g + 1) < leptonMass q p g) ∧
      (q ^ 2 ≤ 8 → ∀ x y z : K, 0 ≤ x → 0 ≤ y → 0 ≤ z → x ^ 2 = leptonMass q p 1 → y ^ 2 = leptonMass q p 2 →
        z ^ 2 = leptonMass q p 3 → ¬ KoideBalance ![x, y, z])) := by
  refine ⟨fun hU q v x y r hx hxy hmu hr hr2 => premises_and_balance_iff hU hx hxy hmu hr hr2,
    fun a b c ha hb hc hba hca h => three_mul_add_lt ha hb hc hba hca h, fun q p hq hq1 => ⟨fun g => ?_, ?_⟩⟩
  · have hp : 0 < p := pos_of_mul_pos_right (by rw [hq]; exact one_pos) (one_pos.trans hq1).le
    exact leptonMass_succ_lt hq hp (by nlinarith) g
  · intro hq8 x y z hx hy hz hxm hym hzm
    exact not_koideBalance_ringMass hq hq1.le hq8 hx hy hz hxm hym hzm

end QOU.MassTheory.LeptonReading
