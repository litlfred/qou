import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral.ExistsDerivCutLe

/-!
# Cutoffs near the wall of a half space: `deriv_cut_eq_zero`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `deriv_cut_eq_zero`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma deriv_cut_eq_zero {n : ℕ} {t : ℝ} (h : 2 / (n + 1) < t) : deriv (cut n) t = 0 := by
  have h1 : cut n =ᶠ[𝓝 t] fun _ => 1 := by
    refine (eventually_gt_nhds h).mono fun s hs => Real.smoothTransition.one_of_one_le ?_
    have h3 : 2 / ((n : ℝ) + 1) ≤ s := hs.le
    rw [div_le_iff₀ (by positivity)] at h3
    linarith
  rw [h1.deriv_eq, deriv_const]

end MathlibExt.HelicityManifold
