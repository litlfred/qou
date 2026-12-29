import BraidKnotOctonion.HeckeCellularSubwordSupport
import BraidKnotOctonion.HeckeCellularYoungBridge

/-!
# Mathas' Corollary 3.8

Bean `qou-4lft`, on the Murphy-basis route of bean `qou-phir`. This is one of the two inputs
to Lemma 3.14 (spanning) that
[`docs/audits/2026-09-06-tabloid-dominance-vs-the-column-word-measure.md`](../../../../../docs/audits/2026-09-06-tabloid-dominance-vs-the-column-word-measure.md)
records as open; the other is Lemma 3.12's algebra half.

> **3.8 Corollary.** Suppose that `r`, `g` and `t` are row standard `λ`-tableaux such that
> `r ▷ g` and `d(t) = d(g)w` for some `w ∈ S_n` with `ℓ(d(t)) = ℓ(d(g)) + ℓ(w)`. Then there
> exist `r_s ∈ R` such that `m_λ T_{d(r)} T_w = Σ_s r_s m_λ T_{d(s)}`, where `r_s ≠ 0` only
> if `s ▷ t`.

## In this corpus's conventions

`TableauPerm.dOf_smul` gives `d(w • g) = w · d(g)`, and `TwMul.Tw_mul_Tw` reads
`T_v · T_w = T_{w v}`, so Mathas' `d(t) = d(g)w` with `T_{d(t)} = T_{d(g)} T_w` is here
`t = w • g`, `D(t) = W · D(g)` with `D = toFinSucc h ∘ dOf` and `W = toFinSucc h w` —
the factorisation `MurphyRefTab.exists_garnir_murphyMRow_factor` produces. `m_λ` is
`xComp (rowComp μ h)`, equal to `murphyMRow`'s middle factor by
`HeckeCellularYoungBridge.murphySum_youngSubgroup_eq_xComp`. "`s ▷ t`" is
`domRel (mk t) (mk s) ∧ s ≠ t`.

## The proof, as Mathas gives it

1. `r ▷ g` gives `D(r) < D(g)` in Bruhat (Proposition 3.7, `DominanceIsBruhat`).
2. Then `T_{D(r)} T_W` is supported strictly below `W · D(g) = D(t)`
   (Theorem 1.11, `HeckeCellularSubwordSupport.Tw_mul_Tw_mem_spanStrictBelow`).
3. Each `m_λ T_x` is `q^{ℓ(v)} m_λ T_e` with `x = e v`, `e` distinguished
   (Corollary 3.4, `CompositionCosetReduce.xComp_mul_Tw_reduce`), and `e = D(s)` for a
   row-standard `s` (`HeckeCellularYoungBridge.isDistinguishedL_iff_isRowStandard`).
4. `e ≤ x < D(t)` in Bruhat, so `s ▷ t` (Proposition 3.7 again, converse half).

Over any commutative ring `K` and any `q`: no invertibility, no genericity, so the statement
holds at roots of unity.

-- Ref: [mathas1999] Mathas (1999), Corollary 3.8, p. 31
-/

namespace QOU.BraidKnot.HeckeCellularCorollary38

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.DominanceIsBruhat
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularSubwordSupport QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.SpechtDominanceCore (domRel)
open QOU.Machinery.CoxeterBruhat

variable {μ : YoungDiagram} {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-- `D(t)`: the row-referenced `d(t)` at the Hecke algebra's index. -/
noncomputable abbrev D (h : Specht.nOf μ = n + 1) (t : Specht.Tableau μ) : Perm (Fin (n + 1)) :=
  toFinSucc h (dOf t)

/-- **The span Corollary 3.8 lands in**: `m_λ T_{D(s)}` over row-standard `s` with `s ▷ t`. -/
noncomputable def spanDominating (h : Specht.nOf μ = n + 1) (t : Specht.Tableau μ)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))] :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ s : Specht.Tableau μ,
    QOU.BraidKnot.RowStandardTableau.IsRowStandard s ∧
      domRel (Specht.Tabloid.mk t) (Specht.Tabloid.mk s) ∧ s ≠ t ∧
      y = xComp K q (rowComp μ h) * Tw K q n (D h s)}

/-- **Step 3–4.** `m_λ T_x` for `x` strictly below `D(t)` lies in the dominating span. -/
theorem xComp_mul_Tw_mem_spanDominating (h : Specht.nOf μ = n + 1) {t : Specht.Tableau μ}
    (ht : QOU.BraidKnot.RowStandardTableau.IsRowStandard t)
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))]
    {x : Perm (Fin (n + 1))} (hx : StrictBelow (D h t) x) :
    xComp K q (rowComp μ h) * Tw K q n x ∈ spanDominating K q h t := by
  obtain ⟨e, v, he, hv, rfl, hred⟩ :=
    QOU.BraidKnot.CompositionCosetReduce.xComp_mul_Tw_reduce K q (rowComp μ h) x
  rw [hred]
  refine Submodule.smul_mem _ _ (Submodule.subset_span ?_)
  -- `e = D(s)` for the row-standard `s := e • t^μ`
  set s : Specht.Tableau μ := ((toFinSucc h).symm e) • refTab μ with hs
  have hDs : D h s = e := by simp [D, hs]
  have hsrs : QOU.BraidKnot.RowStandardTableau.IsRowStandard s :=
    (isDistinguishedL_iff_isRowStandard h s).mp (by rw [show toFinSucc h (dOf s) = e from hDs]; exact he)
  -- `e ≤ e v` and `ℓ(e) ≤ ℓ(e v) < ℓ(D t)`
  have hlen := length_mul_eq_add_of_isDistinguishedL he hv
  have hex : BruhatLe (permCoxeterSystem n) e (e * v) := bruhatLe_of_length_add (permCoxeterSystem n) hlen
  have het : BruhatLe (permCoxeterSystem n) e (D h t) :=
    QOU.IwahoriHecke.BruhatSubword.bruhatLe_trans (permCoxeterSystem n) hex hx.1
  have hlt : (permCoxeterSystem n).length e < (permCoxeterSystem n).length (D h t) := by
    have := hx.2; omega
  refine ⟨s, hsrs, ?_, ?_, by rw [hDs]⟩
  · exact bruhatLe_to_dominance h hsrs ht (by rw [show toFinSucc h (dOf s) = e from hDs]; exact het)
  · rintro rfl
    rw [show D h s = e from hDs] at hlt
    exact lt_irrefl _ hlt

/-- **Mathas' Corollary 3.8.** If `r ▷ g`, all three of `r`, `g`, `t` row standard, and
`t = w • g` with `ℓ(D(t)) = ℓ(W) + ℓ(D(g))`, then `m_λ T_{D(r)} T_W` is a combination of the
`m_λ T_{D(s)}` with `s` row standard and `s ▷ t`. -/
theorem corollary_3_8 (h : Specht.nOf μ = n + 1) {r g t : Specht.Tableau μ}
    (hr : QOU.BraidKnot.RowStandardTableau.IsRowStandard r)
    (hg : QOU.BraidKnot.RowStandardTableau.IsRowStandard g)
    (ht : QOU.BraidKnot.RowStandardTableau.IsRowStandard t)
    (hdom : domRel (Specht.Tabloid.mk g) (Specht.Tabloid.mk r)) (hne : r ≠ g)
    (w : Perm (Fin (Specht.nOf μ))) (hwg : w • g = t)
    (hlen : (permCoxeterSystem n).length (D h t)
        = (permCoxeterSystem n).length (toFinSucc h w) + (permCoxeterSystem n).length (D h g))
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))] :
    xComp K q (rowComp μ h) * Tw K q n (D h r) * Tw K q n (toFinSucc h w)
      ∈ spanDominating K q h t := by
  -- step 1: `D(r) < D(g)`
  have hle : BruhatLe (permCoxeterSystem n) (D h r) (D h g) := dominance_to_bruhatLe h hr hg hdom
  have hne' : D h r ≠ D h g := fun heq =>
    hne (dOf_injective ((toFinSucc h).injective heq))
  -- `D(t) = W · D(g)`
  have hDt : D h t = toFinSucc h w * D h g := by
    rw [← hwg]; simp only [D, dOf_smul]; exact map_mul (Equiv.permCongrHom (finCongr h)) w (dOf g)
  rw [hDt] at hlen
  -- step 2: support strictly below `W · D(g) = D(t)`
  have hsupp := Tw_mul_Tw_mem_spanStrictBelow K q hle hne' hlen
  rw [mul_assoc]
  -- steps 3–4, term by term
  refine Submodule.span_induction (p := fun y _ => xComp K q (rowComp μ h) * y
      ∈ spanDominating K q h t) ?_ ?_ ?_ ?_ hsupp
  · rintro y ⟨x, hx, rfl⟩
    exact xComp_mul_Tw_mem_spanDominating K q h ht (by rw [hDt]; exact hx)
  · try dsimp only
    rw [mul_zero]; exact Submodule.zero_mem _
  · intro a b _ _ ha hb; (try dsimp only at ha hb ⊢); rw [mul_add]; exact add_mem ha hb
  · intro c a _ ha; (try dsimp only at ha ⊢); rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha

end QOU.BraidKnot.HeckeCellularCorollary38
