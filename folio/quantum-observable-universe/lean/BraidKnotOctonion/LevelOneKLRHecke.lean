import BraidKnotOctonion.ContentWords
import BraidKnotOctonion.HeckeWedderburnGeneral
import BraidKnotOctonion.SeminormalRangeTop
import Mathlib.Algebra.Algebra.Bilinear
import BraidKnotOctonion.SchenstedPartitionShape

/-!
# The Hecke algebra at generic `q` is the level-one KLR algebra of type `A_∞`

This is the theorem of Brundan and Kleshchev when `q` is not a root of unity, with a proof that does
not use theirs. For a partition `λ` let `contents λ` be the multiset of contents of its cells.

* `heckeEquivKLR`: `H_{n+1}(q) ≃ ∏_λ LevelOneKLRAlgebra K (contents λ)` over any commutative ring
  in which `q` and every `1 - q^m`, `m ≠ 0`, are invertible. Over a field: `q` is not `0` and not a
  root of unity.
* `heckeEquivKLR_qJM`: `e(i)` is the projector onto the joint eigenspace of the Jucys–Murphy
  elements with eigenvalues `q^{2 i_k}`.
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

variable (K : Type*) [CommRing K]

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
    LevelOneKLRAlgebra.toEnd_bijective).trans ((toTableaux K μ).conjAlgEquiv K)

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

/-! ## Interpolation in an algebra of functions -/

/-- If a subalgebra of the functions on a finite set separates points by units, it contains the
characteristic function of every point. -/
theorem single_mem_of_separating {K ι : Type*} [CommRing K] [Fintype ι] [DecidableEq ι]
    (D : Subalgebra K (ι → K)) (t : ι) (h : ∀ s, s ≠ t → ∃ v ∈ D, IsUnit (v t - v s)) :
    Pi.single t (1 : K) ∈ D := by
  have key : ∀ F : Finset ι, t ∉ F → ∃ w ∈ D, w t = 1 ∧ ∀ s ∈ F, w s = 0 := by
    intro F
    induction F using Finset.induction_on with
    | empty => exact fun _ => ⟨1, D.one_mem, rfl, by simp⟩
    | insert s F _ ih =>
      intro ht
      obtain ⟨w, hw, h1, h2⟩ := ih fun h' => ht (Finset.mem_insert_of_mem h')
      obtain ⟨v, hv, u, hu⟩ := h s fun e => ht (e ▸ Finset.mem_insert_self _ _)
      refine ⟨(↑u⁻¹ : K) • (v - algebraMap K _ (v s)) * w,
        D.mul_mem (D.smul_mem (D.sub_mem hv (D.algebraMap_mem _)) _) hw, ?_, fun r hr => ?_⟩
      · simp [h1, ← hu]
      · rcases Finset.mem_insert.1 hr with rfl | hr
        · simp
        · simp [h2 r hr]
  obtain ⟨w, hw, h1, h2⟩ := key (Finset.univ.erase t) (Finset.notMem_erase _ _)
  have : w = Pi.single t 1 := by
    funext s
    by_cases hs : s = t
    · subst hs; rw [h1, Pi.single_eq_same]
    · rw [h2 s (Finset.mem_erase.2 ⟨hs, Finset.mem_univ s⟩), Pi.single_eq_of_ne hs]
  exact this ▸ hw

/-! ## The isomorphism -/

variable {K} (q qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q) (n : ℕ)

/-- The seminormal representations, on functions on the standard tableaux. -/
noncomputable def seminormalMap :
    Hecke K q qi n →ₐ[K] (∀ lam : Nat.Partition (n + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)) :=
  (AlgEquiv.piCongrRight fun _ => algEquivMatrix'.symm).toAlgHom.comp
    (heckeProductOf q qi hqi hq2 n)

/-- Multiplication by a function on all standard tableaux of all shapes. -/
def mulFun : ((Σ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam)) → K) →ₐ[K]
    (∀ lam : Nat.Partition (n + 1), Module.End K (StandardYoungTableau (partitionShape lam) → K)) :=
  Pi.algHom _ _ fun lam => (Algebra.lmul K (StandardYoungTableau (partitionShape lam) → K)).comp
    (Pi.algHom _ _ fun T => Pi.evalAlgHom K _ ⟨lam, T⟩)

/-- **The Jucys–Murphy element `L_k` multiplies by `q^{2c}`**, where `c` is the content of the cell
labelled `k + 1`. -/
theorem seminormalMap_qJM {k : ℕ} (hk : k ≤ n) :
    seminormalMap q qi hqi hq2 n (qJM K q qi n k)
      = mulFun n fun s => GenericParameter.rzpow q (2 * contentVec s.2 k) := by
  funext lam
  change algEquivMatrix'.symm (seminormalRepOf q qi hqi hq2 n _ (qJM K q qi n k)) = _
  rw [seminormalRepOf_qJM q qi hqi hq2 n _ k hk]
  refine LinearMap.ext fun g => funext fun S => ?_
  change ∑ T, jmDiagValR q (k + 1) S T * g T
    = GenericParameter.rzpow q (2 * contentVec S k) * g S
  rw [Finset.sum_eq_single S, jmDiagValR_diag, contentVec]
  · intro T _ hT
    rw [jmDiagValR_of_ne q (k + 1) hT.symm, zero_mul]
  · exact fun h => absurd (Finset.mem_univ S) h

theorem exists_contentVec_ne {s t : Σ lam : Nat.Partition (n + 1),
    StandardYoungTableau (partitionShape lam)} (h : s ≠ t) :
    ∃ k ≤ n, contentVec t.2 k ≠ contentVec s.2 k := by
  by_contra hno
  push_neg at hno
  obtain ⟨lam, T⟩ := s
  obtain ⟨mu, S⟩ := t
  have hw : word T = word S := by
    rw [word, word, partitionShape_card, partitionShape_card]
    exact List.map_congr_left fun k hk => (hno k (by rw [List.mem_range] at hk; omega)).symm
  obtain rfl : lam = mu := partitionShape_injective (shape_eq_of_perm T S (hw ▸ .refl _))
  exact h (by rw [word_injective hw])

/-- **The seminormal representations together are onto**, over any commutative ring in which every
`1 - q^m`, `m ≠ 0`, is invertible. -/
theorem seminormalMap_surjective : Function.Surjective (seminormalMap q qi hqi hq2 n) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hsingle : ∀ t, mulFun n (Pi.single t (1 : K)) ∈ (seminormalMap q qi hqi hq2 n).range :=
    fun t => single_mem_of_separating ((seminormalMap q qi hqi hq2 n).range.comap (mulFun n)) t
      fun s hs => by
        obtain ⟨k, hk, hne⟩ := exists_contentVec_ne n hs
        exact ⟨_, ⟨_, seminormalMap_qJM q qi hqi hq2 n hk⟩, isUnit_rzpow_two_mul_sub hq hq2 hne⟩
  rw [← AlgHom.range_eq_top, eq_top_iff]
  intro f _
  have hblock : ∀ lam, ∃ x, seminormalMap q qi hqi hq2 n x lam = f lam := fun lam => by
    have hx : algEquivMatrix' (f lam)
        ∈ (seminormalRepOf q qi hqi hq2 n (partitionShape_card_succ lam)).range := by
      rw [seminormalRepOf_range_eq_top]; trivial
    obtain ⟨x, hx⟩ := hx
    exact ⟨x, (AlgEquiv.symm_apply_eq _).2 hx⟩
  have hsum : f = ∑ t, f * mulFun n (Pi.single t (1 : K)) := by
    have h1 : ∑ t, Pi.single t (1 : K)
        = (1 : (Σ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam)) → K) :=
      Finset.univ_sum_single 1
    rw [← Finset.mul_sum, ← map_sum, h1, map_one, mul_one]
  rw [hsum]
  refine Subalgebra.sum_mem _ fun t _ => ?_
  obtain ⟨x, hx⟩ := hblock t.1
  have : f * mulFun n (Pi.single t (1 : K))
      = seminormalMap q qi hqi hq2 n x * mulFun n (Pi.single t (1 : K)) := by
    funext lam
    rw [Pi.mul_apply, Pi.mul_apply]
    by_cases h : lam = t.1
    · subst h; rw [hx]
    · have h0 : mulFun n (Pi.single t (1 : K)) lam = 0 := by
        refine LinearMap.ext fun g => funext fun S => ?_
        change (Pi.single t (1 : K) : _ → K) ⟨lam, S⟩ * g S = 0
        rw [Pi.single_eq_of_ne fun e => h (congrArg Sigma.fst e), zero_mul]
      rw [h0, mul_zero, mul_zero]
  rw [this]
  exact Subalgebra.mul_mem _ ⟨x, rfl⟩ (hsingle t)

theorem seminormalMap_bijective : Function.Bijective (seminormalMap q qi hqi hq2 n) := by
  let e := AlgEquiv.piCongrRight (R := K) fun lam : Nat.Partition (n + 1) =>
    (algEquivMatrix' (R := K) (n := StandardYoungTableau (partitionShape lam))).symm
  have h1 : Function.Surjective (heckeProductOf q qi hqi hq2 n) := fun y => by
    obtain ⟨x, hx⟩ := seminormalMap_surjective q qi hqi hq2 n (e y)
    exact ⟨x, e.injective hx⟩
  exact e.bijective.comp (heckeProductOf_bijective_of_surjective q qi hqi hq2 n h1)

/-- **The Hecke algebra `H_{n+1}(q)` is the level-one KLR algebra of type `A_∞`**, over any
commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are invertible. Over a field this is the
theorem of Brundan and Kleshchev for `q` not a root of unity. -/
noncomputable def heckeEquivKLR :
    Hecke K q qi n ≃ₐ[K]
      (∀ lam : Nat.Partition (n + 1), LevelOneKLRAlgebra K (contents (partitionShape lam))) :=
  (AlgEquiv.ofBijective _ (seminormalMap_bijective q qi hqi hq2 n)).trans
    (AlgEquiv.piCongrRight fun _ => (blockEquiv K _).symm)

/-- **The Jucys–Murphy element `L_k` acts on `e(i)` by `q^{2 i_k}`**: its image is the sum of
`q^{2c} e(i)` over the content words `i`, with `c` the letter of `i` in place `k`. So `e(i)` is the
projector onto the joint eigenspace of the Jucys–Murphy elements with eigenvalues `q^{2 i_k}`. -/
theorem heckeEquivKLR_qJM {k : ℕ} (hk : k ≤ n) (lam : Nat.Partition (n + 1)) :
    heckeEquivKLR q qi hqi hq2 n (qJM K q qi n k) lam
      = ∑ T : StandardYoungTableau (partitionShape lam),
          GenericParameter.rzpow q (2 * contentVec T k)
            • (LevelOneKLRAlgebra.system K _).e (word T) := by
  change (blockEquiv K _).symm (seminormalMap q qi hqi hq2 n (qJM K q qi n k) lam) = _
  rw [seminormalMap_qJM q qi hqi hq2 n hk, AlgEquiv.symm_apply_eq]
  refine LinearMap.ext fun g => ?_
  rw [map_sum, LinearMap.sum_apply]
  simp only [map_smul, LinearMap.smul_apply, blockEquiv_e]
  funext S
  change GenericParameter.rzpow q (2 * contentVec S k) * g S = _
  rw [Finset.sum_apply, Finset.sum_eq_single S]
  · simp
  · intro T _ hT; simp [Pi.single_eq_of_ne (Ne.symm hT)]
  · exact fun h => absurd (Finset.mem_univ S) h

/-- **The product runs over all blocks**: a block with `n + 1` letters is nonzero only if its
letters are the contents of a partition of `n + 1`. -/
theorem exists_partition_of_nontrivial {α : Multiset ℤ} (hα : Multiset.card α = n + 1)
    [Nontrivial (LevelOneKLRAlgebra K α)] :
    ∃ lam : Nat.Partition (n + 1), α = contents (partitionShape lam) := by
  obtain ⟨μ, rfl⟩ := eq_contents_of_nontrivial (k := K) α
  obtain ⟨lam, hl⟩ := exists_partitionShape_eq μ (by simpa [contents] using hα)
  exact ⟨lam, by rw [hl]⟩

end QOU.SchurWeyl.ContentWords
