import QOU.Transcendental.MathlibExt.SingularLoops.PathBoundary

/-!
# SingularLoops: `mk_arc_eq`

* `arc`: the one-dimensional sphere given by a loop.
* `mk_arc_eq`

Archimedean step: T3 `mk_arc_eq`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

/-- The one-dimensional sphere given by a loop. -/
noncomputable def arc (γ : Path z z) : Sphere (singVertex z) 0 :=
  ⟨mkSing (γ.toContinuousMap.comp (coordI 0)), fun i => sing_ext fun t =>
    path_boundary γ _ i (push_δ_self i t)⟩

theorem mk_arc_eq {γ γ' : Path z z} (h : γ.Homotopic γ') : KanPi.mk (arc γ) = KanPi.mk (arc γ') := by
  obtain ⟨F⟩ := h
  refine mk_eq_of_homotopy ⟨fun w => F (w.1, coordI 0 w.2), F.continuous.comp
    (continuous_fst.prodMk ((coordI 0).continuous.comp continuous_snd))⟩ (fun t => F.apply_zero _)
    (fun t => F.apply_one _) fun s t i ht => ?_
  change F (s, coordI 0 t) = z
  rcases coordI_eq_of_boundary t i ht with h | h
  · rw [h]; exact F.source s
  · rw [h]; exact F.target s

end TopCat
