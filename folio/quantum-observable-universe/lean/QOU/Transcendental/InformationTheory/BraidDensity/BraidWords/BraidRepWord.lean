import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords.ExistsShortGateWords

/-!
# braidRep word

A word in the gates is the operator of the braid with the same word.

One step of `BraidWords.lean`.

Archimedean step: T3 `braidRep_word`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section General

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- A word in the gates is the operator of the braid with the same word. -/
theorem braidRep_word (hB : (B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 = -(B.a * B.b)) (n : ℕ)
    (l : List (Fin n × Bool)) :
    braidRep B hB n (wordProd σ l) = wordProd (gate B n) l := by
  rw [wordProd, wordProd, map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left fun p _ => ?_
  rcases p with ⟨i, _ | _⟩
  · show braidRep B hB n (σ i)⁻¹ = (gate B n i)⁻¹
    rw [map_inv, braidRep_σ]
  · exact braidRep_σ B hB n i

end General

end QOU.PathTower
