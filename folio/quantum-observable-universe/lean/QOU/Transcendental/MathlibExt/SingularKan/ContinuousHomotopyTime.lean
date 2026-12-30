import QOU.Transcendental.MathlibExt.SingularKan.OfSingEqOfPush

/-!
# SingularKan: `continuous_homotopy_time`

* `hornFilling_toSSet`: **The singular simplicial set fills horns.**
* `continuous_homotopy_time`: a homotopy, evaluated at a time that may be discontinuous where the
  homotopy is constant.

Archimedean step: T3 `continuous_homotopy_time`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

/-- **The singular simplicial set fills horns.** -/
instance hornFilling_toSSet (Y : TopCat.{u}) : HornFilling (toSSet.obj Y) where
  fill_zero k y := by
    obtain ⟨g, hg⟩ := exists_horn_filler k (fun _ => (ofSing y).hom)
      fun _ _ _ _ s t _ => congrArg (ofSing y) (Subsingleton.elim s t)
    exact ⟨mkSing g, fun i hi => sing_ext fun t => hg i hi t⟩
  fill n k y h := by
    obtain ⟨g, hg⟩ := exists_horn_filler k (fun i => (ofSing (y i)).hom) (ofSing_eq_of_push k y h)
    exact ⟨mkSing g, fun i hi => sing_ext fun t => hg i hi t⟩

/-- A homotopy, evaluated at a time that may be discontinuous where the homotopy is constant. -/
theorem continuous_homotopy_time {A B Y : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace Y] (F : C(I × B, Y)) {q : A → B} (hq : Continuous q) (φ : A → I)
    (h : ∀ a, ContinuousAt φ a ∨ ∀ t, F (t, q a) = F (φ a, q a)) :
    Continuous fun a => F (φ a, q a) := by
  refine continuous_iff_continuousAt.mpr fun a => ?_
  rcases h a with h | h
  · exact F.continuous.continuousAt.comp (h.prodMk hq.continuousAt)
  · let G : C(B, C(I, Y)) := (F.comp ⟨Prod.swap, continuous_swap⟩).curry
    refine tendsto_nhds.mpr fun U hU hUa => ?_
    have hO : IsOpen (setOf fun g : C(I, Y) => Set.MapsTo g Set.univ U) :=
      ContinuousMap.isOpen_setOf_mapsTo isCompact_univ hU
    refine Filter.mem_of_superset ((hO.preimage (G.continuous.comp hq)).mem_nhds ?_)
      fun b hb => hb (Set.mem_univ (φ b))
    intro t _
    change F (t, q a) ∈ U
    rw [h t]; exact hUa

end TopCat
