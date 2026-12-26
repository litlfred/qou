/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.DualParameters.FaddeevRecipPair

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleResidue_pair`

The dual parameters, and the product of a residue and its dual.

Archimedean step: T3 `poleResidue_pair`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

/-- the factor that does not depend on the pole -/
noncomputable def poleConst (τ : ℂ) (p : Param n) (z : ℂ) : ℂ :=
  resPh τ ^ 2 * faddeevPhi ((1 + τ) / 2) τ ^ 2 * e ((∑ i, ((shiftA p i + (1 + τ) / 2) ^ 2 - (shiftB τ p i - (1 + τ) / 2) ^ 2) + ((1 + τ) / 2) ^ 2
    + 2 * (1 + τ) * z + 2 * (3 - τ) * dualArg τ p z) / (2 * τ))

/-- **Reflection of the residues.** -/
theorem poleResidue_pair {τ z : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) (j : Fin (n + 1)) :
    poleResidue z (shiftA p) (shiftB τ p) τ j * poleResidue (dualArg τ p z) (shiftA (dualParam τ p)) (shiftB τ (dualParam τ p)) τ j =
      nodeWeight (b τ p) j * nodeWeight (b (-1 / τ) (τ⁻¹ • p)) j * poleConst τ p z := by
  have hs : τ ∈ slitPlane := Or.inr h.ne'
  have h0 := im_swapPeriods h
  set c := (1 + τ) / 2 with hc
  have hG : faddeevPhi c τ ≠ 0 := faddeevPhi_strip_ne_zero hs (half_in hs).1 (half_in hs).2
  have p1 : ∀ i, faddeevPhi (polePoint (shiftB τ p) τ j + shiftA p i) τ * faddeevPhi (polePoint (shiftB τ (dualParam τ p)) τ j + shiftA (dualParam τ p) i) τ =
      faddeevPhi c τ ^ 2 * e ((shiftA p i - shiftB τ p j + c) ^ 2 / (2 * τ)) := fun i => by
    have hl := hp.ab i j
    have := inversion hs (y := polePoint (shiftB τ p) τ j + shiftA p i) (fun ⟨m, k, hk⟩ => hl (-m - 1) (-k - 1) (by unfold polePoint at hk; push_cast; linear_combination -hk))
      (fun ⟨m, k, hk⟩ => hl m k (by unfold polePoint at hk; push_cast; linear_combination hk))
    rw [show polePoint (shiftB τ (dualParam τ p)) τ j + shiftA (dualParam τ p) i = 1 + τ - (polePoint (shiftB τ p) τ j + shiftA p i) by rw [polePoint, polePoint, shiftA_dualParam, shiftB_dualParam]; ring, this]
    congr 3; rw [polePoint, hc]; ring
  have p2 : ∀ i ∈ Finset.univ.erase j, faddeevRecip (polePoint (shiftB τ p) τ j + shiftB τ p i) τ * faddeevRecip (polePoint (shiftB τ (dualParam τ p)) τ j + shiftB τ (dualParam τ p) i) τ =
      (faddeevPhi c τ ^ 2)⁻¹ * e (-((shiftB τ p i - shiftB τ p j - c) ^ 2 / (2 * τ))) * ((1 - b τ p i / b τ p j)⁻¹ * (1 - b (-1 / τ) (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j)⁻¹) := fun i hi => by
    have := faddeevRecip_pair h (w := shiftB τ p i - shiftB τ p j) (hp.bb i j (Finset.ne_of_mem_erase hi))
    rw [e_sub, sub_div, e_sub, e_shiftB, e_shiftB, e_FB' h0, e_FB' h0] at this
    rw [← this]; congr 2 <;> simp only [polePoint, shiftB_dualParam] <;> ring
  unfold poleResidue
  calc _ = (∏ i, faddeevPhi (polePoint (shiftB τ p) τ j + shiftA p i) τ * faddeevPhi (polePoint (shiftB τ (dualParam τ p)) τ j + shiftA (dualParam τ p) i) τ) *
        (∏ i ∈ Finset.univ.erase j, faddeevRecip (polePoint (shiftB τ p) τ j + shiftB τ p i) τ * faddeevRecip (polePoint (shiftB τ (dualParam τ p)) τ j + shiftB τ (dualParam τ p) i) τ) *
        (e (polePoint (shiftB τ p) τ j * z / τ) * e (polePoint (shiftB τ (dualParam τ p)) τ j * dualArg τ p z / τ)) * resPh τ ^ 2 := by
        rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib]; ring
    _ = _ := by
        rw [Finset.prod_congr rfl fun i _ => p1 i, Finset.prod_congr rfl p2]
        simp only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, Finset.card_erase_of_mem (Finset.mem_univ j), Nat.add_sub_cancel]
        rw [← nodeWeight_erase, ← nodeWeight_erase, ← e_sum, ← e_sum, ← e_add, poleConst, ← hc]
        have hE : e (∑ i, (shiftA p i - shiftB τ p j + c) ^ 2 / (2 * τ)) * e (∑ i ∈ Finset.univ.erase j, -((shiftB τ p i - shiftB τ p j - c) ^ 2 / (2 * τ))) *
            e (polePoint (shiftB τ p) τ j * z / τ + polePoint (shiftB τ (dualParam τ p)) τ j * dualArg τ p z / τ) =
            e ((∑ i, ((shiftA p i + c) ^ 2 - (shiftB τ p i - c) ^ 2) + c ^ 2 + 2 * (1 + τ) * z + 2 * (3 - τ) * dualArg τ p z) / (2 * τ)) := by
          rw [← e_add, ← e_add]; congr 1
          rw [Finset.sum_erase_eq_sub (Finset.mem_univ j), sub_self, zero_sub, ← add_sub_assoc, ← Finset.sum_add_distrib]
          have s1 : ∑ i, ((shiftA p i - shiftB τ p j + c) ^ 2 / (2 * τ) + -((shiftB τ p i - shiftB τ p j - c) ^ 2 / (2 * τ))) =
              (∑ i, ((shiftA p i + c) ^ 2 - (shiftB τ p i - c) ^ 2) - 2 * shiftB τ p j * (∑ i, (shiftA p i - shiftB τ p i) + (n + 1) * (2 * c))) / (2 * τ) := by
            have : ((n : ℂ) + 1) * (2 * c) = ∑ _i : Fin (n + 1), 2 * c := by simp
            rw [this, ← Finset.sum_add_distrib, Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.sum_div]
            exact Finset.sum_congr rfl fun i _ => by field_simp; ring
          rw [s1, dualArg, polePoint, polePoint, shiftB_dualParam, show 2 * c = 1 + τ by rw [hc]; ring]
          field_simp; ring
        rw [← hE]
        have : (faddeevPhi c τ ^ 2) ^ (n + 1) * (faddeevPhi c τ ^ 2)⁻¹ ^ n = faddeevPhi c τ ^ 2 := by
          rw [inv_pow, pow_succ]; field_simp
        linear_combination (nodeWeight (b τ p) j * nodeWeight (b (-1 / τ) (τ⁻¹ • p)) j * resPh τ ^ 2 * e (∑ i, (shiftA p i - shiftB τ p j + c) ^ 2 / (2 * τ)) *
          e (∑ i ∈ Finset.univ.erase j, -((shiftB τ p i - shiftB τ p j - c) ^ 2 / (2 * τ))) *
            e (polePoint (shiftB τ p) τ j * z / τ + polePoint (shiftB τ (dualParam τ p)) τ j * dualArg τ p z / τ)) * this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
