import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.Corners

/-!
# The closed commutator subgroups of the braid image form a closed tower

Let `a` and `b` be complex numbers of absolute value one with `b ≠ ± a`. The braid generator acts on
level `n + 1` of the path tower as `a + (b - a) p`, where `p` is the projection proportional to the
Temperley–Lieb generator. Let `Cl n` be the closure of the commutator subgroup of the group that
these unitaries generate. The complex spans of its tangent directions form a closed tower in the
sense of `PathTower.Closed` (`closed_tower`).

The commutator subgroup is used in place of the group itself because its elements have determinant
one in every block.

Archimedean step: T3 `closed_tower`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-- **The tangent directions of the closed commutator subgroups form a closed tower.** -/
theorem closed_tower : Closed (tanSpan B) where
  lie := fun {n X Y} hX hY => by
    rw [mem_tanSpan] at *
    rw [map_sub, map_mul, map_mul]
    exact Submodule.lie_mem_span_real (fun _ hX _ hY => IsTangent.lie hX hY) hX hY
  ext := ext_mem_tanSpan B
  left := fun {n X} hX => by
    have := (corners B (Fin.last n) hX).1
    rwa [gen_last] at this
  right := fun {n X} hX => by
    have := (corners B (Fin.last n) hX).2
    rwa [gen_last] at this

end QOU.PathTower
