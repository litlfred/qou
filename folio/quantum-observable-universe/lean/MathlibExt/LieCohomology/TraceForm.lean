import Mathlib.LinearAlgebra.Trace
import MathlibExt.LieCohomology.ProductPair
import MathlibExt.LieCohomology.SymmetricInvariants
import MathlibExt.LieCohomology.UnimodularPair
import Mathlib.Algebra.Lie.OfAssociative

/-!
# Trace forms on products

Trace forms (`IsTraceForm`) can be multiplied by scalars and added over the factors of a product, so
a weighted sum of traces is a trace form on a product of the Lie algebras `𝔤𝔩(V)`. The trace itself
is a trace form for the pair of `𝔤𝔩(V)` and an orthogonal group (`isTraceForm_orthogonal`).
-/

set_option autoImplicit false

namespace LieCohomology

universe u

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {R : Type*} [CommRing R]

section Sums

variable {L L' : Type u} [LieRing L] [LieAlgebra R L] [LieRing L'] [LieAlgebra R L']
variable {G G' : Type*} {K : LieSubalgebra R L} {K' : LieSubalgebra R L'}
variable {σ : G → L →ₗ⁅R⁆ L} {σ' : G' → L' →ₗ⁅R⁆ L'} {τ : L →ₗ[R] R} {τ' : L' →ₗ[R] R}

theorem IsTraceForm.smul (h : IsTraceForm K σ τ) (c : R) : IsTraceForm K σ (c • τ) where
  map_lie x y := by rw [LinearMap.smul_apply, h.map_lie, smul_zero]
  map_K x hx := by rw [LinearMap.smul_apply, h.map_K x hx, smul_zero]
  map_symm g x := by rw [LinearMap.smul_apply, h.map_symm, LinearMap.smul_apply]

/-- The sum of two trace forms, on a product. -/
theorem IsTraceForm.prod (h : IsTraceForm K σ τ) (h' : IsTraceForm K' σ' τ') :
    IsTraceForm (prodSubalgebra K K') (prodSymm σ σ') (τ.coprod τ') where
  map_lie x y := by
    rw [prod_lie, LinearMap.coprod_apply, h.map_lie, h'.map_lie, add_zero]
  map_K x hx := by rw [LinearMap.coprod_apply, h.map_K _ hx.1, h'.map_K _ hx.2, add_zero]
  map_symm g x := by
    rw [prodSymm_apply, LinearMap.coprod_apply, LinearMap.coprod_apply, h.map_symm, h'.map_symm]

/-- The sum of trace forms over the factors of a finite product. -/
theorem IsTraceForm.pi {ι : Type} [Fintype ι] {L : ι → Type u} [∀ i, LieRing (L i)]
    [∀ i, LieAlgebra R (L i)] {G : ι → Type*} {K : ∀ i, LieSubalgebra R (L i)}
    {σ : ∀ i, G i → L i →ₗ⁅R⁆ L i} {τ : ∀ i, L i →ₗ[R] R}
    (h : ∀ i, IsTraceForm (K i) (σ i) (τ i)) :
    IsTraceForm (piSubalgebra K) (piSymm σ) (∑ i, τ i ∘ₗ LinearMap.proj i) where
  map_lie x y := by
    rw [LinearMap.sum_apply]
    exact Finset.sum_eq_zero fun i _ => (h i).map_lie _ _
  map_K x hx := by
    rw [LinearMap.sum_apply]
    exact Finset.sum_eq_zero fun i _ => (h i).map_K _ (hx i trivial)
  map_symm g x := by
    rw [LinearMap.sum_apply, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun i _ => (h i).map_symm _ _

end Sums

section Trace

variable {V : Type*} [AddCommGroup V] [Module R V]

theorem trace_lie (X Y : Module.End R V) : LinearMap.trace R V ⁅X, Y⁆ = 0 := by
  rw [LieRing.of_associative_ring_bracket, map_sub, LinearMap.trace_mul_comm, sub_self]

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {B : LinearMap.BilinForm R V}
variable {b : Module.Basis ι R V}

/-- The trace is a trace form for `𝔤𝔩(V)` and an orthogonal group. -/
theorem isTraceForm_orthogonal (hB : IsOrthonormalBasis B b) (hu : IsUnit (2 : R)) :
    IsTraceForm (skewAdjointLieSubalgebra B) (orthogonalConj B) (LinearMap.trace R V) where
  map_lie x y := LinearMap.trace_lie x y
  map_K X hX := by
    have := Module.Free.of_basis b
    have := Module.Finite.of_basis b
    have h : LinearMap.trace R V (IsOrthonormalBasis.transpose B b X) = LinearMap.trace R V X :=
      LinearMap.congr_fun (f := LinearMap.trace R V ∘ₗ IsOrthonormalBasis.transpose B b)
        ((endBasis b).ext fun ij => by
        rw [endBasis_apply, LinearMap.comp_apply, hB.transpose_rankOne]
        have h : ∀ i j, LinearMap.trace R V (rankOne b i j) = if i = j then 1 else 0 :=
          fun i j => (LinearMap.trace_smulRight _ _).trans (by
            rw [Module.Basis.coord_apply, b.repr_self, Finsupp.single_apply])
        rw [h, h]
        exact if_congr eq_comm rfl rfl) X
    have hX' : IsOrthonormalBasis.transpose B b X = -X := LinearMap.ext fun y =>
      b.ext_elem fun i => by
        rw [← b.coord_apply, ← hB.apply_left, hB.apply_transpose, hX (b i) y]
        exact (map_neg (B (b i)) (X y)).symm.trans (hB.apply_left i _)
    rw [hX', map_neg] at h
    exact hu.mul_right_eq_zero.mp (by linear_combination -h)
  map_symm g X := by
    change LinearMap.trace R V (((g : (Module.End R V)ˣ)⁻¹ : (Module.End R V)ˣ) * X *
      (g : (Module.End R V)ˣ)) = _
    rw [LinearMap.trace_mul_comm, ← mul_assoc, Units.mul_inv, one_mul]

end Trace

end LieCohomology
