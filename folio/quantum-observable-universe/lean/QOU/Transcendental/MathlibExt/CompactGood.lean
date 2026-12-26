import MathlibExt.ChartCellGood

/-!
# Compact subsets of a manifold (Hatcher, Lemma 3.27 (a))

Let `X` be a Hausdorff space in which every point has an open neighbourhood homeomorphic to a fixed
real inner product space `E` of dimension `n + 1`; `X` need not be compact, connected or second
countable. For every compact `K ⊆ X` and every commutative ring `k`, `H_i(X, X ∖ K; k) = 0` for
`i > n + 1`, and a class of `H_{n+1}(X, X ∖ K; k)` is `0` when its restrictions to all points of `K`
are (`good_of_isCompact`).

**Why.** A compact set inside one chart has, in each of its neighbourhoods, a finite cover by cells of
the chart, so it is good (`MathlibExt.LocalClassExtension.good_of_approx`). A general compact set is a
finite union of compact sets that each lie in a chart, and such sets are closed under intersection
(`MathlibExt.CompactVanishing.good_biUnion`).
-/

set_option autoImplicit false

namespace MathlibExt.CompactGood

open Set CategoryTheory Module MathlibExt.CompactVanishing MathlibExt.ChartCellGood
  MathlibExt.ChartCellNhds MathlibExt.ChartCellCover MathlibExt.LocalClassExtension

/-- **Hatcher, Lemma 3.27 (a).** Compact subsets of a manifold of dimension `n + 1` are good. -/
theorem good_of_isCompact {k : Type} [CommRing k] {X : Type} [TopologicalSpace X] [T2Space X]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {n : ℕ}
    (hE : finrank ℝ E = n + 1)
    (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E)) {K : Set X}
    (hK : IsCompact K) : Good k n K := by
  let 𝒞 : Set (Set X) := {A | IsCompact A ∧ ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ Nonempty (U ≃ₜ E)}
  have hgood : ∀ A ∈ 𝒞, Good k n A := by
    rintro A ⟨hA, U, hU, hAU, ⟨h⟩⟩
    refine good_of_approx (isClosed_cell h) (inter_cell h) (good_cell hE hU h) fun W hW hAW => ?_
    obtain ⟨s, f, hs, hf⟩ := exists_cells hU h hA hAU hW hAW
    refine ⟨s, f, hs, fun x hx => ?_⟩
    obtain ⟨h1, h2, h3, h4⟩ := hf x hx
    haveI := isIso_restrict_cell k hU h h2 h4 (n + 1)
    exact ⟨h1, h2, h3, h4, (ConcreteCategory.bijective_of_isIso
      (ManifoldLocalHomology.restrictHS k (singleton_subset_iff.2 h4) (n + 1))).1⟩
  choose U hU hxU hh using hloc
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover U fun x _ => (hU x).mem_nhds (hxU x)
  obtain ⟨L, hLc, hLU, rfl⟩ := hK.finite_compact_cover t U (fun x _ => hU x) ht
  exact good_biUnion (𝒞 := 𝒞) (fun A hA => hA.1.isClosed)
    (fun A hA B hB => ⟨hA.1.inter hB.1, hA.2.imp fun _ h => ⟨h.1, inter_subset_left.trans h.2.1,
      h.2.2⟩⟩) hgood t L fun x _ => ⟨hLc x, U x, hU x, hLU x, hh x⟩

end MathlibExt.CompactGood
