import QOU.Transcendental.MathlibExt.SubdivisionMesh.IterateSdMemSpan
import QOU.Transcendental.MathlibExt.TopologicalSimplex

/-!
# The mesh of the barycentric subdivision

Subdividing an affine `m`-simplex multiplies the mesh by at most `m / (m + 1)`
(`TopCat.sd_mem_span`). So for every open cover of a simplex an iterated subdivision is a combination
of affine simplices each of which lies in a set of the cover (`TopCat.exists_iterate_sd_mem_span`).

Archimedean step: T3 `exists_iterate_sd_mem_span`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

/-- The simplex in the universe of `X` is the usual one. -/
noncomputable def simplexHomeo (n : ℕ) : simplex.{u} n ≃ₜ (⦋n⦌ : SimplexCategory).toTopObj :=
  SimplexCategory.toTopHomeo ⦋n⦌

instance : CompactSpace (simplex.{u} n) := by
  have : CompactSpace (⦋n⦌ : SimplexCategory).toTopObj := by
    refine isCompact_iff_compactSpace.mp ((isCompact_univ_pi fun _ : Fin (n + 1) =>
      isCompact_Icc (a := (0 : NNReal)) (b := 1)).of_isClosed_subset ?_ ?_)
    · exact isClosed_eq (continuous_finsetSum _ fun i _ => continuous_apply i) continuous_const
    · intro f hf i _
      exact ⟨zero_le, (Finset.single_le_sum (fun _ _ => zero_le) (Finset.mem_univ i)).trans_eq hf⟩
  exact (simplexHomeo n).symm.compactSpace

/-- For every open cover of the simplex, an iterated subdivision is a combination of affine simplices
each of which lies in a set of the cover. -/
theorem exists_iterate_sd_mem_span (n : ℕ) (𝒱 : Set (Set (simplex.{u} n)))
    (ho : ∀ V ∈ 𝒱, IsOpen V) (hc : ∀ x, ∃ V ∈ 𝒱, x ∈ V) :
    ∃ N₀, ∀ N ≥ N₀, (SSet.indiscrete.sd k (centre n) n)^[N] (SSet.single (vertices n)) ∈
      Submodule.span k (SSet.single '' setOf fun w : Fin (n + 1) → simplex.{u} n =>
        ∃ V ∈ 𝒱, Set.range (fun t => comb t w) ⊆ V) := by
  let e := simplexHomeo.{u} n
  have : CompactSpace (⦋n⦌ : SimplexCategory).toTopObj := e.compactSpace
  obtain ⟨ε, hε, H⟩ := lebesgue_number_lemma_of_metric_sUnion
    (α := (⦋n⦌ : SimplexCategory).toTopObj) (s := Set.univ) (c := (e.symm ⁻¹' ·) '' 𝒱) isCompact_univ
    (by rintro _ ⟨V, hV, rfl⟩; exact (ho V hV).preimage e.symm.continuous)
    (fun x _ => by
      obtain ⟨V, hV, hx⟩ := hc (e.symm x)
      exact ⟨_, ⟨V, hV, rfl⟩, hx⟩)
  have r1 : (n : ℝ) / (n + 1) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
  have r0 : (0 : ℝ) ≤ n / (n + 1) := by positivity
  obtain ⟨N₀, hN₀⟩ := exists_pow_lt_of_lt_one hε r1
  refine ⟨N₀, fun N hN => ?_⟩
  refine Submodule.span_mono (Set.image_mono fun w hw => ?_)
    (iterate_sd_mem_span N (vertices n) 1 fun a b i => ?_)
  · obtain ⟨_, ⟨V, hV, rfl⟩, h⟩ := H (e (w 0)) (Set.mem_univ _)
    refine ⟨V, hV, ?_⟩
    rintro _ ⟨t, rfl⟩
    refine h (?_ : e (comb t w) ∈ Metric.ball (e (w 0)) ε)
    rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff hε]
    intro i
    have hN' : ((n : ℝ) / (n + 1)) ^ N < ε := (pow_le_pow_of_le_one r0 r1.le hN).trans_lt hN₀
    have a1 := sum_coord_mul_le t (fun j => coord (w j) i) (coord (w 0) i + (n / (n + 1)) ^ N)
      fun j => by have := hw j 0 i; rw [mul_one] at this; linarith
    have a2 := le_sum_coord_mul t (fun j => coord (w j) i) (coord (w 0) i - (n / (n + 1)) ^ N)
      fun j => by have := hw 0 j i; rw [mul_one] at this; linarith
    rw [← coord_comb] at a1 a2
    change |coord (comb t w) i - coord (w 0) i| < ε
    rw [abs_lt]
    constructor <;> linarith
  · have h1 : coord (vertices.{u} n a) i ≤ 1 := by
      rw [← sum_coord (vertices n a)]
      exact Finset.single_le_sum (fun j _ => coord_nonneg _ j) (Finset.mem_univ i)
    linarith [coord_nonneg (vertices.{u} n b) i]

end TopCat
