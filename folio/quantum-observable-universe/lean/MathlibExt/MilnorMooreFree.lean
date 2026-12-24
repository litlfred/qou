import MathlibExt.FreeGradedCommutative
import MathlibExt.MilnorMoore

/-!
# Graded commutative connected bialgebras are free

Over a commutative ring containing `ℚ`, let `H` be a graded connected cocommutative bialgebra whose
product is commutative with the sign rule. All brackets of primitive elements vanish, so by the
theorem of Milnor and Moore `H` is the free graded-commutative algebra on its primitive elements
(`GradedBialgebra.isFreeOn_primitive`). Hence the Hilbert series of `H` determines the ranks of the
modules of primitive elements and conversely (`GradedBialgebra.isFreeSeries_primitive`).
-/

set_option autoImplicit false

namespace GradedBialgebra

open Coalgebra Convolution

universe u v

variable {k : Type u} [CommRing k] [Algebra ℚ k] {H : Type v} [Ring H] [Algebra k H]
  [Coalgebra k H] {𝒜 : ℕ → Submodule k H} [GradedAlgebra 𝒜]

variable (𝒜) in
/-- The primitive elements of degree `n`. -/
def primitivePart (n : ℕ) : Submodule k H := primitive k H ⊓ 𝒜 n

/-- The filtration by degree has the properties needed for the logarithm. -/
theorem degree_filtration (h : IsGradedCocommBialgebra 𝒜) (h0 : 𝒜 0 ≤ Submodule.span k {(1 : H)}) :
    IsCoalgebraFiltration (fun n => ⨆ i ≤ n, 𝒜 i) ∧
      ⨆ i ≤ 0, 𝒜 i ≤ Submodule.span k {(1 : H)} :=
  ⟨isCoalgebraFiltration_of_graded 𝒜
    (DirectSum.Decomposition.isInternal 𝒜).submodule_iSup_eq_top h.comul_mem,
    iSup₂_le fun i hi => by rw [Nat.le_zero.1 hi]; exact h0⟩

omit [Algebra ℚ k] in
/-- In a connected bialgebra there are no primitive elements of degree `0`. -/
theorem primitivePart_zero (h : IsGradedCocommBialgebra 𝒜)
    (h0 : 𝒜 0 ≤ Submodule.span k {(1 : H)}) : primitivePart 𝒜 0 = ⊥ := by
  refine (Submodule.eq_bot_iff _).mpr fun x hx => ?_
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp (h0 hx.2)
  have h1 := (isColorBialgebra h).counit_primitive hx.1
  rw [map_smul, h.counit_one, smul_eq_mul, mul_one] at h1
  rw [h1, zero_smul]

/-- The sum of the modules of homogeneous primitive elements is direct. -/
theorem coe_primitivePart_injective :
    Function.Injective (DirectSum.coeLinearMap (primitivePart 𝒜)) :=
  ((DirectSum.Decomposition.isInternal 𝒜).submodule_iSupIndep.mono
    fun _ => inf_le_right).dfinsupp_lsum_injective

/-- Every primitive element is a sum of homogeneous primitive elements. -/
theorem primitive_le_range (h : IsGradedCocommBialgebra 𝒜)
    (h0 : 𝒜 0 ≤ Submodule.span k {(1 : H)}) :
    primitive k H ≤ LinearMap.range (DirectSum.coeLinearMap (primitivePart 𝒜)) := fun x hx => by
  obtain ⟨hF, hF0⟩ := degree_filtration h h0
  let c := isColorBialgebra h
  -- the logarithm of the identity preserves degrees, and is the identity on primitive elements
  have key : ∀ y : H, c.logId hF hF0 y ∈
      LinearMap.range (DirectSum.coeLinearMap (primitivePart 𝒜)) := fun y => by
    induction y using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => rw [map_zero]; exact zero_mem _
    | add y z hy hz => rw [map_add]; exact add_mem hy hz
    | @homogeneous i y =>
      have hy := c.hasDegree_logId hF hF0 i y y.2
      rw [zero_add] at hy
      exact ⟨DirectSum.lof k ℕ (fun n => primitivePart 𝒜 n) i
        ⟨_, c.logId_mem_primitive hF hF0 y, hy⟩, DirectSum.coeLinearMap_of _ i _⟩
  rw [← c.logId_apply_primitive hF hF0 hx]
  exact key x

/-- **A graded commutative connected bialgebra is free on its primitive elements.** -/
theorem isFreeOn_primitive (h : IsGradedCocommBialgebra 𝒜)
    (h0 : 𝒜 0 ≤ Submodule.span k {(1 : H)})
    (hc : ∀ m n, ∀ x ∈ 𝒜 m, ∀ y ∈ 𝒜 n, x * y = (-1 : k) ^ (m * n) • (y * x)) :
    FreeGradedCommutative.IsFreeOn (primitivePart 𝒜) where
  adjoin_eq_top := by
    obtain ⟨hF, hF0⟩ := degree_filtration h h0
    rw [← (isColorBialgebra h).adjoin_eq_top hF hF0]
    congr 1
    ext l
    simp only [Set.mem_iUnion, SetLike.mem_coe, primitivePart, Submodule.mem_inf, Set.mem_setOf_eq,
      exists_and_left]
  comm m n x hx y hy := hc m n x hx.2 y hy.2
  exists_lift B _ _ f hf := by
    obtain ⟨hF, hF0⟩ := degree_filtration h h0
    have hs : ∀ i j : ℕ, sign k i j = (-1 : k) ^ (i * j) := fun i j => by
      simp [sign]
    let F : primitive k H →ₗ[k] B := DirectSum.toModule k ℕ B f ∘ₗ
      (LinearEquiv.ofInjective _ coe_primitivePart_injective).symm.toLinearMap ∘ₗ
        Submodule.inclusion (primitive_le_range h h0)
    have hFf : ∀ n (u : H) (hu : u ∈ primitive k H) (hn : u ∈ 𝒜 n),
        F ⟨u, hu⟩ = f n ⟨u, hu, hn⟩ := fun n u hu hn => by
      have : (LinearEquiv.ofInjective _ coe_primitivePart_injective).symm
          (Submodule.inclusion (primitive_le_range h h0) ⟨u, hu⟩) =
            DirectSum.lof k ℕ (fun n => primitivePart 𝒜 n) n ⟨u, hu, hn⟩ := by
        rw [LinearEquiv.symm_apply_eq]
        exact Subtype.ext (DirectSum.coeLinearMap_of (primitivePart 𝒜) n ⟨u, hu, hn⟩).symm
      exact (congrArg (DirectSum.toModule k ℕ B f) this).trans (DirectSum.toModule_lof k n _)
    have hL : IsColorBialgebra.IsColorLie (isColorBialgebra h) F := fun i j u v hu hv => by
      have h1 : (⟨u * v - sign k i j • (v * u),
          (isColorBialgebra h).bracket_mem hu hv u.2 v.2⟩ : primitive k H) = 0 :=
        Subtype.ext (sub_eq_zero.mpr (by rw [hs]; exact hc i j u hu v hv))
      rw [h1, map_zero, hFf i u u.2 hu, hFf j v v.2 hv, hs]
      exact (sub_eq_zero.mpr (hf i j _ _)).symm
    obtain ⟨φ, hφ, -⟩ := (isColorBialgebra h).existsUnique_algHom hF hF0 hL
    exact ⟨φ, fun n u => (hφ ⟨u, u.2.1⟩).trans (hFf n u u.2.1 u.2.2)⟩

/-- **The Hilbert series of a graded commutative connected bialgebra**, in terms of the ranks of the
modules of homogeneous primitive elements. -/
theorem isFreeSeries_primitive [Nontrivial k] (h : IsGradedCocommBialgebra 𝒜)
    (h0 : 𝒜 0 ≤ Submodule.span k {(1 : H)})
    (hc : ∀ m n, ∀ x ∈ 𝒜 m, ∀ y ∈ 𝒜 n, x * y = (-1 : k) ^ (m * n) • (y * x))
    [∀ n, Module.Free k (primitivePart 𝒜 n)] {N : ℕ}
    (hf : ∀ n ≤ N, Module.Finite k (primitivePart 𝒜 n)) :
    (∀ n ≤ N, Module.Finite k (𝒜 n)) ∧
      PowerSeries.IsFreeSeries (fun n => Module.finrank k (primitivePart 𝒜 n))
        (PowerSeries.mk fun n => (Module.finrank k (𝒜 n) : ℤ)) N :=
  FreeGradedCommutative.isFreeSeries (P := primitivePart 𝒜)
    (by
      have := (isUnit_iff_ne_zero.mpr (two_ne_zero (α := ℚ))).map (algebraMap ℚ k)
      rwa [map_ofNat] at this)
    (fun _ => inf_le_right) (primitivePart_zero h h0) (isFreeOn_primitive h h0 hc) hf

end GradedBialgebra
