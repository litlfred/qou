/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ShiftedParameters.ThNeZero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleResidue_eq`

The parameters of the theorem in the coordinates of the state integral.

Archimedean step: T3 `poleResidue_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- the residue prefactor in the upper half plane -/
theorem poleResidue_eq {τ : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) (z : ℂ) (j : Fin (n + 1)) :
    poleResidue z (shiftA p) (shiftB τ p) τ j =
      (∏ i, qPochInf (e (-1 / τ) * a (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j) (e (-1 / τ)) / qPochInf (e τ * a p i / b τ p j) (e τ)) *
      (∏ i ∈ Finset.univ.erase j, qPochInf (e τ * b τ p i / b τ p j) (e τ) /
        qPochInf (b (-1 / τ) (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j) (e (-1 / τ))) *
      e (polePoint (shiftB τ p) τ j * z / τ) * resPh τ := by
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  have hs : τ ∈ slitPlane := Or.inr h.ne'
  have h' := dual_im h
  unfold poleResidue
  congr 2
  congr 1
  · refine Finset.prod_congr rfl fun i _ => ?_
    have e1 : e τ * a p i / b τ p j = e (polePoint (shiftB τ p) τ j + shiftA p i) := by
      rw [← e_shiftA, ← e_shiftB, ← e_add, ← e_sub, polePoint, show 1 + τ - shiftB τ p j + shiftA p i = 1 + (τ + shiftA p i - shiftB τ p j) by ring, e_add 1, e_one, one_mul]
    have e2 : e (-1 / τ) * a (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j = e (-1 / τ) * e ((polePoint (shiftB τ p) τ j + shiftA p i) / τ) := by
      rw [← e_FA', ← e_FB' hτ0, ← e_add, ← e_add, ← e_sub, polePoint,
        show -1 / τ + (1 + τ - shiftB τ p j + shiftA p i) / τ = 1 + (-1 / τ + (shiftA p i + 1) / τ - shiftB τ p j / τ) by field_simp; ring, e_add 1, e_one, one_mul]
    rw [faddeevPhi_eq_div h (qPoch_ne_zero h fun k m hk => ?_), e1, e2]
    unfold polePoint at hk
    exact hp.ab i j (m - 1) (-1 - k) (by push_cast; linear_combination hk)
  · refine Finset.prod_congr rfl fun i hi => ?_
    have hij := Finset.ne_of_mem_erase hi
    have e1 : e τ * b τ p i / b τ p j = e (polePoint (shiftB τ p) τ j + shiftB τ p i) := by
      rw [← e_shiftB, ← e_shiftB, ← e_add, ← e_sub, polePoint, show 1 + τ - shiftB τ p j + shiftB τ p i = 1 + (τ + shiftB τ p i - shiftB τ p j) by ring, e_add 1, e_one, one_mul]
    have e2 : b (-1 / τ) (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j = e (-1 / τ) * e ((polePoint (shiftB τ p) τ j + shiftB τ p i) / τ) := by
      rw [← e_FB' hτ0, ← e_FB' hτ0, ← e_add, ← e_sub, polePoint,
        show -1 / τ + (1 + τ - shiftB τ p j + shiftB τ p i) / τ = 1 + (shiftB τ p i / τ - shiftB τ p j / τ) by field_simp; ring, e_add 1, e_one, one_mul]
    have nl : ∀ m k : ℤ, polePoint (shiftB τ p) τ j + shiftB τ p i ≠ m + k * τ := fun m k hk => by
      unfold polePoint at hk
      exact hp.bb i j hij (m - 1) (k - 1) (by push_cast; linear_combination hk)
    rw [← inv_faddeevPhi hs (not_cone_of fun m k hk => nl (-m) (-k) (by push_cast; linear_combination -hk))
      (not_cone_of fun m k hk => nl (m + 1) (k + 1) (by push_cast; linear_combination hk)),
      faddeevPhi_eq_div h (qPoch_ne_zero h fun k m hk => nl m (-k) (by push_cast; linear_combination hk)), inv_div, e1, e2]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
