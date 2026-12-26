import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic
import MathlibExt.LagrangeCoeffSum

/-!
# QOU.Mathlib.VandermondeUpdateRatio — scaling one node of a Vandermonde pair product

`∏_{i<j}(x_i − x_j)`, with one node replaced.  Adding a box to row `a` of a partition sends the
shifted part `x_a = Q^{β_a}` to `Q·x_a` and fixes every other node, so the effect of a box on the
level-`r` principal specialisation is the effect of a single-node update on this product.

| | |
|---|---|
| `vandPairProd n x` | `∏_{i<j<n} (x_i − x_j)` |
| `inner_prod_update` | one row of the double product under `Function.update` |
| `vandPairProd_update` | `V(x[a↦y]) · ∏_{j≠a}(x_a − x_j) = ∏_{j≠a}(y − x_j) · V(x)` |
| `vandPairProd_update_div` | the same as a ratio, when the denominator is invertible |
| `sum_vandPairProd_scale` | **branching**: `∑_a V(x[a ↦ Q·x_a]) = [n]_Q · V(x)` |

**The signs cancel, and that is the only subtle point.**  For `j > a` the pair is `(a,j)` and the
factor `x_a − x_j` becomes `y − x_j`.  For `j < a` the pair is `(j,a)` and `x_j − x_a` becomes
`x_j − y` — the *opposite* orientation.  But `(x_j − y)/(x_j − x_a) = (y − x_j)/(x_a − x_j)`, so both
halves contribute the same shape and the `(−1)^a` from the lower rows cancels between the two sides.
Hence the update ratio is the **unordered** `∏_{j ≠ a}`, which is exactly the shape
`LagrangeCoeffSum.sum_prod_qratio` sums over.

The statement is division-free so that it holds over any commutative ring and needs no
non-vanishing hypothesis; `vandPairProd_update_div` is the ratio form where the differences are units.

## Base ring (§7c)

Generic `[CommRing F]`. The ratio form takes unit node differences; branching has no hypothesis.
No ordering, no `ℝ`.

LaTeX label: `lem:vandermonde-update-ratio`
-/

namespace VandermondeUpdateRatio
open _root_.LagrangeCoeffSum

open Finset

variable {F : Type*} [CommRing F]

/-- `∏_{i<j<n} (x i − x j)`. -/
def vandPairProd (n : ℕ) (x : ℕ → F) : F :=
  ∏ i ∈ Finset.range n, ∏ j ∈ Finset.Ico (i + 1) n, (x i - x j)

theorem prod_erase_range_split {M : Type*} [CommMonoid M] (n a : ℕ) (ha : a < n) (g : ℕ → M) :
    ∏ j ∈ (Finset.range n).erase a, g j
      = (∏ j ∈ Finset.range a, g j) * ∏ j ∈ Finset.Ico (a + 1) n, g j := by
  have hu : (Finset.range n).erase a = Finset.range a ∪ Finset.Ico (a + 1) n := by
    ext j
    simp only [Finset.mem_erase, Finset.mem_range, Finset.mem_union, Finset.mem_Ico]
    omega
  have hd : Disjoint (Finset.range a) (Finset.Ico (a + 1) n) := by
    rw [Finset.disjoint_left]
    intro j hj hj2
    rw [Finset.mem_range] at hj
    rw [Finset.mem_Ico] at hj2
    omega
  rw [hu, Finset.prod_union hd]

/-- Row `i ≠ a` of the double product, under a single-node update.  The updated node shows up as the
single factor `x i − y` when `i < a`, and not at all when `i > a`. -/
theorem inner_prod_update (n a i : ℕ) (ha : a < n) (hia : i ≠ a) (x : ℕ → F) (y : F) :
    ∏ j ∈ Finset.Ico (i + 1) n,
        (Function.update x a y i - Function.update x a y j)
      = (if i < a then (x i - y) else 1)
        * ∏ j ∈ (Finset.Ico (i + 1) n).erase a, (x i - x j) := by
  have hui : Function.update x a y i = x i := Function.update_of_ne hia _ _
  rcases lt_or_gt_of_ne hia with hlt | hgt
  · have hmem : a ∈ Finset.Ico (i + 1) n := Finset.mem_Ico.mpr ⟨by omega, ha⟩
    rw [← Finset.mul_prod_erase _ _ hmem, if_pos hlt, hui, Function.update_self]
    congr 1
    refine Finset.prod_congr rfl fun j hj => ?_
    rw [Function.update_of_ne (Finset.ne_of_mem_erase hj)]
  · have hnm : a ∉ Finset.Ico (i + 1) n := by
      simp only [Finset.mem_Ico]; omega
    rw [Finset.erase_eq_of_notMem hnm, if_neg (by omega), one_mul]
    refine Finset.prod_congr rfl fun j hj => ?_
    rw [Finset.mem_Ico] at hj
    rw [hui, Function.update_of_ne (by omega : j ≠ a)]

/-- **Scaling one node of the Vandermonde pair product, division-free.**

`V(x[a ↦ y]) · ∏_{j ≠ a}(x_a − x_j) = ∏_{j ≠ a}(y − x_j) · V(x)`. -/
theorem vandPairProd_update (n a : ℕ) (ha : a < n) (x : ℕ → F) (y : F) :
    vandPairProd n (Function.update x a y) * ∏ j ∈ (Finset.range n).erase a, (x a - x j)
      = (∏ j ∈ (Finset.range n).erase a, (y - x j)) * vandPairProd n x := by
  have hmem : a ∈ Finset.range n := Finset.mem_range.mpr ha
  -- the sign flip on the rows above `a`
  have hneg : ∀ w : F, ∏ i ∈ Finset.range a, (x i - w)
      = (-1 : F) ^ a * ∏ i ∈ Finset.range a, (w - x i) := by
    intro w
    have hc : ((-1 : F)) ^ a = ∏ _i ∈ Finset.range a, (-1 : F) := by
      rw [Finset.prod_const, Finset.card_range]
    rw [hc, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => by ring
  -- the `if` product collapses to the rows above `a`
  have hif : ∀ w : F, ∏ i ∈ (Finset.range n).erase a, (if i < a then (x i - w) else 1)
      = (-1 : F) ^ a * ∏ i ∈ Finset.range a, (w - x i) := by
    intro w
    rw [prod_erase_range_split n a ha, ← hneg w]
    have h1 : ∏ i ∈ Finset.range a, (if i < a then (x i - w) else 1)
        = ∏ i ∈ Finset.range a, (x i - w) :=
      Finset.prod_congr rfl fun i hi => if_pos (Finset.mem_range.mp hi)
    have h2 : ∏ i ∈ Finset.Ico (a + 1) n, (if i < a then (x i - w) else 1) = 1 := by
      refine Finset.prod_eq_one fun i hi => ?_
      rw [Finset.mem_Ico] at hi
      exact if_neg (by omega)
    rw [h1, h2, mul_one]
  -- both Vandermonde products, split at row `a`
  have hsplit : ∀ y' : F, vandPairProd n (Function.update x a y')
      = (∏ j ∈ Finset.Ico (a + 1) n, (y' - x j))
        * ((-1 : F) ^ a * ∏ j ∈ Finset.range a, (y' - x j))
        * ∏ i ∈ (Finset.range n).erase a,
            ∏ j ∈ (Finset.Ico (i + 1) n).erase a, (x i - x j) := by
    intro y'
    unfold vandPairProd
    rw [← Finset.mul_prod_erase _ _ hmem]
    have hrow : ∏ j ∈ Finset.Ico (a + 1) n,
        (Function.update x a y' a - Function.update x a y' j)
        = ∏ j ∈ Finset.Ico (a + 1) n, (y' - x j) := by
      refine Finset.prod_congr rfl fun j hj => ?_
      rw [Finset.mem_Ico] at hj
      rw [Function.update_self, Function.update_of_ne (by omega : j ≠ a)]
    have hrest : ∏ i ∈ (Finset.range n).erase a,
        ∏ j ∈ Finset.Ico (i + 1) n,
          (Function.update x a y' i - Function.update x a y' j)
        = (∏ i ∈ (Finset.range n).erase a, (if i < a then (x i - y') else 1))
          * ∏ i ∈ (Finset.range n).erase a,
              ∏ j ∈ (Finset.Ico (i + 1) n).erase a, (x i - x j) := by
      rw [← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun i hi => ?_
      exact inner_prod_update n a i ha (Finset.ne_of_mem_erase hi) x y'
    rw [hrow, hrest, hif y']
    ring
  have hx : vandPairProd n x = vandPairProd n (Function.update x a (x a)) := by
    rw [Function.update_eq_self]
  rw [hsplit y, hx, hsplit (x a),
    prod_erase_range_split n a ha (fun j => x a - x j),
    prod_erase_range_split n a ha (fun j => y - x j)]
  ring

/-- The ratio form, for unit node differences: `V(x[a ↦ y]) / V(x) = ∏_{j ≠ a} (y − x_j)/(x_a − x_j)`,
written
`V(x[a ↦ y]) = ∏_{j ≠ a} (y − x_j) · (∏_{j ≠ a} (x_a − x_j))⁻¹ · V(x)`. -/
theorem vandPairProd_update_div (n a : ℕ) (ha : a < n) (x : ℕ → F) (y : F)
    (hne : ∀ j ∈ (Finset.range n).erase a, IsUnit (x a - x j)) :
    vandPairProd n (Function.update x a y)
      = (∏ j ∈ (Finset.range n).erase a, (y - x j))
          * Ring.inverse (∏ j ∈ (Finset.range n).erase a, (x a - x j)) * vandPairProd n x := by
  have hu : (∏ j ∈ (Finset.range n).erase a, (x a - x j))
      * Ring.inverse (∏ j ∈ (Finset.range n).erase a, (x a - x j)) = 1 :=
    Ring.mul_inverse_cancel _ (IsUnit.prod_iff.mpr hne)
  have h := vandPairProd_update n a ha x y
  linear_combination (norm := ring1)
    Ring.inverse (∏ j ∈ (Finset.range n).erase a, (x a - x j)) * h
      - vandPairProd n (Function.update x a y) * hu

/-- **A collided node kills the product.**

If the updated value equals the node just above it, the pair `(a−1, a)` contributes a zero factor.
Applied to a partition: adding a box to row `a` is illegal exactly when `μ_a = μ_{a−1}`, and then the
shifted parts satisfy `β_{a−1} = β_a + 1`, i.e. `x_{a−1} = Q·x_a`.  So the illegal rows contribute
nothing to the sum in `sum_vandPairProd_scale` and need no separate case. -/
theorem vandPairProd_update_eq_zero (n a : ℕ) (ha : a < n) (hpos : 0 < a) (x : ℕ → F) (y : F)
    (h : y = x (a - 1)) : vandPairProd n (Function.update x a y) = 0 := by
  have hne : a - 1 ≠ a := by omega
  refine Finset.prod_eq_zero (Finset.mem_range.mpr (by omega : a - 1 < n)) ?_
  refine Finset.prod_eq_zero (Finset.mem_Ico.mpr ⟨by omega, ha⟩) ?_
  rw [Function.update_of_ne hne, Function.update_self, h, sub_self]

/-! ## Branching for the Vandermonde pair product -/

/-- A ring homomorphism commutes with the product, also after a node update. -/
theorem map_vandPairProd_update {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (n a : ℕ)
    (x : ℕ → R) (y : R) :
    f (vandPairProd n (Function.update x a y))
      = vandPairProd n (Function.update (fun i => f (x i)) a (f y)) := by
  have h : ∀ i, f (Function.update x a y i) = Function.update (fun i => f (x i)) a (f y) i :=
    fun i => by rcases eq_or_ne i a with rfl | h <;> simp [*]
  simp only [vandPairProd, map_prod, map_sub, h]

/-- Branching where the node differences, the nodes, `Q` and `Q − 1` are units. The general case
`sum_vandPairProd_scale` follows from this one, applied to independent variables. -/
private theorem sum_vandPairProd_scale_of_isUnit (n : ℕ) (x : ℕ → F) (Q : F)
    (hinj : ∀ i ∈ Finset.range n, ∀ j ∈ Finset.range n, i ≠ j → IsUnit (x i - x j))
    (hx0 : ∀ i ∈ Finset.range n, IsUnit (x i)) (hQ : IsUnit Q) (hQ1 : IsUnit (Q - 1)) :
    ∑ a ∈ Finset.range n, vandPairProd n (Function.update x a (Q * x a))
      = (∑ k ∈ Finset.range n, Q ^ k) * vandPairProd n x := by
  rw [Finset.sum_congr rfl fun a ha =>
      vandPairProd_update_div n a (Finset.mem_range.mp ha) x (Q * x a) fun j hj =>
        hinj a ha j (Finset.mem_of_mem_erase hj) (Finset.ne_of_mem_erase hj).symm,
    ← Finset.sum_mul, LagrangeCoeffSum.sum_prod_qratio_ring hinj hx0 hQ hQ1, Finset.card_range]

/-- **Branching, unconditionally, for the Vandermonde pair product.**

`∑_{a<n} V(x[a ↦ Q·x_a]) = (1 + Q + ⋯ + Q^{n−1}) · V(x)`

over any commutative ring, for every `x` and every `Q`: the nodes may collide or vanish, and `Q`
may be `0`, `1` or a root of unity. Both sides are polynomials in `Q` and the `x_i` with integer
coefficients, so it is enough to compare them for independent variables, inside the fraction
field of `ℤ[Q, x₀, x₁, …]`. There every needed element is a unit: `vandPairProd_update_div` turns
each summand into the `a`-th `q`-ratio and `LagrangeCoeffSum.sum_prod_qratio_ring` sums those to
`[n]_Q`.

Scaling node `a` by `Q` is what adding a box to row `a` does to the shifted parts
`x_i = Q^{μ_i + r − i}`. Rows to which a box cannot be added need no separate treatment: there
`Q·x_a = x_{a−1}`, so the updated node collides with its neighbour and `V` vanishes
(`vandPairProd_update_eq_zero`). Summing over all rows and summing over addable rows are
therefore the same sum, which is what the `r = 2` chain needed `rowLen_two_addCell_row2` for. -/
theorem sum_vandPairProd_scale (n : ℕ) (x : ℕ → F) (Q : F) :
    ∑ a ∈ Finset.range n, vandPairProd n (Function.update x a (Q * x a))
      = (∑ k ∈ Finset.range n, Q ^ k) * vandPairProd n x := by
  let P := MvPolynomial (Option ℕ) ℤ
  let X : ℕ → P := fun i => MvPolynomial.X (some i)
  let T : P := MvPolynomial.X none
  let ι : P →+* FractionRing P := algebraMap P (FractionRing P)
  have hι : Function.Injective ι := IsFractionRing.injective P (FractionRing P)
  have hu : ∀ p : P, p ≠ 0 → IsUnit (ι p) := fun p hp =>
    ((map_ne_zero_iff ι hι).mpr hp).isUnit
  have hun : ∑ a ∈ Finset.range n, vandPairProd n (Function.update X a (T * X a))
      = (∑ k ∈ Finset.range n, T ^ k) * vandPairProd n X := by
    apply hι
    have hv : ι (vandPairProd n X) = vandPairProd n (fun i => ι (X i)) := by
      simp only [vandPairProd, map_prod, map_sub]
    simp only [map_sum, map_mul, map_pow, map_vandPairProd_update, hv]
    refine sum_vandPairProd_scale_of_isUnit n (fun i => ι (X i)) (ι T) ?_ ?_ ?_ ?_
    · intro i _ j _ hij
      rw [← map_sub]
      exact hu _ (sub_ne_zero.mpr fun h => hij (Option.some_injective _
        (MvPolynomial.X_injective h)))
    · exact fun i _ => hu _ (MvPolynomial.X_ne_zero _)
    · exact hu _ (MvPolynomial.X_ne_zero _)
    · rw [← map_one ι, ← map_sub]
      refine hu _ fun h => ?_
      have := congrArg (MvPolynomial.eval fun _ => (0 : ℤ)) h
      simp [T] at this
  let ev : P →+* F := MvPolynomial.eval₂Hom (Int.castRingHom F) fun o => o.elim Q x
  have hX : ∀ i, ev (X i) = x i := fun i => MvPolynomial.eval₂Hom_X' _ _ _
  have hT : ev T = Q := MvPolynomial.eval₂Hom_X' _ _ _
  have hv : ev (vandPairProd n X) = vandPairProd n x := by
    simp only [vandPairProd, map_prod, map_sub, hX]
  simpa only [map_sum, map_mul, map_pow, map_vandPairProd_update, hv, hX, hT]
    using congrArg ev hun

end VandermondeUpdateRatio
