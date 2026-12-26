import QOU.Transcendental.MathlibExt.PathGeneration.PathClosedAll

/-!
# PathGeneration: `Path.homotopic_of_map`

* `Path.homotopic_of_map`: two paths in the image of a simply connected space with the same ends
  upstairs are homotopic.
* `congr`
-/

open unitInterval Topology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Two paths in the image of a simply connected space with the same ends upstairs are homotopic. -/
theorem Path.homotopic_of_map {Y : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y]
    (f : C(Y, X)) {a b : Y} (γ γ' : Path a b) :
    (γ.map f.continuous).Homotopic (γ'.map f.continuous) :=
  (SimplyConnectedSpace.paths_homotopic γ γ').map f

namespace PathClosed

variable {P : ∀ x y : X, Path x y → Prop}

theorem congr {x y x' y' : X} {γ : Path x y} {γ' : Path x' y'} (h : ∀ t, γ t = γ' t)
    (hγ : P x y γ) : P x' y' γ' := by
  obtain rfl : x = x' := by rw [← γ.source, ← γ'.source, h]
  obtain rfl : y = y' := by rw [← γ.target, ← γ'.target, h]
  obtain rfl : γ = γ' := Path.ext (funext h)
  exact hγ

end PathClosed
