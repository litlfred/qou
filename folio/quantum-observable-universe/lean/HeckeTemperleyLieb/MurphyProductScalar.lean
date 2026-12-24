import HeckeTemperleyLieb.QJucysMurphyEigen

/-!
# The Murphy eigenvalues multiply to `q^{2c(λ)}` on every tableau

For every Young diagram `μ` with `n + 1` cells, the ordered product

  `M = L₀ · L₁ ⋯ L_n`

of the multiplicative `q`-Jucys–Murphy elements (`qJM`, with `L₀ = 1` and
`L_{k+1} = σ_k L_k σ_k`) has, on the seminormal vector of every standard tableau `T` of shape `μ`,
the eigenvalue

  `∏_k q^{2·content(cell of k+1 in T)} = q^{2 c(μ)}`,  `c(μ) = Σ_{cells} (column − row)`,

the same for every `T` (`murphy_eigenvalue_prod`). By Ram's Theorem 3.22
(`SeminormalRep.seminormalRepOf_qJM`) the seminormal vectors are joint eigenvectors of the `L_k`
with exactly these eigenvalues, so `M` acts on the channel `μ` as the scalar `q^{2c(μ)}`.

The step from "the same eigenvalue on every basis vector" to "a scalar" is stated basis-free
(`smul_eq_of_basis_smul`): an element of an `R`-algebra that acts on every vector of an `R`-basis by
the same scalar `c` acts by `c` on the whole module. The coordinate (matrix) assembly of the two
statements is kept in the Recycle Bin (fsh-guts, `retired-lean/HeckeTemperleyLieb/`), per the
matrix-to-End strangler.

The tableau independence comes from `SeminormalRep.sum_cellOf_range`: as `k` runs over `0, …, n`
the cell holding `k + 1` runs over every cell of `μ` exactly once.

That `M` equals the full twist `Δ²` for every `n` is `FullTwistMurphy.lean`
(and, on the bounded presentation, `BraidKnotOctonion.HeckeBoundedFullTwist.jmProdB_eq_deltaB_pow`).

Base ring: a commutative ring with `q` a unit (§7c).

Refs: [ram1997] (3.20), Theorem 3.22; [murphy1992]; [jucys1974].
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

/-- **The Murphy exponents sum to `2 c(μ)` on every tableau.** -/
theorem murphy_exponent_sum (T : StandardYoungTableau μ) {n : ℕ} (hN : μ.cells.card = n + 1) :
    ∑ k ∈ Finset.range (n + 1), 2 * cellContent (cellOf T (k + 1)) = 2 * contentSum μ := by
  rw [← Finset.mul_sum, sum_cellOf_range T hN (fun c => cellContent c), contentSum]

/-- **The Murphy eigenvalues multiply to `q^{2c(μ)}` on every tableau**: the joint eigenvalue of
`L₀ L₁ ⋯ L_n` on the seminormal vector of `T` does not depend on `T`. -/
theorem murphy_eigenvalue_prod {K : Type*} [CommRing K] {q : K} (hq : IsUnit q)
    (T : StandardYoungTableau μ) {n : ℕ} (hN : μ.cells.card = n + 1) :
    ((List.range (n + 1)).map (fun k => rzpow q (2 * cellContent (cellOf T (k + 1))))).prod
      = rzpow q (2 * contentSum μ) := by
  have h : (List.range (n + 1)).map (fun k => rzpow q (2 * cellContent (cellOf T (k + 1))))
      = ((List.range (n + 1)).map (fun k => 2 * cellContent (cellOf T (k + 1)))).map (rzpow q) := by
    rw [List.map_map]; rfl
  rw [h, list_prod_rzpow hq, list_range_sum, murphy_exponent_sum T hN]

/-- **Same eigenvalue on a basis gives a scalar** (basis-free): if `x` in an `R`-algebra `A` acts on
every vector of an `R`-basis of the `A`-module `V` by the same scalar `c`, it acts by `c` on all of
`V`. -/
theorem smul_eq_of_basis_smul {R A V ι : Type*} [CommRing R] [Ring A] [Algebra R A]
    [AddCommGroup V] [Module A V] [Module R V] [IsScalarTower R A V]
    (b : Module.Basis ι R V) (x : A) (c : R) (h : ∀ i, x • b i = c • b i) (v : V) :
    x • v = c • v := by
  have hv : v ∈ Submodule.span R (Set.range b) := by rw [b.span_eq]; exact Submodule.mem_top
  induction hv using Submodule.span_induction with
  | mem w hw => obtain ⟨i, rfl⟩ := hw; exact h i
  | zero => simp
  | add u w _ _ hu hw => rw [smul_add, smul_add, hu, hw]
  | smul r u _ hu =>
      rw [← algebraMap_smul A r u, ← mul_smul, ← Algebra.commutes, mul_smul, hu]
      simp only [algebraMap_smul]
      exact smul_comm r c u

end SeminormalRep

end QOU.SchurWeyl
