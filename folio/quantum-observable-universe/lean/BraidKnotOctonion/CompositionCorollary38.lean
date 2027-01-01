import BraidKnotOctonion.CompositionDominanceBruhat
import BraidKnotOctonion.CompositionCosetReduce
import BraidKnotOctonion.HeckeCellularSubwordSupport

/-!
# Mathas' Corollary 3.8, for a composition

> **3.8 Corollary.** Suppose that `r`, `g` and `t` are row standard `λ`-tableaux such that
> `r ▷ g` and `d(t) = d(g)w` for some `w ∈ S_n` with `ℓ(d(t)) = ℓ(d(g)) + ℓ(w)`. Then there
> exist `r_s ∈ R` such that `m_λ T_{d(r)} T_w = Σ_s r_s m_λ T_{d(s)}`, where `r_s ≠ 0` only
> if `s ▷ t`.

`HeckeCellularCorollary38.corollary_3_8` proves this for a partition `λ`. Here `λ` is any
composition `c`, with tableaux given by their permutations as in
`CompositionDominanceBruhat`, and with Proposition 3.7 for compositions
(`CompositionDominanceBruhat.dominates_iff_bruhatLe`) in place of the partition case. The
proof is Mathas' own:

1. `r ▷ g` gives `d(r) < d(g)` in the Bruhat order (3.7, forward half).
2. So `T_{d(r)} T_w` is a combination of `T_x` with `x` strictly below `d(g)w = d(t)`
   (Theorem 1.11 in support form, `HeckeCellularSubwordSupport.Tw_mul_Tw_mem_spanStrictBelow`).
3. Each `m_c T_x` is `q^{ℓ(v)} m_c T_e` with `x = e v`, `e` distinguished (Corollary 3.4,
   `CompositionCosetReduce.xComp_mul_Tw_reduce`); `e` is `d(s)` for a row-standard `s`.
4. `e ≤ x < d(t)` in the Bruhat order, so `s ▷ t` (3.7, converse half).

Over any commutative ring and any `q`: nothing is inverted.

In this corpus `T_v · T_w = T_{w v}` when the lengths add (`TwBasis.Tw_mul_Tw`), so Mathas'
`d(t) = d(g) w` reads `t = w * g` here.
-/

namespace QOU.BraidKnot.CompositionCorollary38

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.Machinery.CoxeterBruhat
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularSubwordSupport (StrictBelow spanStrictBelow
  Tw_mul_Tw_mem_spanStrictBelow)
open QOU.BraidKnot.CompositionDominanceBruhat

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-- **The span Corollary 3.8 lands in**: the `m_c T_{d(s)}` with `s` row standard and
`s ▷ t`. -/
noncomputable def spanDominating (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    (t : Perm (Fin (n + 1))) : Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ s : Perm (Fin (n + 1)), IsRowStandard c s ∧ Dominates c s t ∧
    s ≠ t ∧ y = xComp K q c * Tw K q n s}

/-- **Steps 3–4.** `m_c T_x` for `x` strictly below `d(t)` lies in the dominating span. -/
theorem xComp_mul_Tw_mem_spanDominating (c : Composition (n + 1))
    [DecidablePred (· ∈ youngOfComp c)] {t x : Perm (Fin (n + 1))}
    (hx : StrictBelow t x) : xComp K q c * Tw K q n x ∈ spanDominating K q c t := by
  obtain ⟨e, v, he, hv, rfl, hred⟩ :=
    QOU.BraidKnot.CompositionCosetReduce.xComp_mul_Tw_reduce K q c x
  rw [hred]
  refine Submodule.smul_mem _ _ (Submodule.subset_span ?_)
  have hlen := length_mul_eq_add_of_isDistinguishedL he hv
  have hex : BruhatLe (permCoxeterSystem n) e (e * v) :=
    bruhatLe_of_length_add (permCoxeterSystem n) hlen
  have het : BruhatLe (permCoxeterSystem n) e t :=
    QOU.IwahoriHecke.BruhatSubword.bruhatLe_trans (permCoxeterSystem n) hex hx.1
  have hlt : (permCoxeterSystem n).length e < (permCoxeterSystem n).length t := by
    have := hx.2; omega
  refine ⟨e, (isRowStandard_iff_isDistinguishedL c e).2 he, bruhatLe_to_dominates c het,
    ?_, rfl⟩
  rintro rfl
  exact lt_irrefl _ hlt

/-- **Mathas' Corollary 3.8, for any composition `c`.** Let `r`, `g`, `t` be row-standard
`c`-tableaux (given by their permutations) with `r ▷ g`, and `t = w g` with
`ℓ(t) = ℓ(w) + ℓ(g)`. Then `m_c T_{d(r)} T_w` is an `R`-combination of the `m_c T_{d(s)}`
with `s` row standard and `s ▷ t`.
Cited result: hecke-alg#corollary:3.8 -/
-- Ref: [mathas1999] Corollary 3.8.
theorem corollary_3_8 (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    {r g t : Perm (Fin (n + 1))} (hr : IsRowStandard c r) (_hg : IsRowStandard c g)
    (_ht : IsRowStandard c t) (hdom : Dominates c r g) (hne : r ≠ g)
    (w : Perm (Fin (n + 1))) (hwg : w * g = t)
    (hlen : (permCoxeterSystem n).length t
        = (permCoxeterSystem n).length w + (permCoxeterSystem n).length g) :
    xComp K q c * Tw K q n r * Tw K q n w ∈ spanDominating K q c t := by
  have hle : BruhatLe (permCoxeterSystem n) r g := dominates_to_bruhatLe hr hdom
  subst hwg
  have hsupp := Tw_mul_Tw_mem_spanStrictBelow K q hle hne hlen
  rw [mul_assoc]
  refine Submodule.span_induction (p := fun y _ => xComp K q c * y
      ∈ spanDominating K q c (w * g)) ?_ ?_ ?_ ?_ hsupp
  · rintro y ⟨x, hx, rfl⟩
    exact xComp_mul_Tw_mem_spanDominating K q c hx
  · (try dsimp only); rw [mul_zero]; exact Submodule.zero_mem _
  · intro a b _ _ ha hb; (try dsimp only at ha hb ⊢); rw [mul_add]; exact add_mem ha hb
  · intro k a _ ha; (try dsimp only at ha ⊢); rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha

end QOU.BraidKnot.CompositionCorollary38
