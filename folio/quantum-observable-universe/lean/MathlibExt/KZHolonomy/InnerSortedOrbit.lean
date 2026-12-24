import MathlibExt.KZHolonomy.InnerPerm
import Mathlib.Data.Fin.Tuple.Sort

/-!
# A colouring sorted in every block is the only sorted one in its orbit

Points `Fin m × Fin bl` in `m` blocks; the in-block permutations `innerPerm τ` permute each block.
If a colouring `x` is monotone on every block and so is `x ∘ innerPerm τ`, they are equal: on each
block both are the sorted rearrangement of the same tuple (`Tuple.unique_monotone`). So the
colourings sorted in every block lie in distinct orbits of the in-block permutations, which is
the hypothesis of `MathlibExt.PermSymm.card_le_finrank_range_symm`.
-/

namespace KZHolonomy.General

variable {m bl : ℕ} {α : Type*} [PartialOrder α]

/-- **Sorted colourings in one orbit are equal.** -/
theorem comp_innerPerm_eq_of_monotone {x : Fin m × Fin bl → α}
    (τ : Fin m → Equiv.Perm (Fin bl)) (hx : ∀ a, Monotone fun i => x (a, i))
    (hy : ∀ a, Monotone fun i => x (innerPerm τ (a, i))) : x ∘ innerPerm τ = x := by
  funext ⟨a, i⟩
  have h := Tuple.unique_monotone (f := fun i => x (a, i)) (σ := τ a) (τ := 1)
    (by simpa [Function.comp_def] using hy a) (by simpa [Function.comp_def] using hx a)
  simpa [Function.comp_def] using congrFun h i

end KZHolonomy.General
