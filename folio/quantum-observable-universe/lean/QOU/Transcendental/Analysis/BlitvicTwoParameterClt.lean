import Mathlib.Probability.Independence.Basic
import Mathlib.Probability.IdentDistrib
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Complex.Basic
import Mathlib.GroupTheory.Perm.Basic
import MathlibExt.PairPatternWords

/-!
# QOU.Transcendental.Analysis.BlitvicTwoParameterClt

The definitions behind Blitvić's extended non-commutative central limit theorem
(arXiv:1205.4003v1, Theorem 2, p. 3). The theorem is proved as `blitvic_theorem_2` in
`QOU.Transcendental.Analysis.BlitvicTwoParameterClt.Theorem2`.

The proof has three parts.

1. *Algebra* (`MathlibExt.QCommutationWord`, `MathlibExt.QPairWord`). Sorting a word of pair pattern
   `V` turns its moment into a product of one factor per pair of pairs, `t μ` for a crossing and
   `t μ²` or `t` for a nesting, times the covariances of the pairs.
2. *Counting* (`MathlibExt.PairPatternWords`). Words with a label that occurs once have moment `0`; the
   others that are not pair partitions have fewer than `m / 2` labels and vanish in the limit.
3. *Probability* (`QOU.Transcendental.MathlibExt.InjectionStrongLaw`). The averages of the products over
   injections converge almost surely to the product of the means, which are `q` for a crossing and `t`
   for a nesting. A nesting contains `μ²`, so only `E μ²` is available; the strong law used here needs
   first moments only.

## Reading of the source

* `ε ∈ {1, ∗}` is a `Bool`, with `true` for `∗`; `pw b ε` is `b^ε`.
* Definition 2 (§3, p. 7): a product `b_{i(1)}^{ε(1)} ⋯ b_{i(n)}^{ε(n)}` is
  *naturally ordered* when its index pattern is an interval partition whose
  blocks carry strictly increasing indices. It is encoded as a list of blocks
  `(index, word of signs)`, the indices strictly increasing; `φ` *factors* over
  such products when it sends the product to the product of the blocks' values.
* Condition 2 (1)–(4) and the commutation relation (10) are the fields of
  `Condition2` and `Commutation`.
* The coefficients `μ_{ε,ε'}(i,j)` are filled in from `μ(i,j) = μ_{∗,∗}(i,j)`
  (`i < j`) by (8)–(9): `μ_{1,1} = μ⁻¹`, `μ_{∗,1} = t μ`, `μ_{1,∗} = (t μ)⁻¹`
  for `i < j`, and `μ_{ε',ε}(j,i) = μ_{ε,ε'}(i,j)⁻¹`.
* `S_N = N^{-1/2}(b_1 + ⋯ + b_N)` (eq. (1)); indices start at `0` here, which
  changes nothing.
* `P₂(2n)` is the set of fixed-point-free involutions of `Fin (2n)`; `cross`
  and `nest` are Definition 1 (§2.1, p. 5).
* The source works in a ∗-algebra over `ℂ`, so `∗` is conjugate-linear; the theorem assumes
  `StarModule ℂ A` for this. Of the state only `φ 1 = 1` is used, not positivity.
* Theorem 2 fixes the sequence `b` before drawing `μ`, but the commutation
  relation (10) involves `μ`. The statement below lets `b` depend on the draw
  `ω` and assumes the hypotheses for every draw, which is implied by either
  reading.

## References

-- Ref: [blitvic2012-clt] Blitvić (2014), Two-parameter non-commutative Central Limit Theorem, Ann. Inst. H. Poincaré Probab. Statist. 50(4), 1456-1473 (arXiv:1205.4003v1), Theorem 2, Condition 2, Definitions 1-2, eqs. (1), (8)-(13)
-/

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

open MeasureTheory ProbabilityTheory Filter Topology
open PairPatternWords

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- `b^ε` with `ε = true` meaning `∗`. -/
def pw (b : A) (ε : Bool) : A := if ε then star b else b

/-- The product of one block `b_i^{ε(1)} ⋯ b_i^{ε(k)}`. -/
def blockProd (b : ℕ → A) (blk : ℕ × List Bool) : A :=
  (blk.2.map (pw (b blk.1))).prod

/-- Definition 2: `φ` factors over naturally ordered products. A naturally
ordered product is a list of nonempty blocks with strictly increasing indices. -/
def FactorsNaturallyOrdered (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) : Prop :=
  ∀ blocks : List (ℕ × List Bool),
    blocks.IsChain (fun x y => x.1 < y.1) →
    (∀ blk ∈ blocks, blk.2 ≠ []) →
    φ (blocks.map (blockProd b)).prod = (blocks.map (fun blk => φ (blockProd b blk))).prod

/-- Condition 2 (1)–(4) of the source. -/
structure Condition2 (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) : Prop where
  centred : ∀ i, φ (b i) = 0 ∧ φ (star (b i)) = 0 ∧ φ (b i * b i) = 0 ∧
    φ (star (b i) * star (b i)) = 0 ∧ φ (star (b i) * b i) = 0
  covariance_const : ∀ i j (ε ε' : Bool),
    φ (pw (b i) ε * pw (b i) ε') = φ (pw (b j) ε * pw (b j) ε')
  bounded : ∃ α : ℕ → ℝ, ∀ (n : ℕ) (j : Fin n → ℕ) (ε : Fin n → Bool),
    ‖φ (List.ofFn (fun k => pw (b (j k)) (ε k))).prod‖ ≤ α n
  factors : FactorsNaturallyOrdered φ b

/-- The coefficients `μ_{ε,ε'}(i,j)` filled in from `μ(i,j)` (`i < j`) by
(8)–(9); `true` is `∗`. -/
noncomputable def fill (t : ℝ) (μ : ℕ → ℕ → ℝ) (ε ε' : Bool) (i j : ℕ) : ℝ :=
  if i < j then
    match ε, ε' with
    | true, true => μ i j
    | false, false => (μ i j)⁻¹
    | true, false => t * μ i j
    | false, true => (t * μ i j)⁻¹
  else
    match ε', ε with
    | true, true => (μ j i)⁻¹
    | false, false => μ j i
    | true, false => (t * μ j i)⁻¹
    | false, true => t * μ j i

/-- The commutation relation (10): `b_i^ε b_j^{ε'} = μ_{ε',ε}(j,i) b_j^{ε'} b_i^ε`
for `i ≠ j`. -/
def Commutation (c : Bool → Bool → ℕ → ℕ → ℝ) (b : ℕ → A) : Prop :=
  ∀ i j (ε ε' : Bool), i ≠ j →
    pw (b i) ε * pw (b j) ε' = ((c ε' ε j i : ℝ) : ℂ) • (pw (b j) ε' * pw (b i) ε)

/-- `S_N = N^{-1/2}(b_0 + ⋯ + b_{N-1})`, eq. (1). -/
noncomputable def S (b : ℕ → A) (N : ℕ) : A :=
  ((Real.sqrt N)⁻¹ : ℂ) • ∑ i ∈ Finset.range N, b i

/-- The mixed moment `φ(S_N^{ε(1)} ⋯ S_N^{ε(m)})`. -/
noncomputable def moment (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) (N : ℕ) {m : ℕ} (ε : Fin m → Bool) : ℂ :=
  φ (List.ofFn (fun k => pw (S b N) (ε k))).prod

/-- The right-hand side of (13):
`Σ_{V ∈ P₂(2n)} q^{cross V} t^{nest V} ∏_i φ(b^{ε(w_i)} b^{ε(z_i)})`.
By Condition 2 (2) the covariance does not depend on the index, so `b 0` is used. -/
noncomputable def wickSum (q t : ℝ) (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) {n : ℕ}
    (ε : Fin (2 * n) → Bool) : ℂ :=
  ∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin (2 * n)))).filter IsPairPartition,
    ((q ^ cross V * t ^ nest V : ℝ) : ℂ) *
      ∏ w ∈ (Finset.univ : Finset (Fin (2 * n))).filter (fun w => w < V w),
        φ (pw (b 0) (ε w) * pw (b 0) (ε (V w)))

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
