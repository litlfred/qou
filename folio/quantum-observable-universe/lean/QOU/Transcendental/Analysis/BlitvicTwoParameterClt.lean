import Mathlib.Probability.Independence.Basic
import Mathlib.Probability.IdentDistrib
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Complex.Basic
import Mathlib.GroupTheory.Perm.Basic

/-!
# QOU.Transcendental.Analysis.BlitvicTwoParameterClt

The statement of Blitvić's extended non-commutative central limit theorem
(arXiv:1205.4003v1, Theorem 2, p. 3), written out so that it can be cited
precisely. **Only the statement is given here: it is not proved.** The proof
(a combinatorial moment expansion plus an almost-sure law-of-large-numbers
argument over the random commutation coefficients) is out of reach for now
(bean `qou-w14u`).

The statement is analytic (limits, a probability space over the coefficients),
so it lives behind the `QOU/Transcendental/` boundary.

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
* Theorem 2 fixes the sequence `b` before drawing `μ`, but the commutation
  relation (10) involves `μ`. The statement below lets `b` depend on the draw
  `ω` and assumes the hypotheses for every draw, which is implied by either
  reading.

## References

-- Ref: [blitvic2012-clt] Blitvić (2014), Two-parameter non-commutative Central Limit Theorem, Ann. Inst. H. Poincaré Probab. Statist. 50(4), 1456-1473 (arXiv:1205.4003v1), Theorem 2, Condition 2, Definitions 1-2, eqs. (1), (8)-(13)
-/

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

open MeasureTheory ProbabilityTheory Filter Topology

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- `b^ε` with `ε = true` meaning `∗`. -/
def pw (b : A) (ε : Bool) : A := if ε then star b else b

/-- A state on the ∗-algebra: unital, positive and hermitian on `a∗a`. -/
def IsState (φ : A →ₗ[ℂ] ℂ) : Prop :=
  φ 1 = 1 ∧ ∀ a : A, 0 ≤ (φ (star a * a)).re ∧ (φ (star a * a)).im = 0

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

/-- Pair partitions of `[m]`: fixed-point-free involutions. -/
def IsPairPartition {m : ℕ} (V : Equiv.Perm (Fin m)) : Prop :=
  ∀ x, V x ≠ x ∧ V (V x) = x

instance {m : ℕ} : DecidablePred (@IsPairPartition m) := fun V => by
  unfold IsPairPartition; infer_instance

/-- Definition 1: the number of crossings `w_i < w_j < z_i < z_j`. -/
def cross {m : ℕ} (V : Equiv.Perm (Fin m)) : ℕ :=
  ((Finset.univ : Finset (Fin m × Fin m)).filter
    (fun p => p.1 < p.2 ∧ p.2 < V p.1 ∧ V p.1 < V p.2)).card

/-- Definition 1: the number of nestings `w_i < w_j < z_j < z_i`. -/
def nest {m : ℕ} (V : Equiv.Perm (Fin m)) : ℕ :=
  ((Finset.univ : Finset (Fin m × Fin m)).filter
    (fun p => p.1 < p.2 ∧ p.2 < V p.2 ∧ V p.2 < V p.1)).card

/-- The right-hand side of (13):
`Σ_{V ∈ P₂(2n)} q^{cross V} t^{nest V} ∏_i φ(b^{ε(w_i)} b^{ε(z_i)})`.
By Condition 2 (2) the covariance does not depend on the index, so `b 0` is used. -/
noncomputable def wickSum (q t : ℝ) (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) {n : ℕ}
    (ε : Fin (2 * n) → Bool) : ℂ :=
  ∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin (2 * n)))).filter IsPairPartition,
    ((q ^ cross V * t ^ nest V : ℝ) : ℂ) *
      ∏ w ∈ (Finset.univ : Finset (Fin (2 * n))).filter (fun w => w < V w),
        φ (pw (b 0) (ε w) * pw (b 0) (ε (V w)))

/-- **Theorem 2 of arXiv:1205.4003v1, stated, not proved.** Fix `q ∈ ℝ`, `t > 0`
and i.i.d. non-vanishing real coefficients `μ(i,j)` (`i < j`) with
`E μ = q t⁻¹` and `E μ² = 1`. If, for every draw `ω`, the sequence `b ω`
satisfies Condition 2 and the commutation relation (10) with the coefficients
filled in from `μ(ω)` by (8)–(9), then for almost every draw the odd mixed
moments of `S_N` tend to `0` (12) and the even ones tend to the
`q^{cross} t^{nest}`-weighted pair-partition sum (13). -/
def Statement : Prop :=
  ∀ (A : Type) [Ring A] [StarRing A] [Algebra ℂ A]
    (Ω : Type) [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (q t : ℝ) (μ : ℕ → ℕ → Ω → ℝ) (φ : A →ₗ[ℂ] ℂ) (b : Ω → ℕ → A),
    0 < t →
    iIndepFun (fun p : {p : ℕ × ℕ // p.1 < p.2} => μ p.1.1 p.1.2) P →
    (∀ i j, i < j → IdentDistrib (μ i j) (μ 0 1) P P) →
    (∀ i j ω, i < j → μ i j ω ≠ 0) →
    Integrable (μ 0 1) P → Integrable (fun ω => μ 0 1 ω ^ 2) P →
    ∫ ω, μ 0 1 ω ∂P = q * t⁻¹ →
    ∫ ω, μ 0 1 ω ^ 2 ∂P = 1 →
    IsState φ →
    (∀ ω, Condition2 φ (b ω)) →
    (∀ ω, Commutation (fill t (fun i j => μ i j ω)) (b ω)) →
    ∀ᵐ ω ∂P, ∀ (n : ℕ),
      (∀ ε : Fin (2 * n + 1) → Bool,
        Tendsto (fun N => moment φ (b ω) N ε) atTop (𝓝 0)) ∧
      (∀ ε : Fin (2 * n) → Bool,
        Tendsto (fun N => moment φ (b ω) N ε) atTop (𝓝 (wickSum q t φ (b ω) ε)))

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
