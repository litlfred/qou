import QOU.GrobnerShirshov.HeckeCompletion

/-!
# `prop:nuclear-groebner-reduction`: the completed Hecke system is a Gröbner–Shirshov basis

Resolving declaration for
[`prop:nuclear-groebner-reduction`](../../../nuclear-interactions/nuclear-groebner-reduction.md).
For real `q > 0`, `q ≠ 1` (`HeckeParams`) and `n ≥ 1` generators, the completed rewriting system
(Hecke relation, far commutativity, Bokut–Shiao family) is a Gröbner–Shirshov basis for the
length-lexicographic order, every rule has unit leading coefficient, every element reduces to a
normal form (termination: `normal_form_exists`, by well-founded induction on
`reduction_well_founded`), and any two normal forms that reduction reaches from the same element
agree coefficientwise. The statement over `ℤ[q, q⁻¹]` is not formalised here
(`rem:nuclear-groebner-reduction-scope`).
-/

namespace QOU.GrobnerShirshov.Hecke

open UGB.GrobnerShirshov

/-- **Proposition `prop:nuclear-groebner-reduction`** (resolving declaration). -/
theorem nuclear_groebner_reduction_statement {n : ℕ} (hn : 0 < n) (hp : HeckeParams) :
    IsGrobnerShirshovBasis (HeckeGen n) ℝ (heckeOrder n)
      (heckeCompletedRewritingSystem n hn hp) ∧
    (∀ r ∈ (heckeCompletedRewritingSystem n hn hp).rules, IsUnit (r.lc (heckeOrder n))) ∧
    (∀ f : AlgElement (HeckeGen n) ℝ, ∃ nf : AlgElement (HeckeGen n) ℝ,
      ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp) f nf) ∧
    (∀ f nf₁ nf₂ : AlgElement (HeckeGen n) ℝ,
      ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp) f nf₁ →
      ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hp) f nf₂ →
      AlgElement.CoeffEq nf₁ nf₂) :=
  ⟨heckeCompleted_isGrobnerShirshovBasis hn hp, heckeCompleted_rules_lc_isUnit hn hp,
    fun f => normal_form_exists (heckeOrder n) _ (heckeCompleted_rules_lc_isUnit hn hp) f,
    fun f nf₁ nf₂ h₁ h₂ => heckeCompleted_normalForm_unique hn hp f nf₁ nf₂ h₁ h₂⟩

end QOU.GrobnerShirshov.Hecke
