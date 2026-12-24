import QOU.MathlibExt.PathGeneration.HomotopicOfMap

/-!
# PathGeneration: `square`

* `square`: the four sides of a square.

Archimedean step: T3 `square`
-/

open unitInterval Topology

universe u

variable {X : Type u} [TopologicalSpace X]

namespace PathClosed

variable {P : ∀ x y : X, Path x y → Prop}

/-- The four sides of a square. -/
theorem square (hP : PathClosed P) (G : C(I × I, X)) {x x' : X} (γ : Path x x')
    (hγ : ∀ t, G (0, t) = γ t)
    (ha : P _ _ (((seg 0 1).prod (Path.refl 0)).map G.continuous))
    (hb : P _ _ (((Path.refl 1).prod (seg 0 1)).map G.continuous))
    (hc : P _ _ (((seg 1 0).prod (Path.refl 1)).map G.continuous)) : P x x' γ := by
  have h := hP.homotopic (Path.homotopic_of_map G _ ((Path.refl 0).prod (seg 0 1)))
    (by rw [Path.map_trans, Path.map_trans]; exact hP.trans (hP.trans ha hb) hc)
  refine congr (fun t => ?_) h
  rw [← hγ]
  change G (0, seg 0 1 t) = _
  rw [seg_zero_one]

end PathClosed
