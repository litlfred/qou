import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral.DerivCutEqZero

/-!
# Cutoffs near the wall of a half space: `integrableOn_cut`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `integrableOn_cut`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma integrableOn_cut {U K : Set V3} (hK : IsCompact K) {c : ℝ → ℝ}
    (hc : Continuous c) {P : V3 → ℝ} (hP : ContinuousOn P K) (hP0 : ∀ u ∉ K, P u = 0) :
    IntegrableOn (fun u => c (u 0) * P u) U := by
  have h2 : Continuous fun u : V3 => u 0 := by fun_prop
  have h1 : IntegrableOn (fun u : V3 => c (u 0) * P u) K :=
    ((hc.comp h2).continuousOn.mul hP).integrableOn_compact hK
  exact ((integrableOn_iff_integrable_of_support_subset fun u hu => by
    by_contra h
    exact hu (by simp [hP0 u h])).1 h1).integrableOn

end MathlibExt.HelicityManifold
