/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.AnaTwo

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `modular_clause`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `modular_clause`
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

theorem modular_clause (Z : Set (Param n)) : IsModularOffResonant Z := by
  intro γ p _
  by_cases h : γ 1 0 = 0 → γ 1 1 = 1
  · obtain ⟨F, hF⟩ := half_exists (n := n) γ h
    refine ⟨{0, -formShift p}, fun z τ => entry (F z p τ), fun z τ hB hr hz i j => ?_, fun τ hτ hr z hz i j => ?_, fun τ hτ hr i j z _ => hF.me z p τ (cut_slit h hτ) hr i j⟩
    · show entry (F z p τ) i j = _
      rw [wronskCocycle_eq hB (PrefactorRegular_of hB.1) (off_lat hr hz), hF.eq z p τ hB.1.1 (off_lat hr hz) (PrefactorRegular_of hB.1)]
    · exact ana_two ((hF.an z p τ (cut_slit h hτ) (off_lat hr hz) i j).comp (φ := fun x : ℂ × ℂ => (x.1, p, x.2))
        (analyticAt_fst.prod (analyticAt_const.prod analyticAt_snd)) rfl)
  · push_neg at h
    refine ⟨∅, fun _ _ _ _ => 0, fun z τ hB _ _ => ?_, fun _ _ _ _ _ _ _ => analyticAt_const, fun _ _ _ _ _ _ _ => MeromorphicAt.const _ _⟩
    exfalso
    have hd : γ 1 1 = -1 := by
      have := entries_det γ
      rw [h.1, mul_zero, sub_zero] at this
      rcases Int.eq_one_or_neg_one_of_mul_eq_one' this with h1 | h1
      · exact absurd h1.2 h.2
      · exact h1.2
    have hj : jfac γ τ = -1 := by simp [jfac, h.1, hd]
    have h1 := hB.1.2.1
    have h2 := hB.2.2.1.2.1
    simp only [img] at h2
    rw [hj, norm_e, Real.exp_lt_one_iff] at h2
    rw [norm_e, Real.exp_lt_one_iff] at h1
    have := Real.pi_pos
    have h3 : (z / -1).im = -z.im := by rw [div_neg, div_one, neg_im]
    rw [h3] at h2
    linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
