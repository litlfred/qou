import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.EventuallyDeltaMoveCondsNhds
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 4 of 10: `eventually_exists_single_deltaMove`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_exists_single_deltaMove
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink


/-- **Every point in a neighbourhood of an interior edge point `c₀` defines a single elementary
`Move.delta` from `L`.** -/
theorem eventually_exists_single_deltaMove (L : PolygonalLink ℝ E) (m : Fin L.k) {c₀ : E}
    (hc₀ : c₀ ∈ openSegment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0)) :
    ∀ᶠ c in 𝓝 c₀, ∃ L' : PolygonalLink ℝ E,
      ∃ h : L'.k = L.k,
        (∀ i, L'.comp i = Function.update L.comp m ((L.comp m).subdivideLast c) (Fin.cast h i)) ∧
        Move L L' := by
  filter_upwards [L.eventually_deltaMove_conds_nhds m hc₀] with c ⟨hca, hcb, hseg, htri⟩
  exact ⟨L.deltaMove m c hca hcb hseg htri, rfl, fun _ => rfl,
    L.move_deltaMove m c hca hcb hseg htri⟩

/-! ### 2. General-position single-corner birth and death under all-vertex perturbation -/

/-- Increment the vertex count parameter `N` at component `m` by `1`. -/
def bumpCount {k : ℕ} (N : Fin k → ℕ) (m : Fin k) (i : Fin k) : ℕ :=
  if i = m then N m + 1 else N i

/-- Vertex configuration obtained by appending `c` at the end of component `m` of `W`. -/
def insertCornerConfig {k : ℕ} {N : Fin k → ℕ}
    (W : (i : Fin k) → Fin (N i + 3) → E) (m : Fin k) (c : E) (i : Fin k) :
    Fin (bumpCount N m i + 3) → E :=
  if h : i = m then
    fun j => Fin.snoc (α := fun _ => E) (W m) c (Fin.cast (by subst h; simp [bumpCount]) j)
  else
    fun j => W i (Fin.cast (by simp [bumpCount, h]) j)


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
