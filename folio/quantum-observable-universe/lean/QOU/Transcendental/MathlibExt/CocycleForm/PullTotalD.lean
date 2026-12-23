import QOU.Transcendental.MathlibExt.CocycleForm.PullConstTotal

/-!
# The form of a cocycle, and its growth, step 11 of 13: `pull_totalD`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.Cutoff.pull_totalD`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))

omit [Group Γ] [CompleteSpace F] in
/-- The exterior derivative keeps the invariance under a map. -/
theorem pull_totalD {z : E → E} (hz : ContDiffOn ℝ ∞ z U) (hzU : MapsTo z U U)
    (t : TotalForms F U) (ht : ∀ n, pull z hz hzU (t n) = t n) (n : ℕ) :
    pull z hz hzU (totalD t n) = totalD t n :=
  match n with
  | 0 => map_zero _
  | n + 1 => (d_pull hz hzU (t n)).symm.trans (congrArg d (ht n))

end Cutoff

end MathlibExt.SmoothForms
