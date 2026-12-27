import BraidKnotOctonion.HeckeCellularLemma312
import BraidKnotOctonion.HeckeCellularCorollary38
import BraidKnotOctonion.MurphyGarnirFactor
import BraidKnotOctonion.DominanceWellFounded

/-!
# Mathas' Lemma 3.14, the one-sided step: `x_λ T_{d(t)}` modulo Garnir ideals

Bean `qou-4lft`, step 2 of the plan on issue #13014, on the Murphy-basis route of bean
`qou-phir`.

> **Statement.** Let `t` be a row-standard `λ`-tableau, and let `N` be any submodule of
> `H_n(q)` that contains every `X · x_ν · Y`, where `ν` is the Garnir composition of a node of
> `λ`. Then `x_λ T_{d(t)}` is an `R`-combination of the `x_λ T_{d(u)}` with `u` **standard**,
> plus an element of `N`.

In Mathas' proof of 3.14 the submodule `N` is the span of the Murphy elements of shapes that
are lex-greater than `λ`: the Garnir composition sorts to the Garnir shape, which is
lex-greater (`GarnirShape.garnirShape_lexGt`). That identification, and the outer induction on
shapes, come later. This file proves the inner induction, on `t`, and nothing about shapes.

## Why the induction closes

Induct downward in the dominance order on row-standard tableaux. A standard `t` is its own
witness. If `t` is row standard but not standard:

1. **3.13.** There is a Garnir tableau `g` and a `w` with `t = w • g` and
   `ℓ(d(t)) = ℓ(w) + ℓ(d(g))` (`DescentNodeExists.exists_garnir_length_additive`), so
   `x_λ T_{d(t)} = x_λ T_{d(g)} T_w`.
2. **3.12.** `x_λ T_{d(g)} = Σ_f T_f x_ν − Σ_{t'} x_λ T_{d(t')}`, where each `t'` is
   row standard and strictly dominates `g` (`HeckeCellularLemma312.lemma_3_12`).
3. Multiplying by `T_w`: each `T_f x_ν T_w` lies in `N` by hypothesis. Each
   `x_λ T_{d(t')} T_w` is a combination of `x_λ T_{d(s)}` with `s` row standard and
   `s ▷ t` (**Corollary 3.8**, `HeckeCellularCorollary38.corollary_3_8`), and those are
   covered by the induction hypothesis.

The second half of step 3 is the "descent bookkeeping" the plan flagged as new. Corollary 3.8
already does it, so nothing beyond the dominance induction itself is needed.

The one combinatorial fact the induction needs is that a row-standard tableau is fixed by its
tabloid (`eq_of_tabloid_eq`). Then strict dominance of tabloids, which is well founded
(`DominanceWellFounded.domGtOn_wellFounded`), orders row-standard tableaux.

Over any commutative ring `K` and any `q`. No invertibility is assumed, so the statement holds
at roots of unity and at `q = 0`.

-- Ref: [mathas1999] Mathas (1999), Lemma 3.14 and its proof, pp. 32–33
-/

namespace QOU.BraidKnot.MurphySpanningRight

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.GarnirTableau QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.HeckeCellularGarnirComposition
open QOU.BraidKnot.HeckeCellularCorollary38 (D spanDominating corollary_3_8)
open QOU.BraidKnot.SpechtDominanceCore (domRel)
open QOU.BraidKnot.DominanceWellFounded (domGtOn domGtOn_wellFounded)

variable {μ : YoungDiagram} {n : ℕ}

/-- Membership in a Young subgroup is decidable without choice: `σ` fixes every block label,
a finite check over `Fin n`. -/
instance decMemYoungOfComp {m : ℕ} (c : Composition m) :
    DecidablePred (· ∈ youngOfComp c) := fun _ =>
  decidable_of_iff _ mem_youngOfComp.symm

/-! ### 1. A row-standard tableau is fixed by its tabloid -/

/-- **Two row-standard tableaux with the same tabloid are equal.** Same rows means `d(s)` and
`d(t)` lie in one left coset of `S_λ`; row standard means both are its minimal
representative (`isDistinguishedL_iff_isRowStandard`), and that representative is unique
(`CompositionCosetSum.eq_of_mul_mem`). -/
theorem eq_of_tabloid_eq (h : Specht.nOf μ = n + 1) {s t : Specht.Tableau μ}
    (hs : IsRowStandard s) (ht : IsRowStandard t)
    (hst : Specht.Tabloid.mk s = Specht.Tabloid.mk t) : s = t := by
  have hrow : Specht.rowPattern s = Specht.rowPattern t := Quotient.exact hst
  have hstab : (dOf t)⁻¹ * dOf s ∈ Specht.rowStab (refTab μ) := by
    show ((dOf t)⁻¹ * dOf s) • Specht.rowPattern (refTab μ) = Specht.rowPattern (refTab μ)
    have ht' : Specht.rowPattern t = dOf t • Specht.rowPattern (refTab μ) := by
      rw [← Specht.rowPattern_smul, smul_refTab]
    rw [mul_smul, ← Specht.rowPattern_smul, smul_refTab, hrow, ht', inv_smul_smul]
  have hmem : (D h t)⁻¹ * D h s ∈ youngOfComp (rowComp μ h) := by
    rw [← youngSubgroup_refTab_eq h]
    refine Subgroup.mem_map.2 ⟨_, hstab, ?_⟩
    simp only [D, toFinSucc, MulEquiv.coe_toMonoidHom, map_mul, map_inv]
    rfl
  have hD := eq_of_mul_mem ((isDistinguishedL_iff_isRowStandard h s).2 hs)
    ((isDistinguishedL_iff_isRowStandard h t).2 ht) hmem
  exact dOf_injective ((toFinSucc h).injective hD)

/-! ### 2. Strict dominance on row-standard tableaux is well founded -/

/-- **`s ▷ t`** on row-standard tableaux: both row standard, `s` dominates `t`, and `s ≠ t`. -/
def DomGt (s t : Specht.Tableau μ) : Prop :=
  IsRowStandard s ∧ IsRowStandard t ∧
    domRel (Specht.Tabloid.mk t) (Specht.Tabloid.mk s) ∧ s ≠ t

/-- `DomGt` is well founded: it maps into strict dominance of tabloids, because distinct
row-standard tableaux have distinct tabloids. -/
theorem domGt_wellFounded (h : Specht.nOf μ = n + 1) : WellFounded (DomGt (μ := μ)) := by
  refine Subrelation.wf ?_ (InvImage.wf Specht.Tabloid.mk (domGtOn_wellFounded μ))
  intro s t hst
  obtain ⟨hs, ht, hdom, hne⟩ := hst
  exact ⟨hdom, fun heq => hne (eq_of_tabloid_eq h hs ht heq.symm)⟩

/-! ### 3. The inner induction -/

variable (K : Type*) [CommRing K] (q : K)

/-- **The standard span**: the `x_λ T_{d(u)}` with `u` standard. -/
noncomputable def spanStd (h : Specht.nOf μ = n + 1)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))] :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ u : Specht.Tableau μ, IsStandard u ∧
    y = xComp K q (rowComp μ h) * Tw K q n (D h u)}

/-- **Mathas 3.14, one-sided step.** For row-standard `t`, `x_λ T_{d(t)}` lies in the standard
span plus any submodule `N` that contains the two-sided products `X x_ν Y` of every Garnir
composition `ν` of `λ`. -/
theorem xComp_mul_Tw_mem_spanStd_sup (h : Specht.nOf μ = n + 1)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))]
    (N : Submodule K (QOU.Hecke.IwahoriHecke K q n))
    (hN : ∀ (i j : ℕ), (i + 1, j) ∈ μ →
      ∀ [DecidablePred (· ∈ youngOfComp (garnirComposition h i j))]
        (X Y : QOU.Hecke.IwahoriHecke K q n),
        X * xComp K q (garnirComposition h i j) * Y ∈ N)
    {t : Specht.Tableau μ} (ht : IsRowStandard t) :
    xComp K q (rowComp μ h) * Tw K q n (D h t) ∈ spanStd K q h ⊔ N := by
  refine (domGt_wellFounded h).induction
    (C := fun t => IsRowStandard t →
      xComp K q (rowComp μ h) * Tw K q n (D h t) ∈ spanStd K q h ⊔ N) t ?_ ht
  intro t IH ht
  by_cases hst : IsStandard t
  · exact Submodule.mem_sup_left (Submodule.subset_span ⟨t, hst, rfl⟩)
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
  -- the Garnir tableau is row standard
  have hgrs : IsRowStandard g := by
    rw [← isDistinguishedL_iff_isRowStandard h g, hgdef, dOf_garnirTab]
    exact HeckeCellularLemma312.isDistinguishedL_garnirPerm h hg
  -- 3.12
  obtain ⟨F, E, -, hE, h312⟩ := HeckeCellularLemma312.lemma_3_12 K q h hg
  have hDg : D h g = toFinSucc h (dOf (garnirTab i j hg)) := rfl
  rw [hfac, ← mul_assoc, hDg, h312, sub_mul, Finset.sum_mul, Finset.sum_mul]
  refine Submodule.sub_mem _ (Submodule.sum_mem _ fun f _ => ?_)
    (Submodule.sum_mem _ fun e he => ?_)
  · -- the Garnir-composition terms
    exact Submodule.mem_sup_right (hN i j hg _ _)
  · -- the dominating terms: Corollary 3.8, then the induction hypothesis
    obtain ⟨t', hdt', hrs', hdom', hne'⟩ := (hE e).1 he
    have h38 := corollary_3_8 K q h hrs' hgrs ht hdom' hne' w hwg hlen
    rw [← hdt']
    refine (Submodule.span_le.2 ?_) h38
    rintro y ⟨s, hs, hdom, hne, rfl⟩
    exact IH s ⟨hs, ht, hdom, hne⟩ hs

end QOU.BraidKnot.MurphySpanningRight
