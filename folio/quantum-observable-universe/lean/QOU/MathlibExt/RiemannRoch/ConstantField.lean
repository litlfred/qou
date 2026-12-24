import QOU.MathlibExt.RiemannRoch.PrincipalDivisor

/-!
# Riemann–Roch: the constant field and the genus

`L(0) = R₁ ∩ R₂` is a finite-dimensional `k`-subalgebra of `F`, so its elements are algebraic
over `k`. When `k` is algebraically closed in `F`, `L(0) = k`, and Riemann's theorem reads
`dim L(D) - dim H¹(D) = deg D + 1 - g` with `g = dim H¹(0)` the genus.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `L(0)` as a `k`-subalgebra of `F`. -/
noncomputable def L0 : Subalgebra k F where
  carrier := L k F (0 : Divisor (chart₁ k F) (chart₂ k F))
  mul_mem' {a b} ha hb := by
    obtain ⟨⟨a₁, rfl⟩, ⟨a₂, ha₂⟩⟩ := And.intro ((mem_U₁_zero k F).1 ha.1) ((mem_U₂_zero k F).1 ha.2)
    obtain ⟨⟨b₁, rfl⟩, ⟨b₂, hb₂⟩⟩ := And.intro ((mem_U₁_zero k F).1 hb.1) ((mem_U₂_zero k F).1 hb.2)
    exact ⟨(mem_U₁_zero k F).2 ⟨a₁ * b₁, map_mul _ _ _⟩,
      (mem_U₂_zero k F).2 ⟨a₂ * b₂, by rw [map_mul, ha₂, hb₂]⟩⟩
  add_mem' := (L k F 0).add_mem
  algebraMap_mem' c := by
    refine ⟨(mem_U₁_zero k F).2 ⟨algebraMap k _ c, ?_⟩, (mem_U₂_zero k F).2 ⟨algebraMap k _ c, ?_⟩⟩
    · exact (IsScalarTower.algebraMap_apply k (chart₁ k F) F c).symm
    · exact (IsScalarTower.algebraMap_apply k (chart₂ k F) F c).symm

theorem isAlgebraic_of_mem_L0 {f : F} (hf : f ∈ L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) :
    IsAlgebraic k f := by
  haveI := finiteDimensional_L_zero k F
  haveI : FiniteDimensional k (L0 k F) := ‹FiniteDimensional k (L k F 0)›
  have := (Algebra.IsIntegral.isIntegral (R := k) (⟨f, hf⟩ : L0 k F)).isAlgebraic
  exact (isAlgebraic_algHom_iff (L0 k F).val Subtype.val_injective).2 this

/-- If `k` is algebraically closed in `F`, then `L(0) = k`. -/
theorem L_zero_eq (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    L k F (0 : Divisor (chart₁ k F) (chart₂ k F)) = Submodule.span k {1} := by
    apply le_antisymm
    · intro f hf
      obtain ⟨c, rfl⟩ := hk f (isAlgebraic_of_mem_L0 k F hf)
      rw [Submodule.mem_span_singleton]
      exact ⟨c, Algebra.algebraMap_eq_smul_one c |>.symm⟩
    · rw [Submodule.span_le, Set.singleton_subset_iff]
      exact (L0 k F).one_mem

/-- If `k` is algebraically closed in `F`, then `dim L(0) = 1`. -/
theorem finrank_L_zero (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    Module.finrank k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) = 1 := by
  rw [L_zero_eq k F hk, finrank_span_singleton one_ne_zero]

end RiemannRoch
