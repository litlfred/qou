/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.SimplexBoundary

set_option autoImplicit false

/-!
# A simplex is a ball, and it splits into two simplices along a facet

* `AffineBasis.ofCoords` — points `p i` and affine functions `ℓ i` with `ℓ i (p j) = δ i j` and
  `∑ ℓ i y • p i = y` form an affine basis with coordinates `ℓ i`.
* `isBallPair_simplex` — a simplex of full dimension `m`, with its boundary, is an `m`-ball.
* `exists_split` — in dimension `n + 1` there are simplices `Δ₁`, `Δ₂` with union a simplex `Δ`, which
  meet in a common facet, and such that the other facets of `Δ₁` and `Δ₂` together form the boundary
  of `Δ`. They come from cutting an edge of `Δ` at its midpoint.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

section OfCoords

variable {ι : Type} [Fintype ι] [DecidableEq ι]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- **An affine basis from its coordinate functions.** -/
lemma exists_affineBasis (p : ι → E) (ℓ : ι → E →ᵃ[𝕜] 𝕜)
    (h1 : ∀ i j, ℓ i (p j) = if i = j then 1 else 0) (h2 : ∀ y, ∑ i, ℓ i y = 1)
    (h3 : ∀ y, ∑ i, ℓ i y • p i = y) :
    ∃ b : AffineBasis ι 𝕜 E, ⇑b = p ∧ ∀ i y, b.coord i y = ℓ i y := by
  have hind : AffineIndependent 𝕜 p := by
    rw [affineIndependent_iff_of_fintype]
    intro w hw hz i
    rw [Finset.weightedVSub_eq_weightedVSubOfPoint_of_sum_eq_zero _ w p hw (0 : E)] at hz
    simp only [Finset.weightedVSubOfPoint_apply, vsub_eq_sub, sub_zero] at hz
    have h4 : (ℓ i).linear (∑ j, w j • p j) = w i := by
      have e : ∀ x, (ℓ i).linear x = ℓ i x - ℓ i 0 := fun x => by
        rw [affine_apply_eq 𝕜 (ℓ i) x, add_sub_cancel_right]
      rw [map_sum]
      simp_rw [map_smul, e, h1, smul_eq_mul, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hw]
      simp
    rw [← h4, hz, map_zero]
  have htot : affineSpan 𝕜 (range p) = ⊤ := by
    refine eq_top_iff.mpr fun y _ => ?_
    rw [← h3 y, ← Finset.affineCombination_eq_linear_combination _ _ _ (h2 y)]
    exact affineCombination_mem_affineSpan (h2 y) p
  refine ⟨⟨p, hind, htot⟩, rfl, fun i y => ?_⟩
  conv_lhs => rw [← h3 y]
  rw [affine_sum _ _ _ _ (h2 y), Finset.sum_eq_single i]
  · have : (AffineBasis.mk p hind htot).coord i (p i) = 1 :=
      (AffineBasis.mk p hind htot).coord_apply_eq i
    rw [this, mul_one]
  · intro j _ hj
    have : (AffineBasis.mk p hind htot).coord i (p j) = 0 :=
      (AffineBasis.mk p hind htot).coord_apply_ne (Ne.symm hj)
    rw [this, mul_zero]
  · simp

end OfCoords

/-- **A simplex of full dimension `m` is an `m`-ball** with its boundary. -/
theorem isBallPair_simplex {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] (b : AffineBasis ι 𝕜 E)
    (e : ι ≃ Option (Fin m)) : IsBallPair 𝕜 m (convexHull 𝕜 (range b)) (simplexBd b) := by
  have h := isBallPair_of_coords (𝕜 := 𝕜) (Z := univ) (fun j => b (e.symm j))
    (fun j => b.coord (e.symm j))
    (fun i j => by rw [b.coord_apply]; simp only [e.symm.injective.eq_iff])
    (fun y _ => (Equiv.sum_comp e.symm fun i => b.coord i y).trans (b.sum_coord_apply_eq_one y))
    (fun y _ => (Equiv.sum_comp e.symm fun i => b.coord i y • b i).trans
      (b.linear_combination_coord_eq_self y))
    (fun _ => mem_univ _) (IsPolyhedron.univ 𝕜)
  have e1 : {y | y ∈ (univ : Set E) ∧ ∀ j, 0 ≤ b.coord (e.symm j) y} = convexHull 𝕜 (range b) := by
    rw [b.convexHull_eq_nonneg_coord]
    ext y
    simp only [mem_univ, true_and, mem_setOf_eq]
    exact ⟨fun h i => by have := h (e i); rwa [e.symm_apply_apply] at this, fun h j => h _⟩
  have e2 : {y | y ∈ (univ : Set E) ∧ (∀ j, 0 ≤ b.coord (e.symm j) y) ∧
      ∃ j, b.coord (e.symm j) y = 0} = simplexBd b := by
    ext y
    simp only [mem_univ, true_and, mem_setOf_eq, simplexBd, mem_iUnion, mem_facet_iff]
    constructor
    · rintro ⟨h1, j, hj⟩
      exact ⟨_, hj, fun i => by have := h1 (e i); rwa [e.symm_apply_apply] at this⟩
    · rintro ⟨i, hi, h1⟩
      exact ⟨fun j => h1 _, e i, by rwa [e.symm_apply_apply]⟩
  rw [← e1, ← e2]
  exact h

variable (𝕜) in
/-- **Splitting a simplex.** -/
theorem exists_split (n : ℕ) :
    ∃ b₁ b₂ b : AffineBasis (Option (Option (Fin n))) 𝕜 (Fin (n + 1) → 𝕜),
      facet b₁ none = facet b₂ none ∧ facetBd b₁ = facetBd b₂ ∧
      convexHull 𝕜 (range b₁) ∪ convexHull 𝕜 (range b₂) = convexHull 𝕜 (range b) ∧
      convexHull 𝕜 (range b₁) ∩ convexHull 𝕜 (range b₂) ⊆ facet b₁ none ∧
      restBd b₁ ∪ restBd b₂ = simplexBd b := by
  -- a simplex in `𝕜ⁿ⁺¹`
  obtain ⟨b₀, -, -⟩ := exists_affineBasis (𝕜 := 𝕜)
    (fun o : Option (Fin (n + 1)) => o.elim 0 fun i => Pi.single i 1)
    (fun o => o.elim (AffineMap.const 𝕜 _ 1 - (∑ i, LinearMap.proj i : (Fin (n + 1) → 𝕜) →ₗ[𝕜] 𝕜).toAffineMap)
      fun i => (LinearMap.proj i : (Fin (n + 1) → 𝕜) →ₗ[𝕜] 𝕜).toAffineMap)
    (by
      rintro (_ | i) (_ | j)
      · simp
      · simp
      · simp
      · simp [Pi.single_apply])
    (fun y => by simp [Fintype.sum_option])
    (fun y => by
      rw [Fintype.sum_option]
      ext k
      simp [Finset.sum_apply, Pi.single_apply])
  let e : Option (Fin (n + 1)) ≃ Option (Option (Fin n)) := Equiv.optionCongr (finSuccEquiv n)
  let b := b₀.reindex e
  have hs := fun y => b.sum_coord_apply_eq_one y
  have hl := fun y => b.linear_combination_coord_eq_self y
  simp only [Fintype.sum_option] at hs hl
  -- the two halves
  have half : ∀ v v' : Option (Option (Fin n)), (v = none ∧ v' = some none ∨ v = some none ∧ v' = none) →
      ∃ c : AffineBasis (Option (Option (Fin n))) 𝕜 (Fin (n + 1) → 𝕜),
        ∀ y, c.coord none y = b.coord v y - b.coord v' y ∧ c.coord (some none) y = 2 * b.coord v' y ∧
          ∀ i, c.coord (some (some i)) y = b.coord (some (some i)) y := by
    intro v v' hv
    have hvv : v ≠ v' := by rcases hv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp
    have hvi : ∀ i : Fin n, v ≠ some (some i) ∧ v' ≠ some (some i) := fun i => by
      rcases hv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp
    have hc : ∀ i j, b.coord i (b j) = if i = j then 1 else 0 := fun i j => b.coord_apply i j
    have h2 : (2 : 𝕜) * 2⁻¹ = 1 := mul_inv_cancel₀ two_ne_zero
    have hmid : ∀ i, b.coord i ((2 : 𝕜)⁻¹ • b v + (2 : 𝕜)⁻¹ • b v') =
        2⁻¹ * b.coord i (b v) + 2⁻¹ * b.coord i (b v') := fun i => by
      have := affine_sum (b.coord i) Finset.univ ![(2 : 𝕜)⁻¹, 2⁻¹] ![b v, b v']
        (by simp only [Fin.sum_univ_two]; exact (two_mul _).symm.trans h2)
      simpa [Fin.sum_univ_two] using this
    obtain ⟨c, -, hcc⟩ := exists_affineBasis (𝕜 := 𝕜)
      (fun o : Option (Option (Fin n)) => o.elim (b v) fun o => o.elim
        ((2 : 𝕜)⁻¹ • b v + (2 : 𝕜)⁻¹ • b v') fun i => b (some (some i)))
      (fun o => o.elim (b.coord v - b.coord v') fun o => o.elim ((2 : 𝕜) • b.coord v')
        fun i => b.coord (some (some i)))
      (by
        rintro (_ | _ | i) (_ | _ | j) <;>
          simp [hc, hmid, hvv, hvv.symm, (hvi _).1, (hvi _).2, (hvi _).1.symm, (hvi _).2.symm])
      (fun y => by
        have := hs y
        simp only [Fintype.sum_option, Option.elim_none, Option.elim_some, AffineMap.coe_sub,
          Pi.sub_apply, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
        rcases hv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> linear_combination this)
      (fun y => by
        have := hl y
        simp only [Fintype.sum_option, Option.elim_none, Option.elim_some, AffineMap.coe_sub,
          Pi.sub_apply, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
        conv_rhs => rw [← this]
        have e3 : ∀ (s t : 𝕜) (x z : Fin (n + 1) → 𝕜), (s - t) • x + (2 * t) • ((2 : 𝕜)⁻¹ • x + (2 : 𝕜)⁻¹ • z) =
            s • x + t • z := fun s t x z => by
          rw [smul_add, smul_smul, smul_smul, show 2 * t * (2 : 𝕜)⁻¹ = t by linear_combination t * h2]
          module
        rw [← add_assoc, e3]
        rcases hv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · rw [add_assoc]
        · rw [add_comm (b.coord (some none) y • _), add_assoc])
    exact ⟨c, fun y => ⟨hcc _ _, hcc _ _, fun i => hcc _ _⟩⟩
  obtain ⟨b₁, h₁⟩ := half none (some none) (Or.inl ⟨rfl, rfl⟩)
  obtain ⟨b₂, h₂⟩ := half (some none) none (Or.inr ⟨rfl, rfl⟩)
  have two : ∀ x : 𝕜, 0 ≤ 2 * x ↔ 0 ≤ x := fun x => mul_nonneg_iff_of_pos_left two_pos
  have two' : ∀ x : 𝕜, 2 * x = 0 ↔ x = 0 := fun x => by simp
  refine ⟨b₁, b₂, b, ?_, ?_, ?_, ?_, ?_⟩
  · ext y
    simp only [mem_facet_iff, Option.forall, h₁ y, h₂ y, two]
    constructor
    · rintro ⟨h, h3, h4, h5⟩; exact ⟨by linarith, by linarith, by linarith, h5⟩
    · rintro ⟨h, h3, h4, h5⟩; exact ⟨by linarith, by linarith, by linarith, h5⟩
  · ext y
    simp only [facetBd, mem_iUnion, mem_inter_iff, mem_facet_iff, Option.forall, Option.exists, h₁ y,
      h₂ y, two, two']
    constructor
    · rintro (⟨⟨h, h3, h4, h5⟩, h6, -⟩ | ⟨i, ⟨h, h3, h4, h5⟩, h6, -⟩)
      · exact Or.inl ⟨⟨by linarith, by linarith, by linarith, h5⟩, by linarith, by linarith, by linarith, h5⟩
      · exact Or.inr ⟨i, ⟨by linarith, by linarith, by linarith, h5⟩, h6, by linarith, by linarith, h5⟩
    · rintro (⟨⟨h, h3, h4, h5⟩, h6, -⟩ | ⟨i, ⟨h, h3, h4, h5⟩, h6, -⟩)
      · exact Or.inl ⟨⟨by linarith, by linarith, by linarith, h5⟩, by linarith, by linarith, by linarith, h5⟩
      · exact Or.inr ⟨i, ⟨by linarith, by linarith, by linarith, h5⟩, h6, by linarith, by linarith, h5⟩
  · ext y
    simp only [AffineBasis.convexHull_eq_nonneg_coord, mem_union, mem_setOf_eq, Option.forall, h₁ y,
      h₂ y, two]
    constructor
    · rintro (⟨h3, h4, h5⟩ | ⟨h3, h4, h5⟩)
      · exact ⟨by linarith, h4, h5⟩
      · exact ⟨h4, by linarith, h5⟩
    · rintro ⟨h3, h4, h5⟩
      rcases le_total (b.coord none y) (b.coord (some none) y) with h | h
      · exact Or.inr ⟨by linarith, h3, h5⟩
      · exact Or.inl ⟨by linarith, h4, h5⟩
  · intro y
    simp only [AffineBasis.convexHull_eq_nonneg_coord, mem_inter_iff, mem_setOf_eq, mem_facet_iff,
      Option.forall, h₁ y, h₂ y, two]
    rintro ⟨⟨h3, h4, h5⟩, h6, h7, -⟩
    exact ⟨by linarith, h3, h4, h5⟩
  · ext y
    simp only [restBd, simplexBd, mem_iUnion, mem_union, mem_facet_iff, Option.forall, Option.exists,
      h₁ y, h₂ y, two, two']
    constructor
    · rintro ((⟨h, h3, h4, h5⟩ | ⟨i, h, h3, h4, h5⟩) | (⟨h, h3, h4, h5⟩ | ⟨i, h, h3, h4, h5⟩))
      · exact Or.inr (Or.inl ⟨h, by linarith, h4, h5⟩)
      · exact Or.inr (Or.inr ⟨i, h, by linarith, h4, h5⟩)
      · exact Or.inl ⟨h, h4, by linarith, h5⟩
      · exact Or.inr (Or.inr ⟨i, h, h4, by linarith, h5⟩)
    · rintro (⟨h, h3, h4, h5⟩ | ⟨h, h3, h4, h5⟩ | ⟨i, h, h3, h4, h5⟩)
      · exact Or.inr (Or.inl ⟨h, by linarith, h3, h5⟩)
      · exact Or.inl (Or.inl ⟨h, by linarith, h4, h5⟩)
      · rcases le_total (b.coord none y) (b.coord (some none) y) with h' | h'
        · exact Or.inr (Or.inr ⟨i, h, by linarith, h3, h5⟩)
        · exact Or.inl (Or.inr ⟨i, h, by linarith, h4, h5⟩)

end QOU.MathlibExt.PL
