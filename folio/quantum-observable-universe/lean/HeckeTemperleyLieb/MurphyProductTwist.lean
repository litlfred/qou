import HeckeTemperleyLieb.QJucysMurphyEigen

/-!
# `HeckeTemperleyLieb.MurphyProductTwist` — the Murphy product acts by `q^{2 c(λ)}`

Research file for bean `qou-ezhl` (the hydrogen `1/n²` ladder).

The ordered product of the Murphy elements

    `Θ_× := L_0 · L_1 ⋯ L_n  ∈ H_{n+1}(q)`,   `L_0 = 1`, `L_{k+1} = σ_k L_k σ_k`

acts on the seminormal representation `ρ_μ` of every Young diagram `μ` with `n + 1` cells by
the **scalar** `q^{2 c(μ)}`, where `c(μ) = Σ_{□ ∈ μ} content(□)` (`seminormalRep_murphyProd`).

Ingredients, both already proved in this library:
* `seminormalRep_qJM` (Ram 1997, Thm 4.1, proved here): `L_k` is diagonal with entry
  `q^{2·content}` at the cell holding the value `k + 1`;
* `sum_cellOf_range`: summing over the values sweeps every cell once, so the total is the
  same for every tableau.

**Why this matters for `1/n²`.**  The exponent `2 c(μ)` is an integer, so it does not deform
with `q`.  For a two-row diagram `(a, b)` it gives Pauli's `4C + 1 = (a − b + 1)²`
(`QOU.Observations.RydbergContentLadder.four_contentSum_two_row`).

**Scope.**  `Θ_×` is the product of Murphy elements.  In the braid group this product is the
full twist `Δ²`; that braid-word identity is **not** proved in this file.
-/

namespace QOU.SchurWeyl

open TableauCells Seminormal

/-- The ordered Murphy product `L_0 L_1 ⋯ L_k`. -/
noncomputable def murphyProd (K : Type*) [CommRing K] (q qi : K) (n : ℕ) : ℕ → Hecke K q qi n
  | 0 => qJM K q qi n 0
  | (k + 1) => murphyProd K q qi n k * qJM K q qi n (k + 1)

namespace SeminormalRep

open QOU.Mathlib (StandardYoungTableau)

variable {μ : YoungDiagram}

/-- **The partial Murphy product is diagonal**, with entry `q^{2 Σ_{j ≤ k} content}` read
along the tableau. -/
theorem seminormalRep_murphyProd_partial {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
    (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    ∀ k : ℕ, k ≤ n →
      seminormalRep q hq0 hq2 n hN (murphyProd K q q⁻¹ n k)
        = Matrix.diagonal (fun T : StandardYoungTableau μ =>
            q ^ (2 * ∑ j ∈ Finset.range (k + 1), cellContent (cellOf T (j + 1))))
  | 0, _ => by
      rw [murphyProd, seminormalRep_qJM q hq0 hq2 n hN 0 (Nat.zero_le _), jmDiagVal]
      simp
  | (k + 1), hk => by
      rw [murphyProd, map_mul, seminormalRep_murphyProd_partial q hq0 hq2 n hN k (by omega),
        seminormalRep_qJM q hq0 hq2 n hN (k + 1) hk, jmDiagVal, Matrix.diagonal_mul_diagonal]
      congr 1
      funext T
      rw [← zpow_add₀ hq0, Finset.sum_range_succ (n := k + 1), mul_add]

/-- **The Murphy product acts by the scalar `q^{2 c(μ)}`** on the seminormal representation,
with `c(μ) = Σ_{□ ∈ μ} content(□)`.  Independent of the tableau: the representation sees one
number per diagram. -/
theorem seminormalRep_murphyProd {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
    (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    seminormalRep q hq0 hq2 n hN (murphyProd K q q⁻¹ n n)
      = (q ^ (2 * ∑ c ∈ μ.cells, cellContent c))
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  rw [seminormalRep_murphyProd_partial q hq0 hq2 n hN n le_rfl]
  ext T U
  by_cases h : T = U
  · subst h
    simp only [Matrix.diagonal_apply_eq, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
      mul_one]
    rw [sum_cellOf_range T hN (fun c => cellContent c)]
  · simp [Matrix.diagonal_apply_ne _ h, Matrix.one_apply_ne h]

end SeminormalRep

end QOU.SchurWeyl

/-! ## The two-row content sum -/

namespace QOU.SchurWeyl.MurphyTwoRow

/-- Shifted content sum over `cellsOfRowLens w`, rows counted from offset `r`. -/
theorem sum_cellsOfRowLens (w : List ℕ) (r : ℤ) :
    ∑ c ∈ YoungDiagram.cellsOfRowLens w, ((c.2 : ℤ) - c.1 - r)
      = (w.mapIdx fun i l => ∑ j ∈ Finset.range l, ((j : ℤ) - i - r)).sum := by
  induction w generalizing r with
  | nil => simp [YoungDiagram.cellsOfRowLens]
  | cons l ws ih =>
    rw [YoungDiagram.cellsOfRowLens, Finset.sum_union]
    · rw [Finset.sum_map, Finset.singleton_product, Finset.sum_map]
      have h := ih (r + 1)
      simp only [Function.Embedding.coeFn_mk, Function.Embedding.prodMap,
        Function.Embedding.refl_apply, Prod.map, Nat.cast_succ] at h ⊢
      rw [List.mapIdx_cons, List.sum_cons]
      congr 1
      rw [show (∑ x ∈ YoungDiagram.cellsOfRowLens ws, ((x.2 : ℤ) - ((x.1 : ℤ) + 1) - r))
          = ∑ x ∈ YoungDiagram.cellsOfRowLens ws, ((x.2 : ℤ) - x.1 - (r + 1)) from
          Finset.sum_congr rfl (fun _ _ => by ring), h]
      congr 1
      apply List.ext_getElem (by simp)
      intro i h1 h2
      simp only [List.getElem_mapIdx]
      apply Finset.sum_congr rfl; intro j _; push_cast; ring
    · rw [Finset.disjoint_left]
      rintro ⟨x, y⟩ h1 h2
      simp only [Finset.mem_product, Finset.mem_singleton] at h1
      simp only [Finset.mem_map, Function.Embedding.prodMap] at h2
      obtain ⟨⟨x', y'⟩, _, he⟩ := h2
      simp only [Function.Embedding.coeFn_mk, Prod.map, Prod.mk.injEq] at he
      omega

/-- **The cells of the two-row diagram `(a, b)` have content sum `contentSum a b`.** -/
theorem twoRow_content_sum (a b : ℕ) :
    ∑ c ∈ YoungDiagram.cellsOfRowLens [a, b], cellContent c
      = (∑ i ∈ Finset.range a, (i : ℤ)) + ∑ i ∈ Finset.range b, ((i : ℤ) - 1) := by
  have h := sum_cellsOfRowLens [a, b] 0
  simp only [sub_zero] at h
  rw [show (∑ c ∈ YoungDiagram.cellsOfRowLens [a, b], cellContent c)
      = ∑ c ∈ YoungDiagram.cellsOfRowLens [a, b], ((c.2 : ℤ) - c.1) from rfl, h]
  simp [List.mapIdx_cons]

end QOU.SchurWeyl.MurphyTwoRow
