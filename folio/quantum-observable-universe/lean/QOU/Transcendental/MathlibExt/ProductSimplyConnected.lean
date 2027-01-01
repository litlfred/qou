import QOU.Transcendental.MathlibExt.HomeomorphSimplyConnected
import Mathlib.Topology.Homotopy.Product

/-!
# Products of simply connected spaces are simply connected

Archimedean step: T3 `simplyConnectedSpace_prod`
-/

/-- **A product of two simply connected spaces is simply connected**, and so is each space
homeomorphic to it. -/
theorem simplyConnectedSpace_prod {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (e : X × Y ≃ₜ Z)
    (hX : SimplyConnectedSpace X) (hY : SimplyConnectedSpace Y) :
    SimplyConnectedSpace Z := by
  refine simplyConnectedSpace_of_homeomorph e ?_
  refine simply_connected_iff_paths_homotopic'.mpr ⟨⟨inferInstance, fun a b =>
    ⟨(PathConnectedSpace.somePath a.1 b.1).prod (PathConnectedSpace.somePath a.2 b.2)⟩⟩,
    fun {x y} p q => ?_⟩
  have k (p : Path x y) : (p.map continuous_fst).prod (p.map continuous_snd) = p :=
    Path.ext (funext fun _ => rfl)
  obtain ⟨F⟩ := hX.paths_homotopic (p.map continuous_fst) (q.map continuous_fst)
  obtain ⟨G⟩ := hY.paths_homotopic (p.map continuous_snd) (q.map continuous_snd)
  rw [← k p, ← k q]
  exact ⟨Path.Homotopic.prodHomotopy F G⟩
