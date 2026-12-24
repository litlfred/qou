import QOU.Transcendental.MathlibExt.ConeProdGrowth.PullConeProd

/-!
# The growth of products of cone operators, step 2 of 3: `norm_iteratedFDeriv_coneOp_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeProdGrowth`.

Archimedean step: T3 `SmoothForms.norm_iteratedFDeriv_coneOp_le`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff Topology

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

omit [CompleteSpace F] in
/-- The growth of the cone operator on smooth forms. -/
theorem norm_iteratedFDeriv_coneOp_le {n : ℕ} (hU : Convex ℝ (U : Set E)) {K : Set E}
    (hKU : K ⊆ U) (hK : Convex ℝ K) {p : U} (hp : (p : E) ∈ K) {R M : ℝ} (hR : 1 ≤ R)
    (hKR : ∀ y ∈ K, ‖y - p‖ ≤ R) {j : ℕ} {η : smoothForms F U (n + 1)}
    (hM : ∀ i ≤ j, ∀ y ∈ K, ‖iteratedFDeriv ℝ i η.1 y‖ ≤ M) {y : E} (hy : y ∈ K) :
    ‖iteratedFDeriv ℝ j (coneOp hU p η).1 y‖ ≤ 2 ^ j * j.factorial * M * R := by
  have he : (coneOp hU p η).1 =ᶠ[𝓝 y] cone (p : E) η.1 :=
    Filter.eventually_of_mem (U.isOpen.mem_nhds (hKU hy)) fun z hz => coneOp_apply hU p η hz
  have h := norm_iteratedFDeriv_cone_le U.isOpen (hU.starConvex p.2) η.2.1 hKU
    (hK.starConvex hp) hR hKR hM hy
  rwa [← (he.iteratedFDeriv ℝ j).eq_of_nhds] at h

end MathlibExt.SmoothForms
