import MathlibExt.FormalIntertwine

/-!
# Power series of operators act on the space over the power series

* **`expandHom`**: a power series with coefficients in `End(R^ι)` acts on `(R⟦h⟧)^ι`, and products go to products.
* **`expand_commute`**: if all coefficients of two series commute, then the two operators commute.

*Proof.* Compare entries. The coefficients of a product are the Cauchy sums on both sides. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace GenericSolution

open PowerSeries

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- A power series of operators acts on the space over the power series. -/
noncomputable def expandHom : (Module.End R (ι → R))⟦X⟧ →* Module.End R⟦X⟧ (ι → R⟦X⟧) where
  toFun f := expand fun n => coeff n f
  map_one' := ext_ent fun a b => PowerSeries.ext fun n => by
    rw [ent_expand, coeff_mk, coeff_one]
    by_cases hn : n = 0 <;> by_cases hab : b = a <;> simp [ent, hn, hab, coeff_one]
  map_mul' f g := by
    rw [expand_mul]
    exact congrArg expand (funext fun n => coeff_mul n f g)

theorem expand_commute {c d : ℕ → Module.End R (ι → R)} (h : ∀ i j, Commute (c i) (d j)) : Commute (expand c) (expand d) := by
  change _ * _ = _ * _
  rw [expand_mul, expand_mul]
  refine congrArg expand (funext fun n => ?_)
  rw [← Finset.Nat.sum_antidiagonal_swap]
  exact Finset.sum_congr rfl fun p _ => (h _ _).eq

end GenericSolution
