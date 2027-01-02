import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateForm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Envelope
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# The derivative of the growth rate: `hasStrictDerivAt_Lob`

A step of `RateDerivative.lean`.

Archimedean step: T3 hasStrictDerivAt_Lob
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem hasStrictDerivAt_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    HasStrictDerivAt Lob (-(log 2 + ls t)) t := by
  have h1 : ∀ᶠ s in 𝓝 t, HasDerivAt Lob (-log (2 * sin s)) s := by
    filter_upwards [Ioo_mem_nhds h0 hπ] with s hs
    exact QOU.Archimedean.BlochWignerPositive.hasDerivAt_Lob hs.1 hs.2
  have hs := sin_pos_of_pos_of_lt_pi h0 hπ
  have h2 : ContinuousAt (fun s => -log (2 * sin s)) t :=
    ((continuousAt_const.mul continuous_sin.continuousAt).log (mul_pos two_pos hs).ne').neg
  exact (hasStrictDerivAt_of_hasDerivAt_of_continuousAt h1 h2).congr_deriv (by
    rw [log_mul two_ne_zero hs.ne', ls])

end QOU.HyperbolicVolume.TruncatedTetrahedron
