import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.ContinuousHybrid
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 11 of 11: `eventually_reaches_polyOf`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_reaches_polyOf
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}

namespace PolygonalLink


section Hybrid

variable {X : Type*} [TopologicalSpace X] {x₀ : X}


/-- **Moving all vertices of one component a little is a Δ-equivalence.** Let the vertices
`V x` of a component depend continuously on `x`, simple at `x₀`, and let the rest of the link
be the union of segments `[s j x, t j x]`, continuous in `x` and clear of the component at
`x₀`. For `x` near `x₀`, any link whose component `m` is `polyOf (V x₀)` and whose rest is
`⋃ j, [s j x, t j x]` reaches the component `polyOf (V x)`. -/
theorem eventually_reaches_polyOf {V : X → Fin (N + 3) → E} (hV : Continuous V)
    (hP : (polyOf (V x₀)).IsSimple)
    {J : Type*} [Finite J] {s t : J → X → E} (hs : ∀ j, Continuous (s j))
    (ht : ∀ j, Continuous (t j))
    (hR : ∀ j, Disjoint (segment ℝ (s j x₀) (t j x₀)) (polyOf (V x₀)).carrier) :
    ∀ᶠ x in 𝓝 x₀, ∀ (L : PolygonalLink ℝ E) (m : Fin L.k), L.comp m = polyOf (V x₀) →
      L.rest m = (⋃ j, segment ℝ (s j x) (t j x)) → L.Reaches m (polyOf (V x)) := by
  -- one application of `eventually_moveConds` per vertex
  have step : ∀ k : Fin (N + 3), ∃ r : ℝ, ∀ᶠ x in 𝓝 x₀,
      MoveConds (coreSet (rotFn (hybrid V x₀ k.val x) (k + 1)) ∪ ⋃ j, segment ℝ (s j x) (t j x))
        (rotFn (hybrid V x₀ k.val x) (k + 1) (iA N)) (rotFn (hybrid V x₀ k.val x) (k + 1) 0)
        (rotFn (hybrid V x₀ k.val x) (k + 1) (Fin.last (N + 2))) (V x k)
        (ratioPt r (rotFn (hybrid V x₀ k.val x) (k + 1) (Fin.last (N + 2)))
          (rotFn (hybrid V x₀ k.val x) (k + 1) 0))
        (ratioPt r (rotFn (hybrid V x₀ k.val x) (k + 1) (Fin.last (N + 2)))
          (rotFn (hybrid V x₀ k.val x) (k + 1) (iA N))) := by
    intro k
    have hG : Continuous fun x => rotFn (hybrid V x₀ k.val x) (k + 1) :=
      continuous_pi fun i => (continuous_apply _).comp (continuous_hybrid hV k.val)
    have hG0 : rotFn (hybrid V x₀ k.val x₀) (k + 1) = rotFn (V x₀) (k + 1) := by
      rw [hybrid_base]
    obtain ⟨r, -, -, hr⟩ := eventually_moveConds (x₀ := x₀) hG
      (by rw [hG0]; exact isSimple_polyOf_rotFn hP _)
      ((continuous_apply k).comp hV)
      (by
        rw [hG0]; show V x₀ k = V x₀ (Fin.last (N + 2) + (k + 1))
        rw [last_eq_neg_one']; congr 1; abel)
      hs ht (by rw [hG0, carrier_polyOf_rotFn]; exact hR)
    exact ⟨r, hr⟩
  choose r hr using step
  filter_upwards [Filter.eventually_all.mpr hr] with x hx
  -- induction over the number of vertices already moved
  have key : ∀ k, k ≤ N + 3 → ∀ (L : PolygonalLink ℝ E) (m : Fin L.k),
      L.comp m = polyOf (V x₀) → L.rest m = (⋃ j, segment ℝ (s j x) (t j x)) →
      L.Reaches m (polyOf (hybrid V x₀ k x)) := by
    intro k
    induction k with
    | zero =>
      intro _ L m hm _
      rw [hybrid_zero, ← hm]; exact Reaches.refl L m
    | succ k ih =>
      intro hk L m hm hrest
      refine (ih (by omega) L m hm hrest).trans' fun L1 m1 h1 r1 => ?_
      have e := hybrid_succ V (x₀ := x₀) x ⟨k, by omega⟩
      simp only at e
      rw [e]
      exact reaches_moveAt L1 m1 _ h1 ⟨k, by omega⟩ (by rw [r1, hrest]; exact hx ⟨k, by omega⟩)
  intro L m hm hrest
  have := key (N + 3) le_rfl L m hm hrest
  rwa [hybrid_full] at this


end Hybrid
end PolygonalLink
end QOU.MathlibExt.PL
