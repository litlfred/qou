import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.GenPathDiff
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 6 of 13: `neg_eArc_not_mem_slit`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 neg_eArc_not_mem_slit
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma neg_eArc_not_mem_slit {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : -eArc t ∉ slit := by
  rintro ⟨h1, h2⟩
  rw [neg_re, eArc_re] at h1
  rw [neg_im, eArc_im] at h2
  have hsin : 0 ≤ Real.sin (Real.pi * t) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by nlinarith [Real.pi_pos, ht.1])
      (by nlinarith [Real.pi_pos, ht.2])
  have h3 := Real.sin_sq_add_cos_sq (Real.pi * t)
  have hs0 : Real.sin (Real.pi * t) = 0 := by linarith
  have hc0 : Real.cos (Real.pi * t) = 0 := by linarith
  rw [hs0, hc0] at h3; norm_num at h3


end KZHolonomy
