import QOU.Transcendental.MassTheory.MobiusMutualChannel.LkBoundIffNonnegOfLkZero
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 16 of 25: `innerPairEnergy_separatedLink_small`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 innerPairEnergy_separatedLink_small
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

/-- **Every sufficiently small positive value is realised.** -/
theorem innerPairEnergy_separatedLink_small (m : M) {ε : ℝ} (hε : 0 < ε) (s : ℝ) :
    ∃ R : ℝ, (separatedLink m R).innerPairEnergy 0 1 s ≤ ε := by
  /- The pair energy of `separatedLink` is at most `1 / (1 + |R|)²` — §3's own
      `innerPairEnergy_le`, with the constant integrand discharging its
      measurability hypothesis. -/
  have innerPairEnergy_separatedLink_le (m : M) (R s : ℝ) :
      (separatedLink m R).innerPairEnergy 0 1 s ≤ 1 / (1 + |R|) ^ 2 := by
    have separatedLink_hasUniformSeparation (m : M) (R : ℝ) :
        LinkEmbedding.HasUniformSeparation (separatedLink m R) (1 + |R|) := by
      refine ⟨by positivity, ?_⟩
      intro i j hij s t
      show (1 + |R|) ≤ (if i = j then 0 else 1 + |R|)
      rw [if_neg hij]
    have hconst : (fun t => (separatedLink m R).mutualIntegrand 0 1 s t)
        = fun _ : ℝ => 1 / (1 + |R|) ^ 2 := by
      funext t
      show 1 / ((separatedLink m R).sep 0 s 1 t) ^ 2 = 1 / (1 + |R|) ^ 2
      rw [show (separatedLink m R).sep 0 s 1 t
          = (if (0 : Fin 2) = 1 then 0 else 1 + |R|) from rfl,
        if_neg (by decide : ¬ (0 : Fin 2) = 1)]
    exact LinkEmbedding.innerPairEnergy_le _ (separatedLink_hasUniformSeparation m R)
      (by decide) s (by rw [hconst]; exact measurable_const)
  refine ⟨1 / ε, le_trans (innerPairEnergy_separatedLink_le m (1 / ε) s) ?_⟩
  rw [abs_of_pos (by positivity : (0:ℝ) < 1 / ε)]
  rw [div_le_iff₀ (by positivity)]
  have hexp : ε * (1 + 1 / ε) ^ 2 = ε + 2 + 1 / ε := by
    field_simp; ring
  rw [hexp]
  have : (0:ℝ) < 1 / ε := by positivity
  linarith

end MobiusMutualChannel

end QOU
