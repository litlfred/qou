import UGB.GrobnerShirshov.NormalFormBasisProof
import Mathlib.Tactic.TFAE

/-!
# The Composition–Diamond lemma as an equivalence

`NormalFormBasisProof.lean` proves that a Gröbner–Shirshov basis `Σ` with unit leading
coefficients over a commutative ring `k` presents an algebra `A = k⟨G⟩ / (Σ)` in which the
classes of the normal-form monomials are a `k`-basis. This file proves the converse, and with it
the whole one-object case of Bokut–Chen–Li, Theorem 4.4. For a rewriting system with unit leading
coefficients the following are equivalent (`compositionDiamond_tfae`):

1. `Σ` is a Gröbner–Shirshov basis: every S-polynomial reduces to zero;
2. the leading monomial of every nonzero element of the ideal contains the leading monomial of a
   rule (`IdealLeadingWords`);
3. an element of the ideal supported on normal-form monomials is zero (`NormalFormsAvoidIdeal`);
4. the classes of the normal-form monomials are linearly independent in `A`;
5. the classes of the normal-form monomials are a `k`-basis of `A`.

## The argument for the converse

An S-polynomial is a combination of two rules in monomial contexts, so it lies in the ideal
(`mk_overlap_spoly_mem`, `mk_inclusion_spoly_mem`). It has a normal form `n`, because the leading
coefficients are units, and `n` lies in the ideal too, because a reduction step moves an element
within its coset. Writing `n` as a combination of normal-form monomials gives a linear relation
between their classes in `A`. If those classes are independent then every coefficient of `n` is
zero, so the S-polynomial reduces to zero.

Clause 2 follows from clause 3 because reduction does not change the coefficient of a leading
monomial that is itself in normal form (`MultiStep.coeff_top`): each step acts at a smaller
monomial and changes only coefficients at or below it.

## References

- L. A. Bokut, Y. Chen, Y. Li, *Gröbner–Shirshov bases for categories*,
  arXiv:1101.1563, Theorem 4.4 and the Remark after it.
- G. M. Bergman, *The diamond lemma for ring theory*, Adv. Math. 29 (1978), Theorem 1.2.
-/

namespace UGB.GrobnerShirshov.NFBasis

open UGB.GrobnerShirshov AlgElement

universe u v

variable {G : Type u} [DecidableEq G] {k : Type v} [CommRing k]
variable {ord : AdmissibleOrder G} {sys : RewritingSystem G k}

/-! ## §1  S-polynomials lie in the ideal -/

/-- A combination `c • (a·r·b) − d • (a'·s·b')` of two rules in contexts lies in the ideal. -/
theorem mk_sub_smul_mem {r s : ReductionRule G k} (hr : r ∈ sys.rules) (hs : s ∈ sys.rules)
    (c d : k) (a b a' b' : Monomial G) :
    FreeAlg.mk (sub (smul c (contextMul a r.relation b))
      (smul d (contextMul a' s.relation b'))) ∈ systemIdeal sys := by
  have e : FreeAlg.mk (sub (smul c (contextMul a r.relation b))
      (smul d (contextMul a' s.relation b'))) =
      c • FreeAlg.mk (contextMul a r.relation b) -
        d • FreeAlg.mk (contextMul a' s.relation b') :=
    FreeAlg.ext fun m => by
      rw [coeff_sub, FreeAlg.coeff_smul, FreeAlg.coeff_smul, FreeAlg.coeff_mk, FreeAlg.coeff_mk,
        FreeAlg.coeff_mk, sub_coeff, smul_coeff, smul_coeff]
  rw [e]
  exact Submodule.sub_mem _ (Submodule.smul_mem _ _ (mem_systemIdeal_of_context hr a b))
    (Submodule.smul_mem _ _ (mem_systemIdeal_of_context hs a' b'))

/-- The S-polynomial of an overlap of two rules lies in the ideal. -/
theorem mk_overlap_spoly_mem (oc : OverlapComposition G k ord)
    (h₁ : oc.rule₁ ∈ sys.rules) (h₂ : oc.rule₂ ∈ sys.rules) :
    FreeAlg.mk oc.spoly ∈ systemIdeal sys :=
  mk_sub_smul_mem h₁ h₂ _ _ _ _ _ _

/-- The S-polynomial of an inclusion of two rules lies in the ideal. -/
theorem mk_inclusion_spoly_mem (ic : InclusionComposition G k ord)
    (h₁ : ic.inner ∈ sys.rules) (h₂ : ic.outer ∈ sys.rules) :
    FreeAlg.mk ic.spoly ∈ systemIdeal sys := by
  have e : FreeAlg.mk ic.spoly = FreeAlg.mk (sub
      (smul (ic.inner.lc ord) (contextMul [] ic.outer.relation []))
      (smul (ic.outer.lc ord) (contextMul ic.left ic.inner.relation ic.right))) :=
    FreeAlg.ext fun m => by
      simp only [FreeAlg.coeff_mk, InclusionComposition.spoly, sub_coeff, smul_coeff,
        contextMul_nil_nil_coeff]
  rw [e]
  exact mk_sub_smul_mem h₂ h₁ _ _ _ _ _ _

/-! ## §2  The other clauses of the lemma -/

/-- **Clause 3**: an element of the ideal supported on normal-form monomials is zero. -/
def NormalFormsAvoidIdeal (ord : AdmissibleOrder G) (sys : RewritingSystem G k) : Prop :=
  ∀ x ∈ systemIdeal sys, (∀ m, FreeAlg.coeff x m ≠ 0 → NormalFormMonomial ord sys m) → x = 0

/-- **Clause 2**: the greatest monomial occurring in an element of the ideal contains the leading
monomial of a rule. -/
def IdealLeadingWords (ord : AdmissibleOrder G) (sys : RewritingSystem G k) : Prop :=
  ∀ x ∈ systemIdeal sys, ∀ w, FreeAlg.coeff x w ≠ 0 →
    (∀ m, FreeAlg.coeff x m ≠ 0 → ¬ ord.lt w m) → ∃ r ∈ sys.rules, r.lm ord <:+: w

omit [DecidableEq G] in
/-- A nonzero element of `k⟨G⟩` has a greatest monomial. -/
theorem exists_top (ord : AdmissibleOrder G) {x : FreeAlg G k} (hx : x ≠ 0) :
    ∃ w, FreeAlg.coeff x w ≠ 0 ∧ ∀ m, FreeAlg.coeff x m ≠ 0 → ¬ ord.lt w m := by
  induction x using Quotient.inductionOn with
  | h f =>
    have hne : (liveSupport f).Nonempty := by
      by_contra h
      refine hx (FreeAlg.ext fun m => ?_)
      by_contra hm
      exact h ⟨m, (mem_liveSupport f m).mpr hm⟩
    obtain ⟨w, hw, hmax⟩ := ord.exists_max _ hne
    exact ⟨w, (mem_liveSupport f w).mp hw, fun m hm => hmax m ((mem_liveSupport f m).mpr hm)⟩

/-- One step keeps the coefficient of a normal-form monomial `w` above everything else, and
keeps `w` above everything else. -/
theorem SingleStep.coeff_top {f g : AlgElement G k} {w : Monomial G}
    (h : SingleStepReduction ord sys f g) (hw : NormalFormMonomial ord sys w)
    (htop : ∀ m, f.coeff m ≠ 0 → ¬ ord.lt w m) :
    g.coeff w = f.coeff w ∧ ∀ m, g.coeff m ≠ 0 → ¬ ord.lt w m := by
  obtain ⟨r, hr, a, b, c, hne, -, heq⟩ := h.exists_witness
  have hlt : ord.lt (a ++ r.lm ord ++ b) w := by
    rcases ord.trichotomy (a ++ r.lm ord ++ b) w with h | h | h
    · exact h
    · exact absurd ⟨a, b, h⟩ (hw r hr)
    · exact absurd h (htop _ hne)
  have hctx : ∀ m, (contextMul a r.relation b).coeff m ≠ 0 → ord.lt m w := by
    intro m hm
    obtain ⟨m', rfl, hm'⟩ := contextMul_shape hm
    by_cases he : m' = r.lm ord
    · rwa [he]
    · exact ord.lt_trans (ord.right_compat _ _ _ (ord.left_compat _ _ _
        (lt_leadingMonomial_of_coeff_ne_zero ord r.relation r.nonzero hm' he))) hlt
  have hz : ∀ m, ¬ ord.lt m w → g.coeff m = f.coeff m := by
    intro m hm
    have h0 : (contextMul a r.relation b).coeff m = 0 := by
      by_contra h
      exact hm (hctx m h)
    rw [heq m, sub_coeff, smul_coeff, h0, mul_zero, sub_zero]
  refine ⟨hz w (ord.irrefl w), fun m hm hwm => ?_⟩
  rw [hz m (ord.asymm hwm)] at hm
  exact htop m hm hwm

/-- **Reduction keeps the coefficient of a leading monomial in normal form.** -/
theorem MultiStep.coeff_top {f g : AlgElement G k} {w : Monomial G}
    (h : MultiStepReduction ord sys f g) (hw : NormalFormMonomial ord sys w)
    (htop : ∀ m, f.coeff m ≠ 0 → ¬ ord.lt w m) :
    g.coeff w = f.coeff w ∧ ∀ m, g.coeff m ≠ 0 → ¬ ord.lt w m := by
  induction h with
  | refl => exact ⟨rfl, htop⟩
  | step _ hs ih =>
    obtain ⟨e, t⟩ := SingleStep.coeff_top hs hw ih.2
    exact ⟨e.trans ih.1, t⟩

/-- A normal form of an element of the ideal is zero, under clause 3. -/
theorem isZero_of_mem (h : NormalFormsAvoidIdeal ord sys) {f n : AlgElement G k}
    (hf : FreeAlg.mk f ∈ systemIdeal sys) (hn : ReducesToNF ord sys f n) : n.isZero := by
  have hmem : FreeAlg.mk n ∈ systemIdeal sys := by
    simpa using Submodule.sub_mem _ hf (mk_sub_mem_of_multi hn.reduces)
  have h0 := h _ hmem fun m hm r hr => hn.is_normal r hr m hm
  intro m
  rw [← FreeAlg.coeff_mk n m, h0, FreeAlg.coeff_zero]

/-- **Clause 3 ⇒ clause 1.** -/
theorem isGrobnerShirshovBasis_of_avoid (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (h : NormalFormsAvoidIdeal ord sys) : IsGrobnerShirshovBasis G k ord sys where
  overlap_resolves oc h₁ h₂ :=
    ⟨nf hlc oc.spoly, nf_spec hlc _, isZero_of_mem h (mk_overlap_spoly_mem oc h₁ h₂)
      (nf_spec hlc _)⟩
  inclusion_resolves ic h₁ h₂ :=
    ⟨nf hlc ic.spoly, nf_spec hlc _, isZero_of_mem h (mk_inclusion_spoly_mem ic h₁ h₂)
      (nf_spec hlc _)⟩

/-- **Clause 3 ⇒ clause 2.** -/
theorem idealLeadingWords_of_avoid (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (h : NormalFormsAvoidIdeal ord sys) : IdealLeadingWords ord sys := by
  intro x hx w hw htop
  by_contra hno
  have hnw : NormalFormMonomial ord sys w := fun r hr hi => hno ⟨r, hr, hi⟩
  induction x using Quotient.inductionOn with
  | h f =>
    have hz := isZero_of_mem h hx (nf_spec hlc f)
    have e := (MultiStep.coeff_top (nf_spec hlc f).reduces hnw htop).1
    exact hw (e.symm.trans (hz w))

/-- **Clause 2 ⇒ clause 3.** No condition on the leading coefficients is needed. -/
theorem avoid_of_idealLeadingWords (h : IdealLeadingWords ord sys) :
    NormalFormsAvoidIdeal ord sys := by
  intro x hx hnf
  by_contra hne
  obtain ⟨w, hw, htop⟩ := exists_top ord hne
  obtain ⟨r, hr, hi⟩ := h x hx w hw htop
  exact hnf w hw r hr hi

/-! ## §3  Linear independence -/

variable [DecidableEq k]

/-- **Clause 4 ⇒ clause 3**: independent classes admit no relation in normal form. No condition
on the leading coefficients is needed. -/
theorem avoid_of_linearIndependent
    (h : LinearIndependent k (nfVec (ord := ord) (sys := sys))) :
    NormalFormsAvoidIdeal ord sys := by
  intro x hx hnf
  induction x using Quotient.inductionOn with
  | h f =>
    let T := f.support.filter (fun m => f.coeff m ≠ 0)
    have hT : ∀ m ∈ T, NormalFormMonomial ord sys m := fun m hm =>
      hnf m (Finset.mem_filter.mp hm).2
    have hsum : FreeAlg.mk f =
        ∑ i ∈ T.attach, f.coeff i.1 • FreeAlg.mk (single i.1 (1 : k)) := by
      rw [T.sum_attach fun m => f.coeff m • FreeAlg.mk (single m (1 : k))]
      refine FreeAlg.ext fun m' => ?_
      rw [← coeffL_apply (m := m') (x := ∑ m ∈ T, _), map_sum, FreeAlg.coeff_mk]
      have hterm : ∀ m ∈ T, coeffL m' (f.coeff m • FreeAlg.mk (single m (1 : k))) =
          if m' = m then f.coeff m else 0 := by
        intro m _
        rw [map_smul, coeffL_apply, coeff_single_one, smul_eq_mul]
        split_ifs <;> simp
      rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq]
      by_cases hm : m' ∈ T
      · rw [if_pos hm]
      · rw [if_neg hm]
        by_contra hne
        exact hm (Finset.mem_filter.mpr ⟨mem_support_of_coeff_ne_zero hne, hne⟩)
    let e : {m // m ∈ T} → {m : Monomial G // NormalFormMonomial ord sys m} :=
      fun i => ⟨i.1, hT i.1 i.2⟩
    have he : Function.Injective e := fun i j hij =>
      Subtype.ext (congrArg (fun z => z.1) hij)
    have hrel : ∑ i ∈ T.attach, f.coeff i.1 • nfVec (ord := ord) (sys := sys) (e i) = 0 := by
      have h0 : toQuot sys (FreeAlg.mk f) = 0 := (toQuot_eq_zero_iff _).mpr hx
      rw [hsum, map_sum] at h0
      simp only [map_smul] at h0
      exact h0
    have hc := linearIndependent_iff'.mp (h.comp e he) T.attach (fun i => f.coeff i.1) hrel
    refine FreeAlg.ext fun m => ?_
    by_contra hne
    exact hne (hc ⟨m, Finset.mem_filter.mpr ⟨mem_support_of_coeff_ne_zero hne, hne⟩⟩
      (Finset.mem_attach _ _))

/-- A normal-form basis is in particular independent. -/
theorem linearIndependent_of_normalFormBasis (h : NormalFormBasis ord sys) :
    LinearIndependent k (nfVec (ord := ord) (sys := sys)) := by
  obtain ⟨B, hB⟩ := h
  have e : (B : _ → QuotAlg sys) = nfVec := funext hB
  exact e ▸ B.linearIndependent

/-! ## §4  The lemma -/

/-- **The Composition–Diamond lemma**, over a commutative ring with unit leading coefficients.
Bokut–Chen–Li 2011, Theorem 4.4, in the one-object case. -/
theorem compositionDiamond_tfae (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord)) :
    List.TFAE [IsGrobnerShirshovBasis G k ord sys, IdealLeadingWords ord sys,
      NormalFormsAvoidIdeal ord sys, LinearIndependent k (nfVec (ord := ord) (sys := sys)),
      NormalFormBasis ord sys] := by
  tfae_have 1 → 5 := fun h => normalFormBasis_of_isGrobnerShirshovBasis h hlc
  tfae_have 5 → 4 := linearIndependent_of_normalFormBasis
  tfae_have 4 → 3 := avoid_of_linearIndependent
  tfae_have 3 → 2 := idealLeadingWords_of_avoid hlc
  tfae_have 2 → 3 := avoid_of_idealLeadingWords
  tfae_have 3 → 1 := isGrobnerShirshovBasis_of_avoid hlc
  tfae_finish

/-- The equivalence of clauses 1 and 5, which `Quotient.lean` names `CompositionDiamond`. -/
theorem compositionDiamond (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord)) :
    CompositionDiamond ord sys :=
  (compositionDiamond_tfae hlc).out 1 5

/-- **The converse**: if the normal-form monomials are a basis of the quotient, the system is a
Gröbner–Shirshov basis. -/
theorem isGrobnerShirshovBasis_of_normalFormBasis (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (h : NormalFormBasis ord sys) : IsGrobnerShirshovBasis G k ord sys :=
  (compositionDiamond hlc).mpr h

/-- **What a failed composition costs**: the normal-form monomials of a system that is not a
Gröbner–Shirshov basis are linearly dependent in the algebra it presents. -/
theorem not_linearIndependent_of_not_gs (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (hnot : ¬ IsGrobnerShirshovBasis G k ord sys) :
    ¬ LinearIndependent k (nfVec (ord := ord) (sys := sys)) :=
  fun h => hnot (((compositionDiamond_tfae hlc).out 1 4).mpr h)

end UGB.GrobnerShirshov.NFBasis
