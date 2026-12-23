import BraidKnotOctonion.ContentWords
import BraidKnotOctonion.HeckeWedderburnAnyChar
import BraidKnotOctonion.SchenstedPartitionShape

/-!
# The Hecke algebra at generic `q` is the level-one KLR algebra of type `A_∞`

This is the theorem of Brundan and Kleshchev when `q` is not a root of unity, with a proof that does
not use theirs. For a partition `λ` let `contents λ` be the multiset of contents of its cells.

* `heckeEquivKLR`: `H_{n+1}(q) ≃ ∏_λ LevelOneKLRAlgebra K (contents λ)` over any field, for `q ≠ 0`
  not a root of unity.
* `heckeEquivKLR_jmProj`: the Jucys–Murphy projector of a standard tableau goes to the idempotent
  `e(i)` of its content word.
* `eq_contents_of_nontrivial`: the blocks of other letters are `0`, so the product is over all
  blocks.

## References

* [brundankleshchev2009] J. Brundan, A. Kleshchev, *Blocks of cyclotomic Hecke algebras and
  Khovanov–Lauda algebras*, Invent. Math. 178 (2009) 451–484.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ContentWords

open QOU.Mathlib TableauCells SeminormalRep JMProjector Hecke MathlibExt.KLR

/-- The multiset of contents of the cells of a diagram. -/
def contents (μ : YoungDiagram) : Multiset ℤ := μ.cells.val.map cellContent

theorem count_contents (μ : YoungDiagram) (z : ℤ) : (contents μ).count z = diagLen μ z := by
  rw [contents, Multiset.count_map, diagLen, diagOf, Finset.card_def, Finset.filter_val]
  simp only [eq_comm]

variable {μ : YoungDiagram}

theorem coe_word (T : StandardYoungTableau μ) : (word T : Multiset ℤ) = contents μ :=
  Multiset.ext.2 fun z => by rw [Multiset.coe_count, count_word, count_contents]

/-- The admissible words with the letters `contents μ` are the content words of the tableaux of
shape `μ`. -/
theorem exists_word_eq_iff (i : List ℤ) :
    (∃ T : StandardYoungTableau μ, word T = i) ↔ Admissible i ∧ (i : Multiset ℤ) = contents μ := by
  constructor
  · rintro ⟨T, rfl⟩; exact ⟨admissible_word T, coe_word T⟩
  · rintro ⟨h1, h2⟩
    obtain ⟨ν, T, rfl⟩ := exists_word_eq h1
    obtain rfl : ν = μ := youngDiagram_eq_of_contentCount_eq fun z => by
      have := congrArg (Multiset.count z) h2
      rwa [Multiset.coe_count, count_word, count_contents] at this
    exact ⟨T, rfl⟩

/-- **Only the contents of a diagram give a nonzero block.** -/
theorem eq_contents_of_nontrivial {k : Type*} [CommRing k] (α : Multiset ℤ)
    [Nontrivial (LevelOneKLRAlgebra k α)] : ∃ μ : YoungDiagram, α = contents μ := by
  by_contra hno
  push_neg at hno
  have h0 : (1 : LevelOneKLRAlgebra k α) = 0 := by
    rw [← (LevelOneKLRAlgebra.system k α).sum_e]
    refine Finset.sum_eq_zero fun i hi => LevelOneKLR.e_eq_zero _ fun ha => ?_
    obtain ⟨ν, T, rfl⟩ := exists_word_eq ha
    exact hno ν ((LevelOneKLRAlgebra.coe_eq_of_mem hi).symm.trans (coe_word T))
  exact one_ne_zero h0

variable (K : Type*) [Field K]

/-- Functions on the admissible words are functions on the tableaux. -/
noncomputable def toTableaux (μ : YoungDiagram) :
    homogeneous K (contents μ) ≃ₗ[K] (StandardYoungTableau μ → K) :=
  LinearEquiv.ofBijective
    ((LinearMap.funLeft K K word).comp (homogeneous K (contents μ)).subtype) (by
      constructor
      · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
        intro f hf
        refine Subtype.ext (funext fun i => ?_)
        by_cases hi : Admissible i ∧ (i : Multiset ℤ) = contents μ
        · obtain ⟨T, rfl⟩ := (exists_word_eq_iff i).2 hi
          exact congrFun hf T
        · exact f.2 i hi
      · intro g
        refine ⟨⟨fun i => ∑ T, if word T = i then g T else 0, fun i hi => ?_⟩, ?_⟩
        · refine Finset.sum_eq_zero fun T _ => if_neg fun h => hi ?_
          exact (exists_word_eq_iff i).1 ⟨T, h⟩
        · funext S
          change ∑ T, (if word T = word S then g T else 0) = g S
          rw [Finset.sum_eq_single S (fun T _ h => if_neg fun e => h (word_injective e))
            (fun h => absurd (Finset.mem_univ S) h), if_pos rfl])

theorem toTableaux_apply (f : homogeneous K (contents μ)) (T : StandardYoungTableau μ) :
    toTableaux K μ f T = (f : List ℤ → K) (word T) := rfl

/-- The block of a diagram acts on the functions on its tableaux by all endomorphisms. -/
noncomputable def blockEquiv (μ : YoungDiagram) :
    LevelOneKLRAlgebra K (contents μ) ≃ₐ[K] Module.End K (StandardYoungTableau μ → K) :=
  (AlgEquiv.ofBijective (LevelOneKLRAlgebra.toEnd K (contents μ))
    LevelOneKLRAlgebra.toEnd_bijective).trans ((toTableaux K μ).algConj K)

/-- `e(i)` for the content word `i` of `T` is the restriction to `T`. -/
theorem blockEquiv_e (T : StandardYoungTableau μ) (g : StandardYoungTableau μ → K) :
    blockEquiv K μ ((LevelOneKLRAlgebra.system K (contents μ)).e (word T)) g
      = g T • Pi.single T 1 := by
  funext S
  have h1 : ∀ f : homogeneous K (contents μ),
      LevelOneKLRAlgebra.toEnd K (contents μ)
        ((LevelOneKLRAlgebra.system K (contents μ)).e (word T)) f = resE' (contents μ) (word T) f :=
    fun f => by rw [LevelOneKLRAlgebra.toEnd, LevelOneKLRAlgebra.lift_e]; rfl
  change toTableaux K μ (LevelOneKLRAlgebra.toEnd K (contents μ) _ ((toTableaux K μ).symm g)) S = _
  rw [h1, toTableaux_apply, coe_resE', ← toTableaux_apply, LinearEquiv.apply_symm_apply]
  by_cases h : S = T
  · subst h; simp [delta]
  · have : word T ≠ word S := fun e => h (word_injective e).symm
    simp [delta, this, h]

variable {K} (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- **The Hecke algebra `H_{n+1}(q)`, for `q` not a root of unity, is the level-one KLR algebra of
type `A_∞`** (Brundan–Kleshchev). -/
noncomputable def heckeEquivKLR :
    Hecke K q q⁻¹ n ≃ₐ[K]
      (∀ lam : Nat.Partition (n + 1), LevelOneKLRAlgebra K (contents (partitionShape lam))) :=
  (AnyChar.heckeWedderburnF q hq0 hq2 n).trans
    (AlgEquiv.piCongrRight fun _ => algEquivMatrix'.symm.trans (blockEquiv K _).symm)

/-- **The Jucys–Murphy projector of `T` is the idempotent `e(i)` of its content word.** -/
theorem heckeEquivKLR_jmProj (lam : Nat.Partition (n + 1))
    (T : StandardYoungTableau (partitionShape lam)) :
    heckeEquivKLR q hq0 hq2 n (jmProjIn q (σ K q q⁻¹ n) (contentVec T))
      = Pi.single lam ((LevelOneKLRAlgebra.system K _).e (word T)) := by
  funext mu
  have key := congrFun (AnyChar.heckeProductF_jmProj q hq0 hq2 n lam T) mu
  change (blockEquiv K _).symm (algEquivMatrix'.symm (AnyChar.heckeProductF q hq0 hq2 n
    (jmProjIn q (σ K q q⁻¹ n) (contentVec T)) mu)) = _
  rw [key]
  by_cases h : mu = lam
  · subst h
    rw [Pi.single_eq_same, Pi.single_eq_same, AlgEquiv.symm_apply_eq]
    refine LinearMap.ext fun g => ?_
    rw [blockEquiv_e]
    funext S
    change (Matrix.single T T (1 : K)).mulVec g S = _
    by_cases hS : S = T
    · subst hS; simp [Matrix.mulVec, dotProduct, Matrix.single]
    · simp [Matrix.mulVec, dotProduct, Matrix.single, hS, Ne.symm hS]
  · rw [Pi.single_eq_of_ne h, Pi.single_eq_of_ne h, map_zero, map_zero]

/-- **The product runs over all blocks**: a block with `n + 1` letters is nonzero only if its
letters are the contents of a partition of `n + 1`. -/
theorem exists_partition_of_nontrivial {α : Multiset ℤ} (hα : Multiset.card α = n + 1)
    [Nontrivial (LevelOneKLRAlgebra K α)] :
    ∃ lam : Nat.Partition (n + 1), α = contents (partitionShape lam) := by
  obtain ⟨μ, rfl⟩ := eq_contents_of_nontrivial (k := K) α
  obtain ⟨lam, hl⟩ := exists_partitionShape_eq μ (by simpa [contents] using hα)
  exact ⟨lam, by rw [hl]⟩

end QOU.SchurWeyl.ContentWords
