import Mathlib.Algebra.Lie.CartanExists
import Mathlib.Algebra.Lie.Weights.Killing

/-!
# Regular Engel subalgebras are abelian Cartan subalgebras

Over a field `K` with `dim L ≤ #K`:

* `isCartanSubalgebra_engel_of_isRegular`: the Engel subalgebra of a regular element is a Cartan
  subalgebra, of dimension `rank L`. Mathlib proves this inside
  `LieAlgebra.exists_isCartanSubalgebra_engel_of_finrank_le_card`; here it is stated for every
  regular element.
* `isLieAbelian_engel_of_isRegular`: if the Killing form of `L` is non-degenerate
  (`LieAlgebra.IsKilling`), that Cartan subalgebra is abelian (Mathlib's
  `IsKilling.instIsLieAbelianOfIsCartanSubalgebra`).
* `exists_abelian_cartan`: an abelian Cartan subalgebra of dimension `rank L` exists.

This is the Lie-algebra half of "a maximal torus has dimension `rank L`". In characteristic zero
a semisimple Lie algebra has non-degenerate Killing form (Cartan's criterion), which Mathlib does
not have; so the hypothesis here is `IsKilling`, not `IsSemisimple`.

Tier: proved.
-/

open Module LieAlgebra LieSubalgebra Cardinal

namespace LieAlgebra

variable (K : Type*) {L : Type*} [Field K] [LieRing L] [LieAlgebra K L] [FiniteDimensional K L]

/-- **The Engel subalgebra of a regular element is a Cartan subalgebra.** -/
theorem isCartanSubalgebra_engel_of_isRegular (h : finrank K L ≤ #K) {x : L}
    (hx : IsRegular K x) : IsCartanSubalgebra (engel K x) := by
  refine ⟨?_, normalizer_engel _ _⟩
  apply isNilpotent_of_forall_le_engel
  intro y hy
  set Ex : {engel K z | z ∈ engel K x} := ⟨engel K x, x, self_mem_engel _ _, rfl⟩
  suffices IsBot Ex from @this ⟨engel K y, y, hy, rfl⟩
  apply engel_isBot_of_isMin h (engel K x) Ex le_rfl
  rintro ⟨_, y, hy, rfl⟩ hyx
  suffices finrank K (engel K x) ≤ finrank K (engel K y) by
    suffices engel K y = engel K x from this.ge
    apply LieSubalgebra.toSubmodule_injective
    exact Submodule.eq_of_le_of_finrank_le hyx this
  rw [(isRegular_iff_finrank_engel_eq_rank K x).mp hx]
  apply rank_le_finrank_engel

/-- **With non-degenerate Killing form, the Engel subalgebra of a regular element is
abelian.** -/
theorem isLieAbelian_engel_of_isRegular [IsKilling K L] (h : finrank K L ≤ #K) {x : L}
    (hx : IsRegular K x) : IsLieAbelian (engel K x) := by
  haveI := isCartanSubalgebra_engel_of_isRegular K h hx
  infer_instance

/-- **An abelian Cartan subalgebra of dimension `rank L`** (infinite field, non-degenerate
Killing form). -/
theorem exists_abelian_cartan [Infinite K] [IsKilling K L] :
    ∃ H : LieSubalgebra K L, H.IsCartanSubalgebra ∧ IsLieAbelian H ∧ finrank K H = rank K L := by
  have h : finrank K L ≤ #K :=
    (Cardinal.natCast_lt_aleph0).le.trans <| Cardinal.infinite_iff.mp ‹Infinite K›
  obtain ⟨x, hx⟩ := exists_isRegular K L
  exact ⟨engel K x, isCartanSubalgebra_engel_of_isRegular K h hx,
    isLieAbelian_engel_of_isRegular K h hx, (isRegular_iff_finrank_engel_eq_rank K x).mp hx⟩

end LieAlgebra
