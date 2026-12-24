/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.FaddeevRecipSimplePole
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SimplePole_base`

The poles of the integrand, for generic lower parameters.

Archimedean step: T3 `SimplePole_base`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the factor of the residue gained along `τ` -/
noncomputable def stepTau (z : ℂ) (A B : ι → ℂ) (τ : ℂ) (j : ι) (l : ℕ) : ℂ :=
  e z * ∏ i, (1 - e (polePoint B τ j + A i + l * τ)) / (1 - e (polePoint B τ j + B i + l * τ))

/-- the factor of the residue gained along `1` -/
noncomputable def stepOne (z : ℂ) (A B : ι → ℂ) (τ : ℂ) (j : ι) (l : ℕ) : ℂ :=
  e (z / τ) * ∏ i, (1 - e ((polePoint B τ j + A i + l) / τ)) / (1 - e ((polePoint B τ j + B i + l) / τ))

/-- the residue of the integrand at the first pole of the `j`-th family -/
noncomputable def poleResidue [DecidableEq ι] (z : ℂ) (A B : ι → ℂ) (τ : ℂ) (j : ι) : ℂ :=
  (∏ i, faddeevPhi (polePoint B τ j + A i) τ) * (∏ i ∈ Finset.univ.erase j, faddeevRecip (polePoint B τ j + B i) τ) * e (polePoint B τ j * z / τ) * resPh τ

theorem SimplePole_base [DecidableEq ι] {z τ : ℂ} {A B : ι → ℂ} (h : τ.im ≠ 0) (hB : GenericLower B τ) (j : ι) (hA' : ∀ i, 0 < latLevel τ (polePoint B τ j + A i)) :
    SimplePole (integrand z A B τ) (polePoint B τ j) (poleResidue z A B τ j) := by
  have hs : τ ∈ slitPlane := Or.inr h
  have h1 : SimplePole (fun y => faddeevRecip (y + B j) τ) (polePoint B τ j) (resPh τ) := by
    have := faddeevRecip_SimplePole h
    rw [show 1 + τ = polePoint B τ j + B j by unfold polePoint; ring] at this
    exact this.shift
  have hG : AnalyticAt ℂ (fun y => (∏ i, faddeevPhi (y + A i) τ) * (∏ i ∈ Finset.univ.erase j, faddeevRecip (y + B i) τ) * e (y * z / τ)) (polePoint B τ j) := by
    refine ((Finset.analyticAt_fun_prod _ fun i _ => ?_).mul (Finset.analyticAt_fun_prod _ fun i hi => ?_)).mul ?_
    · exact (analyticAt_faddeevPhi hs (not_cone_neg h (hA' i))).comp_of_eq (f := fun y => (y + A i, τ))
        ((analyticAt_id.add analyticAt_const).prod analyticAt_const) rfl
    · refine (analyticAt_faddeevRecip hs ?_).comp_of_eq (f := fun y => (y + B i, τ))
        ((analyticAt_id.add analyticAt_const).prod analyticAt_const) rfl
      rintro ⟨m, n, hm⟩
      exact polePoint_not_lattice h hB i j (-1 - m) (-1 - n) (fun h => absurd h (Finset.ne_of_mem_erase hi)) (by push_cast; linear_combination hm)
    · exact (analyticAt_e _).comp_of_eq ((analyticAt_id.mul analyticAt_const).div analyticAt_const (slitPlane_ne_zero hs)) rfl
  have := h1.mul hG
  refine (congrArg (fun f => SimplePole f (polePoint B τ j) (poleResidue z A B τ j)) (funext fun y => ?_)).mp this
  unfold integrand
  rw [Finset.prod_mul_distrib, ← Finset.mul_prod_erase _ (fun i => faddeevRecip (y + B i) τ) (Finset.mem_univ j)]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
