import UGB.UnitalGroebner.Definitions
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# Normal forms over a field (Propositions 3.1.5 and 3.1.6)

Let `k` be a field and `A` a `k`-algebra with a monomial basis `b : Basis ι k A`, `ι` well
ordered. The leading monomial `LM` and the remainder module `O(I)` (the span of the basis
elements that are the leading monomial of no element of `I`) are those of
`UGB.UnitalGroebner.Defs`.

* `isCompl_remainderModule` (Prop. 3.1.5; Li 2002, 2.3 Thm. 3.1): for every subspace `I`,
  `A = I ⊕ O(I)`, hence `A/I ≅ O(I)` (`quotientEquivRemainder`).
* `isGroebnerBasis_of_LM` (Prop. 3.1.6; Li 2002, 2.4 Prop. 4.2): if `I` is a two-sided ideal,
  `𝒢 ⊆ I`, and every leading monomial of a nonzero `f ∈ I` is the leading monomial of some
  `u · g · v` (`g ∈ 𝒢`, `u, v` basis elements), then `𝒢` generates `I` and is a Gröbner basis of
  it in the sense of Def. 5.1 of Leitner–Pawloski. The hypothesis is the statement that the
  leading monomials of `𝒢` generate those of `I`, read through `LM(u · g · v)`, which is
  `u · LM(g) · v` in a free algebra with an admissible order.
* `isGroebnerBasis_iff_isCompl`: over a field, Def. 5.1 holds exactly when the span of the normal
  words (basis elements that are the leading monomial of no nonzero `u · g · v`) is a complement
  of the ideal `(𝒢)`, so the normal words give a basis of `A / (𝒢)`.

Both are proved by induction on the leading monomial, which is well founded.

-- Ref: [li2002] H. Li, Noncommutative Gröbner bases and filtered-graded transfer, LNM 1795.
-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Props. 3.1.5, 3.1.6.
-/

namespace GroebnerShirshov

open UGB.UnitalGroebner.Defs

noncomputable section

set_option linter.unusedSectionVars false

variable {k : Type*} [Field k] {A : Type*} [Ring A] [Algebra k A]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι k A)

lemma LM_basis (i : ι) : LM b (b i) = i := by
  simp [LM, Module.Basis.repr_self, Finsupp.support_single_ne_zero]

lemma mem_support_of_LM {f : A} {i : ι} (h : LM b f = i) : i ∈ (b.repr f).support :=
  Finset.mem_of_max h

lemma le_of_mem_support {f : A} {i j : ι} (h : LM b f = i) (hj : j ∈ (b.repr f).support) :
    j ≤ i := by
  have := Finset.le_max hj
  rw [show (b.repr f).support.max = LM b f from rfl, h] at this
  exact WithBot.coe_le_coe.mp this

/-- Cancelling the leading term lowers the leading monomial. -/
lemma LM_sub_lt {f g : A} {i : ι} (hf : LM b f = i) (hg : LM b g = i) (c : k)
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

lemma LM_coe_of_ne_zero {f : A} (hf : f ≠ 0) : ∃ i : ι, LM b f = i := by
  rcases h : LM b f with _ | i
  · exact absurd ((LM_eq_bot_iff b f).mp h) hf
  · exact ⟨i, rfl⟩

/-- **Proposition 3.1.5.** Over a field, every subspace `I` has the complement `O(I)`. -/
theorem isCompl_remainderModule (I : Submodule k A) :
    IsCompl I (remainderModuleTilde b (I : Set A)) := by
  constructor
  · rw [Submodule.disjoint_def]
    intro x hxI hxO
    by_contra hx
    obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hx
    have hsub := (b.mem_span_image).mp hxO
    exact hsub (mem_support_of_LM b hi) x hxI hi
  · rw [codisjoint_iff, eq_top_iff]
    intro f _
    suffices key : ∀ a : WithBot ι, ∀ f : A, LM b f = a →
        f ∈ I ⊔ remainderModuleTilde b (I : Set A) from key _ f rfl
    intro a
    induction a using WellFoundedLT.induction with
    | _ a ih =>
      intro f hfa
      by_cases hf : f = 0
      · rw [hf]; exact zero_mem _
      obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hf
      subst hfa
      by_cases hT : i ∈ tildeIndex b (I : Set A)
      · set c := b.repr f i
        have hlt := LM_sub_lt b hi (LM_basis b i) c (by simp [c])
        have h1 := ih _ (hi ▸ hlt) _ rfl
        have : f = (f - c • b i) + c • b i := (sub_add_cancel _ _).symm
        rw [this]
        refine add_mem h1 (Submodule.mem_sup_right (Submodule.smul_mem _ _ ?_))
        exact Submodule.subset_span ⟨i, hT, rfl⟩
      · simp only [tildeIndex, Set.mem_setOf_eq, not_forall, not_not] at hT
        obtain ⟨h, hhI, hhi⟩ := hT
        have hh0 : b.repr h i ≠ 0 := Finsupp.mem_support_iff.mp (mem_support_of_LM b hhi)
        set c := b.repr f i / b.repr h i
        have hlt := LM_sub_lt b hi hhi c (by simp [c, div_mul_cancel₀ _ hh0])
        have h1 := ih _ (hi ▸ hlt) _ rfl
        have : f = (f - c • h) + c • h := (sub_add_cancel _ _).symm
        rw [this]
        exact add_mem h1 (Submodule.mem_sup_left (Submodule.smul_mem _ _ hhI))

/-- **Proposition 3.1.5.** `A / I ≅ O(I)`. -/
def quotientEquivRemainder (I : Submodule k A) :
    (A ⧸ I) ≃ₗ[k] remainderModuleTilde b (I : Set A) :=
  Submodule.quotientEquivOfIsCompl _ _ (isCompl_remainderModule b I)

/-- The products `u · g · v`. -/
def sandwich (x : A × ι × ι) : A := b x.2.1 * x.1 * b x.2.2

/-- The span of the `u · g · v` (`g ∈ 𝒢`) of leading monomial at most `a`. -/
def lowSpan (G : Set A) (a : WithBot ι) : Submodule k A :=
  Submodule.span k (sandwich b '' {x | x.1 ∈ G ∧ (sandwich b x ≠ 0 → LM b (sandwich b x) ≤ a)})

lemma lowSpan_mono (G : Set A) {a a' : WithBot ι} (h : a ≤ a') : lowSpan b G a ≤ lowSpan b G a' :=
  Submodule.span_mono (Set.image_mono fun _ hx => ⟨hx.1, fun h0 => (hx.2 h0).trans h⟩)

/-- The criterion behind Proposition 3.1.6: if every `u · g · v` lies in `I` and every leading
monomial of a nonzero `f ∈ I` is the leading monomial of some nonzero `u · g · v`, then `𝒢`
generates `I` and is a Gröbner basis (Def. 5.1). -/
theorem isGroebnerBasis_of_LM' (I : Submodule k A) (G : Set A)
    (hsand : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ∈ I)
    (hLM : ∀ f ∈ I, f ≠ 0 → ∃ g ∈ G, ∃ u v : ι, b u * g * b v ≠ 0 ∧
      LM b (b u * g * b v) = LM b f) :
    idealOf b G = I ∧ IsGroebnerBasis b G := by
  have key : ∀ a : WithBot ι, ∀ f ∈ I, LM b f = a → f ∈ lowSpan b G a := by
    intro a
    induction a using WellFoundedLT.induction with
    | _ a ih =>
      intro f hfI hfa
      by_cases hf : f = 0
      · rw [hf]; exact zero_mem _
      obtain ⟨g, hg, u, v, hw0, hw⟩ := hLM f hfI hf
      obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hf
      subst hfa
      set w := b u * g * b v
      have hwi : LM b w = i := hw.trans hi
      have hw_ne : b.repr w i ≠ 0 := Finsupp.mem_support_iff.mp (mem_support_of_LM b hwi)
      set c := b.repr f i / b.repr w i
      have hlt := LM_sub_lt b hi hwi c (by simp [c, div_mul_cancel₀ _ hw_ne])
      have hwI : w ∈ I := hsand g hg u v
      have h1 := lowSpan_mono b G (le_of_lt (hi ▸ hlt))
        (ih _ (hi ▸ hlt) _ (sub_mem hfI (I.smul_mem c hwI)) rfl)
      have hwl : w ∈ lowSpan b G (LM b f) :=
        Submodule.subset_span ⟨(g, u, v), ⟨hg, fun _ => hw.le⟩, rfl⟩
      have hsum := add_mem h1 (Submodule.smul_mem _ c hwl)
      rwa [sub_add_cancel] at hsum
  have hle : ∀ a, lowSpan b G a ≤ idealOf b G := fun a =>
    Submodule.span_mono (by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨x.1, hx.1, x.2.1, x.2.2, rfl⟩)
  have hideal : idealOf b G ≤ I := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨g, hg, u, v, rfl⟩
    exact hsand g hg u v
  refine ⟨le_antisymm hideal fun f hf => hle _ (key _ f hf rfl), fun h hh => ?_⟩
  obtain ⟨l, hl, hsum⟩ := (Finsupp.mem_span_image_iff_linearCombination k).mp
    (key _ h (hideal hh) rfl)
  refine ⟨l.support, l, fun x hx => (hl hx).1, ?_, fun x hx => (hl hx).2⟩
  rw [← hsum, Finsupp.linearCombination_apply, Finsupp.sum]
  rfl

/-- **Proposition 3.1.6.** Over a field, let `I` be a two-sided ideal and `𝒢 ⊆ I` such that the
leading monomial of every nonzero `f ∈ I` is the leading monomial of some `u · g · v`. Then `𝒢`
generates `I` and is a Gröbner basis (Def. 5.1). -/
theorem isGroebnerBasis_of_LM (I : Submodule k A) (hI : ∀ x ∈ I, ∀ u v : ι, b u * x * b v ∈ I)
    (G : Set A) (hGI : G ⊆ I)
    (hLM : ∀ f ∈ I, f ≠ 0 → ∃ g ∈ G, ∃ u v : ι, b u * g * b v ≠ 0 ∧
      LM b (b u * g * b v) = LM b f) :
    idealOf b G = I ∧ IsGroebnerBasis b G :=
  isGroebnerBasis_of_LM' b I G (fun g hg u v => hI g (hGI hg) u v) hLM

/-- The normal words of `𝒢`: basis elements that are the leading monomial of no nonzero
`u · g · v` with `g ∈ 𝒢`. -/
def normalIdx (G : Set A) : Set ι :=
  {i | ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 → LM b (b u * g * b v) ≠ (i : WithBot ι)}

/-- A Gröbner basis (Def. 5.1) has the leading-monomial property. -/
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
    rw [Finsupp.notMem_support_iff.mp, mul_zero]
    intro hmem
    obtain ⟨j, hj⟩ := LM_coe_of_ne_zero b h0
    have := le_of_mem_support b hj hmem
    rw [hj] at hlt
    exact absurd (WithBot.coe_lt_coe.mp hlt) (not_lt.mpr this)
  exact Finsupp.mem_support_iff.mp (mem_support_of_LM b hi) hcoef

/-- **Def. 5.1 ⇔ normal forms form a basis**, over a field: `𝒢` is a Gröbner basis exactly when
the span of its normal words is a complement of the ideal it generates, i.e. the normal words
give a basis of `A / (𝒢)`. -/
theorem isGroebnerBasis_iff_isCompl (G : Set A) :
    IsGroebnerBasis b G ↔
      IsCompl (idealOf b G) (Submodule.span k (b '' normalIdx b G)) := by
  set I := idealOf b G
  have hsand : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ∈ I := fun g hg u v =>
    Submodule.subset_span ⟨g, hg, u, v, rfl⟩
  have hsub : tildeIndex b (I : Set A) ⊆ normalIdx b G := fun i hi g hg u v _ =>
    hi _ (hsand g hg u v)
  have htilde : remainderModuleTilde b (I : Set A) = Submodule.span k (b '' tildeIndex b I) := rfl
  constructor
  · intro hG
    have hLM := LM_of_isGroebnerBasis b hG
    have heq : tildeIndex b (I : Set A) = normalIdx b G := by
      refine le_antisymm hsub fun i hi h hh heq => ?_
      have h0 : h ≠ 0 := by
        rintro rfl
        rw [LM_eq_bot_iff b 0 |>.mpr rfl] at heq
        exact WithBot.bot_ne_coe heq
      obtain ⟨g, hg, u, v, hw0, hw⟩ := hLM h hh h0
      exact hi g hg u v hw0 (hw.trans heq)
    have := isCompl_remainderModule b I
    rwa [htilde, heq] at this
  · intro hC
    have hO := isCompl_remainderModule b I
    rw [htilde] at hO
    have hle : Submodule.span k (b '' tildeIndex b (I : Set A)) ≤
        Submodule.span k (b '' normalIdx b G) := Submodule.span_mono (Set.image_mono hsub)
    have hEq : Submodule.span k (b '' normalIdx b G) ≤
        Submodule.span k (b '' tildeIndex b (I : Set A)) := by
      intro x hx
      have hx' : x ∈ I ⊔ Submodule.span k (b '' tildeIndex b (I : Set A)) := by
        rw [hO.sup_eq_top]; exact Submodule.mem_top
      obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp hx'
      have hyN : y ∈ Submodule.span k (b '' normalIdx b G) := by
        have := sub_mem hx (hle hz)
        rwa [add_sub_cancel_right] at this
      have hy0 : y = 0 := (Submodule.disjoint_def.mp hC.disjoint) y hy hyN
      rw [hy0, zero_add]; exact hz
    refine (isGroebnerBasis_of_LM' b I G hsand fun f hf hf0 => ?_).2
    obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hf0
    have hiT : i ∉ tildeIndex b (I : Set A) := fun hT => hT f hf hi
    have hiN : i ∉ normalIdx b G := by
      intro hN
      have hmem : b i ∈ Submodule.span k (b '' tildeIndex b (I : Set A)) :=
        hEq (Submodule.subset_span ⟨i, hN, rfl⟩)
      have hs := (b.mem_span_image).mp hmem
      exact hiT (hs (by simp [Module.Basis.repr_self, Finsupp.support_single_ne_zero]))
    simp only [normalIdx, Set.mem_setOf_eq, not_forall, not_not] at hiN
    obtain ⟨g, hg, u, v, hw0, hw⟩ := hiN
    exact ⟨g, hg, u, v, hw0, hw.trans hi.symm⟩

end

end GroebnerShirshov
