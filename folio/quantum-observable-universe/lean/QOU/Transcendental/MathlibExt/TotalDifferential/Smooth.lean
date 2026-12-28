import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Solutions of a smooth total differential equation are smooth

The overview is in `QOU.Transcendental.MathlibExt.TotalDifferential`.

Archimedean step: T3 `MathlibExt.TotalDifferential.contDiffAt_solution`
-/

namespace MathlibExt.TotalDifferential

open Filter Topology
open scoped ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **Solutions of a smooth total differential equation are smooth.** -/
theorem contDiffAt_solution {A : E × F → E →L[ℝ] F} {u : E → F} {a : E}
    (hA : ContDiffAt ℝ ∞ A (a, u a)) (hu : ∀ᶠ t in 𝓝 a, HasFDerivAt u (A (t, u t)) t) :
    ContDiffAt ℝ ∞ u a := by
  refine contDiffAt_infty.mpr fun n => ?_
  induction n with
  | zero =>
    obtain ⟨s, hs, h⟩ := hu.exists_mem
    exact contDiffAt_zero.mpr ⟨s, hs, fun t ht => (h t ht).continuousAt.continuousWithinAt⟩
  | succ n ih =>
    obtain ⟨s, hs, h⟩ := hu.exists_mem
    exact contDiffAt_succ_iff_hasFDerivAt.mpr ⟨fun t => A (t, u t), ⟨s, hs, h⟩,
      ContDiffAt.comp a (hA.of_le (by exact_mod_cast le_top)) (contDiffAt_id.prodMk ih)⟩

end MathlibExt.TotalDifferential
