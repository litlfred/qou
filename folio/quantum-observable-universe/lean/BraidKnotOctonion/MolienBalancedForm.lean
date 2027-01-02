import BraidKnotOctonion.MolienSymmetrisingTrace
import BraidKnotOctonion.HookSumClosedForm
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# QOU.SchurWeyl.MolienBalancedForm — `M_μ(q²) = q^{−κ(μ)} / ∏_x [h(x)]_q`

`MolienSymmetrisingTrace` defines the Molien weight in the geometric variable `Q = q²`,

```
M_μ(Q) = Q^{n(μ)} · ∏_{x ∈ μ} (1 − Q) / (1 − Q^{h(x)}),
```

and proves it is the weight of the symmetrising trace.  This file proves the **balanced form**
quoted in that module's docstring:

```
M_μ(q²) = q^{−κ(μ)} / ∏_{x ∈ μ} [h(x)]_q,      [h]_q = (q^h − q^{−h}) / (q − q^{−1}),
```

with `κ(μ) = Σ_x c(x)` the content sum.

## Proof

* **One cell.** `(1 − q²)/(1 − q^{2h}) = q^{1−h} / [h]_q` (`molien_cell`).  When `q^{2h} = 1`
  both sides are `0` in Lean's division convention, so no genericity on the hooks is needed.
* **Exponents.** Multiplying out gives `q^{2 n(μ) + |μ| − Σ_x h(x)}`.  The hook-sum identity
  `Σ_x h(x) = Σ_x j + Σ_x i + |μ|` (`BraidKnot.HookSum.sum_hookZ_eq`, with `n(μ) = Σ_x i` and
  `κ(μ) = Σ_x j − Σ_x i`) makes the exponent `−κ(μ)` (`sum_hook_eq`).

## Base ring (§7c)

Generic `[CommRing F]`; the only hypotheses are `IsUnit q` and `IsUnit (q² - 1)` (so that `[h]_q`
is defined via `Ring.inverse`).  Nothing archimedean.

LaTeX label: `thm:molien-balanced-form`
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset QOU.QBeta.WenzlWeight QOU.QInteger

variable {F : Type*} [CommRing F]

/-- The **content sum** `κ(μ) = Σ_{x ∈ μ} c(x)`. -/
def molienContentSum (μ : YoungDiagram) : ℤ := ∑ x ∈ μ.cells, content x

/-- The natural-number hook of a cell agrees with the integer hook `hookZ`. -/
theorem hook_cast_eq_hookZ (μ : YoungDiagram) {x : ℕ × ℕ} (hx : x ∈ μ.cells) :
    (hook μ x : ℤ) = QOU.BraidKnot.PieceA.hookZ μ x := by
  have h1 : x.2 < μ.rowLen x.1 := (μ.mem_iff_lt_rowLen).mp hx
  have h2 : x.1 < μ.colLen x.2 := (μ.mem_iff_lt_colLen).mp hx
  simp only [hook, QOU.BraidKnot.PieceA.hookZ, QOU.BraidKnot.PieceA.armZ, QOU.BraidKnot.PieceA.legZ]
  omega

/-- **Hook sum in terms of `n(μ)` and `κ(μ)`**: `Σ_x h(x) = κ(μ) + 2 n(μ) + |μ|`. -/
theorem sum_hook_eq (μ : YoungDiagram) :
    ((∑ x ∈ μ.cells, hook μ x : ℕ) : ℤ)
      = molienContentSum μ + 2 * (nPart μ : ℤ) + (μ.cells.card : ℤ) := by
  rw [Nat.cast_sum, Finset.sum_congr rfl fun x hx => hook_cast_eq_hookZ μ hx,
    QOU.BraidKnot.HookSum.sum_hookZ_eq, molienContentSum, nPart]
  simp only [content, Finset.sum_sub_distrib, Nat.cast_sum]
  ring

private theorem ringZpow_eq_units_zpow_bal (u : Fˣ) (k : ℤ) :
    ringZpow (u : F) k = ((u ^ k : Fˣ) : F) := by
  unfold ringZpow
  split_ifs with h
  · rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, Int.toNat_of_nonneg h]
  · rw [Ring.inverse_unit, ← Units.val_pow_eq_pow_val, ← zpow_natCast,
      Int.toNat_of_nonneg (by omega), inv_zpow', neg_neg]

private theorem ringZpow_add_of_isUnit {q : F} (hq : IsUnit q) (a b : ℤ) :
    ringZpow q (a + b) = ringZpow q a * ringZpow q b := by
  obtain ⟨u, rfl⟩ := hq
  rw [ringZpow_eq_units_zpow_bal, ringZpow_eq_units_zpow_bal, ringZpow_eq_units_zpow_bal,
    ← Units.val_mul, zpow_add]

/-- A product of integer powers of a unit `q` is the power of the sum. -/
theorem prod_zpow_eq_zpow_sum' {α : Type*} (q : F) (hq : IsUnit q) (s : Finset α) (f : α → ℤ) :
    ∏ x ∈ s, ringZpow q (f x) = ringZpow q (∑ x ∈ s, f x) := by
  induction s using Finset.cons_induction with
  | empty => simp
  | cons a s ha ih => rw [Finset.prod_cons, Finset.sum_cons, ih, ringZpow_add_of_isUnit hq]

/-- **One cell**: `(1 − q²)·(1 − q^{2h})⁻¹ = q^{1−h} · ([h]_q)⁻¹`. -/
theorem molien_cell (q : F) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) (h : ℕ) :
    (1 - q ^ 2) * Ring.inverse (1 - (q ^ 2) ^ h)
      = ringZpow q (1 - (h : ℤ)) * Ring.inverse (qIntBal q h) := by
  have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hq2i : (q ^ 2 - 1) * Ring.inverse (q ^ 2 - 1) = 1 := Ring.mul_inverse_cancel _ hq2
  have hqh : q ^ h * Ring.inverse q ^ h = 1 := by
    rw [← mul_pow, hqq, one_pow]
  have hz : ringZpow q (1 - (h : ℤ)) = q * Ring.inverse q ^ h := by
    obtain ⟨u, rfl⟩ := hq
    rw [ringZpow_eq_units_zpow_bal, sub_eq_add_neg, zpow_add, zpow_one, zpow_neg, zpow_natCast,
      Units.val_mul, ← inv_pow, Units.val_pow_eq_pow_val, Ring.inverse_unit]
  have hqbal : qIntBal q h
      = (1 - (q ^ 2) ^ h) * (-(Ring.inverse q ^ h) * Ring.inverse (q ^ 2 - 1) * q) := by
    change (q ^ h - Ring.inverse q ^ h) * Ring.inverse (q - Ring.inverse q) = _
    have hden : q - Ring.inverse q = (q ^ 2 - 1) * Ring.inverse q := by
      linear_combination -q * hqq
    have hinv_inv : Ring.inverse (Ring.inverse q) = q := by
      obtain ⟨u, rfl⟩ := hq
      simp
    have hnum : q ^ h - Ring.inverse q ^ h = -(1 - (q ^ 2) ^ h) * Ring.inverse q ^ h := by
      rw [← pow_mul, mul_comm 2 h, pow_mul]
      linear_combination -(q ^ h) * hqh
    rw [hden, Ring.mul_inverse_rev, hinv_inv, hnum]
    ring
  have hv_unit : IsUnit (-(Ring.inverse q ^ h) * Ring.inverse (q ^ 2 - 1) * q) :=
    ((hq.ringInverse.pow h).neg.mul hq2.ringInverse).mul hq
  have hv_inv : Ring.inverse (-(Ring.inverse q ^ h) * Ring.inverse (q ^ 2 - 1) * q)
      = -(q ^ h) * (q ^ 2 - 1) * Ring.inverse q := by
    refine hv_unit.mul_left_cancel ?_
    rw [Ring.mul_inverse_cancel _ hv_unit]
    calc (1 : F)
        = (q ^ h * Ring.inverse q ^ h) * ((q ^ 2 - 1) * Ring.inverse (q ^ 2 - 1)) * (q * Ring.inverse q) := by
            rw [hqh, hq2i, hqq]; ring
      _ = _ := by ring
  rw [hz, hqbal, Ring.mul_inverse_rev, hv_inv]
  calc (1 - q ^ 2) * Ring.inverse (1 - (q ^ 2) ^ h)
      = (1 - q ^ 2) * (q ^ h * Ring.inverse q ^ h) * (q * Ring.inverse q)
          * Ring.inverse (1 - (q ^ 2) ^ h) := by
          rw [hqh, hqq]; ring
    _ = _ := by ring

/-- **The balanced form of the Molien weight**:
`M_μ(q²) = q^{−κ(μ)} · (∏_{x ∈ μ} [h(x)]_q)⁻¹`. -/
theorem molienWeight_eq_balanced (q : F) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1))
    (μ : YoungDiagram) :
    molienWeight (q ^ 2) μ
      = ringZpow q (-molienContentSum μ) * Ring.inverse (∏ x ∈ μ.cells, qIntBal q (hook μ x)) := by
  unfold molienWeight
  rw [Finset.prod_congr rfl fun x _ => molien_cell q hq hq2 (hook μ x), Finset.prod_mul_distrib,
    ← mul_assoc, QOU.QInteger.inverse_prod]
  congr 1
  rw [prod_zpow_eq_zpow_sum' q hq, ← pow_mul, ← ringZpow_natCast, ← ringZpow_add_of_isUnit hq]
  congr 1
  have hs := sum_hook_eq μ
  push_cast at hs ⊢
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, mul_one]
  linarith

end QOU.SchurWeyl
