/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.ThLat

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `PrefactorRegular_of`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `PrefactorRegular_of`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul cutPlane latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric

open scoped MatrixGroups

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

theorem PrefactorRegular_of {z τ : ℂ} {p : Param n} (hU : ULocus z p τ) : PrefactorRegular z p τ := fun j hj => by
  obtain ⟨m, k, hk⟩ := hj
  have h0 : prefactor j.succ z p τ = 0 := by
    rw [prefactor_succ, th_lat hU.1 ⟨m, k - 1, by push_cast; linear_combination hk⟩, mul_zero, zero_div]
  have h1 : ∀ i, U z p τ i j.succ = 0 := fun i => by rw [U_eq hU, wronskCont, entry_mul_scale, h0, mul_zero]
  have h2 : (U z p τ)⁻¹ * U z p τ = 1 := by simpa using (U z p τ).nonsing_inv_mul hU.2.2.2
  have h3 : ∑ i, (U z p τ)⁻¹ j.succ i * U z p τ i j.succ = 1 := (congrFun (congrFun h2 j.succ) j.succ).trans (by simp)
  simp [h1] at h3

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
