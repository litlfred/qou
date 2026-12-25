import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.RegionCentreDiff
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 11 of 13: `starConvex_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 starConvex_region
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

theorem starConvex_region (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) :
    StarConvex ℝ (regionCentre τ j) (region τ j) := by
  intro z hz a b ha hb hab
  obtain ⟨hc1, -⟩ := regionCentre_mem τ j
  obtain ⟨hz1, hz2⟩ := hz
  refine ⟨fun k l hkl hns => ?_, ?_⟩
  · have h1 := hc1 k l hkl hns
    have h2 := hz1 k l hkl hns
    simp only [Pi.add_apply, Pi.smul_apply, add_re, smul_re, smul_eq_mul]
    rcases eq_or_lt_of_le ha with ha0 | ha0
    · subst ha0; have hb1 : b = 1 := by linarith
      subst hb1; simpa using h2
    · nlinarith
  · have hdc := regionCentre_diff τ j
    simp only [Pi.add_apply, Pi.smul_apply]
    rintro ⟨h1, h2⟩
    have hre : ((a • regionCentre τ j (τ j.castSucc) + b • z (τ j.castSucc)) -
        (a • regionCentre τ j (τ j.succ) + b • z (τ j.succ))).re =
        a * (regionCentre τ j (τ j.castSucc) - regionCentre τ j (τ j.succ)).re +
          b * (z (τ j.castSucc) - z (τ j.succ)).re := by
      simp only [sub_re, add_re, smul_re, smul_eq_mul]; ring
    have him : ((a • regionCentre τ j (τ j.castSucc) + b • z (τ j.castSucc)) -
        (a • regionCentre τ j (τ j.succ) + b • z (τ j.succ))).im =
        a * (regionCentre τ j (τ j.castSucc) - regionCentre τ j (τ j.succ)).im +
          b * (z (τ j.castSucc) - z (τ j.succ)).im := by
      simp only [sub_im, add_im, smul_im, smul_eq_mul]; ring
    rw [hre, hdc] at h1
    rw [him, hdc] at h2
    simp only [neg_re, I_re, neg_zero, mul_zero, zero_add, neg_im, I_im] at h1 h2
    rcases eq_or_lt_of_le hb with hb0 | hb0
    · subst hb0; have : a = 1 := by linarith
      subst this; linarith
    · have hr : (z (τ j.castSucc) - z (τ j.succ)).re = 0 := by
        rcases mul_eq_zero.1 h1 with h | h
        · exact absurd h hb0.ne'
        · exact h
      have hi : (z (τ j.castSucc) - z (τ j.succ)).im < 0 := by
        by_contra hc; push_neg at hc; exact hz2 ⟨hr, hc⟩
      nlinarith

instance (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) : SimplyConnectedSpace (region τ j) :=
  haveI := (starConvex_region τ j).contractibleSpace ⟨_, regionCentre_mem τ j⟩
  inferInstance

/-! ### Lexicographic and real-part orders -/



end KZHolonomy
