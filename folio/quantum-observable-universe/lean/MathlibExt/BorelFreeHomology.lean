import MathlibExt.BorelAssembly
import MathlibExt.MilnorMooreFree

/-!
# Group homology with a graded bialgebra structure

Suppose that the rational homology of a group `G` is the family of graded parts of a connected
graded bialgebra that is commutative and cocommutative with signs, in such a way that the primitive
elements of positive degree are the primitive classes. By the theorem of Milnor and Moore its ranks
are those of the free graded-commutative algebra on the primitive classes
(`KTheory.IsFreeHomology.of_bialgebra`).
-/

open groupHomology PowerSeries Finset

namespace KTheory

/-- Only the exponents of index `1 ≤ i ≤ N` matter. -/
theorem _root_.PowerSeries.IsFreeSeries.congr_exponents {p q : ℕ → ℕ} {φ : PowerSeries ℤ} {N : ℕ}
    (h : IsFreeSeries p φ N) (hpq : ∀ i, 1 ≤ i → i ≤ N → p i = q i) : IsFreeSeries q φ N := by
  have key : ∀ (Q : ℕ → Prop) [DecidablePred Q] (f : ℕ → PowerSeries ℤ),
      ∏ i ∈ Icc 1 N with Q i, f i ^ q i = ∏ i ∈ Icc 1 N with Q i, f i ^ p i := fun Q _ f =>
    prod_congr rfl fun i hi => by
      have := mem_Icc.mp (mem_filter.mp hi).1
      rw [hpq i this.1 this.2]
  intro n hn
  rw [key, key]
  exact h n hn

/-- **The homology of a group is free graded-commutative on its primitive classes**, if it is the
underlying graded module of a bialgebra with these primitive elements. -/
theorem IsFreeHomology.of_bialgebra {G : Type} [Group G] {H : Type*} [Ring H] [Algebra ℚ H]
    [Coalgebra ℚ H] {𝒜 : ℕ → Submodule ℚ H} [GradedAlgebra 𝒜]
    (h : GradedBialgebra.IsGradedCocommBialgebra 𝒜) (h0 : 𝒜 0 ≤ Submodule.span ℚ {(1 : H)})
    (hc : ∀ m n, ∀ x ∈ 𝒜 m, ∀ y ∈ 𝒜 n, x * y = (-1 : ℚ) ^ (m * n) • (y * x))
    (e : ∀ n, 𝒜 n ≃ₗ[ℚ] groupHomology (Rep.trivial ℚ G ℚ) n)
    (he : ∀ n, 1 ≤ n → ∀ x : 𝒜 n,
      (x : H) ∈ Coalgebra.primitive ℚ H ↔ e n x ∈ primitiveHomology ℚ G n) :
    IsFreeHomology G := fun N hN => by
  have hA : ∀ n ≤ N, Module.Finite ℚ (𝒜 n) := fun n hn =>
    have := hN n hn
    Module.Finite.equiv (e n).symm
  have hP : ∀ n ≤ N, Module.Finite ℚ (GradedBialgebra.primitivePart 𝒜 n) := fun n hn =>
    have := hA n hn
    Submodule.finiteDimensional_of_le (inf_le_right : GradedBialgebra.primitivePart 𝒜 n ≤ 𝒜 n)
  have : ∀ n, Module.Free ℚ (GradedBialgebra.primitivePart 𝒜 n) := fun n =>
    Module.Free.of_divisionRing ℚ _
  have h₁ := (GradedBialgebra.isFreeSeries_primitive h h0 hc hP).2
  refine (h₁.congr_exponents fun i hi _ => ?_).congr fun n _ => ?_
  · have e₁ : (primitiveHomology ℚ G i).comap (e i).toLinearMap =
        (GradedBialgebra.primitivePart 𝒜 i).comap (𝒜 i).subtype := by
      ext x
      exact (he i hi x).symm.trans ⟨fun hx => ⟨hx, x.2⟩, fun hx => hx.1⟩
    have e₂ := (Submodule.comapSubtypeEquivOfLe
      (inf_le_right : GradedBialgebra.primitivePart 𝒜 i ≤ 𝒜 i)).finrank_eq
    have e₃ := ((e i).ofSubmodule' (primitiveHomology ℚ G i)).finrank_eq
    exact e₂.symm.trans ((congrArg (fun W : Submodule ℚ (𝒜 i) => Module.finrank ℚ W) e₁.symm).trans e₃)
  · rw [coeff_mk, coeff_mk, (e n).finrank_eq]

end KTheory
