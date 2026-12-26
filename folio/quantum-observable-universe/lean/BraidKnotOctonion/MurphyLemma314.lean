import BraidKnotOctonion.MurphySpanning

/-!
# Mathas' Lemma 3.14, with its dominance clause

> **3.14 Lemma.** Let `λ` be a partition of `n` and suppose that `s` and `t` are row standard
> `λ`-tableaux. Then `m_{st}` can be written as a linear combination of elements `m_{uv}`,
> where `u` and `v` are standard `μ`-tableaux for some partition `μ` of `n` such that either
> (i) `μ ▷ λ` (lexicographically greater), or (ii) `μ = λ` and `u ⊵ s` and `v ⊵ t`.

`MurphySpanning.mul_xComp_mul_mem_spanMurphy` proves the span statement with clause (ii)
weakened to `μ = λ` alone. This file proves the lemma as stated, keeping track of dominance.

## The proof

The induction is Mathas' and the one `MurphySpanningRight` formalises, with one more thing
carried along.

1. **One side.** For row-standard `t`, `x_λ T_{d(t)}` is a combination of `x_λ T_{d(v)}` with
   `v` standard and `v ⊵ t`, plus Garnir terms (`xComp_mul_Tw_mem_spanStdDom_sup`). The
   induction runs down the dominance order: a standard `t` is its own witness; otherwise
   Lemma 3.13 writes `t = w g` with `g` a Garnir tableau, Lemma 3.12 rewrites `x_λ T_{d(g)}`
   by Garnir terms and `x_λ T_{d(t')}` with `t' ▷ g`, and Corollary 3.8 turns those into
   `x_λ T_{d(s')}` with `s' ▷ t`. By induction each is a combination of `x_λ T_{d(v)}` with
   `v ⊵ s' ⊵ t`.
2. **Both sides.** Apply step 1 to `t`, then to `s` through the anti-involution `*`
   (`m_{uv}^* = m_{vu}`). The Garnir terms lie in the two-sided ideal spanned by the
   `X x_ν Y` with `ν ▷ λ` lexicographically (`MurphySpanning.garnir_mem_idealAbove`), and that
   ideal is closed under `*` and under multiplication on either side.
3. **The ideal.** By the weak form of 3.14, applied to each `ν ▷ λ`, the ideal is spanned by
   standard `m_{uv}` of shapes lexicographically greater than `λ`.

Mathas assumes `q` invertible from the end of his Chapter 1 on, and step 2 uses it (Lemma 3.9
inside `garnir_mem_idealAbove`), so this file assumes `[Invertible q]`.
-/

namespace QOU.BraidKnot.MurphyLemma314

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.GarnirTableau QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.HeckeCellularGarnirComposition
open QOU.BraidKnot.HeckeCellularCorollary38 (D corollary_3_8)
open QOU.BraidKnot.SpechtDominanceCore (domRel domRel_refl domRel_trans)
open QOU.BraidKnot.MurphySpanningRight (DomGt domGt_wellFounded)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_hstar)
open QOU.BraidKnot.MurphySpanning (mStar hstar_mStar spanMurphy spanMurphy_mono idealAbove
  idealAbove_mul_mem hstar_mem_idealAbove garnir_mem_idealAbove map_mem_of_mem_span_sup starLin
  hstar_xComp mul_xComp_mul_mem_spanMurphy)

variable {μ : YoungDiagram} {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-- `s ⊵ t` on `λ`-tableaux, read on their tabloids. -/
def Dom (s t : Specht.Tableau μ) : Prop :=
  domRel (Specht.Tabloid.mk t) (Specht.Tabloid.mk s)

/-! ### 1. One side, with dominance -/

/-- The `x_λ T_{d(v)}` with `v` standard and `v ⊵ t`. -/
noncomputable def spanStdDom (h : Specht.nOf μ = n + 1)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))] (t : Specht.Tableau μ) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ v : Specht.Tableau μ, IsStandard v ∧ Dom v t ∧
    y = xComp K q (rowComp μ h) * Tw K q n (D h v)}

theorem spanStdDom_mono (h : Specht.nOf μ = n + 1)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))] {s t : Specht.Tableau μ} (hst : Dom s t) :
    spanStdDom K q h s ≤ spanStdDom K q h t := by
  refine Submodule.span_mono ?_
  rintro y ⟨v, hv, hvs, rfl⟩
  exact ⟨v, hv, domRel_trans _ _ _ hst hvs, rfl⟩

/-- **3.14, one side, with dominance.** For row-standard `t`, `x_λ T_{d(t)}` is a combination
of the `x_λ T_{d(v)}` with `v` standard and `v ⊵ t`, plus an element of any `N` containing
every `X x_ν Y` with `ν` a Garnir composition of `λ`. Any commutative ring, any `q`. -/
theorem xComp_mul_Tw_mem_spanStdDom_sup (h : Specht.nOf μ = n + 1)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))]
    (N : Submodule K (QOU.Hecke.IwahoriHecke K q n))
    (hN : ∀ (i j : ℕ), (i + 1, j) ∈ μ →
      ∀ [DecidablePred (· ∈ youngOfComp (garnirComposition h i j))]
        (X Y : QOU.Hecke.IwahoriHecke K q n),
        X * xComp K q (garnirComposition h i j) * Y ∈ N)
    {t : Specht.Tableau μ} (ht : IsRowStandard t) :
    xComp K q (rowComp μ h) * Tw K q n (D h t) ∈ spanStdDom K q h t ⊔ N := by
  refine (domGt_wellFounded h).induction
    (C := fun t => IsRowStandard t →
      xComp K q (rowComp μ h) * Tw K q n (D h t) ∈ spanStdDom K q h t ⊔ N) t ?_ ht
  intro t IH ht
  by_cases hst : IsStandard t
  · exact Submodule.mem_sup_left (Submodule.subset_span ⟨t, hst, domRel_refl _, rfl⟩)
  -- 3.13: a Garnir tableau `g` and `w` with `t = w • g`, lengths adding
  obtain ⟨i, j, hg, hsub⟩ := DescentNodeExists.exists_garnir_length_additive ht hst
  set g := garnirTab i j hg with hgdef
  set w := dOf t * (dOf g)⁻¹ with hw
  have hwg : w • g = t := MurphyGarnirFactor.smul_eq_of_dOf t g
  have hlen : (permCoxeterSystem n).length (D h t)
      = (permCoxeterSystem n).length (toFinSucc h w)
        + (permCoxeterSystem n).length (D h g) := by
    have := (length_dOf_smul_eq_add_iff h w g).2 (by
      rw [hwg]
      refine MurphyGarnirFactor.invSet_toFinSucc_mono h ?_
      rw [hgdef, dOf_garnirTab]
      exact hsub)
    rwa [hwg] at this
  have hDt : D h t = toFinSucc h w * D h g := by
    show toFinSucc h (dOf t) = toFinSucc h w * toFinSucc h (dOf g)
    rw [← toFinSucc_mul, ← dOf_smul, hwg]
  have hfac : Tw K q n (D h t) = Tw K q n (D h g) * Tw K q n (toFinSucc h w) := by
    rw [Tw_mul_Tw K q n _ _ (by rw [← hDt]; exact hlen), hDt]
  have hgrs : IsRowStandard g := by
    rw [← isDistinguishedL_iff_isRowStandard h g, hgdef, dOf_garnirTab]
    exact HeckeCellularLemma312.isDistinguishedL_garnirPerm h hg
  -- 3.12
  obtain ⟨F, E, -, hE, h312⟩ := HeckeCellularLemma312.lemma_3_12 K q h hg
  have hDg : D h g = toFinSucc h (dOf (garnirTab i j hg)) := rfl
  rw [hfac, ← mul_assoc, hDg, h312, sub_mul, Finset.sum_mul, Finset.sum_mul]
  refine Submodule.sub_mem _ (Submodule.sum_mem _ fun f _ => ?_)
    (Submodule.sum_mem _ fun e he => ?_)
  · exact Submodule.mem_sup_right (hN i j hg _ _)
  · -- Corollary 3.8, then the induction hypothesis, then transitivity of dominance
    obtain ⟨t', hdt', hrs', hdom', hne'⟩ := (hE e).1 he
    have h38 := corollary_3_8 K q h hrs' hgrs ht hdom' hne' w hwg hlen
    rw [← hdt']
    refine (Submodule.span_le.2 ?_) h38
    rintro y ⟨s, hs, hdom, hne, rfl⟩
    have := IH s ⟨hs, ht, hdom, hne⟩ hs
    exact (sup_le_sup_right (spanStdDom_mono K q h hdom) N) this

/-! ### 2. Both sides -/

/-- The standard `m_{uv}` of shape `λ` with `u ⊵ s` and `v ⊵ t`. -/
noncomputable def spanPairsDom (μ : PartOf (n + 1)) (s t : Specht.Tableau μ.1) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ u v : Specht.Tableau μ.1, IsStandard u ∧ IsStandard v ∧
    Dom u s ∧ Dom v t ∧ y = mStar K q μ.1 μ.2 u v}

section Step

variable [Invertible q]

/-- One side at the shape `λ`, with the Garnir terms in the ideal above `λ`. -/
theorem xComp_mul_Tw_mem (μ : PartOf (n + 1)) {t : Specht.Tableau μ.1} (ht : IsRowStandard t) :
    xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 t)
      ∈ spanStdDom K q μ.2 t ⊔ idealAbove K q μ :=
  xComp_mul_Tw_mem_spanStdDom_sup K q μ.2 (idealAbove K q μ)
    (fun i j hg _ X Y => by convert garnir_mem_idealAbove K q μ i j hg X Y) ht

/-- **Left side.** `T_{d(s)}^* x_λ T_{d(v)}` for `s` row standard and `v` standard with
`v ⊵ t`. -/
theorem left_mem (μ : PartOf (n + 1)) {s v t : Specht.Tableau μ.1} (hs : IsRowStandard s)
    (hv : IsStandard v) (hvt : Dom v t) :
    hstar K q n (Tw K q n (D μ.2 s)) * xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 v)
      ∈ spanPairsDom K q μ s t ⊔ idealAbove K q μ := by
  -- `Z = T_{d(v)}^* (x_λ T_{d(s)})` is a combination of `m_{vu}` with `u ⊵ s`
  have hZ : hstar K q n (Tw K q n (D μ.2 v)) * (xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 s))
      ∈ Submodule.span K {y | ∃ u : Specht.Tableau μ.1, IsStandard u ∧ Dom u s ∧
          y = mStar K q μ.1 μ.2 v u} ⊔ idealAbove K q μ := by
    refine map_mem_of_mem_span_sup K q
      (LinearMap.mulLeft K (hstar K q n (Tw K q n (D μ.2 v)))) ?_ ?_ (xComp_mul_Tw_mem K q μ hs)
    · rintro y ⟨u, hu, hus, rfl⟩
      refine Submodule.mem_sup_left (Submodule.subset_span ⟨u, hu, hus, ?_⟩)
      simp only [LinearMap.mulLeft_apply, mStar, mul_assoc]
    · intro y hy
      have := idealAbove_mul_mem K q μ (hstar K q n (Tw K q n (D μ.2 v))) 1 hy
      rw [mul_one] at this
      exact Submodule.mem_sup_right this
  have hst := map_mem_of_mem_span_sup K q (starLin K q)
    (S := {y | ∃ u : Specht.Tableau μ.1, IsStandard u ∧ Dom u s ∧ y = mStar K q μ.1 μ.2 v u})
    (N := idealAbove K q μ) (M := spanPairsDom K q μ s t ⊔ idealAbove K q μ) ?_ ?_ hZ
  · simpa [starLin, hstar_mul, hstar_hstar, hstar_xComp, mul_assoc] using hst
  · rintro y ⟨u, hu, hus, rfl⟩
    exact Submodule.mem_sup_left (Submodule.subset_span ⟨u, v, hu, hv, hus, hvt,
      hstar_mStar K q μ.1 μ.2 v u⟩)
  · intro y hy
    exact Submodule.mem_sup_right (hstar_mem_idealAbove K q μ hy)

/-- **Both sides.** `m_{st}` for `s`, `t` row standard lies in the dominating standard pairs
of shape `λ` plus the ideal above `λ`. -/
theorem mStar_mem_spanPairsDom_sup (μ : PartOf (n + 1)) {s t : Specht.Tableau μ.1}
    (hs : IsRowStandard s) (ht : IsRowStandard t) :
    mStar K q μ.1 μ.2 s t ∈ spanPairsDom K q μ s t ⊔ idealAbove K q μ := by
  rw [mStar, mul_assoc]
  refine map_mem_of_mem_span_sup K q
    (LinearMap.mulLeft K (hstar K q n (Tw K q n (D μ.2 s)))) ?_ ?_ (xComp_mul_Tw_mem K q μ ht)
  · rintro y ⟨v, hv, hvt, rfl⟩
    simpa only [LinearMap.mulLeft_apply, mul_assoc] using left_mem K q μ hs hv hvt
  · intro y hy
    have := idealAbove_mul_mem K q μ (hstar K q n (Tw K q n (D μ.2 s))) 1 hy
    rw [mul_one] at this
    exact Submodule.mem_sup_right this

/-! ### 3. The ideal above `λ` -/

/-- The ideal above `λ` is spanned by standard `m_{uv}` of lexicographically greater shapes. -/
theorem idealAbove_le_spanMurphy (μ : PartOf (n + 1)) :
    idealAbove K q μ ≤ spanMurphy K q (fun ν => lexGtOn (n + 1) ν μ) := by
  refine Submodule.span_le.2 ?_
  rintro y ⟨ν, hν, X, Y, rfl⟩
  refine spanMurphy_mono K q ?_ (mul_xComp_mul_mem_spanMurphy K q ν X Y)
  rintro ν' (rfl | h')
  · exact hν
  · exact (QOU.BraidKnot.PartitionLexWellFounded.instIsTransLexGtOn (n + 1)).trans _ _ _ h' hν

/-- **Mathas' Lemma 3.14.** Let `λ` be a partition of `n + 1` and `s`, `t` row-standard
`λ`-tableaux. Then `m_{st}` is an `R`-combination of standard `m_{uv}` whose shape `ν` either
(i) is lexicographically greater than `λ`, or (ii) is `λ` itself, with `u ⊵ s` and `v ⊵ t`.
Cited result: hecke-alg#lemma:3.14 -/
-- Ref: [mathas1999] Lemma 3.14.
theorem lemma_3_14 (μ : PartOf (n + 1)) {s t : Specht.Tableau μ.1}
    (hs : IsRowStandard s) (ht : IsRowStandard t) :
    mStar K q μ.1 μ.2 s t
      ∈ spanMurphy K q (fun ν => lexGtOn (n + 1) ν μ) ⊔ spanPairsDom K q μ s t := by
  have := mStar_mem_spanPairsDom_sup K q μ hs ht
  rw [sup_comm]
  exact (sup_le_sup_left (idealAbove_le_spanMurphy K q μ) _) this

end Step

end QOU.BraidKnot.MurphyLemma314
