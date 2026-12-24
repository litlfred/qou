/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.AnPolePoint

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleResidue_an`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `poleResidue_an`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem poleResidue_an {p : StateParam ι} (hp : 0 < p.2.im) (h1 : GenericLower p.1.2.2 p.2) (h4 : ∀ i j, ¬ LatCone p.2 (-(polePoint p.1.2.2 p.2 j + p.1.2.1 i))) (j : ι) :
    AnalyticAt ℂ (fun p : StateParam ι => poleResidue p.1.1 p.1.2.1 p.1.2.2 p.2 j) p := by
  obtain ⟨a1, a2, a3, a4⟩ := an_param p
  have hs : p.2 ∈ slitPlane := Or.inr hp.ne'
  have hτ0 := slitPlane_ne_zero hs
  have aP : ∀ f : StateParam ι → ℂ, AnalyticAt ℂ f p → ¬ LatCone p.2 (-(f p)) → AnalyticAt ℂ (fun p => faddeevPhi (f p) p.2) p := fun f hf hc =>
    AnalyticAt.comp_of_eq (analyticAt_faddeevPhi hs hc) (f := fun p => (f p, p.2)) (hf.prod a2) rfl
  have ah : AnalyticAt ℂ (fun p : StateParam ι => (1 + p.2) / 2) p := (analyticAt_const.add a2).div analyticAt_const two_ne_zero
  refine (((Finset.analyticAt_fun_prod _ fun i _ => aP _ ((an_polePoint p j).add (a3 i)) (h4 i j)).mul
    (Finset.analyticAt_fun_prod _ fun i hi => ?_)).mul (an_e (((an_polePoint p j).mul a1).div a2 hτ0))).mul ?_
  · refine AnalyticAt.comp_of_eq (analyticAt_faddeevRecip hs ?_) (f := fun p : StateParam ι => (polePoint p.1.2.2 p.2 j + p.1.2.2 i, p.2)) (((an_polePoint p j).add (a4 i)).prod a2) rfl
    rintro ⟨m, n, hm⟩
    exact polePoint_not_lattice hp.ne' h1 i j (-1 - m) (-1 - n) (fun h => absurd h (Finset.ne_of_mem_erase hi)) (by push_cast; linear_combination hm)
  · unfold resPh
    refine (((aP _ analyticAt_const (not_cone_neg hp.ne' (by rw [latLevel_one]; exact one_pos))).mul
      (((aP _ ah (not_cone_of_re hs (half_in hs).1)).pow 2).inv (pow_ne_zero 2 (faddeevPhi_strip_ne_zero hs (half_in hs).1 (half_in hs).2)))).mul
        (an_e ((ah.pow 2).div (analyticAt_const.mul a2) (by simpa using hτ0)).neg)).mul (a2.div analyticAt_const (by simp [Real.pi_ne_zero]))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
