import QOU.Transcendental.StieltjesCompactDeterminacy.AeMemIccOfHasStieltjesMoments
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 7 of 10: `stieltjesDeterminate_of_moment_bound`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 stieltjesDeterminate_of_moment_bound
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- **Main theorem (compact-support determinacy).** A moment sequence
with geometric growth `M k ≤ C · R^k` (some `C`, some `R ≥ 0`) is
Stieltjes-determinate: at most one probability measure on `[0, ∞)` has
these moments. -/
theorem stieltjesDeterminate_of_moment_bound {M : ℕ → ℝ} {C R : ℝ}
    (hR : 0 ≤ R) (hM : ∀ k, M k ≤ C * R ^ k) : StieltjesDeterminate M := by
  intro μ ν _ _ hμ hν
  have sμ := ae_mem_Icc_of_hasStieltjesMoments hμ
    (measure_Ioi_eq_zero_of_moment_bound hμ hR hM)
  have sν := ae_mem_Icc_of_hasStieltjesMoments hν
    (measure_Ioi_eq_zero_of_moment_bound hν hR hM)
  exact eq_of_ae_mem_Icc_of_moments_eq sμ sν (fun k => (hμ.2 k).1)
    (fun k => (hν.2 k).1) (fun k => by rw [(hμ.2 k).2, (hν.2 k).2])
end QOU.MathlibExt.StieltjesCompactDeterminacy
