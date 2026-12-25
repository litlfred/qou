import Mathlib.Tactic
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Algebra.Order.Ring.GeomSum

/-!
# QOU.Common.BalancedQuantumTwist — the balanced/unbalanced quantum-integer twist

The general algebraic engine behind `prop:binding-period-involution-statistic`'s
Step 1 (the balanced twist `dim_q^bal(λ) = q^{content(λ)−n(n−1)/2}·f̃^λ(q²)`):
the balanced quantum integer is the unbalanced one at `q²`, shifted by a monomial.

Working over a commutative ring with `q` a unit, write the balanced numerator `q^k − q^{−k}`
(the balanced integer up to the common factor `q − q⁻¹`, which cancels
between the `n`-cell numerator and `n`-hook denominator of a quantum
dimension). The load-bearing, fully general lemmas here are:

* `balancedNum_factor` : `q^k − q^{−k} = q^{−k}·(q²−1)·[k]_{q²}`
  (`[k]_{q²} = Σ_{i<k}(q²)^i`), an identity of Laurent monomials — no
  `q² ≠ 1` needed;
* `prod_balancedNum_factor` : the product over any finite family factors as
  `q^{−Σ sizes}·(q²−1)^{card}·∏ [size]_{q²}` — the product-level twist;
* `balanced_quantum_twist` : assembling the two into the quantum-dimension
  ratio, the exponent collapses to `content(λ) − n(n−1)/2` **given** the hook
  data (`card = n`, `Σ hooks = b(λ)+b(λ')+n`, Gauss sum `Σ_{k≤n} k =
  n(n+1)/2`). The hook-sum identity is the one piece of partition
  combinatorics taken as an explicit hypothesis (Mathlib has no
  `Σ_{c∈λ} h(c)` lemma for a general Young diagram); everything algebraic is
  proved.

Ground ring: any commutative ring `R` with `q : Rˣ` (the balanced integer carries
`q⁻¹`, §7c). Over a field this is `q ≠ 0`.
-/

namespace BalancedQuantumTwist

open Finset BigOperators

variable {R : Type*} [CommRing R]

/-- Unbalanced quantum integer `[k]_x = Σ_{i<k} xⁱ`. -/
def qintU (x : R) (k : ℕ) : R := ∑ i ∈ Finset.range k, x ^ i

@[simp] theorem qintU_zero (x : R) : qintU x 0 = 0 := by simp [qintU]

/-- Telescoping: `(x − 1)·[k]_x = xᵏ − 1`. -/
theorem sub_one_mul_qintU (x : R) (k : ℕ) : (x - 1) * qintU x k = x ^ k - 1 := by
  rw [qintU, mul_comm]
  exact geom_sum_mul x k

/-- **Balanced-numerator factorization** (the load-bearing lemma):
`q^k − q^{−k} = q^{−k}·(q²−1)·[k]_{q²}`, for a unit `q` of a commutative ring.
No `q² ≠ 1` hypothesis — it is a monomial identity. -/
theorem balancedNum_factor (q : Rˣ) (k : ℕ) :
    ((q ^ (k : ℤ) : Rˣ) : R) - ↑(q ^ (-(k : ℤ)))
      = ↑(q ^ (-(k : ℤ))) * ((q : R) ^ 2 - 1) * qintU ((q : R) ^ 2) k := by
  have h : ((q ^ (-(k : ℤ)) : Rˣ) : R) * (q : R) ^ k = 1 := by
    rw [zpow_neg, zpow_natCast, ← Units.val_pow_eq_pow_val, Units.inv_mul]
  rw [mul_assoc, sub_one_mul_qintU, zpow_natCast, Units.val_pow_eq_pow_val, ← pow_mul,
    mul_comm 2 k, pow_mul]
  linear_combination -(q : R) ^ k * h

/-- **Product-level twist.** Over any finite family `s` with a size function
`sz : ι → ℕ`, the product of balanced numerators factors as a global monomial
`q^{−Σ sz}` times `(q²−1)^{|s|}` times the product of unbalanced `q²`-integers.
This is the general engine: apply it to the `n` cells (numerator) and the `n`
hooks (denominator) of a quantum dimension. -/
theorem prod_balancedNum_factor (q : Rˣ)
    {ι : Type*} (s : Finset ι) (sz : ι → ℕ) :
    ∏ i ∈ s, (((q ^ (sz i : ℤ) : Rˣ) : R) - ↑(q ^ (-(sz i : ℤ))))
      = ↑(q ^ (-(∑ i ∈ s, (sz i : ℤ))))
        * ((q : R) ^ 2 - 1) ^ s.card
        * ∏ i ∈ s, qintU ((q : R) ^ 2) (sz i) := by
  induction s using Finset.cons_induction with
  | empty => simp
  | cons a t ha ih =>
    rw [Finset.prod_cons, balancedNum_factor q, ih,
      Finset.sum_cons, Finset.card_cons, Finset.prod_cons]
    rw [neg_add, zpow_add, Units.val_mul]
    ring

/-- **The balanced quantum twist** (division-free form). Let `cells` (the `n`
cells of a Young diagram `λ ⊢ n`) and `hooks` (its `n` hooks) be the
numerator/denominator families of the balanced quantum dimension, with equal
cardinality `card cells = card hooks = n`. Then

  `q^{Σ cellSz} · (∏ balancedNum cells) · (∏ [hookSz]_{q²})`
    `= q^{Σ hookSz} · (∏ balancedNum hooks) · (∏ [cellSz]_{q²})`,

both sides equal to `(q²−1)ⁿ · ∏[cellSz]_{q²} · ∏[hookSz]_{q²}`. Dividing (when
the denominator is nonzero) gives the classical shape
`∏bn(cells)/∏bn(hooks) = q^{ΣhookSz − ΣcellSz} · ∏[cell]_{q²}/∏[hook]_{q²}`.
With the Gauss sum `Σ cellSz = n(n+1)/2` and the hook identity
`Σ hookSz = b(λ)+b(λ')+n`, the monomial exponent is exactly
`content(λ) − n(n−1)/2` — Step 1 of `prop:binding-period-involution-statistic`.
The `(q²−1)ⁿ` factors match precisely because `card cells = card hooks`; no
`q² ≠ 1` and no division are needed for this form. -/
theorem balanced_quantum_twist (q : Rˣ)
    {ι κ : Type*} (cells : Finset ι) (hooks : Finset κ)
    (cellSz : ι → ℕ) (hookSz : κ → ℕ)
    (hcard : cells.card = hooks.card) :
    ((q ^ (∑ c ∈ cells, (cellSz c : ℤ)) : Rˣ) : R)
        * (∏ c ∈ cells, (((q ^ (cellSz c : ℤ) : Rˣ) : R) - ↑(q ^ (-(cellSz c : ℤ)))))
        * (∏ c ∈ hooks, qintU ((q : R) ^ 2) (hookSz c))
      = ((q ^ (∑ c ∈ hooks, (hookSz c : ℤ)) : Rˣ) : R)
        * (∏ c ∈ hooks, (((q ^ (hookSz c : ℤ) : Rˣ) : R) - ↑(q ^ (-(hookSz c : ℤ)))))
        * (∏ c ∈ cells, qintU ((q : R) ^ 2) (cellSz c)) := by
  have cancel (n : ℤ) : ((q ^ n : Rˣ) : R) * ↑(q ^ (-n)) = 1 := by
    rw [zpow_neg, Units.mul_inv]
  rw [prod_balancedNum_factor q cells, prod_balancedNum_factor q hooks, hcard]
  simp only [← mul_assoc, cancel, one_mul]
  ring

end BalancedQuantumTwist
