/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FundamentalSolutions.LowerMonodromySub

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `EV_of_low`

`U = V M` for the continued `U`, for `|q| < 1` and for `|q| > 1`.

Archimedean step: T3 `EV_of_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU kappaV img gSol Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (Mexp_nat)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open scoped MatrixGroups

variable {n : ℕ} {σ : ℂ}

/-- where the solutions at `t = ∞` for `|q| > 1` are independent, no prefactor vanishes -/
theorem EV_of_low {z τ : ℂ} {p : Param n} (hV : VLowLocus z p τ) (l : Fin (n + 1)) : ¬ InLattice (z + p.1 l) τ := fun hl => by
  obtain ⟨h, -, -, hu⟩ := hV
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have hz : ∀ i, VLow z p τ i l = 0 := fun i => by
    show gSolLow l (z + (i : ℕ) * τ) p τ = 0
    have h1 : thetaLow ((e τ)⁻¹ * a p l * e (z + (i : ℕ) * τ)) (e τ) = 0 := by
      obtain ⟨m, k, hk⟩ := hl
      have h2 := low_th2 hi (p.1 l) (z + (i : ℕ) * τ)
      rw [neg_neg] at h2
      rw [show a p l = e (p.1 l) from rfl, h2, th_lat hi ⟨m, -(k + i), by push_cast; linear_combination hk⟩, inv_zero]
    unfold gSolLow
    simp only
    rw [h1, mul_zero, zero_div, zero_mul]
  have h3 : ofEntries (VLow z p τ) (Pi.single l 1) = 0 := funext fun i => by
    have := entry_ofEntries (VLow z p τ) i l
    rw [entry] at this; rw [this, hz]; rfl
  obtain ⟨u, hu⟩ := hu
  have h4 : (Pi.single l 1 : Fin (n + 1) → ℂ) = 0 := by
    have h5 := LinearMap.congr_fun (Units.inv_mul u) (Pi.single l 1)
    rw [hu, Module.End.mul_apply, h3, map_zero, Module.End.one_apply] at h5
    exact h5.symm
  have := congrFun h4 l
  simp at this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
