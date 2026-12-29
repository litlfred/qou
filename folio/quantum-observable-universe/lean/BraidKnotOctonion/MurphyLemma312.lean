import BraidKnotOctonion.MurphyLemma39

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Mathas' Lemma 3.12

> **3.12 Lemma.** Let `λ` be a partition of `n` and suppose that `g` is a Garnir tableau. Then there exists a partition `μ` of `n` such
> that `μ > λ` and `x_λ T_{d(g)} = h - Σ x_λ T_{d(t)}`, the sum over the row-standard `t ▷ g`, where `h` is a linear combination of
> terms `m_{uv}` such that `u` and `v` are row-standard `μ`-tableaux.

The order on partitions is the lexicographic one, as in the source. `HeckeCellularLemma312.lemma_3_12` gives the identity with
`h = Σ T_f x_ν`, `ν` the Garnir composition. Reordering the parts of `ν` gives `μ`, and Lemma 3.9 puts `h` in the span. As in the source,
`q` is invertible.

-- Ref: [mathas1999] Lemma 3.12.
-/

namespace QOU.BraidKnot.MurphyLemma312

open Equiv
open QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.GarnirTableau QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.HeckeCellularGarnirComposition
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.SpechtDominanceCore (domRel)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.MurphyLemma39 (spanRowStd mul_xComp_mul_mem_spanRowStd)

variable {n : ℕ} (K : Type*) [CommRing K] (q : K) [Invertible q]

/-- The Garnir terms lie in the row-standard span of one greater partition, the same for all `X` and `Y`. -/
theorem exists_garnir_mem_spanRowStd (μ : PartOf (n + 1)) {i j : ℕ} (hg : (i + 1, j) ∈ μ.1) :
    ∃ ν : PartOf (n + 1), lexGtOn (n + 1) ν μ ∧ ∀ X Y : QOU.Hecke.IwahoriHecke K q n,
      X * xComp K q (garnirComposition μ.2 i j) * Y ∈ spanRowStd K q ν := by
  obtain ⟨c, hc, ⟨m⟩⟩ := QOU.BraidKnot.GarnirCompositionSort.exists_garnirMatch μ.2 hg
  have hx : xComp K q (garnirComposition μ.2 i j) = xComp K q c := by
    unfold xComp
    congr 1
    ext w
    simp [hc]
  refine ⟨⟨QOU.BraidKnot.GarnirShape.garnirShape μ.1 i j, (QOU.BraidKnot.GarnirShapeCard.card_garnirShape hg).trans μ.2⟩,
    QOU.BraidKnot.GarnirShape.garnirShape_lexGt hg, fun X Y => ?_⟩
  obtain ⟨a', b', he⟩ := QOU.BraidKnot.CompositionIdeal.exists_xComp_swap K q m X Y
  rw [hx, he]
  exact mul_xComp_mul_mem_spanRowStd K q _ a' b'

/-- **Mathas' Lemma 3.12.** For a Garnir tableau `g` of shape `λ` there are a partition `ν` greater than `λ` and an `R`-combination `H` of
elements `m_{uv}`, with `u` and `v` row-standard `ν`-tableaux, such that `x_λ T_{d(g)} = H - Σ x_λ T_{d(t)}`. The sum is over the set `T`
of all row-standard `t ≠ g` that dominate `g`.

Cited result: hecke-alg#lemma:3.12 -/
theorem lemma_3_12 (μ : PartOf (n + 1)) {i j : ℕ} (hg : (i + 1, j) ∈ μ.1) :
    ∃ ν : PartOf (n + 1), lexGtOn (n + 1) ν μ ∧ ∃ T : Finset (Specht.Tableau μ.1),
      (∀ t, t ∈ T ↔ IsRowStandard t ∧ domRel (Specht.Tabloid.mk (garnirTab i j hg)) (Specht.Tabloid.mk t) ∧ t ≠ garnirTab i j hg) ∧
      ∃ H ∈ spanRowStd K q ν, xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 (garnirTab i j hg)) =
        H - ∑ t ∈ T, xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 t) := by
  obtain ⟨ν, hν, hN⟩ := exists_garnir_mem_spanRowStd K q μ hg
  obtain ⟨F, E, -, hE, h⟩ := HeckeCellularLemma312.lemma_3_12 K q μ.2 hg
  let φ : Perm (Fin (n + 1)) → Specht.Tableau μ.1 := fun e => (toFinSucc μ.2).symm e • refTab μ.1
  have h1 : ∀ e, D μ.2 (φ e) = e := fun e => by
    change toFinSucc μ.2 (dOf ((toFinSucc μ.2).symm e • refTab μ.1)) = e
    rw [dOf_smul_refTab, Equiv.apply_symm_apply]
  have h2 : ∀ t, φ (D μ.2 t) = t := fun t => by
    change (toFinSucc μ.2).symm (toFinSucc μ.2 (dOf t)) • refTab μ.1 = t
    rw [Equiv.symm_apply_apply, smul_refTab]
  refine ⟨ν, hν, E.map ⟨φ, fun a b e => by rw [← h1 a, e, h1]⟩, fun t => ?_,
    ∑ f ∈ F, Tw K q n f * xComp K q (garnirComposition μ.2 i j), Submodule.sum_mem _ fun f _ => by simpa only [mul_one] using hN (Tw K q n f) 1, ?_⟩
  · rw [Finset.mem_map]
    constructor
    · rintro ⟨e, he, h4⟩
      obtain ⟨s, rfl, h3⟩ := (hE e).1 he
      have h5 : s = t := (h2 s).symm.trans h4
      exact h5 ▸ h3
    · exact fun h3 => ⟨D μ.2 t, (hE _).2 ⟨t, rfl, h3⟩, h2 t⟩
  · rw [Finset.sum_map]
    refine h.trans (congrArg _ (Finset.sum_congr rfl fun e _ => ?_))
    rw [Function.Embedding.coeFn_mk, h1]

end QOU.BraidKnot.MurphyLemma312
