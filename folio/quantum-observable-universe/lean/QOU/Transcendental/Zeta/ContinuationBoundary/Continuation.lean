import QOU.Transcendental.Zeta.ContinuationBoundary.Differentiable
import QOU.Transcendental.Zeta.ContinuationBoundary
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit

/-!
# `ContinuationBoundary`, step 4 of 7: `continuation`

Split from `QOU.Transcendental.Zeta.ContinuationBoundary` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ContinuationBoundary.lean`, which holds step 1.

Archimedean step: T1 continuation
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set
namespace ContinuationInputs
variable (I : ContinuationInputs)
include I

/-- **The continuation of `(1 − 2^{1−s}) ζ(s)` to every `s ≠ 1`**, from (H1)–(H5) plus
algebra. -/
theorem continuation {s : ℂ} (hs : s ≠ 1) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) := by
  have hU : IsPreconnected ({1}ᶜ : Set ℂ) :=
    (isConnected_compl_singleton_of_one_lt_rank (by simp) _).isPreconnected
  have hg : DifferentiableOn ℂ (fun s => (1 - 2 ^ (1 - s)) * riemannZeta s) {1}ᶜ :=
    fun z hz => (((differentiableAt_const _).sub ((differentiableAt_const _).sub
      differentiableAt_id |>.const_cpow (Or.inl two_ne_zero))).mul
      (I.zeta_holo hz)).differentiableWithinAt
  have hev : hasse =ᶠ[nhds (2 : ℂ)] fun s => (1 - 2 ^ (1 - s)) * riemannZeta s := by
    have : {s : ℂ | 1 < s.re} ∈ nhds (2 : ℂ) :=
      (isOpen_lt continuous_const Complex.continuous_re).mem_nhds (by norm_num)
    filter_upwards [this] with z hz using (I.dirichlet hz).tsum_eq
  have := I.identity _ _ _ _ isOpen_compl_singleton hU (by norm_num)
    I.differentiable.differentiableOn hg hev hs
  beta_reduce at this
  rw [← this]
  exact (I.summable s).of_norm.hasSum

end ContinuationInputs
end QOU.Transcendental.Zeta.ContinuationBoundary
