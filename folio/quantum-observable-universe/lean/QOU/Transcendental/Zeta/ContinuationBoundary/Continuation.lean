import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit
import QOU.Transcendental.Zeta.ContinuationBoundary.SummableEulerMajorant
import QOU.Transcendental.Zeta.ContinuationBoundary.Summable
import QOU.Transcendental.Zeta.ContinuationBoundary.Differentiable

/-!
# `continuation`

One link of `QOU.Transcendental.Zeta.ContinuationBoundary`:
Where analysis enters the continuation of `ζ`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
  rw [← this]
  exact (I.summable s).of_norm.hasSum

end ContinuationInputs
end QOU.Transcendental.Zeta.ContinuationBoundary
