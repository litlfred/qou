import MathlibExt.QuantumSL2.NonPlanar
import MathlibExt.QuantumSL2.StrandTower

/-!
# The conditions for planar strands cannot be weakened

LaTeX label: `prop:planar-bounds-sharp`
-/

set_option autoImplicit false

open CategoryTheory MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

universe u

/-- **The conditions for planar strands cannot be weakened.** Let `V` be a module over a nonzero commutative ring `R` with a basis
`b` of two elements. Let `N ≥ 1`, let `1 + q² + ⋯ + q²ᴺ = 0`, and let `q²ⁱ - 1` not be a zero divisor for `1 ≤ i ≤ N`.

1. There is a linear map on the tensor power with `2N + 1` factors `V` that commutes with the torus, the raising and the lowering
   operator and is not planar.
2. If `qᴺ⁺¹ = 1`, there is a nonzero linear map from `N` to `2N + 1` factors `V` that commutes with the three operators. -/
theorem planar_bounds_sharp {R : Type u} [CommRing R] [Nontrivial R] (V : ModuleCat.{u} R) (b : Module.Basis (Fin 2) R V) (q : Rˣ)
    {N : ℕ} (h1 : 1 ≤ N) (hN : ∑ i ∈ Finset.range (N + 1), ((q : R) ^ 2) ^ i = 0)
    (hq : ∀ i : ℕ, 1 ≤ i → i ≤ N → (q : R) ^ (2 * i) - 1 ∈ nonZeroDivisors R) :
    (∃ f : strands V (2 * N + 1) ⟶ strands V (2 * N + 1),
      (strandTower b).Equivariant q f.hom ∧ ¬ (strandTower b).Planar q f.hom) ∧
    ((q : R) ^ (N + 1) = 1 → ∃ f : strands V N ⟶ strands V (2 * N + 1), (strandTower b).Equivariant q f.hom ∧ f ≠ 0) := by
  refine ⟨?_, fun h => ?_⟩
  · obtain ⟨f, hf, h2⟩ := (strandTower b).exists_equivariant_not_planar h1 hN hq
    exact ⟨ModuleCat.ofHom f, hf, h2⟩
  · obtain ⟨f, hf, h2⟩ := (strandTower b).exists_equivariant_ne_zero h1 hN hq h
    exact ⟨ModuleCat.ofHom f, hf, fun h3 => h2 (congrArg ModuleCat.Hom.hom h3)⟩

end QOU.QuantumObservableUniverses
