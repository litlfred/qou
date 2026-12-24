import QOU.MathlibExt.CurveRH.ConstExtGalois
import Mathlib.FieldTheory.Normal.Closure

/-!
# From a lower bound over one field to the Riemann hypothesis

`OneFieldLowerBound` is the statement of the point-count lower bound over a single finite field
`K` with `q₀ ^ 2` elements: `F ⊆ E` are function fields over `K`, `E / K(x)` is Galois with `K`
algebraically closed in `E`, `E` has a rational place, and `(g_E + 1) ^ 2 < q₀`; then
`N₁(F) ≥ q₀ ^ 2 + 1 - ([F : K(x)] - 1) ((2 g_E + 1) q₀ - 1)`.

* `curveRH_of_galois`: it gives the Riemann hypothesis for `F ⊆ E` over any finite `k`
  algebraically closed in `E`, by extending the constants.
* `curveRH_of_oneField`: it gives the Riemann hypothesis for every function field over a finite
  field, by passing to the normal closure and its field of constants.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial TensorProduct

universe u v

namespace RiemannRoch

/-- The lower bound over one finite field. It is an input, stated here so that it can be passed as
a hypothesis. -/
def OneFieldLowerBound : Prop :=
  ∀ (K : Type) [Field K] [Finite K]
    (F : Type u) [Field F] [Algebra K F] [Algebra K[X] F] [Algebra (RatFunc K) F]
    [IsScalarTower K[X] (RatFunc K) F] [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]
    [FiniteDimensional (RatFunc K) F] [Algebra.IsSeparable (RatFunc K) F]
    (E : Type u) [Field E] [Algebra K E] [Algebra K[X] E] [Algebra (RatFunc K) E]
    [IsScalarTower K[X] (RatFunc K) E] [IsScalarTower K K[X] E] [IsScalarTower K (RatFunc K) E]
    [FiniteDimensional (RatFunc K) E] [Algebra.IsSeparable (RatFunc K) E]
    [Algebra F E] [IsScalarTower (RatFunc K) F E] [IsGalois (RatFunc K) E]
    (_ : ∀ f : E, IsAlgebraic K f → f ∈ Set.range (algebraMap K E))
    (_ : ∃ w : HeightOneSpectrum (chart₁ K E), primeDeg K w = 1)
    (q₀ : ℕ) (_ : Nat.card K = q₀ ^ 2) (_ : (genus K E + 1) ^ 2 < q₀),
    (q₀ : ℤ) ^ 2 + 1 - (Module.finrank (RatFunc K) F - 1) * ((2 * genus K E + 1) * q₀ - 1) ≤
      placeCount K F 1

variable {k : Type v} [Field k] [Finite k]

/-- **The Riemann hypothesis for a subfield of a Galois function field.** -/
theorem curveRH_of_galois (H : OneFieldLowerBound.{u})
    {F : Type u} [Field F] [Algebra k F] [Algebra k[X] F]
    [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
    [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F]
    {E : Type u} [Field E] [Algebra k E] [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] [Algebra F E] [IsScalarTower (RatFunc k) F E]
    [IsGalois (RatFunc k) E]
    (hk : ∀ f : E, IsAlgebraic k f → f ∈ Set.range (algebraMap k E)) : CurveRH k F := by
  haveI : IsScalarTower k F E := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k (RatFunc k) F,
      ← IsScalarTower.algebraMap_apply (RatFunc k) F E, ← IsScalarTower.algebraMap_apply]
  have hkF : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := fun f hf => by
    obtain ⟨c, hc⟩ := hk (algebraMap F E f) (hf.algebraMap)
    exact ⟨c, (algebraMap F E).injective (by rw [← hc, ← IsScalarTower.algebraMap_apply])⟩
  obtain ⟨v⟩ := nonempty_place₁ k E
  set d := primeDeg k v with hd
  have hd0 : 0 < d := placeDeg_pos k (Sum.inl v : Place (chart₁ k E) (chart₂ k E))
  set g := genus k E with hg
  set n := Module.finrank (RatFunc k) F with hn
  have hq1 : 1 < Nat.card k := Finite.one_lt_card
  refine curveRH_of_lower_bound (m := d) hd0.ne' ((n : ℝ) * (2 * g + 1))
    ((g + 1) ^ 2 + 1) fun r hr => ?_
  have hr0 : 0 < r := by omega
  obtain ⟨K, _, _, _, hK⟩ := exists_extension k (n := 2 * d * r) (by positivity)
  haveI : Finite K := Module.finite_of_finite k
  letI : Algebra F (K ⊗[k] F) := Algebra.TensorProduct.rightAlgebra
  letI : Algebra E (K ⊗[k] E) := Algebra.TensorProduct.rightAlgebra
  letI : Field (K ⊗[k] F) := (ConstExt.isField_tensor K hkF).toField
  letI : Field (K ⊗[k] E) := (ConstExt.isField_tensor K hk).toField
  obtain ⟨_, _, _, _, _, _, _, hXF, -, -⟩ := ConstExt.exists_functionField k F K (K ⊗[k] F)
  obtain ⟨_, _, _, _, _, _, _, hXE, hgE, hcE⟩ := ConstExt.exists_functionField k E K (K ⊗[k] E)
  let φ : K ⊗[k] F →ₐ[K] K ⊗[k] E :=
    Algebra.TensorProduct.map (AlgHom.id K K) (IsScalarTower.toAlgHom k F E)
  letI : Algebra (K ⊗[k] F) (K ⊗[k] E) := φ.toRingHom.toAlgebra
  haveI : IsScalarTower K (K ⊗[k] F) (K ⊗[k] E) :=
    IsScalarTower.of_algebraMap_eq fun c => (φ.commutes c).symm
  haveI : IsScalarTower (RatFunc K) (K ⊗[k] F) (K ⊗[k] E) := by
    refine ConstExt.tower_of_isLocalization (nonZeroDivisors K[X]) ?_
    have hX : algebraMap k[X] E X = algebraMap F E (algebraMap k[X] F X) := by
      rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) E,
        IsScalarTower.algebraMap_apply (RatFunc k) F E,
        ← IsScalarTower.algebraMap_apply k[X] (RatFunc k) F]
    rw [hXF, hXE, hX]
    change φ (1 ⊗ₜ algebraMap k[X] F X) = 1 ⊗ₜ algebraMap F E (algebraMap k[X] F X)
    simp [φ]
  haveI : IsGalois (RatFunc K) (K ⊗[k] E) := ConstExt.isGalois (k := k) (F := E) hXE
  set q₀ := Nat.card k ^ (d * r) with hq₀
  have hcard : Nat.card K = q₀ ^ 2 := by
    rw [Module.natCard_eq_pow_finrank (K := k) (V := K), hK, hq₀, ← pow_mul]; ring_nf
  have hbig : (genus K (K ⊗[k] E) + 1) ^ 2 < q₀ := by
    rw [hgE]
    calc (g + 1) ^ 2 < r := by omega
      _ ≤ d * r := Nat.le_mul_of_pos_left r hd0
      _ < q₀ := Nat.lt_pow_self hq1
  have key := H K (K ⊗[k] F) (K ⊗[k] E) (hcE hk)
    (exists_rational_place hXE v (by rw [hK]; exact ⟨2 * r, by ring⟩)) q₀ hcard hbig
  rw [placeCount_constExt hXF, hK, mul_one, hgE] at key
  have hle : Module.finrank (RatFunc K) (K ⊗[k] F) ≤ n := ConstExt.finrank_le hXF
  have hsq : (Nat.card k : ℝ) ^ (d * r) = q₀ := by rw [hq₀, Nat.cast_pow]
  have hsq' : (Nat.card k : ℝ) ^ (2 * d * r) = (q₀ : ℝ) ^ 2 := by
    rw [hq₀, Nat.cast_pow, ← pow_mul]; ring_nf
  rw [constDeg_eq_one k F hkF, hsq, hsq', Nat.cast_one, one_mul]
  have key' : (q₀ : ℝ) ^ 2 + 1 - (Module.finrank (RatFunc K) (K ⊗[k] F) - 1) *
      ((2 * g + 1) * q₀ - 1) ≤ placeCount k F (2 * d * r) := by exact_mod_cast key
  have hle' : (Module.finrank (RatFunc K) (K ⊗[k] F) : ℝ) ≤ n := by exact_mod_cast hle
  have hq₀1 : (1 : ℝ) ≤ q₀ := by exact_mod_cast Nat.one_le_pow _ _ (by omega)
  have hg0 : (0 : ℝ) ≤ g := Nat.cast_nonneg _
  have h1 : 0 ≤ (2 * (g : ℝ) + 1) * q₀ - 1 := by nlinarith
  have h2 := mul_le_mul_of_nonneg_right hle' h1
  nlinarith

end RiemannRoch
