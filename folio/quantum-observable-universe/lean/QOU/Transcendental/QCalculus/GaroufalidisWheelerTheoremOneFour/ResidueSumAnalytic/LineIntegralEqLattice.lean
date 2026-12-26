/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.ResidueSumAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lineIntegral_eq_lattice`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `lineIntegral_eq_lattice`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the state integral along the lattice direction is the residue series -/
theorem lineIntegral_eq_lattice {p : StateParam ι} (h : LineRegular (p.2 - 1) p) (hb : p ∉ planeUnion planeMap planeConst) (hz : 0 < p.1.1.im)
    (hw : 0 < ((p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) / p.2).im) (integrand : ∀ i, 0 < latLevel p.2 (p.1.2.1 i))
    (hB : ∀ i, 0 < latLevel p.2 (p.1.2.2 i) ∧ latLevel p.2 (p.1.2.2 i) < 1) :
    lineIntegral (p.2 - 1) p = -(2 * Real.pi * I * residueSum p) := by
  obtain ⟨h1, -⟩ := off_bad hb
  have hp := h.im_pos
  rw [lineIntegral, stateLine_eq_series (c := 0) ⟨hp, fun i => by rw [zero_add]; exact integrand i, fun i n hn => ?_⟩ (fun i => by rw [zero_add]; linarith [(hB i).2]) h1
    h.z_pos h.w_neg hz hw]
  · congr 2
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [qhCont_eq_qhSeries (w := seriesTau p j) (norm_e_lt hz), qhCont_eq_qhSeries (w := seriesOne p j) (norm_e_lt hw)]
    congr 2
    · unfold qhSeries
      refine tsum_congr fun k => Finset.prod_congr rfl fun l _ => ?_
      simp only [stepTau, termFactor, seriesTau, ← e_nat_mul, ← e_add]
    · unfold qhSeries
      refine tsum_congr fun k => Finset.prod_congr rfl fun l _ => ?_
      rw [stepOne_eq hp h1]
      simp only [termFactor, seriesOne, ← e_nat_mul, ← e_add]
  · rw [zero_add] at hn
    have h2 := hB i
    rw [hn] at h2
    have a1 : (0:ℤ) < n := by exact_mod_cast h2.1
    have a2 : n < (1:ℤ) := by exact_mod_cast h2.2
    omega

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
