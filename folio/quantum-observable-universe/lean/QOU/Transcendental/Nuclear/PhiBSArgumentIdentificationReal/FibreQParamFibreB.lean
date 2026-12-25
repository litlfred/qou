import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.FibreBSq
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 3 of 10: `fibreQParam_fibreB`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fibreQParam_fibreB
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **The fibre modular parameter at the substrate is the pure phase `e^{i · ln q₀ / 2}`.** -/
theorem fibreQParam_fibreB {q₀ : ℝ} (h : 1 ≤ q₀) :
    fibreQParam (fibreB q₀)
      = Complex.exp (Complex.ofReal (Real.log q₀ / 2) * Complex.I) := by
  unfold fibreQParam
  rw [fibreB_sq h]
  have hπ : Real.pi * (Real.log q₀ / (2 * Real.pi)) = Real.log q₀ / 2 := by
    field_simp
  rw [hπ]

/-- **Faddeev `Φ_b` phase readout (`§3b` primary class, zero instances):**
parametrizes the structural argument map `zArg` realizing `phase (fibreB q₀) (zArg q₀) = S q₀`
together with continuity of `S` on `(1, ∞)`. -/
class SArgumentIdentification (zArg S : ℝ → ℝ) : Prop where
  /-- Continuity of `S` on `q₀ > 1`. -/
  S_continuousOn : ContinuousOn S (Set.Ioi 1)
  /-- Faddeev `Φ_b` phase at `zArg q₀` reproduces `S q₀`. -/
  readout : ∀ q₀ : ℝ, 1 < q₀ → phase (fibreB q₀) (zArg q₀) = S q₀

end QOU.QBeta.PhiBSArgumentIdentification
