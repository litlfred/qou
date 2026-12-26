/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleAnalytic.AnaNodeWeight

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_invScalar`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `ana_invScalar`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem ana_invScalar {x : PointSpace n} (h : x.2.2 ∈ slitPlane) (hr : RegularStrip x.1 x.2.1 x.2.2) : MultiAnalytic (fun x : PointSpace n => invScalar x.1 x.2.1 x.2.2) x := by
  have hτ := slitPlane_ne_zero h
  obtain ⟨h1, h2⟩ := an_poleResidue h hr.nr
  have h3 := ana_integralPoint h hr
  suffices hk : MultiAnalytic (fun x : PointSpace n => nodeWeight (b (-1 / x.2.2) (x.2.2⁻¹ • x.2.1)) 0) x from (hk.div h1 h2).mul h3
  refine ana_nodeWeight (B := fun x : PointSpace n => b (-1 / x.2.2) (x.2.2⁻¹ • x.2.1)) (fun i => ?_) (fun i => b_ne _ _ i) fun i hi hb => ?_
  · have : MultiAnalytic (fun x : PointSpace n => b x.2.2 x.2.1 i) (invertPoint x) := by simp only [← e_shiftB]; exact .of_analyticAt ((analyticAt_e _).comp (an_shiftB i _))
    exact this.comp (φ := invertPoint) (an_invertPoint hτ) rfl
  · beta_reduce at hb; rw [← e_FB' hτ, ← e_FB' hτ, ← e_sub] at hb
    obtain ⟨m, hm⟩ := e_eq_one hb
    exact hr.nr.bb i 0 hi 0 m (by field_simp at hm; rw [hm]; push_cast; ring)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
