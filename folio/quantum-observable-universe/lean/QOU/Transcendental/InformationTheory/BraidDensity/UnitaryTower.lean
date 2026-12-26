import QOU.Transcendental.InformationTheory.BraidDensity.UnitaryTower.StarLast

/-!
# The path representation as a tower of C*-algebras

With real amplitudes the Temperley–Lieb generators on paths are self-adjoint for the inner product
in which the paths are an orthonormal basis, and the inclusion of one level in the next is a
homomorphism of C*-algebras.

Archimedean step: T3 `star_gen`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (D : Data ℂ V)

variable {D}

variable (hν : ∀ a, star (D.ν a) = D.ν a)

include hν

/-- All generators are self-adjoint. -/
theorem star_gen : ∀ (n : ℕ) (i : Fin n),
    star ((toAlg D (n + 1)).symm (gen n i)) = (toAlg D (n + 1)).symm (gen n i)
  | n + 1, i => by
    induction i using Fin.lastCases with
    | last => rw [gen_last, star_last hν]
    | cast i =>
      have e : (toAlg D (n + 1 + 1)).symm (ext _ (gen n i)) = extR _ ((toAlg D (n + 1)).symm (gen n i)) :=
        rfl
      rw [gen_castSucc, e, ← map_star, star_gen n i]

end QOU.PathTower
