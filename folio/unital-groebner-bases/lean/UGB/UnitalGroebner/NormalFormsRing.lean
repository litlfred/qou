import UGB.UnitalGroebner.Definitions
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Projection

/-!
# Def. 5.1 ⇔ normal forms span a complement, over a commutative ring (unital case)

Leitner–Pawloski work over a commutative ring `R`, with `A` free over `R` on a monomial basis
`b : Basis ι R A` and a well-ordered index set. Over a field, Def. 5.1 (every element of the
ideal `(𝒢)` has a representation `Σ λₖ uₖ gₖ vₖ` with `LM(uₖ gₖ vₖ) ≤ LM(h)`) is equivalent to
"the normal words span a complement of `(𝒢)`" (`GroebnerShirshov.isGroebnerBasis_iff_isCompl`,
PR #11218). This file proves the same equivalence over an arbitrary commutative ring, for a
**unital** `𝒢` (Def. 5.2: the leading coefficient of every nonzero `u · g · v` is a unit).

* `mem_lowSpan_sup_normLow`: for unital `𝒢`, every `f` with `LM f = a` is a combination of
  products `u · g · v` with `LM ≤ a` plus normal words `≤ a` (the division algorithm; the step
  divides by the unit `LC(u · g · v)`). No Gröbner hypothesis is used.
* `codisjoint_normal`: hence the ideal and the normal words always span `A`.
* `isGroebnerBasis_iff_isCompl_of_unital`: **Def. 5.1 ⇔ `A = (𝒢) ⊕ span(normal words)`**;
  `quotientBasis`: for a unital Gröbner basis the normal words are a basis of `A / (𝒢)`.
* `theorem2_unital`: **Theorem 2** (parts (1) and (2)) for an arbitrary `A` free over `R` on a
  well-ordered monomial basis, for unital `𝒢`, with the paper's `Õ((𝒢))` (Def. 4):
  `tildeIndex_eq_normalIdx` identifies its index set with the normal words.

The unital hypothesis cannot be dropped: over `ℤ`, `𝒢 = {2x}` in `ℤ[x]` satisfies Def. 5.1
(one generator) but `x` is not in `(2x) + ℤ·1`.

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, Defs. 5.1–5.2, Thm. 2.
-- Ref: [li2002] H. Li, Noncommutative Gröbner bases and filtered-graded transfer, LNM 1795, §2.4.
-/

namespace UGB.UnitalGroebner.NormalFormsRing

open UGB.UnitalGroebner.Defs

noncomputable section

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι R A)

lemma LM_basis [Nontrivial R] (i : ι) : LM b (b i) = i := by
  simp [LM, Module.Basis.repr_self, Finsupp.support_single_ne_zero]

lemma mem_support_of_LM {f : A} {i : ι} (h : LM b f = i) : i ∈ (b.repr f).support :=
  Finset.mem_of_max h

lemma le_of_mem_support {f : A} {i j : ι} (h : LM b f = i) (hj : j ∈ (b.repr f).support) :
    j ≤ i := by
  have := Finset.le_max hj
  rw [show (b.repr f).support.max = LM b f from rfl, h] at this
  exact WithBot.coe_le_coe.mp this

lemma repr_eq_zero_of_LM_lt {f : A} {i : ι} (h : LM b f < i) : b.repr f i = 0 := by
  by_contra hne
  have := Finset.le_max (Finsupp.mem_support_iff.mpr hne)
  rw [show (b.repr f).support.max = LM b f from rfl] at this
  exact absurd (lt_of_le_of_lt this h) (lt_irrefl _)

lemma LM_coe_of_ne_zero {f : A} (hf : f ≠ 0) : ∃ i : ι, LM b f = i := by
  rcases h : LM b f with _ | i
  · exact absurd ((LM_eq_bot_iff b f).mp h) hf
  · exact ⟨i, rfl⟩

/-- Cancelling the leading term lowers the leading monomial. -/
lemma LM_sub_lt {f g : A} {i : ι} (hf : LM b f = i) (hg : LM b g = i) (c : R)
    (hc : b.repr f i = c * b.repr g i) : LM b (f - c • g) < i := by
  have hlt : ∀ j ∈ (b.repr (f - c • g)).support, j < i := by
    intro j hj
    rw [Finsupp.mem_support_iff, map_sub, map_smul, Finsupp.sub_apply, Finsupp.smul_apply,
      smul_eq_mul] at hj
    have hle : j ≤ i := by
      by_cases hfj : b.repr f j = 0
      · have : b.repr g j ≠ 0 := fun h => hj (by rw [hfj, h, mul_zero, sub_zero])
        exact le_of_mem_support b hg (Finsupp.mem_support_iff.mpr this)
      · exact le_of_mem_support b hf (Finsupp.mem_support_iff.mpr hfj)
    refine lt_of_le_of_ne hle fun hji => hj ?_
    rw [hji, hc, sub_self]
  change (b.repr (f - c • g)).support.max < i
  rcases (b.repr (f - c • g)).support.eq_empty_or_nonempty with he | hne
  · rw [he, Finset.max_empty]; exact WithBot.bot_lt_coe i
  · obtain ⟨j, hj⟩ := Finset.max_of_nonempty hne
    rw [hj]
    exact WithBot.coe_lt_coe.mpr (hlt j (Finset.mem_of_max hj))

/-- The products `u · g · v`. -/
def sandwich (x : A × ι × ι) : A := b x.2.1 * x.1 * b x.2.2

/-- The span of the `u · g · v` (`g ∈ 𝒢`) of leading monomial at most `a`. -/
def lowSpan (G : Set A) (a : WithBot ι) : Submodule R A :=
  Submodule.span R (sandwich b '' {x | x.1 ∈ G ∧ (sandwich b x ≠ 0 → LM b (sandwich b x) ≤ a)})

lemma lowSpan_mono (G : Set A) {a a' : WithBot ι} (h : a ≤ a') :
    lowSpan b G a ≤ lowSpan b G a' :=
  Submodule.span_mono (Set.image_mono fun _ hx => ⟨hx.1, fun h0 => (hx.2 h0).trans h⟩)

lemma lowSpan_le_idealOf (G : Set A) (a : WithBot ι) : lowSpan b G a ≤ idealOf b G :=
  Submodule.span_mono (by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.1, hx.1, x.2.1, x.2.2, rfl⟩)

/-- The normal words of `𝒢`: basis indices that are the leading monomial of no nonzero
`u · g · v` with `g ∈ 𝒢`. -/
def normalIdx (G : Set A) : Set ι :=
  {i | ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 → LM b (b u * g * b v) ≠ (i : WithBot ι)}

/-- The span of the normal words of index at most `a`. -/
def normLow (G : Set A) (a : WithBot ι) : Submodule R A :=
  Submodule.span R (b '' {i | i ∈ normalIdx b G ∧ (i : WithBot ι) ≤ a})

lemma normLow_mono (G : Set A) {a a' : WithBot ι} (h : a ≤ a') :
    normLow b G a ≤ normLow b G a' :=
  Submodule.span_mono (Set.image_mono fun _ hx => ⟨hx.1, hx.2.trans h⟩)

lemma normLow_le (G : Set A) (a : WithBot ι) :
    normLow b G a ≤ Submodule.span R (b '' normalIdx b G) :=
  Submodule.span_mono (Set.image_mono fun _ hx => hx.1)

/-- **Division algorithm for a unital `𝒢`, over any commutative ring.** Every `f` with
`LM f = a` is a sum of an element of `lowSpan 𝒢 a` and a combination of normal words `≤ a`. -/
theorem mem_lowSpan_sup_normLow [Nontrivial R] (G : Set A)
    (hU : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 → IsUnit (LC b (b u * g * b v))) :
    ∀ a : WithBot ι, ∀ f : A, LM b f = a → f ∈ lowSpan b G a ⊔ normLow b G a := by
  intro a
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    intro f hfa
    by_cases hf : f = 0
    · rw [hf]; exact zero_mem _
    obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hf
    subst hfa
    by_cases hN : i ∈ normalIdx b G
    · set c := b.repr f i
      have hlt := LM_sub_lt b hi (LM_basis b i) c (by simp [c])
      have h1 := ih _ (hi ▸ hlt) _ rfl
      have h1' : f - c • b i ∈ lowSpan b G (LM b f) ⊔ normLow b G (LM b f) :=
        sup_le_sup (lowSpan_mono b G (le_of_lt (hi ▸ hlt)))
          (normLow_mono b G (le_of_lt (hi ▸ hlt))) h1
      have hbi : c • b i ∈ normLow b G (LM b f) :=
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, ⟨hN, hi.ge⟩, rfl⟩)
      have := add_mem h1' (Submodule.mem_sup_right hbi)
      rwa [sub_add_cancel] at this
    · simp only [normalIdx, Set.mem_setOf_eq, not_forall, not_not] at hN
      obtain ⟨g, hg, u, v, hw0, hwi⟩ := hN
      set w := b u * g * b v
      have hLC : LC b w = b.repr w i := by simp [LC, hwi]
      obtain ⟨μ, hμ⟩ := hU g hg u v hw0
      set c := b.repr f i * ↑μ⁻¹
      have hc : b.repr f i = c * b.repr w i := by
        rw [← hLC, ← hμ]; simp [c, mul_assoc]
      have hlt := LM_sub_lt b hi hwi c hc
      have h1 := ih _ (hi ▸ hlt) _ rfl
      have h1' : f - c • w ∈ lowSpan b G (LM b f) ⊔ normLow b G (LM b f) :=
        sup_le_sup (lowSpan_mono b G (le_of_lt (hi ▸ hlt)))
          (normLow_mono b G (le_of_lt (hi ▸ hlt))) h1
      have hwl : c • w ∈ lowSpan b G (LM b f) :=
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨(g, u, v), ⟨hg, fun _ => (hwi.trans hi.symm).le⟩, rfl⟩)
      have := add_mem h1' (Submodule.mem_sup_left hwl)
      rwa [sub_add_cancel] at this

/-- For a unital `𝒢` the ideal `(𝒢)` and the normal words always span `A`. -/
theorem codisjoint_normal [Nontrivial R] (G : Set A)
    (hU : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 → IsUnit (LC b (b u * g * b v))) :
    Codisjoint (idealOf b G) (Submodule.span R (b '' normalIdx b G)) := by
  rw [codisjoint_iff, eq_top_iff]
  intro f _
  exact sup_le_sup (lowSpan_le_idealOf b G _) (normLow_le b G _)
    (mem_lowSpan_sup_normLow b G hU _ f rfl)

/-- A Gröbner basis (Def. 5.1) has the leading-monomial property, over any ring. -/
lemma LM_of_isGroebnerBasis {G : Set A} (hG : IsGroebnerBasis b G) :
    ∀ f ∈ idealOf b G, f ≠ 0 → ∃ g ∈ G, ∃ u v : ι, b u * g * b v ≠ 0 ∧
      LM b (b u * g * b v) = LM b f := by
  intro f hf hf0
  obtain ⟨K, l, hK, hsum, hle⟩ := hG f hf
  obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hf0
  by_contra hno
  push_neg at hno
  have hcoef : b.repr f i = 0 := by
    rw [hsum, map_sum, Finsupp.finset_sum_apply]
    refine Finset.sum_eq_zero fun x hx => ?_
    rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
    by_cases h0 : b x.2.1 * x.1 * b x.2.2 = 0
    · rw [h0, map_zero, Finsupp.zero_apply, mul_zero]
    have hlt : LM b (b x.2.1 * x.1 * b x.2.2) < (i : WithBot ι) :=
      lt_of_le_of_ne (hi ▸ hle x hx h0) (hi ▸ hno x.1 (hK x hx) x.2.1 x.2.2 h0)
    rw [repr_eq_zero_of_LM_lt b hlt, mul_zero]
  exact Finsupp.mem_support_iff.mp (mem_support_of_LM b hi) hcoef

/-- **Def. 5.1 ⇔ normal forms span a complement, over any commutative ring, for unital `𝒢`.**
`𝒢` is a Gröbner basis (Def. 5.1) exactly when `A = (𝒢) ⊕ span(normal words)`; then the normal
words give a basis of `A / (𝒢)`. -/
theorem isGroebnerBasis_iff_isCompl_of_unital [Nontrivial R] (G : Set A)
    (hU : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 → IsUnit (LC b (b u * g * b v))) :
    IsGroebnerBasis b G ↔
      IsCompl (idealOf b G) (Submodule.span R (b '' normalIdx b G)) := by
  constructor
  · intro hG
    refine ⟨?_, codisjoint_normal b G hU⟩
    rw [Submodule.disjoint_def]
    intro x hxI hxN
    by_contra hx
    obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hx
    obtain ⟨g, hg, u, v, hw0, hw⟩ := LM_of_isGroebnerBasis b hG x hxI hx
    have hiN : i ∈ normalIdx b G := by
      have hs := (b.mem_span_image).mp hxN
      exact hs (mem_support_of_LM b hi)
    exact hiN g hg u v hw0 (hw.trans hi)
  · intro hC h hh
    obtain ⟨y, hy, z, hz, hyz⟩ := Submodule.mem_sup.mp (mem_lowSpan_sup_normLow b G hU _ h rfl)
    have hzI : z ∈ idealOf b G := by
      have : z = h - y := by rw [← hyz, add_sub_cancel_left]
      rw [this]; exact sub_mem hh (lowSpan_le_idealOf b G _ hy)
    have hz0 : z = 0 :=
      (Submodule.disjoint_def.mp hC.disjoint) z hzI (normLow_le b G _ hz)
    rw [hz0, add_zero] at hyz
    subst hyz
    obtain ⟨l, hl, hsum⟩ := (Finsupp.mem_span_image_iff_linearCombination R).mp hy
    refine ⟨l.support, l, fun x hx => (hl hx).1, ?_, fun x hx => (hl hx).2⟩
    rw [← hsum, Finsupp.linearCombination_apply, Finsupp.sum]
    rfl

/-- **Def. 5.1 for a unital `𝒢`** (Def. 5.2) gives the direct sum of Theorem 2(2). -/
theorem isCompl_of_isUnital_of_isGroebnerBasis [Nontrivial R] {G : Set A} (hU : IsUnital b G)
    (hG : IsGroebnerBasis b G) :
    IsCompl (idealOf b G) (Submodule.span R (b '' normalIdx b G)) :=
  (isGroebnerBasis_iff_isCompl_of_unital b G fun g hg u v h0 => (hU g hg).2 u v h0).mp hG

/-- **Theorem 2(1), unital case over any ring:** `A / (𝒢)` is free, with basis the normal
words. -/
def quotientBasis [Nontrivial R] {G : Set A} (hU : IsUnital b G) (hG : IsGroebnerBasis b G) :
    Module.Basis (normalIdx b G) R (A ⧸ idealOf b G) := by
  have hli : LinearIndependent R (b ∘ (Subtype.val : normalIdx b G → ι)) :=
    b.linearIndependent.comp _ Subtype.val_injective
  have heq : Submodule.span R (Set.range (b ∘ (Subtype.val : normalIdx b G → ι))) =
      Submodule.span R (b '' normalIdx b G) := by
    rw [Set.range_comp, Subtype.range_coe]
  exact ((Module.Basis.span hli).map (LinearEquiv.ofEq _ _ heq)).map
    (Submodule.quotientEquivOfIsCompl _ _ (isCompl_of_isUnital_of_isGroebnerBasis b hU hG)).symm

/-- For a Gröbner basis the normal words of `𝒢` are exactly the indices of `Õ((𝒢))` (Def. 4):
the basis elements that are the leading monomial of no element of the ideal. -/
theorem tildeIndex_eq_normalIdx {G : Set A} (hG : IsGroebnerBasis b G) :
    tildeIndex b (idealOf b G : Set A) = normalIdx b G := by
  refine le_antisymm (fun i hi g hg u v _ => hi _ (Submodule.subset_span ⟨g, hg, u, v, rfl⟩))
    fun i hi h hh heq => ?_
  have h0 : h ≠ 0 := by
    rintro rfl
    rw [LM_eq_bot_iff b 0 |>.mpr rfl] at heq
    exact WithBot.bot_ne_coe heq
  obtain ⟨g, hg, u, v, hw0, hw⟩ := LM_of_isGroebnerBasis b hG h hh h0
  exact hi g hg u v hw0 (hw.trans heq)

/-- **Theorem 2 of Leitner–Pawloski, unital case, any commutative ring `R`, any `A` free on a
well-ordered monomial basis.** If `𝒢` is unital (Def. 5.2) and a Gröbner basis (Def. 5.1) then
(2) `A = (𝒢) ⊕ Õ((𝒢))` and (1) `A / (𝒢) ≅ Õ((𝒢))`, a free `R`-module
(`remainderModuleTilde_free`).

Cited result: arxiv-math-0409565v2#theorem:2 -/
theorem theorem2_unital [Nontrivial R] {G : Set A} (hU : IsUnital b G)
    (hG : IsGroebnerBasis b G) :
    IsCompl (idealOf b G) (remainderModuleTilde b (idealOf b G : Set A)) ∧
      Nonempty ((A ⧸ idealOf b G) ≃ₗ[R] remainderModuleTilde b (idealOf b G : Set A)) := by
  have hC := isCompl_of_isUnital_of_isGroebnerBasis b hU hG
  have heq : remainderModuleTilde b (idealOf b G : Set A) =
      Submodule.span R (b '' normalIdx b G) := by
    rw [remainderModuleTilde, ← tildeIndex_eq_normalIdx b hG]; rfl
  rw [heq]
  exact ⟨hC, ⟨Submodule.quotientEquivOfIsCompl _ _ hC⟩⟩

end

end UGB.UnitalGroebner.NormalFormsRing
