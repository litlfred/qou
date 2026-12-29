import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.EventuallyExistsSingleDeltaMove
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 5 of 10: `realizes_insertCornerConfig`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 realizes_insertCornerConfig
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink


/-- `insertCollinear` realizes `insertCornerConfig` at the degenerate corner `c₀`. -/
theorem realizes_insertCornerConfig {k : ℕ} {N : Fin k → ℕ}
    {W : (i : Fin k) → Fin (N i + 3) → E} {L : PolygonalLink ℝ E}
    (hL : Realizes W L) (m : Fin k) {c : E}
    (hc : c ∈ openSegment ℝ (W m (Fin.last (N m + 2))) (W m 0)) :
    ∃ L_hi : PolygonalLink ℝ E, Move L L_hi ∧ Realizes (insertCornerConfig W m c) L_hi := by
  obtain ⟨hk, hcomp⟩ := hL
  set m' : Fin L.k := Fin.cast hk m
  have hm_eq : L.comp m' = polyOf ℝ (W m) := hcomp m
  have hva : (L.comp m').v (Fin.last _) = W m (Fin.last (N m + 2)) := by
    cases h : L.comp m' with
    | mk n two_le v =>
      have hn : n = N m + 2 := by
        have := congrArg Polygon.n (h.symm.trans hm_eq)
        simpa [polyOf] using this
      subst hn
      have hv : v = W m := by
        have := h.symm.trans hm_eq
        simpa [polyOf] using this
      simp [hv]
  have hvb : (L.comp m').v 0 = W m 0 := by
    cases h : L.comp m' with
    | mk n two_le v =>
      have hn : n = N m + 2 := by
        have := congrArg Polygon.n (h.symm.trans hm_eq)
        simpa [polyOf] using this
      subst hn
      have hv : v = W m := by
        have := h.symm.trans hm_eq
        simpa [polyOf] using this
      simp [hv]
  have hc' : c ∈ openSegment ℝ ((L.comp m').v (Fin.last _)) ((L.comp m').v 0) := by
    rwa [hva, hvb]
  refine ⟨L.insertCollinear m' c hc', L.move_insertCollinear m' c hc', hk, fun i => ?_⟩
  change Function.update L.comp m' ((L.comp m').subdivideLast c) (Fin.cast hk i) =
    polyOf ℝ (insertCornerConfig W m c i)
  by_cases hi : i = m
  · subst hi
    rw [Function.update_self, hm_eq]
    refine Polygon.ext' (by simp [Polygon.subdivideLast, polyOf, bumpCount]) (fun j => ?_)
    simp [Polygon.subdivideLast, polyOf, insertCornerConfig]
    rfl
  · have hi' : Fin.cast hk i ≠ m' := fun he => hi (Fin.cast_injective hk he)
    rw [Function.update_of_ne hi', hcomp i]
    refine Polygon.ext' (by simp [polyOf, bumpCount, hi]) (fun j => ?_)
    simp [polyOf, insertCornerConfig, hi]
    rfl


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
