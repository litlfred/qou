import UGB.UnitalGroebner.NormalFormsRing

/-!
# Theorem 8 (Buchberger), forward direction, over a commutative ring

Setting of §2 of Leitner–Pawloski (`UGB.UnitalGroebner.Defs`): `R` a commutative ring, `A` an
`R`-algebra free on a monomial basis `b : Basis ι R A` with a well-ordered index set.

The division algorithm of the paper, run on `f` against a unital `𝒢`, ends with
`f = r + f̃` where `f̃ = Σ λᵢ uᵢ · hᵢ · vᵢ` lies in the ideal `(𝒢)` and every term of `r` is a
multiple of a *normal word*: a basis element that is the leading monomial of no nonzero
`u · g · v` (`g ∈ 𝒢`). Such a decomposition exists for every `f`
(`NormalFormsRing.mem_lowSpan_sup_normLow`, the division algorithm by well-founded recursion).

* `sPoly_mem_idealOf`: an S-polynomial (Def. 5.3) of two elements of `𝒢` lies in `(𝒢)`.
* `remainder_eq_zero_of_isGroebnerBasis`: if `𝒢` is a Gröbner basis (Def. 5.1), every element
  of `(𝒢)` has remainder `0` in every such decomposition.
* `buchberger_forward`: hence, for a unital Gröbner basis, every S-polynomial of elements of
  `𝒢` has a division decomposition, and the remainder of each one is `0`.

The converse direction of Theorem 8 is not formalised here.

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, §2 Algorithm,
--      Defs. 5.1–5.3, Thm. 8.
-/

namespace UGB.UnitalGroebner.Buchberger

open UGB.UnitalGroebner.Defs UGB.UnitalGroebner.NormalFormsRing

noncomputable section

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι R A)

/-- An S-polynomial `λ u · g · v − λ' u' · g' · v'` (Def. 5.3) of `g, g' ∈ 𝒢` lies in `(𝒢)`. -/
theorem sPoly_mem_idealOf {G : Set A} {g g' : A} (hg : g ∈ G) (hg' : g' ∈ G)
    (u u' v v' : ι) (l l' : R) : sPoly b g g' u u' v v' l l' ∈ idealOf b G := by
  unfold sPoly idealOf
  exact sub_mem (Submodule.smul_mem _ _ (Submodule.subset_span ⟨g, hg, u, v, rfl⟩))
    (Submodule.smul_mem _ _ (Submodule.subset_span ⟨g', hg', u', v', rfl⟩))

/-- **Zero remainder for elements of the ideal.** If `𝒢` is a Gröbner basis (Def. 5.1) and
`f ∈ (𝒢)` is written `f = r + f̃` with `f̃ ∈ (𝒢)` and `r` a combination of normal words, then
`r = 0`: `r = f − f̃` lies in `(𝒢)`, so if it were nonzero its leading monomial would be the
leading monomial of some nonzero `u · g · v`, which no normal word is. -/
theorem remainder_eq_zero_of_isGroebnerBasis {G : Set A} (hG : IsGroebnerBasis b G)
    {f r ft : A} (hf : f ∈ idealOf b G) (hdec : f = r + ft)
    (hr : r ∈ Submodule.span R (b '' normalIdx b G)) (hft : ft ∈ idealOf b G) : r = 0 := by
  have hrI : r ∈ idealOf b G := by
    have : r = f - ft := by rw [hdec, add_sub_cancel_right]
    rw [this]
    exact sub_mem hf hft
  by_contra hx
  obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hx
  obtain ⟨g, hg, u, v, hw0, hw⟩ := LM_of_isGroebnerBasis b hG r hrI hx
  have hiN : i ∈ normalIdx b G := (b.mem_span_image).mp hr (mem_support_of_LM b hi)
  exact hiN g hg u v hw0 (hw.trans hi)

/-- **Theorem 8 (Buchberger), direction ⇒, any commutative ring.** Let `𝒢` be unital
(every nonzero `u · g · v` has a unit leading coefficient) and a Gröbner basis (Def. 5.1). Then
for every S-polynomial `S` of elements of `𝒢`:
1. the division algorithm applies: `S = r + f̃` with `f̃ ∈ (𝒢)` and `r` a combination of
   normal words;
2. every such decomposition has remainder `r = 0`. -/
theorem buchberger_forward [Nontrivial R] {G : Set A}
    (hU : ∀ g ∈ G, ∀ u v : ι, b u * g * b v ≠ 0 → IsUnit (LC b (b u * g * b v)))
    (hG : IsGroebnerBasis b G) {g g' : A} (hg : g ∈ G) (hg' : g' ∈ G)
    (u u' v v' : ι) (l l' : R) :
    (∃ r ft : A, sPoly b g g' u u' v v' l l' = r + ft ∧
        r ∈ Submodule.span R (b '' normalIdx b G) ∧ ft ∈ idealOf b G) ∧
      ∀ r ft : A, sPoly b g g' u u' v v' l l' = r + ft →
        r ∈ Submodule.span R (b '' normalIdx b G) → ft ∈ idealOf b G → r = 0 := by
  refine ⟨?_, fun r ft hdec hr hft =>
    remainder_eq_zero_of_isGroebnerBasis b hG (sPoly_mem_idealOf b hg hg' u u' v v' l l')
      hdec hr hft⟩
  have h := sup_le_sup (lowSpan_le_idealOf b G _) (normLow_le b G _)
    (mem_lowSpan_sup_normLow b G hU _ (sPoly b g g' u u' v v' l l') rfl)
  obtain ⟨y, hy, z, hz, hyz⟩ := Submodule.mem_sup.mp h
  exact ⟨z, y, by rw [← hyz, add_comm], hz, hy⟩

end

end UGB.UnitalGroebner.Buchberger
