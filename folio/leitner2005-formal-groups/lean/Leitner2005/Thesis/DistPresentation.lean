/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.LiftingDescent.PBWFormalGroup
import QOU.GrobnerShirshov.SplayIntegration

/-!
# Proposition 2.4 of arXiv:math/0602138: Gröbner–Shirshov basis and presentation of `Dist(G)`

In F. Leitner, *Non-Commutative Formal Groups in Positive Characteristic*, arXiv:math/0602138
(`library/arxiv-math-0602138v1`, §2), a formal group `G` in positive characteristic `p` has a
distribution algebra `Dist(G)` spanned by a multiplicative basis of `p`-restricted ordered
monomials `δ_{x_<}^J` in the divided-power generators `η_{j,r} = δ_{x_j}^{p^r}` of weight `p^r`
(Lemma 2.2). By Remark 2.3.2, both the `p`-th power `η^p` and the commutator `η ζ − ζ η`
(`η > ζ`) expand in `Dist(G)` into linear combinations `F(η)` and `π̃(η, ζ)` of strictly smaller
filtration weight (`≤ p^{r+1} − 1` and `≤ p^r + p^s − 1`).

**Proposition 2.4** concludes from this multiplicative basis and weight filtration that:
1. under the graded-lexicographic admissible order (`weightedOrderWF`), the relations
   `f_η = η^p − F(η)` and `g_{η,ζ} = η ζ − ζ η − π̃(η, ζ)` (`η > ζ`) have leading monomials
   `η^p` and `η ζ` with unit leading coefficient `1`;
2. the normal-form words are precisely the `p`-restricted non-decreasing words (`< p` copies of
   every generator, ordered by rank);
3. `{f_η} ∪ {g_{η,ζ}}` is a **Gröbner–Shirshov basis** (`IsGrobnerShirshovBasis`) whose normal-form
   monomials form a basis of the quotient (`NormalFormBasis`), and the canonical projection
   induces an `R`-algebra isomorphism `TX / I ≃ₐ[R] D` (instantiated for `DistConvAlg G`, the
   distribution algebra `Dist R ι` equipped with convolution `conv G`).

Along the way (§1), we prove the converse half `(iii) ⇒ (i)` of the Composition–Diamond lemma
(`isGrobnerShirshovBasis_of_normalFormBasis` and `compositionDiamond_of_unit_lc` for
`UGB.GrobnerShirshov.CompositionDiamond`, Bokut–Chen–Li 2011 Theorem 4.4) over any commutative
ring with unit leading coefficients. Section §4 provides a division-free non-vacuity witness over
any nontrivial `CommRing`.

-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, Lemma 2.2, Remark 2.3, Proposition 2.4.
-- Ref: [bergman1978] G. M. Bergman, Adv. Math. 29 (1978), Theorem 1.2.
-/

set_option linter.unusedSectionVars false

namespace Leitner2005.DistPresentation

open UGB.GrobnerShirshov QOU.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov.Diamond QOU.GrobnerShirshov.BlockSplay
  QOU.GrobnerShirshov.Quadratic AlgElement FormalGroups

/-! ## §1  Converse of Normal-Form Basis (`(iii) ⇒ (i)` of Composition–Diamond) -/

section CompositionDiamondConverse

variable {G : Type*} [DecidableEq G] {k : Type*} [CommRing k] [DecidableEq k]
  {ord : AdmissibleOrder G} {sys : RewritingSystem G k}

/-- Every representation in `FreeAlg` decomposes modulo `systemIdeal` as a linear combination of
normal-form monomial classes, using only termination and unit leading coefficients. -/
theorem nfVec_span_of_unit_lc (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord)) :
    ⊤ ≤ Submodule.span k (Set.range (NFBasis.nfVec (ord := ord) (sys := sys))) := by
  classical
  rintro q -
  obtain ⟨x, rfl⟩ := Submodule.mkQ_surjective (systemIdeal sys) q
  induction x using Quotient.inductionOn with
  | h f =>
    set n := NFBasis.nf hlc f
    have hn : ReducesToNF ord sys f n := NFBasis.nf_spec hlc f
    have hx : toQuot sys (FreeAlg.mk f) = toQuot sys (FreeAlg.mk n) := by
      rw [← sub_eq_zero, ← map_sub, toQuot_eq_zero_iff]
      exact NFBasis.mk_sub_mem_of_multi hn.reduces
    change toQuot sys (FreeAlg.mk f) ∈ _
    rw [hx]
    set T := n.support.filter (fun m => n.coeff m ≠ 0)
    have hsum : FreeAlg.mk n =
        ∑ m ∈ T, n.coeff m • FreeAlg.mk (AlgElement.single m (1 : k)) := by
      refine FreeAlg.ext fun m' => ?_
      rw [← NFBasis.coeffL_apply (m := m') (x := ∑ m ∈ T, _), map_sum, FreeAlg.coeff_mk]
      have hterm : ∀ m ∈ T, NFBasis.coeffL m'
          (n.coeff m • FreeAlg.mk (AlgElement.single m (1 : k))) =
          if m' = m then n.coeff m else 0 := by
        intro m _
        rw [map_smul, NFBasis.coeffL_apply, NFBasis.coeff_single_one, smul_eq_mul]
        split_ifs <;> simp
      rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq]
      by_cases hm : m' ∈ T
      · rw [if_pos hm]
      · rw [if_neg hm]
        by_contra hne
        exact hm (Finset.mem_filter.mpr ⟨mem_support_of_coeff_ne_zero hne, hne⟩)
    rw [hsum, map_sum]
    refine Submodule.sum_mem _ fun m hm => ?_
    rw [map_smul]
    refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨m, ?_⟩, rfl⟩)
    exact fun r hr => hn.is_normal r hr m (Finset.mem_filter.mp hm).2

/-- If the normal-form monomial classes are linearly independent in `QuotAlg sys`, then every
element of `systemIdeal sys` reduces to zero. -/
theorem reducesToZero_of_mem_ideal_of_li (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (hli : LinearIndependent k (NFBasis.nfVec (ord := ord) (sys := sys)))
    {f : AlgElement G k} (hf : FreeAlg.mk f ∈ systemIdeal sys) :
    ∃ nf, ReducesToNF ord sys f nf ∧ nf.isZero := by
  classical
  set n := NFBasis.nf hlc f
  have hn : ReducesToNF ord sys f n := NFBasis.nf_spec hlc f
  refine ⟨n, hn, ?_⟩
  have hmem_n : FreeAlg.mk n ∈ systemIdeal sys := by
    have hsub := NFBasis.mk_sub_mem_of_multi hn.reduces
    have heq : FreeAlg.mk n = FreeAlg.mk f - (FreeAlg.mk f - FreeAlg.mk n) := by abel
    rw [heq]
    exact Submodule.sub_mem _ hf hsub
  have hquot0 : toQuot sys (FreeAlg.mk n) = 0 := (toQuot_eq_zero_iff _).mpr hmem_n
  set T := n.support.filter (fun m => n.coeff m ≠ 0)
  have hsum_mk : FreeAlg.mk n =
      ∑ m ∈ T, n.coeff m • FreeAlg.mk (AlgElement.single m (1 : k)) := by
    refine FreeAlg.ext fun m' => ?_
    rw [← NFBasis.coeffL_apply (m := m') (x := ∑ m ∈ T, _), map_sum, FreeAlg.coeff_mk]
    have hterm : ∀ m ∈ T, NFBasis.coeffL m'
        (n.coeff m • FreeAlg.mk (AlgElement.single m (1 : k))) =
        if m' = m then n.coeff m else 0 := by
      intro m _
      rw [map_smul, NFBasis.coeffL_apply, NFBasis.coeff_single_one, smul_eq_mul]
      split_ifs <;> simp
    rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq]
    by_cases hm : m' ∈ T
    · rw [if_pos hm]
    · rw [if_neg hm]
      by_contra hne
      exact hm (Finset.mem_filter.mpr ⟨mem_support_of_coeff_ne_zero hne, hne⟩)
  let emb : {m // m ∈ T} ↪ {m : Monomial G // NormalFormMonomial ord sys m} :=
    ⟨fun x => ⟨x.1, fun r hr => hn.is_normal r hr x.1 (Finset.mem_filter.mp x.2).2⟩,
     fun a b h => Subtype.ext (Subtype.mk.inj h)⟩
  set S := T.attach.map emb
  have hS0 : ∑ j ∈ S, n.coeff j.1 • NFBasis.nfVec j = 0 := by
    rw [Finset.sum_map]
    have hatt : ∑ x ∈ T.attach, n.coeff (emb x).1 • NFBasis.nfVec (emb x) =
        ∑ m ∈ T, n.coeff m • toQuot sys (FreeAlg.mk (AlgElement.single m (1 : k))) := by
      first
      | exact (Finset.sum_attach T (fun m =>
          n.coeff m • toQuot sys (FreeAlg.mk (AlgElement.single m (1 : k)))))
      | simpa [emb, NFBasis.nfVec] using
        (Finset.sum_attach T (fun m =>
          n.coeff m • toQuot sys (FreeAlg.mk (AlgElement.single m (1 : k)))))
    have hmap : ∑ m ∈ T, n.coeff m • toQuot sys (FreeAlg.mk (AlgElement.single m (1 : k))) =
        toQuot sys (∑ m ∈ T, n.coeff m • FreeAlg.mk (AlgElement.single m (1 : k))) := by
      rw [map_sum]
      refine Finset.sum_congr rfl fun m _ => (map_smul _ _ _).symm
    rw [hatt, hmap, ← hsum_mk, hquot0]
  intro m₀
  by_contra hne0
  have hm₀ : m₀ ∈ T := Finset.mem_filter.mpr ⟨mem_support_of_coeff_ne_zero hne0, hne0⟩
  have hj₀ : emb ⟨m₀, hm₀⟩ ∈ S :=
    Finset.mem_map.mpr ⟨⟨m₀, hm₀⟩, Finset.mem_attach _ _, rfl⟩
  have hzero := linearIndependent_iff'.mp hli S (fun j => n.coeff j.1) hS0 (emb ⟨m₀, hm₀⟩) hj₀
  exact hne0 hzero

omit [DecidableEq k] in
theorem mk_sub_eq (a b : AlgElement G k) :
    FreeAlg.mk (AlgElement.sub a b) = FreeAlg.mk a - FreeAlg.mk b :=
  FreeAlg.ext fun m => by
    rw [NFBasis.coeff_sub, FreeAlg.coeff_mk, FreeAlg.coeff_mk, FreeAlg.coeff_mk, sub_coeff]

omit [DecidableEq k] in
theorem mk_smul_eq (c : k) (a : AlgElement G k) :
    FreeAlg.mk (AlgElement.smul c a) = c • FreeAlg.mk a :=
  FreeAlg.ext fun m => by
    rw [FreeAlg.coeff_smul, FreeAlg.coeff_mk, FreeAlg.coeff_mk, smul_coeff]

omit [DecidableEq k] in
theorem mk_overlap_spoly_mem_ideal (oc : OverlapComposition G k ord)
    (h₁ : oc.rule₁ ∈ sys.rules) (h₂ : oc.rule₂ ∈ sys.rules) :
    FreeAlg.mk oc.spoly ∈ systemIdeal sys := by
  unfold OverlapComposition.spoly
  rw [mk_sub_eq, mk_smul_eq, mk_smul_eq]
  exact Submodule.sub_mem _
    (Submodule.smul_mem _ _ (mem_systemIdeal_of_context h₁ [] oc.right))
    (Submodule.smul_mem _ _ (mem_systemIdeal_of_context h₂ oc.left []))

omit [DecidableEq k] in
theorem mk_inclusion_spoly_mem_ideal (ic : InclusionComposition G k ord)
    (h₁ : ic.inner ∈ sys.rules) (h₂ : ic.outer ∈ sys.rules) :
    FreeAlg.mk ic.spoly ∈ systemIdeal sys := by
  unfold InclusionComposition.spoly
  rw [mk_sub_eq, mk_smul_eq, mk_smul_eq]
  have hout : FreeAlg.mk ic.outer.relation =
      FreeAlg.mk (AlgElement.contextMul [] ic.outer.relation []) :=
    FreeAlg.ext fun m => by
      rw [FreeAlg.coeff_mk, FreeAlg.coeff_mk, contextMul_nil_nil_coeff]
  rw [hout]
  exact Submodule.sub_mem _
    (Submodule.smul_mem _ _ (mem_systemIdeal_of_context h₂ [] []))
    (Submodule.smul_mem _ _ (mem_systemIdeal_of_context h₁ ic.left ic.right))

/-- Linear independence of the normal-form monomial classes in `QuotAlg sys` implies that `sys`
is a Gröbner–Shirshov basis. -/
theorem isGrobnerShirshovBasis_of_linearIndependent
    (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (hli : LinearIndependent k (NFBasis.nfVec (ord := ord) (sys := sys))) :
    IsGrobnerShirshovBasis G k ord sys where
  overlap_resolves oc h₁ h₂ :=
    reducesToZero_of_mem_ideal_of_li hlc hli (mk_overlap_spoly_mem_ideal oc h₁ h₂)
  inclusion_resolves ic h₁ h₂ :=
    reducesToZero_of_mem_ideal_of_li hlc hli (mk_inclusion_spoly_mem_ideal ic h₁ h₂)

/-- **Composition–Diamond lemma, `(iii) ⇒ (i)`** (Bokut–Chen–Li 2011, Theorem 4.4): if the
normal-form monomial classes form a `k`-basis of `QuotAlg sys` and leading coefficients are units,
then `sys` is a Gröbner–Shirshov basis. -/
theorem isGrobnerShirshovBasis_of_normalFormBasis
    (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (hbasis : NormalFormBasis ord sys) :
    IsGrobnerShirshovBasis G k ord sys := by
  obtain ⟨B, hB⟩ := hbasis
  have heq : (NFBasis.nfVec (ord := ord) (sys := sys)) = ⇑B := funext fun m => (hB m).symm
  have hli : LinearIndependent k (NFBasis.nfVec (ord := ord) (sys := sys)) := by
    rw [heq]
    exact B.linearIndependent
  exact isGrobnerShirshovBasis_of_linearIndependent hlc hli

/-- **Full Composition–Diamond equivalence** (`(i) ⟺ (iii)`) over a commutative ring for any
rewriting system with unit leading coefficients. -/
theorem compositionDiamond_of_unit_lc
    (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord)) :
    CompositionDiamond ord sys :=
  ⟨fun hgs => NFBasis.normalFormBasis_of_isGrobnerShirshovBasis hgs hlc,
   fun hnb => isGrobnerShirshovBasis_of_normalFormBasis hlc hnb⟩

end CompositionDiamondConverse

/-! ## §2  Filtered `p`-Restricted Presentation Data (Leitner Prop. 2.4) -/

/-- Presentation data for a filtered algebra generated by `X` with `p`-th power relations
`η^p = F(η)` and skew-commutation relations `η ζ − ζ η = π̃(η, ζ)` (`rank ζ < rank η`) whose
right-hand sides have strictly smaller filtration weight (Remark 2.3.2 & Prop. 2.4 of
arXiv:math/0602138). -/
structure DistPresentationData (X : Type*) [DecidableEq X] (R : Type*) [CommRing R]
    (β : Type*) [LinearOrder β] [WellFoundedLT β] where
  /-- At least one generator exists. -/
  inhabited : Nonempty X
  /-- Truncation exponent `p ≥ 2` (characteristic `p` in the paper). -/
  p : ℕ
  hp : 2 ≤ p
  /-- Filtration weight of each generator (`p^r` for `δ_{x_j}^{p^r}`). -/
  wt : X → ℕ
  wt_pos : ∀ η, 0 < wt η
  /-- Well-founded linear rank ordering generators. -/
  rank : X → β
  rank_inj : Function.Injective rank
  /-- Filtration-lower tail `F(η)` of `η^p`. -/
  Fpow : X → MA X R
  Fpow_wt : ∀ η, ∀ w ∈ (Fpow η).coeff.support,
    wsum wt (FreeMonoid.toList w) < p * wt η
  /-- Filtration-lower tail `π̃(η, ζ)` of `η ζ − ζ η` for `rank ζ < rank η`. -/
  πtilde : X → X → MA X R
  πtilde_wt : ∀ η ζ, rank ζ < rank η → ∀ w ∈ (πtilde η ζ).coeff.support,
    wsum wt (FreeMonoid.toList w) < wt η + wt ζ

namespace DistPresentationData

variable {X : Type*} [DecidableEq X] {R : Type*} [CommRing R]
  {β : Type*} [LinearOrder β] [WellFoundedLT β]
  (P : DistPresentationData X R β)

/-- The graded-lexicographic admissible order refining filtration weight `wt` by `rank`. -/
noncomputable def ord : AdmissibleOrder X :=
  weightedOrderWF P.wt P.rank P.rank_inj

theorem wsum_replicate (η : X) (n : ℕ) :
    wsum P.wt (List.replicate n η) = n * P.wt η := by
  simp [wsum]

/-- The `p`-power relation `f_η = η^p − F(η)` in `MA X R`. -/
noncomputable def fRel (η : X) : MA X R :=
  ofW (List.replicate P.p η) - P.Fpow η

/-- The skew-commutator relation `g_{η,ζ} = η ζ − (ζ η + π̃(η, ζ))` in `MA X R`. -/
noncomputable def gRel (η ζ : X) : MA X R :=
  (ofW [η, ζ] : MA X R) - ((ofW [ζ, η] : MA X R) + P.πtilde η ζ)

theorem fpow_apply_self (η : X) :
    (P.Fpow η).coeff (FreeMonoid.ofList (List.replicate P.p η)) = 0 := by
  by_contra hne
  have hw := P.Fpow_wt η _ (Finsupp.mem_support_iff.mpr hne)
  rw [FreeMonoid.toList_ofList, P.wsum_replicate] at hw
  exact Nat.lt_irrefl _ hw

theorem fRel_apply_self (η : X) :
    (P.fRel η).coeff (FreeMonoid.ofList (List.replicate P.p η)) = 1 := by
  rw [fRel, MonoidAlgebra.coeff_sub, Finsupp.sub_apply, ofW_apply, if_pos rfl, P.fpow_apply_self η, sub_zero]

theorem gRel_tail_apply_self {η ζ : X} (h : P.rank ζ < P.rank η) :
    ((ofW [ζ, η] : MA X R) + P.πtilde η ζ).coeff (FreeMonoid.ofList [η, ζ]) = 0 := by
  rw [MonoidAlgebra.coeff_add, Finsupp.add_apply]
  have hswap : (ofW [ζ, η] : MA X R).coeff (FreeMonoid.ofList [η, ζ]) = 0 := by
    rw [ofW_apply, if_neg]
    intro heq
    have hlist : [η, ζ] = [ζ, η] := by
      first
      | exact heq.symm
      | exact (congrArg FreeMonoid.toList heq).symm
      | simpa using (congrArg FreeMonoid.toList heq).symm
    have hηζ : η = ζ := (List.cons.inj hlist).1
    exact absurd (hηζ ▸ h) (lt_irrefl _)
  have hπ : (P.πtilde η ζ).coeff (FreeMonoid.ofList [η, ζ]) = 0 := by
    by_contra hne
    have hw := P.πtilde_wt η ζ h _ (Finsupp.mem_support_iff.mpr hne)
    rw [FreeMonoid.toList_ofList] at hw
    simp only [wsum_cons, wsum_nil, add_zero] at hw
    exact Nat.lt_irrefl _ hw
  rw [hswap, hπ, add_zero]

theorem gRel_apply_self {η ζ : X} (h : P.rank ζ < P.rank η) :
    (P.gRel η ζ).coeff (FreeMonoid.ofList [η, ζ]) = 1 := by
  rw [gRel, MonoidAlgebra.coeff_sub, Finsupp.sub_apply, ofW_apply, if_pos rfl, P.gRel_tail_apply_self h, sub_zero]

section Rules

variable [Nontrivial R]

/-- Reduction rule for `f_η = η^p − F(η)`. -/
noncomputable def fRule (η : X) : ReductionRule X R where
  relation := ofMA (P.fRel η)
  nonzero := by
    refine ⟨List.replicate P.p η,
      Finset.mem_image.mpr ⟨FreeMonoid.ofList (List.replicate P.p η), ?_, rfl⟩⟩
    rw [Finsupp.mem_support_iff, P.fRel_apply_self η]
    exact one_ne_zero

/-- Reduction rule for `g_{η,ζ} = η ζ − ζ η − π̃(η, ζ)` (`rank ζ < rank η`). -/
noncomputable def gRule (η ζ : X) (h : P.rank ζ < P.rank η) : ReductionRule X R where
  relation := ofMA (P.gRel η ζ)
  nonzero := by
    refine ⟨[η, ζ], Finset.mem_image.mpr ⟨FreeMonoid.ofList [η, ζ], ?_, rfl⟩⟩
    rw [Finsupp.mem_support_iff, P.gRel_apply_self h]
    exact one_ne_zero

/-- **Leading monomial of `f_η` is `η^p`.** -/
theorem fRule_lm (η : X) : (P.fRule η).lm P.ord = List.replicate P.p η := by
  apply leadingMonomial_eq_of_max
  · refine Finset.mem_image.mpr ⟨FreeMonoid.ofList (List.replicate P.p η), ?_, rfl⟩
    rw [Finsupp.mem_support_iff, P.fRel_apply_self η]
    exact one_ne_zero
  · intro m hm hne
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hm
    rw [Finsupp.mem_support_iff, ← FreeMonoid.ofList_toList w] at hw
    set m := FreeMonoid.toList w
    rw [fRel, MonoidAlgebra.coeff_sub, Finsupp.sub_apply, ofW_apply, if_neg (Ne.symm hne), zero_sub, neg_ne_zero] at hw
    have hwt := P.Fpow_wt η (FreeMonoid.ofList m) (Finsupp.mem_support_iff.mpr hw)
    rw [FreeMonoid.toList_ofList, ← P.wsum_replicate η P.p] at hwt
    exact weightedOrderWF_lt_of_wsum_lt P.wt P.rank P.rank_inj _ _ hwt

/-- Leading coefficient of `f_η` is `1`. -/
theorem fRule_lc (η : X) : (P.fRule η).lc P.ord = 1 := by
  show (ofMA (P.fRel η)).coeff ((P.fRule η).lm P.ord) = 1
  rw [P.fRule_lm η]
  exact P.fRel_apply_self η

/-- **Leading monomial of `g_{η,ζ}` (`rank ζ < rank η`) is `η ζ`.** -/
theorem gRule_lm (η ζ : X) (h : P.rank ζ < P.rank η) :
    (P.gRule η ζ h).lm P.ord = [η, ζ] := by
  classical
  apply leadingMonomial_eq_of_max
  · refine Finset.mem_image.mpr ⟨FreeMonoid.ofList [η, ζ], ?_, rfl⟩
    rw [Finsupp.mem_support_iff, P.gRel_apply_self h]
    exact one_ne_zero
  · intro m hm hne
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hm
    rw [Finsupp.mem_support_iff, ← FreeMonoid.ofList_toList w] at hw
    set m := FreeMonoid.toList w
    rw [gRel, MonoidAlgebra.coeff_sub, Finsupp.sub_apply, ofW_apply, if_neg (Ne.symm hne), zero_sub, neg_ne_zero] at hw
    rw [MonoidAlgebra.coeff_add] at hw
    have hsupp := Finsupp.support_add (Finsupp.mem_support_iff.mpr hw)
    rcases Finset.mem_union.mp hsupp with hswap | hπ
    · have hm_eq : m = [ζ, η] := by
        rw [Finsupp.mem_support_iff, ofW_apply] at hswap
        by_contra hne'
        rw [if_neg] at hswap
        · exact hswap rfl
        · intro heq
          apply hne'
          first
          | exact heq.symm
          | simpa [m] using (congrArg FreeMonoid.toList heq).symm
          | (have := congrArg FreeMonoid.toList heq; simpa [m, FreeMonoid.toList_ofList] using this.symm)
      rw [hm_eq]
      exact weightedOrderWF_swap_lt P.wt P.rank P.rank_inj h
    · have hwt := P.πtilde_wt η ζ h (FreeMonoid.ofList m) hπ
      rw [FreeMonoid.toList_ofList] at hwt
      refine weightedOrderWF_lt_of_wsum_lt P.wt P.rank P.rank_inj _ _ ?_
      simpa [wsum] using hwt

/-- Leading coefficient of `g_{η,ζ}` is `1`. -/
theorem gRule_lc (η ζ : X) (h : P.rank ζ < P.rank η) :
    (P.gRule η ζ h).lc P.ord = 1 := by
  show (ofMA (P.gRel η ζ)).coeff ((P.gRule η ζ h).lm P.ord) = 1
  rw [P.gRule_lm η ζ h]
  exact P.gRel_apply_self h

/-- The combined rewriting system `Σ = {f_η} ∪ {g_{η,ζ} : rank ζ < rank η}` of Prop. 2.4. -/
noncomputable def sys : RewritingSystem X R where
  rules := Set.range P.fRule ∪ {r | ∃ (η ζ : X) (h : P.rank ζ < P.rank η), P.gRule η ζ h = r}
  nonempty := by
    obtain ⟨η₀⟩ := P.inhabited
    exact ⟨P.fRule η₀, Or.inl ⟨η₀, rfl⟩⟩

theorem fRule_mem (η : X) : P.fRule η ∈ P.sys.rules := Or.inl ⟨η, rfl⟩

theorem gRule_mem (η ζ : X) (h : P.rank ζ < P.rank η) : P.gRule η ζ h ∈ P.sys.rules :=
  Or.inr ⟨η, ζ, h, rfl⟩

theorem lc_isUnit : ∀ r ∈ P.sys.rules, IsUnit (r.lc P.ord) := by
  rintro r (⟨η, rfl⟩ | ⟨η, ζ, h, rfl⟩)
  · rw [P.fRule_lc η]; exact isUnit_one
  · rw [P.gRule_lc η ζ h]; exact isUnit_one

/-- **Characterization of normal-form monomials** (Lemma 2.2 / Prop. 2.4): a word `m` is in normal
form for `P.sys` iff its letters are non-decreasing in rank and no generator repeats `p` times
consecutively (hence `< p` times in total). -/
theorem normalFormMonomial_iff (m : Monomial X) :
    NormalFormMonomial P.ord P.sys m ↔
      m.IsChain (fun a b => P.rank a ≤ P.rank b) ∧ ∀ η : X, ¬ List.replicate P.p η <:+: m := by
  have hchain : (∀ η ζ : X, P.rank ζ < P.rank η → ¬ [η, ζ] <:+: m) ↔
      m.IsChain (fun a b => P.rank a ≤ P.rank b) := by
    simpa only [not_lt] using not_pair_infix_iff_chain (fun a b : X => P.rank b < P.rank a) m
  rw [← hchain]
  constructor
  · intro hnf
    refine ⟨fun η ζ h => ?_, fun η => ?_⟩
    · have := hnf (P.gRule η ζ h) (P.gRule_mem η ζ h)
      rwa [P.gRule_lm η ζ h] at this
    · have := hnf (P.fRule η) (P.fRule_mem η)
      rwa [P.fRule_lm η] at this
  · rintro ⟨hg, hf⟩ r (⟨η, rfl⟩ | ⟨η, ζ, h, rfl⟩)
    · rw [P.fRule_lm η]; exact hf η
    · rw [P.gRule_lm η ζ h]; exact hg η ζ h

end Rules

/-! ### Quotient algebra `TX / I` and kernel identification -/

/-- Generating relation of the presentation ideal `I = (f_η, g_{η,ζ})` in `TX = MA X R`. -/
inductive PresRel : MA X R → MA X R → Prop
  | pow (η : X) : PresRel (ofW (List.replicate P.p η)) (P.Fpow η)
  | comm (η ζ : X) (h : P.rank ζ < P.rank η) :
      PresRel (ofW [η, ζ]) (ofW [ζ, η] + P.πtilde η ζ)

/-- The presented `R`-algebra `TX / I` of Proposition 2.4. -/
abbrev PresentedAlg : Type _ := RingQuot P.PresRel

section PresentationTheorem

variable [Nontrivial R]

theorem fRel_mem_ctxSpan (η : X) : P.fRel η ∈ ctxSpan (sysRels P.sys) :=
  Submodule.subset_span ⟨_, ⟨P.fRule η, P.fRule_mem η, (toMA_ofMA _).symm⟩,
    [], [], by rw [ofW_nil, one_mul, mul_one]⟩

theorem gRel_mem_ctxSpan (η ζ : X) (h : P.rank ζ < P.rank η) :
    P.gRel η ζ ∈ ctxSpan (sysRels P.sys) :=
  Submodule.subset_span ⟨_, ⟨P.gRule η ζ h, P.gRule_mem η ζ h, (toMA_ofMA _).symm⟩,
    [], [], by rw [ofW_nil, one_mul, mul_one]⟩

theorem sub_mem_ctxSpan_of_eqvGen {x y : MA X R}
    (h : Relation.EqvGen (RingQuot.Rel P.PresRel) x y) :
    x - y ∈ ctxSpan (sysRels P.sys) := by
  induction h with
  | rel a b hr =>
    induction hr with
    | of hp =>
      cases hp with
      | pow η => exact P.fRel_mem_ctxSpan η
      | comm η ζ hlt => exact P.gRel_mem_ctxSpan η ζ hlt
    | add_left _ ih => rwa [add_sub_add_right_eq_sub]
    | mul_left _ ih => rw [← sub_mul]; exact ctxSpan_mul_right _ ih _
    | mul_right _ ih => rw [← mul_sub]; exact ctxSpan_mul_left _ ih _
  | refl _ => rw [sub_self]; exact zero_mem _
  | symm _ _ _ ih => rw [← neg_sub]; exact neg_mem ih
  | trans a b c _ _ ih₁ ih₂ => rw [← sub_add_sub_cancel a b c]; exact add_mem ih₁ ih₂

/-- **The kernel of `TX → TX / I` is exact `ctxSpan (sysRels P.sys)`.** -/
theorem mkAlgHom_eq_zero_iff_mem_ctxSpan (z : MA X R) :
    RingQuot.mkAlgHom R P.PresRel z = 0 ↔ z ∈ ctxSpan (sysRels P.sys) := by
  constructor
  · intro hz
    have key : ∀ u : MA X R, RingQuot.mkAlgHom R P.PresRel u = ⟨Quot.mk _ u⟩ := by
      intro u; simp [RingQuot.mkAlgHom_def, RingQuot.mkRingHom_def]
    have hz' : RingQuot.mkAlgHom R P.PresRel z = RingQuot.mkAlgHom R P.PresRel 0 := by
      rw [map_zero]; exact hz
    rw [key, key] at hz'
    have := P.sub_mem_ctxSpan_of_eqvGen (Quot.eqvGen_exact (RingQuot.mk.inj hz'))
    rwa [sub_zero] at this
  · intro hz
    induction hz using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨u, ⟨r, hr, rfl⟩, a, b, rfl⟩ := hy
      rw [map_mul, map_mul]
      have hr0 : RingQuot.mkAlgHom R P.PresRel (toMA r.relation) = 0 := by
        rcases hr with ⟨η, rfl⟩ | ⟨η, ζ, hlt, rfl⟩
        · change RingQuot.mkAlgHom R P.PresRel (toMA (ofMA (P.fRel η))) = 0
          rw [toMA_ofMA, fRel, map_sub, sub_eq_zero]
          exact RingQuot.mkAlgHom_rel R (PresRel.pow η)
        · change RingQuot.mkAlgHom R P.PresRel (toMA (ofMA (P.gRel η ζ))) = 0
          rw [toMA_ofMA, gRel, map_sub, sub_eq_zero]
          exact RingQuot.mkAlgHom_rel R (PresRel.comm η ζ hlt)
      rw [hr0, mul_zero, zero_mul]
    | zero => exact map_zero _
    | add _ _ _ _ h₁ h₂ => rw [map_add, h₁, h₂, add_zero]
    | smul c _ _ h => rw [map_smul, h, smul_zero]

/-- The evaluation algebra map `TX →ₐ[R] D` determined by `gen : X → D`. -/
noncomputable def evalMA (R : Type*) [CommRing R] {D : Type*} [Ring D] [Algebra R D]
    (gen : X → D) : MA X R →ₐ[R] D :=
  MonoidAlgebra.lift R D (FreeMonoid X) (FreeMonoid.lift gen)

/-- When `gen` satisfies `f_η = 0` and `g_{η,ζ} = 0` in `D`, `evalMA` descends to `TX / I →ₐ[R] D`. -/
noncomputable def evalQuot {D : Type*} [Ring D] [Algebra R D] (gen : X → D)
    (hpow : ∀ η, evalMA R gen (ofW (List.replicate P.p η)) = evalMA R gen (P.Fpow η))
    (hcomm : ∀ η ζ, P.rank ζ < P.rank η →
      evalMA R gen (ofW [η, ζ]) = evalMA R gen (ofW [ζ, η] + P.πtilde η ζ)) :
    P.PresentedAlg →ₐ[R] D :=
  RingQuot.liftAlgHom R ⟨evalMA R gen, by
    intro a b hr
    cases hr with
    | pow η => exact hpow η
    | comm η ζ hlt => exact hcomm η ζ hlt⟩

@[simp] theorem evalQuot_mk {D : Type*} [Ring D] [Algebra R D] (gen : X → D)
    (hpow : ∀ η, evalMA R gen (ofW (List.replicate P.p η)) = evalMA R gen (P.Fpow η))
    (hcomm : ∀ η ζ, P.rank ζ < P.rank η →
      evalMA R gen (ofW [η, ζ]) = evalMA R gen (ofW [ζ, η] + P.πtilde η ζ))
    (z : MA X R) :
    P.evalQuot gen hpow hcomm (RingQuot.mkAlgHom R P.PresRel z) = evalMA R gen z := by
  simp [evalQuot]

/-- **Proposition 2.4 of arXiv:math/0602138**: if the images of the `p`-restricted normal-form
monomials form an `R`-module basis of `D` (Lemma 2.2) and `f_η`, `g_{η,ζ}` vanish in `D`
(Remark 2.3), then:
1. the normal-form monomials form an `R`-basis of `QuotAlg P.sys` (`NormalFormBasis`),
2. `P.sys = {f_η, g_{η,ζ}}` is a **Gröbner–Shirshov basis** (`IsGrobnerShirshovBasis`), and
3. the descended evaluation map `TX / I →ₐ[R] D` is an **`R`-algebra isomorphism**
   (`Function.Bijective (P.evalQuot gen hpow hcomm)`). -/
theorem prop_2_4_gs_and_bijective [DecidableEq R]
    {D : Type*} [Ring D] [Algebra R D] (gen : X → D)
    (hpow : ∀ η, evalMA R gen (ofW (List.replicate P.p η)) = evalMA R gen (P.Fpow η))
    (hcomm : ∀ η ζ, P.rank ζ < P.rank η →
      evalMA R gen (ofW [η, ζ]) = evalMA R gen (ofW [ζ, η] + P.πtilde η ζ))
    (B : Module.Basis {m : Monomial X // NormalFormMonomial P.ord P.sys m} R D)
    (hB : ∀ m, B m = evalMA R gen (ofW m.val)) :
    NormalFormBasis P.ord P.sys ∧
      IsGrobnerShirshovBasis X R P.ord P.sys ∧
      Function.Bijective (P.evalQuot gen hpow hcomm) := by
  -- Step 1: linear map `QuotAlg P.sys →ₗ[R] D` sending `nfVec m` to `B m`.
  have hker_le : ctxSpan (sysRels P.sys) ≤ LinearMap.ker (evalMA R gen).toLinearMap := by
    intro z hz
    rw [LinearMap.mem_ker, AlgHom.toLinearMap_apply, ← P.evalQuot_mk gen hpow hcomm z,
      (P.mkAlgHom_eq_zero_iff_mem_ctxSpan z).mpr hz, map_zero]
  let eQuot : QuotAlg P.sys ≃ₗ[R] MA X R ⧸ ctxSpan (sysRels P.sys) :=
    Submodule.Quotient.equiv _ _ freeAlgEquivMA (systemIdeal_map P.sys)
  let φ : QuotAlg P.sys →ₗ[R] D :=
    ((ctxSpan (sysRels P.sys)).liftQ (evalMA R gen).toLinearMap hker_le).comp eQuot.toLinearMap
  have hφ_nfVec : ∀ m : {m : Monomial X // NormalFormMonomial P.ord P.sys m},
      φ (NFBasis.nfVec m) = B m := by
    intro m
    simp only [φ, eQuot, NFBasis.nfVec, toQuot, Submodule.mkQ_apply, LinearMap.comp_apply,
      LinearEquiv.coe_toLinearMap, Submodule.Quotient.equiv_apply, Submodule.mapQ_apply,
      freeAlgEquivMA_mk, toMA_single, Submodule.liftQ_apply, AlgHom.toLinearMap_apply, hB m]
  -- Step 2: `NFBasis.nfVec` is `R`-linearly independent, hence a `Module.Basis` (`NormalFormBasis`).
  have hli : LinearIndependent R (NFBasis.nfVec (ord := P.ord) (sys := P.sys)) := by
    classical
    rw [linearIndependent_iff']
    intro s c hsum i hi
    have hφ0 : φ (∑ j ∈ s, c j • NFBasis.nfVec j) = 0 := by rw [hsum, map_zero]
    rw [map_sum] at hφ0
    have hB0 : ∑ j ∈ s, c j • B j = 0 := by
      simpa only [map_smul, hφ_nfVec] using hφ0
    exact linearIndependent_iff'.mp B.linearIndependent s c hB0 i hi
  have hspan := nfVec_span_of_unit_lc P.lc_isUnit
  let B_quot : Module.Basis {m : Monomial X // NormalFormMonomial P.ord P.sys m} R (QuotAlg P.sys) :=
    Module.Basis.mk hli hspan
  have hnb : NormalFormBasis P.ord P.sys :=
    ⟨B_quot, fun m => Module.Basis.mk_apply hli hspan m⟩
  -- Step 3: `P.sys` is a Gröbner–Shirshov basis by §1 (`(iii) ⇒ (i)`).
  have hgs : IsGrobnerShirshovBasis X R P.ord P.sys :=
    isGrobnerShirshovBasis_of_linearIndependent P.lc_isUnit hli
  -- Step 4: `evalQuot : TX / I →ₐ[R] D` is bijective (`TX / I ≃ₐ[R] D`).
  have hbij : Function.Bijective (P.evalQuot gen hpow hcomm) := by
    -- Relate `PresentedAlg` and `QuotAlg P.sys` via `MA X R ⧸ ctxSpan (sysRels P.sys)`.
    have hker_mk : ctxSpan (sysRels P.sys) =
        LinearMap.ker (RingQuot.mkAlgHom R P.PresRel).toLinearMap := by
      ext z
      rw [LinearMap.mem_ker, AlgHom.toLinearMap_apply]
      exact (P.mkAlgHom_eq_zero_iff_mem_ctxSpan z).symm
    let ePres : QuotAlg P.sys ≃ₗ[R] P.PresentedAlg :=
      eQuot.trans ((Submodule.quotEquivOfEq _ _ hker_mk).trans
        (LinearMap.quotKerEquivOfSurjective (RingQuot.mkAlgHom R P.PresRel).toLinearMap
          (RingQuot.mkAlgHom_surjective R P.PresRel)))
    have hcomp : ∀ x : QuotAlg P.sys, P.evalQuot gen hpow hcomm (ePres x) = φ x := by
      intro x
      obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective (systemIdeal P.sys) x
      simp only [ePres, φ, eQuot, LinearEquiv.trans_apply, Submodule.Quotient.equiv_apply,
        Submodule.mapQ_apply, Submodule.mkQ_apply, Submodule.quotEquivOfEq_mk,
        LinearMap.quotKerEquivOfSurjective_apply_mk, AlgHom.toLinearMap_apply,
        P.evalQuot_mk gen hpow hcomm, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
        Submodule.liftQ_apply]
      try (erw [LinearMap.quotKerEquivOfSurjective_apply_mk, AlgHom.toLinearMap_apply, P.evalQuot_mk gen hpow hcomm])
    -- `φ` sends basis `B_quot` to basis `B`, so `φ` is bijective (`B_quot.equiv B`).
    have hφ_eq : φ = (B_quot.equiv B (Equiv.refl _)).toLinearMap := by
      refine B_quot.ext fun m => ?_
      rw [LinearEquiv.coe_toLinearMap, B_quot.equiv_apply, Equiv.refl_apply]
      change φ (Module.Basis.mk hli hspan m) = B m
      rw [Module.Basis.mk_apply, hφ_nfVec m]
    have hφ_bij : Function.Bijective φ := by
      rw [hφ_eq]
      exact (B_quot.equiv B (Equiv.refl _)).bijective
    constructor
    · intro q₁ q₂ heq
      have h₁₂ : φ (ePres.symm q₁) = φ (ePres.symm q₂) := by
        rw [← hcomp, ← hcomp, ePres.apply_symm_apply, ePres.apply_symm_apply, heq]
      exact ePres.symm.injective (hφ_bij.1 h₁₂)
    · intro d
      obtain ⟨x, rfl⟩ := hφ_bij.2 d
      exact ⟨ePres x, hcomp x⟩
  exact ⟨hnb, hgs, hbij⟩

/-- **Algebra isomorphism `TX / I ≃ₐ[R] D` of Proposition 2.4.** -/
noncomputable def presentedAlgEquiv [DecidableEq R]
    {D : Type*} [Ring D] [Algebra R D] (gen : X → D)
    (hpow : ∀ η, evalMA R gen (ofW (List.replicate P.p η)) = evalMA R gen (P.Fpow η))
    (hcomm : ∀ η ζ, P.rank ζ < P.rank η →
      evalMA R gen (ofW [η, ζ]) = evalMA R gen (ofW [ζ, η] + P.πtilde η ζ))
    (B : Module.Basis {m : Monomial X // NormalFormMonomial P.ord P.sys m} R D)
    (hB : ∀ m, B m = evalMA R gen (ofW m.val)) :
    P.PresentedAlg ≃ₐ[R] D :=
  AlgEquiv.ofBijective (P.evalQuot gen hpow hcomm)
    (P.prop_2_4_gs_and_bijective gen hpow hcomm B hB).2.2

end PresentationTheorem

end DistPresentationData

/-! ## §3  Convolution `R`-Algebra `DistConvAlg G` on `Dist R ι` -/

/-- Type synonym equipping `Dist R ι` with the convolution ring and `R`-algebra structure of a
formal group law `G : FormalGroupLaw R ι` (§2 of arXiv:math/0602138). -/
def DistConvAlg {R : Type*} [CommRing R] {ι : Type*} [Finite ι] (_G : FormalGroupLaw R ι) :
    Type _ :=
  Dist R ι

namespace DistConvAlg

open MvPowerSeries

variable {R : Type*} [CommRing R] {ι : Type*} [Finite ι] (G : FormalGroupLaw R ι)

noncomputable instance : AddCommGroup (DistConvAlg G) :=
  inferInstanceAs (AddCommGroup (Dist R ι))

noncomputable instance : Module R (DistConvAlg G) :=
  inferInstanceAs (Module R (Dist R ι))

theorem pullback_smul {σ τ : Type*} {a : σ → MvPowerSeries τ R} (ha : HasSubst a)
    (r : R) (μ : Dist R τ) :
    pullback ha (r • μ) = r • pullback ha μ :=
  ext_pair fun f => by rw [pair_pullback, pair_smul, pair_smul, pair_pullback]

theorem conv_add_left (μ₁ μ₂ ν : Dist R ι) :
    conv G (μ₁ + μ₂) ν = conv G μ₁ ν + conv G μ₂ ν := by
  simp only [conv, tensor2, tensor_add_left, pullback_add]

theorem conv_add_right (μ ν₁ ν₂ : Dist R ι) :
    conv G μ (ν₁ + ν₂) = conv G μ ν₁ + conv G μ ν₂ := by
  simp only [conv, tensor2, tensor_add_right, pullback_add]

theorem conv_zero_left (ν : Dist R ι) : conv G 0 ν = 0 := by
  simp only [conv, tensor2, tensor_zero_left, pullback_zero]

theorem conv_zero_right (μ : Dist R ι) : conv G μ 0 = 0 := by
  simp only [conv, tensor2, tensor_zero_right, pullback_zero]

theorem conv_smul_left (r : R) (μ ν : Dist R ι) :
    conv G (r • μ) ν = r • conv G μ ν := by
  simp only [conv, tensor2, tensor_smul_left, pullback_smul]

theorem conv_smul_right (r : R) (μ ν : Dist R ι) :
    conv G μ (r • ν) = r • conv G μ ν := by
  simp only [conv, tensor2, tensor_smul_right, pullback_smul]

noncomputable instance : Ring (DistConvAlg G) :=
  { (inferInstance : AddCommGroup (Dist R ι)) with
    mul := conv G
    mul_assoc := conv_assoc G
    one := FormalGroups.one
    one_mul := one_conv G
    mul_one := conv_one G
    left_distrib := conv_add_right G
    right_distrib := conv_add_left G
    zero_mul := conv_zero_left G
    mul_zero := conv_zero_right G }

set_option backward.isDefEq.respectTransparency false in
noncomputable instance : Algebra R (DistConvAlg G) :=
  Algebra.ofModule (fun r μ ν => conv_smul_left G r μ ν) (fun r μ ν => conv_smul_right G r μ ν)

/-- **Proposition 2.4 specialized to `Dist(G)`** (`DistConvAlg G` for `G : FormalGroupLaw R ι`):
given filtered `p`-power presentation data on `X` (`X = ι × ℕ` in the paper) and a multiplicative
normal-form basis of `DistConvAlg G`, the system `Σ = {f_η, g_{η,ζ}}` is a Gröbner–Shirshov basis
and `TX / I ≃ₐ[R] DistConvAlg G`. -/
theorem dist_formalGroup_gs_presentation [Nontrivial R] [DecidableEq R]
    {X : Type*} [DecidableEq X] {β : Type*} [LinearOrder β] [WellFoundedLT β]
    (P : DistPresentationData X R β) (gen : X → DistConvAlg G)
    (hpow : ∀ η, DistPresentationData.evalMA R gen (ofW (List.replicate P.p η)) =
      DistPresentationData.evalMA R gen (P.Fpow η))
    (hcomm : ∀ η ζ, P.rank ζ < P.rank η →
      DistPresentationData.evalMA R gen (ofW [η, ζ]) =
        DistPresentationData.evalMA R gen (ofW [ζ, η] + P.πtilde η ζ))
    (B : Module.Basis {m : Monomial X // NormalFormMonomial P.ord P.sys m} R (DistConvAlg G))
    (hB : ∀ m, B m = DistPresentationData.evalMA R gen (ofW m.val)) :
    NormalFormBasis P.ord P.sys ∧
      IsGrobnerShirshovBasis X R P.ord P.sys ∧
      Nonempty (P.PresentedAlg ≃ₐ[R] DistConvAlg G) :=
  let ⟨hnb, hgs, hbij⟩ := P.prop_2_4_gs_and_bijective gen hpow hcomm B hB
  ⟨hnb, hgs, ⟨AlgEquiv.ofBijective (P.evalQuot gen hpow hcomm) hbij⟩⟩

end DistConvAlg

/-! ## §4  Division-Free Non-Vacuity Witness Over Any Nontrivial `CommRing` -/

section NonVacuity

/-- Concrete `p = 2` presentation data on one generator `X = Unit` of weight `1` with relation
`η² = η` (`wt(η) = 1 < 2 = 2 · wt(η)`), satisfied by the idempotent `(0, 1) ∈ R × R` with basis
`{1 = (1, 1), η = (0, 1)}` over **every** nontrivial commutative ring `R` (zero field assumption). -/
noncomputable def idempotentTwoData (R : Type*) [CommRing R] :
    DistPresentationData Unit R ℕ where
  inhabited := ⟨()⟩
  p := 2
  hp := le_rfl
  wt _ := 1
  wt_pos _ := Nat.zero_lt_one
  rank _ := 0
  rank_inj a b _ := Subsingleton.elim a b
  Fpow _ := ofW [()]
  Fpow_wt _ w hw := by
    have hw_eq : FreeMonoid.toList w = [()] := by
      rw [← FreeMonoid.ofList_toList w, Finsupp.mem_support_iff, ofW_apply] at hw
      by_contra hne
      rw [if_neg] at hw
      · exact hw rfl
      · intro heq
        apply hne
        first
        | exact heq.symm
        | simpa using (congrArg FreeMonoid.toList heq).symm
    rw [hw_eq]
    decide
  πtilde _ _ := 0
  πtilde_wt _ _ h := absurd h (lt_irrefl _)

theorem normalForm_idempotentTwoData {R : Type*} [CommRing R] [Nontrivial R]
    (m : Monomial Unit) :
    NormalFormMonomial (idempotentTwoData R).ord (idempotentTwoData R).sys m ↔
      m = [] ∨ m = [()] := by
  rw [(idempotentTwoData R).normalFormMonomial_iff]
  constructor
  · rintro ⟨-, hrep⟩
    match m with
    | [] => exact Or.inl rfl
    | [()] => exact Or.inr rfl
    | () :: () :: rest =>
      exfalso
      exact hrep () ⟨[], rest, rfl⟩
  · rintro (rfl | rfl)
    · refine ⟨List.isChain_nil, fun _ h => ?_⟩
      exact absurd h.length_le (by simp [idempotentTwoData])
    · refine ⟨List.isChain_singleton _, fun _ h => ?_⟩
      exact absurd h.length_le (by simp [idempotentTwoData])

/-- **Non-vacuity witness for `prop_2_4_gs_and_bijective`**: over any `[CommRing R] [Nontrivial R]
[DecidableEq R]`, `idempotentTwoData R` satisfies all hypotheses of Proposition 2.4 on `D = R × R`,
yielding `NormalFormBasis`, `IsGrobnerShirshovBasis`, and `(TX / (η² − η)) ≃ₐ[R] R × R`. -/
theorem prop_2_4_nonvacuous (R : Type*) [CommRing R] [Nontrivial R] [DecidableEq R] :
    NormalFormBasis (idempotentTwoData R).ord (idempotentTwoData R).sys ∧
      IsGrobnerShirshovBasis Unit R (idempotentTwoData R).ord (idempotentTwoData R).sys ∧
      Nonempty ((idempotentTwoData R).PresentedAlg ≃ₐ[R] R × R) := by
  let P := idempotentTwoData R
  let gen : Unit → R × R := fun _ => (0, 1)
  have hpow : ∀ η, DistPresentationData.evalMA R gen (ofW (List.replicate P.p η)) =
      DistPresentationData.evalMA R gen (P.Fpow η) := by
    intro ⟨⟩
    change DistPresentationData.evalMA R gen (ofW [(), ()]) =
      DistPresentationData.evalMA R gen (ofW [()])
    have hmul : (ofW [(), ()] : MA Unit R) = ofW [()] * ofW [()] := ofW_append [()] [()]
    have h1 : DistPresentationData.evalMA R gen (ofW [()]) = (0, 1) := by
      simp [DistPresentationData.evalMA, ofW, MonoidAlgebra.lift_single, gen]
    rw [hmul, map_mul, h1]
    ext <;> simp
  have hcomm : ∀ η ζ, P.rank ζ < P.rank η →
      DistPresentationData.evalMA R gen (ofW [η, ζ]) =
        DistPresentationData.evalMA R gen (ofW [ζ, η] + P.πtilde η ζ) :=
    fun _ _ h => absurd h (lt_irrefl _)
  have hnf_nil : NormalFormMonomial P.ord P.sys [] :=
    (normalForm_idempotentTwoData []).mpr (Or.inl rfl)
  have hnf_one : NormalFormMonomial P.ord P.sys [()] :=
    (normalForm_idempotentTwoData [()]).mpr (Or.inr rfl)
  let eIdx : {m : Monomial Unit // NormalFormMonomial P.ord P.sys m} ≃ Bool :=
    { toFun := fun m => decide (m.val = [()])
      invFun := fun b => if b then ⟨[()], hnf_one⟩ else ⟨[], hnf_nil⟩
      left_inv := fun ⟨m, hm⟩ => by
        rcases (normalForm_idempotentTwoData m).mp hm with rfl | rfl <;> rfl
      right_inv := fun b => by cases b <;> rfl }
  let eLin : (R × R) ≃ₗ[R] (Bool →₀ R) :=
    { toFun := fun p => Finsupp.single false p.1 + Finsupp.single true (p.2 - p.1)
      map_add' := fun p q => by
        ext b
        cases b
        · simp
        · simp; ring
      map_smul' := fun c p => by
        ext b; cases b <;> simp [mul_sub]
      invFun := fun f => (f false, f false + f true)
      left_inv := fun p => by ext <;> simp
      right_inv := fun f => by ext b; cases b <;> simp }
  let B : Module.Basis {m : Monomial Unit // NormalFormMonomial P.ord P.sys m} R (R × R) :=
    (Module.Basis.ofRepr eLin).reindex eIdx.symm
  have hB : ∀ m, B m = DistPresentationData.evalMA R gen (ofW m.val) := by
    rintro ⟨m, hm⟩
    rw [Module.Basis.reindex_apply, Equiv.symm_symm]
    rcases (normalForm_idempotentTwoData m).mp hm with rfl | rfl
    · have h0 : DistPresentationData.evalMA R gen (ofW []) = (1, 1) := by
        rw [ofW_nil, map_one]; rfl
      rw [h0]
      change eLin.symm (Finsupp.single false 1) = (1, 1)
      simp [eLin]
    · have h1 : DistPresentationData.evalMA R gen (ofW [()]) = (0, 1) := by
        simp [DistPresentationData.evalMA, ofW, MonoidAlgebra.lift_single, gen]
      rw [h1]
      change eLin.symm (Finsupp.single true 1) = (0, 1)
      simp [eLin]
  obtain ⟨hnb, hgs, hbij⟩ := P.prop_2_4_gs_and_bijective gen hpow hcomm B hB
  exact ⟨hnb, hgs, ⟨AlgEquiv.ofBijective (P.evalQuot gen hpow hcomm) hbij⟩⟩

end NonVacuity

end Leitner2005.DistPresentation
