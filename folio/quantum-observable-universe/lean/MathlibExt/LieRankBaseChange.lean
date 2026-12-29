import Mathlib.Algebra.Lie.Rank
import Mathlib.Algebra.Lie.BaseChange

/-!
# The rank of a Lie algebra does not change under base change

For a Lie algebra `L` over a nontrivial commutative ring `R`, finite and free as an
`R`-module, and an `R`-algebra `A` with injective structure map, `rank A (A ⊗[R] L) =
rank R L` (`LieAlgebra.rank_baseChange`).

The proof is Mathlib's `LinearMap.polyCharpoly_baseChange`: the universal characteristic
polynomial of `ad` over `A` is the image of the one over `R` under `R → A`, and an injective
map of coefficients keeps the trailing degree.

Consequence: every `K`-form of a Lie algebra has the rank of its split form. A form `𝔤` of
`𝔰𝔩ₙ` over `K` (so `L ⊗ 𝔤 ≅ 𝔰𝔩ₙ(L)` for a field extension `L/K`) has rank `n − 1`.

Tier: proved.
-/

open Module TensorProduct

namespace LieAlgebra

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable (R A L : Type*) [CommRing R] [CommRing A] [Algebra R A]
  [LieRing L] [LieAlgebra R L] [Module.Free R L] [Module.Finite R L]

/-- `ad` over `A` is the base change of `ad` over `R`. -/
theorem ad_baseChange_eq :
    (LinearMap.tensorProduct R A L L ∘ₗ (ad R L).toLinearMap.baseChange A) =
      (ad A (A ⊗[R] L)).toLinearMap := by
  ext x y
  simp [LinearMap.tensorProduct, TensorProduct.AlgebraTensorModule.lift_apply,
    TensorProduct.liftAux_tmul]

omit [Module.Free R L] [Module.Finite R L] in
/-- An injective map of coefficients keeps the trailing degree. -/
theorem natTrailingDegree_map_of_injective {S T : Type*} [Semiring S] [Semiring T]
    {f : S →+* T} (hf : Function.Injective f) (p : Polynomial S) :
    (p.map f).natTrailingDegree = p.natTrailingDegree := by
  by_cases hp : p = 0
  · simp [hp]
  have hmp : p.map f ≠ 0 := by
    rwa [Ne, Polynomial.map_eq_zero_iff hf]
  rw [Polynomial.natTrailingDegree_eq_support_min' hp,
    Polynomial.natTrailingDegree_eq_support_min' hmp]
  simp only [Polynomial.support_map_of_injective p hf]

/-- **The rank of a Lie algebra is unchanged by an injective base change.** -/
theorem rank_baseChange [Nontrivial R] [Nontrivial A] (hinj : Function.Injective (algebraMap R A)) :
    rank A (A ⊗[R] L) = rank R L := by
  let b := Module.finBasis R L
  rw [rank_eq_natTrailingDegree (b := Algebra.TensorProduct.basis A b),
    rank_eq_natTrailingDegree (b := b), ← ad_baseChange_eq,
    LinearMap.polyCharpoly_baseChange]
  exact natTrailingDegree_map_of_injective (MvPolynomial.map_injective _ hinj) _

end LieAlgebra
