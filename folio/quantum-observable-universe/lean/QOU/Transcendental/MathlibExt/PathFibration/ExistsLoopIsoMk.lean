import QOU.Transcendental.MathlibExt.PathFibration.LoopIsoMk

/-!
# PathFibration: `exists_loopIso_mk`

* `exists_loopIso_mk`

Archimedean step: T3 `exists_loopIso_mk`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

theorem exists_loopIso_mk {n : ℕ} (s : Sphere (singVertex y) (n + 1)) :
    ∃ (l : Sphere (singVertex (constLoop (Y := Y) (y := y))) n)
      (z : (toSSet.obj (pathSpace Y y)) _⦋n + 2⦌), (toSSet.map (endpoint Y y)).app _ z = s.1 ∧
      (∀ i < n + 2, face i z = pt pathVertex (n + 1)) ∧
      face (n + 2) z = (toSSet.map (loopIncl Y y)).app _ l.1 := by
  obtain ⟨b, z, hz, h, h'⟩ := IsBoundary.exists (p := toSSet.map (endpoint Y y)) (x := pathVertex) s
  obtain ⟨l, hl⟩ := (loopToFibre_bijective (n + 1)).2 b.1
  refine ⟨⟨l, fun i => (loopToFibre_bijective n).1 ?_⟩, z, hz, h, h'.trans (congrArg _ hl).symm⟩
  rw [app_δ, hl, b.2]; rfl

end TopCat
