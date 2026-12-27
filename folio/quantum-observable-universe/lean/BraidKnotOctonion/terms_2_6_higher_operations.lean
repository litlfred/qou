import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

set_option autoImplicit false

/-!
# QOU.BraidKnot.terms_2_6_higher_operations — algebraic conjecture carrier

Content block
[`conj:terms-2-6-higher-operations`](../../../quantum-observable-universe/mass-archimedean-realisation/terms-2-6-higher-operations.md).

Algebraic formulation of the Terms 2 and 6 conjecture carrier outside
`QOU/Transcendental/`:
* Term 2 is determined by a single-valued level-trace limit predicate `IsLevelLimit`
  on `(levelTrace : ℕ → R)`.
* For each cyclotomic level `ℓ ≥ 2`, `ζ ℓ ∈ K` is a primitive `ℓ`-th root of unity,
  `residue ℓ ∈ K` satisfies `IsResidueAt ℓ (integrand ℓ) (ζ ℓ) (residue ℓ)`, and
  the substrate denominators `ι q₀ - ζ ℓ` are proved non-vanishing algebraically
  whenever `1 < q₀` in an ordered base ring `R` embedded into `K`
  (`cyclotomicRoot_ne_substrate_of_order`).
* Term 6 is determined by a single-valued series-summation predicate `IsSeriesSum`
  on `ℓ ↦ residue (ℓ + 2) * Ring.inverse (ι q₀ - ζ (ℓ + 2))`.

The carrier `K` is a commutative ring and the Term-6 denominator enters through
`Ring.inverse` (owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM4xDJbaK6LpYSEf6ijmgE7u,
"Restate over a ring"). Over a field `Ring.inverse = (·)⁻¹`, so the class is
equivalent to its field form `residue (ℓ + 2) / (ι q₀ - ζ (ℓ + 2))`
(`terms26HigherOperations_iff_div`, `Terms26HigherOperations.of_div`,
`Terms26HigherOperations.term6_residue_sum_div`).

The concrete `ℝ` / `ℂ` analytic specialization (`Filter.Tendsto`, Cauchy contour
integral `∮_{|z - ζ| = ε}`, and `HasSum`) lives in
`QOU/Transcendental/BraidKnotOctonion/terms_2_6_higher_operationsReal.lean`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/terms-2-6-higher-operations
-- Ref: [habiro2004] Habiro, "A unified Witten-Reshetikhin-Turaev invariant for integral homology spheres"
-/

namespace QOU.BraidKnot

/-- Algebraic non-vanishing of every Term-6 denominator `ι q₀ - ζ`:
if `ι : R →+* K` is injective on a strictly ordered ring `R`, `1 < q₀`, and
`ζ ^ ℓ = 1` for `1 ≤ ℓ`, then `ι q₀ - ζ ≠ 0` (since `(q₀)^ℓ > 1` in `R`). -/
theorem cyclotomicRoot_ne_substrate_of_order
    {R K : Type*} [Ring R] [LinearOrder R] [IsStrictOrderedRing R] [Ring K]
    {ι : R →+* K} (hι : Function.Injective ι)
    {q₀ : R} (hq : 1 < q₀) {ℓ : ℕ} (hℓ : 1 ≤ ℓ) {ζ : K} (hζ : ζ ^ ℓ = 1) :
    ι q₀ - ζ ≠ 0 := by
  intro hsub
  have heq : ι q₀ = ζ := sub_eq_zero.mp hsub
  have hpow : ι (q₀ ^ ℓ) = ι 1 := by
    rw [map_pow, map_one, heq, hζ]
  have hqpow : q₀ ^ ℓ = 1 := hι hpow
  have hgt : 1 < q₀ ^ ℓ := one_lt_pow₀ hq (by omega : ℓ ≠ 0)
  exact (ne_of_gt hgt) hqpow

/-- **Conjecture (Terms 2 and 6, algebraic carrier).**
Parameterised by the substrate element `q₀ : R`, embedding `ι : R →+* K`,
primitive-root family `ζ : ℕ → K`, single-valued level-limit predicate `IsLevelLimit`,
cyclotomic residue relation `IsCyclotomicResidue`, and series-sum predicate `IsSeriesSum`.
No instance is provided (open conjecture). -/
class Terms26HigherOperations
    {R K F : Type*} [Ring R] [CommRing K]
    (ι : R →+* K) (ζ : ℕ → K)
    (IsLevelLimit : (ℕ → R) → R → Prop)
    (IsCyclotomicResidue : F → K → K → Prop)
    (IsSeriesSum : (ℕ → K) → K → Prop)
    (q₀ term2 : R) (levelTrace : ℕ → R)
    (integrand : ℕ → F) (residue : ℕ → K) (term6 : K) : Prop where
  /-- Primitive `ℓ`-th root specification at every cyclotomic level `ℓ ≥ 2`. -/
  primRoot_spec : ∀ ℓ : ℕ, 2 ≤ ℓ → IsPrimitiveRoot (ζ ℓ) ℓ
  /-- Term 2 is the infinite-level Wedderburn limit of `levelTrace`. -/
  term2_wedderburn_limit : IsLevelLimit levelTrace term2
  /-- `residue ℓ` is the residue of `integrand ℓ` at `ζ ℓ` for `ℓ ≥ 2`. -/
  residue_spec : ∀ ℓ : ℕ, 2 ≤ ℓ → IsCyclotomicResidue (integrand ℓ) (ζ ℓ) (residue ℓ)
  /-- Term 6 is the root-of-unity residue sum `Σ_{ℓ ≥ 2} residue ℓ / (ι q₀ - ζ ℓ)`,
  the division written `residue ℓ * Ring.inverse (ι q₀ - ζ ℓ)`. -/
  term6_residue_sum :
    IsSeriesSum (fun ℓ : ℕ => residue (ℓ + 2) * Ring.inverse (ι q₀ - ζ (ℓ + 2))) term6

/-- Under single-valuedness of `IsLevelLimit`, Term 2 is uniquely determined by `levelTrace`. -/
theorem term2_eq_of_conj
    {R K F : Type*} [Ring R] [CommRing K]
    {ι : R →+* K} {ζ : ℕ → K}
    {IsLevelLimit : (ℕ → R) → R → Prop}
    {IsCyclotomicResidue : F → K → K → Prop}
    {IsSeriesSum : (ℕ → K) → K → Prop}
    (huniq : ∀ {s : ℕ → R} {a b : R}, IsLevelLimit s a → IsLevelLimit s b → a = b)
    {q₀ t2 t2' : R} {t6 t6' : K} {levelTrace : ℕ → R}
    {integrand : ℕ → F} {residue : ℕ → K}
    (h : Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
      q₀ t2 levelTrace integrand residue t6)
    (h' : Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
      q₀ t2' levelTrace integrand residue t6') :
    t2 = t2' :=
  huniq h.term2_wedderburn_limit h'.term2_wedderburn_limit

/-- Under single-valuedness of `IsSeriesSum`, Term 6 is uniquely determined by the residues. -/
theorem term6_eq_of_conj
    {R K F : Type*} [Ring R] [CommRing K]
    {ι : R →+* K} {ζ : ℕ → K}
    {IsLevelLimit : (ℕ → R) → R → Prop}
    {IsCyclotomicResidue : F → K → K → Prop}
    {IsSeriesSum : (ℕ → K) → K → Prop}
    (huniq : ∀ {s : ℕ → K} {a b : K}, IsSeriesSum s a → IsSeriesSum s b → a = b)
    {q₀ t2 t2' : R} {t6 t6' : K} {levelTrace : ℕ → R}
    {integrand : ℕ → F} {residue : ℕ → K}
    (h : Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
      q₀ t2 levelTrace integrand residue t6)
    (h' : Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
      q₀ t2' levelTrace integrand residue t6') :
    t6 = t6' :=
  huniq h.term6_residue_sum h'.term6_residue_sum

/-- Non-vacuity / falsifiability: any level-trace sequence `s` admitting no limit under
`IsLevelLimit` refutes `Terms26HigherOperations` for every candidate value `t2`. -/
theorem not_conj_of_divergent
    {R K F : Type*} [Ring R] [CommRing K]
    {ι : R →+* K} {ζ : ℕ → K}
    {IsLevelLimit : (ℕ → R) → R → Prop}
    {IsCyclotomicResidue : F → K → K → Prop}
    {IsSeriesSum : (ℕ → K) → K → Prop}
    {s : ℕ → R} (hdiv : ∀ a : R, ¬ IsLevelLimit s a)
    {q₀ t2 : R} {t6 : K} {integrand : ℕ → F} {residue : ℕ → K} :
    ¬ Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
        q₀ t2 s integrand residue t6 :=
  fun h => hdiv t2 h.term2_wedderburn_limit

section FieldForm

/-! ### Field form

Over a field the ring class is the original division form, since
`Ring.inverse = (·)⁻¹` there. -/

variable {R K F : Type*} [Ring R] [Field K]
    {ι : R →+* K} {ζ : ℕ → K}
    {IsLevelLimit : (ℕ → R) → R → Prop}
    {IsCyclotomicResidue : F → K → K → Prop}
    {IsSeriesSum : (ℕ → K) → K → Prop}
    {q₀ term2 : R} {levelTrace : ℕ → R}
    {integrand : ℕ → F} {residue : ℕ → K} {term6 : K}

private theorem term6_summand_eq_div :
    (fun ℓ : ℕ => residue (ℓ + 2) * Ring.inverse (ι q₀ - ζ (ℓ + 2))) =
      fun ℓ : ℕ => residue (ℓ + 2) / (ι q₀ - ζ (ℓ + 2)) := by
  funext ℓ
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Over a field, `Terms26HigherOperations` is exactly the division form of the
conjecture: primitive roots, the Wedderburn limit, the residues, and
`IsSeriesSum (ℓ ↦ residue (ℓ + 2) / (ι q₀ - ζ (ℓ + 2))) term6`. -/
theorem terms26HigherOperations_iff_div :
    Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
        q₀ term2 levelTrace integrand residue term6 ↔
      (∀ ℓ : ℕ, 2 ≤ ℓ → IsPrimitiveRoot (ζ ℓ) ℓ) ∧
      IsLevelLimit levelTrace term2 ∧
      (∀ ℓ : ℕ, 2 ≤ ℓ → IsCyclotomicResidue (integrand ℓ) (ζ ℓ) (residue ℓ)) ∧
      IsSeriesSum (fun ℓ : ℕ => residue (ℓ + 2) / (ι q₀ - ζ (ℓ + 2))) term6 := by
  rw [← term6_summand_eq_div]
  exact ⟨fun h => ⟨h.primRoot_spec, h.term2_wedderburn_limit, h.residue_spec,
      h.term6_residue_sum⟩,
    fun ⟨h1, h2, h3, h4⟩ => ⟨h1, h2, h3, h4⟩⟩

/-- Field-form constructor: the division form gives the class. -/
theorem Terms26HigherOperations.of_div
    (h1 : ∀ ℓ : ℕ, 2 ≤ ℓ → IsPrimitiveRoot (ζ ℓ) ℓ)
    (h2 : IsLevelLimit levelTrace term2)
    (h3 : ∀ ℓ : ℕ, 2 ≤ ℓ → IsCyclotomicResidue (integrand ℓ) (ζ ℓ) (residue ℓ))
    (h4 : IsSeriesSum (fun ℓ : ℕ => residue (ℓ + 2) / (ι q₀ - ζ (ℓ + 2))) term6) :
    Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
      q₀ term2 levelTrace integrand residue term6 :=
  terms26HigherOperations_iff_div.mpr ⟨h1, h2, h3, h4⟩

/-- Field-form projection: Term 6 is the series sum of `residue ℓ / (ι q₀ - ζ ℓ)`. -/
theorem Terms26HigherOperations.term6_residue_sum_div
    (h : Terms26HigherOperations ι ζ IsLevelLimit IsCyclotomicResidue IsSeriesSum
      q₀ term2 levelTrace integrand residue term6) :
    IsSeriesSum (fun ℓ : ℕ => residue (ℓ + 2) / (ι q₀ - ζ (ℓ + 2))) term6 :=
  (terms26HigherOperations_iff_div.mp h).2.2.2

end FieldForm

end QOU.BraidKnot
