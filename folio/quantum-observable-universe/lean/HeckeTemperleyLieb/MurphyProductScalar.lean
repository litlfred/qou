import HeckeTemperleyLieb.QJucysMurphyEigen

/-!
# The product of the `q`-Jucys–Murphy elements acts by `q^{2c(λ)}` on every channel

For every Young diagram `μ` with `n + 1` cells the ordered product

  `M = L₀ · L₁ ⋯ L_n`

of the multiplicative `q`-Jucys–Murphy elements (`qJM`, with `L₀ = 1` and
`L_{k+1} = σ_k L_k σ_k`) acts on the seminormal representation `ρ_μ` as the scalar
`q^{2 c(μ)}`, where `c(μ) = Σ_{cells} (column − row)` is the content sum. This holds for every
shape, not only the one-row and one-column channels.

The proof is short because the two inputs are already proved:

* `SeminormalRep.seminormalRepOf_qJM` (Ram 1997, Thm 4.1): `ρ_μ(L_k)` is diagonal, with entry
  `q^{2·content}` at the cell holding the value `k + 1`;
* `SeminormalRep.sum_cellOf_range`: as `k` runs over `0, …, n` the cell holding `k + 1` runs over
  every cell of `μ` exactly once, so the summed content does not depend on the tableau.

A product of diagonal matrices is diagonal with the product of the entries, so the diagonal entry at
a tableau `T` is `q^{2 Σ_k content(cell of k+1 in T)} = q^{2 c(μ)}`, the same for every `T`.

**Scope.** The statement is about the Murphy product. That it equals the full twist `Δ²` in
`H_{n+1}(q)` is the standard identity (`[jucys1974]`, `[murphy1992]`); in this tree it is proved at
three strands (`jmH3_prod_eq_fullTwist`), not for general `n`.

Base ring: a commutative ring with `q` a unit and the seminormal poles invertible
(`GenericParameter.GenericUnits`), with the field form as a corollary (§7c).

Refs: [ram1997] Theorem 4.1; [murphy1992]; [jucys1974].
-/

namespace QOU.SchurWeyl

namespace SeminormalRep

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal GenericParameter

variable {μ : YoungDiagram}

/-- **The ordered Murphy product** `L₀ · L₁ ⋯ L_n` in `H_{n+1}(q)`. -/
noncomputable def murphyProduct (K : Type*) [CommRing K] (q qi : K) (n : ℕ) : Hecke K q qi n :=
  ((List.range (n + 1)).map (qJM K q qi n)).prod

/-- The content sum `c(μ) = Σ_{c ∈ μ} (column − row)`. -/
def contentSum (μ : YoungDiagram) : ℤ := ∑ c ∈ μ.cells, cellContent c

/-- A list product of diagonal matrices is the diagonal of the entrywise product. -/
theorem list_prod_diagonal {ι K : Type*} [DecidableEq ι] [Fintype ι] [CommRing K]
    (l : List (ι → K)) :
    (l.map Matrix.diagonal).prod = Matrix.diagonal (fun i => (l.map (fun d => d i)).prod) := by
  induction l with
  | nil => simp [Matrix.diagonal_one]
  | cons d l ih =>
      simp only [List.map_cons, List.prod_cons, ih, Matrix.diagonal_mul_diagonal]

/-- A list product of `rzpow`s of a unit is the `rzpow` of the list sum of exponents. -/
theorem list_prod_rzpow {K : Type*} [CommRing K] {q : K} (hq : IsUnit q) (l : List ℤ) :
    (l.map (rzpow q)).prod = rzpow q l.sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons, List.prod_cons, List.sum_cons, ih, rzpow_add hq]

/-- A sum over `List.range m` is the `Finset.range m` sum. -/
theorem list_range_sum {M : Type*} [AddCommMonoid M] (f : ℕ → M) (m : ℕ) :
    ((List.range m).map f).sum = ∑ k ∈ Finset.range m, f k := by
  induction m with
  | zero => simp
  | succ m ih => rw [List.range_succ, List.map_append, List.sum_append, ih, Finset.sum_range_succ]
                 simp

/-- **The Murphy product acts by `q^{2c(μ)}` on every channel**, over a commutative ring. -/
theorem seminormalRepOf_murphyProduct {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1) :
    seminormalRepOf q qi hqi hq2 n hN (murphyProduct K q qi n)
      = rzpow q (2 * contentSum μ)
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  classical
  have hq : IsUnit q := isUnit_of_mul_eq_one q qi hqi
  rw [murphyProduct, map_list_prod, List.map_map]
  have hterm : ∀ k ∈ List.range (n + 1),
      ((seminormalRepOf q qi hqi hq2 n hN) ∘ qJM K q qi n) k
        = Matrix.diagonal (fun T : StandardYoungTableau μ =>
            rzpow q (2 * cellContent (cellOf T (k + 1)))) := by
    intro k hk
    rw [List.mem_range] at hk
    exact seminormalRepOf_qJM q qi hqi hq2 n hN k (by omega)
  rw [List.map_congr_left hterm]
  have hdiag : ((List.range (n + 1)).map (fun k => Matrix.diagonal
        (fun T : StandardYoungTableau μ => rzpow q (2 * cellContent (cellOf T (k + 1))))))
      = ((List.range (n + 1)).map (fun k (T : StandardYoungTableau μ) =>
          rzpow q (2 * cellContent (cellOf T (k + 1))))).map Matrix.diagonal := by
    rw [List.map_map]; rfl
  rw [hdiag, list_prod_diagonal, Matrix.smul_one_eq_diagonal]
  congr 1
  funext T
  rw [List.map_map]
  have h1 : ((List.range (n + 1)).map ((fun d : StandardYoungTableau μ → K => d T) ∘
        fun k (T : StandardYoungTableau μ) => rzpow q (2 * cellContent (cellOf T (k + 1)))))
      = ((List.range (n + 1)).map (fun k => 2 * cellContent (cellOf T (k + 1)))).map
          (rzpow q) := by
    rw [List.map_map]; rfl
  rw [h1, list_prod_rzpow hq, list_range_sum, ← Finset.mul_sum,
    sum_cellOf_range T hN (fun c => cellContent c), contentSum]

/-- **The Murphy product acts by `q^{2c(μ)}` on every channel**, over a field with `q` not a root
of unity. -/
theorem seminormalRep_murphyProduct {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
    (hq2 : NotRootOfUnity q) (n : ℕ) (hN : μ.cells.card = n + 1) :
    seminormalRep q hq0 hq2 n hN (murphyProduct K q q⁻¹ n)
      = q ^ (2 * contentSum μ)
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  have h := seminormalRepOf_murphyProduct q q⁻¹ (mul_inv_cancel₀ hq0)
    (notRootOfUnity_iff_genericUnits.mp hq2) n hN
  simpa only [rzpow_eq_zpow] using h

end SeminormalRep

end QOU.SchurWeyl
