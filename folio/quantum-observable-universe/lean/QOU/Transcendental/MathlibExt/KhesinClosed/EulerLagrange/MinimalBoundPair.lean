import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.MinimalMeasPair

/-!
# Curves of smallest energy satisfy the geodesic equation: `Minimal.bound_pair`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 Minimal.bound_pair
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

lemma Minimal.bound_pair (h : Minimal g a b S w w') :
    ∃ B, ∀ᵐ t ∂volume.restrict (Ioc a b), ‖(w t, w' t)‖ ≤ B := by
  obtain ⟨B, hB⟩ := h.bound
  obtain ⟨D, hD⟩ := isCompact_Icc.exists_bound_of_continuousOn h.cont
  refine ⟨max D B, (ae_restrict_iff' measurableSet_Ioc).2 ?_⟩
  filter_upwards [hB] with t h1 ht
  exact max_le_max (hD t (Ioc_subset_Icc_self ht)) (h1 ht)

end momentum

end general

end MathlibExt.KhesinClosed
