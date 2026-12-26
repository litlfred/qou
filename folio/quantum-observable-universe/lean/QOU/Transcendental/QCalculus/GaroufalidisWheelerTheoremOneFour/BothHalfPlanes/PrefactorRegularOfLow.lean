/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.HalfCut
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `PrefactorRegular_of_low`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `PrefactorRegular_of_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

/-- where the solutions for `|q| > 1` are independent, no prefactor vanishes -/
theorem PrefactorRegular_of_low {z τ : ℂ} {p : Param n} (hU : ULowLocus z p τ) : PrefactorRegular z p τ := fun j hj => by
  obtain ⟨h, -, -, hu⟩ := hU
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have hz : ∀ i, ULow z p τ i j.succ = 0 := fun i => by
    have h1 : jacobiTheta ((e τ)⁻¹ * b τ p j.succ * e (z + (i : ℕ) * τ))⁻¹ (e τ)⁻¹ = 0 := by
      obtain ⟨m, k, hk⟩ := hj
      have h2 := th_lat hi (x := -(-τ + p.2 j + (z + (i : ℕ) * τ))) ⟨-m, k + i - 1, by push_cast; linear_combination -hk⟩
      unfold th at h2
      rwa [e_neg, e_neg, e_add, e_add, e_neg] at h2
    show fSolLow j.succ (z + (i : ℕ) * τ) p τ = 0
    unfold fSolLow
    simp only
    rw [thetaLow, h1, inv_zero, mul_zero, zero_div, zero_mul]
  have h3 : ofEntries (ULow z p τ) (Pi.single j.succ 1) = 0 := funext fun i => by
    have := entry_ofEntries (ULow z p τ) i j.succ
    rw [entry] at this; rw [this, hz]; rfl
  obtain ⟨u, hu⟩ := hu
  have h4 : (Pi.single j.succ 1 : Fin (n + 1) → ℂ) = 0 := by
    have h5 := LinearMap.congr_fun (Units.inv_mul u) (Pi.single j.succ 1)
    rw [hu, Module.End.mul_apply, h3, map_zero, Module.End.one_apply] at h5
    exact h5.symm
  have := congrFun h4 j.succ
  simp at this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
