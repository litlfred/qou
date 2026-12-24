/-
  QOU.Mass — F1 q-lift: the Gaussian ↔ balanced `[n]_q` reconciliation.

  The sibling brick `QHookDimension.lean` builds the *polynomial (Gaussian)*
  q-combinatorics `qIntPoly q n = Σ_{i<n} q^i`, `qFactPoly`, and the q-hook
  dimension `dimQ q n hooks = qFactPoly / ∏ qIntPoly(hooks)`, all with clean
  `q = 1` collapses. Its docstring records — in prose only — that corpus canon
  (`binding-period-involution-statistic.md`) uses the *balanced* quantum integer
  `[k]_bal = (q^k − q^{−k})/(q − q^{−1})`, which agrees with the polynomial form
  up to an overall `q`-monomial twist. This file turns that prose claim into a
  PROVEN lemma.

  ## What is proved

  * `qIntBal q n = (q^n − (q⁻¹)^n)/(q − q⁻¹)` — the balanced quantum integer,
    over a commutative ring through `Ring.inverse` (§7c, NOT archimedean; no `ℝ`).
  * `sub_inv_mul_qIntBal` — the clean defining identity
    `(q − q⁻¹) · [n]_bal = q^n − q^{−n}` (needs `q ≠ 0`, `q^2 ≠ 1`).
  * `qIntBal_eq_twist` — the exact monomial twist relation
    `[n]_bal = q^{−(n−1)} · qIntPoly(q^2) n` (written `(q⁻¹)^(n−1) · …`).
    Verified against small `n`: `n=1 ↦ 1`, `n=2 ↦ q + q⁻¹`, in both forms.
  * `qFactPoly_bal_eq_twist` — the factorial-level twist
    `[n]_bal! = (q⁻¹)^{Σ_{i<n} i} · qFactPoly(q^2) n`.
  * `dimQ_bal` and `dimQ_bal_eq_dimQ_of_twist_cancel` — the q-hook dimension in
    the balanced normalization, and the exact condition under which its overall
    twist cancels so that `dimQ_bal q n hooks = dimQ (q^2) n hooks`.

  ## The `0/0`-at-`q = 1` subtlety (why `q^2 ≠ 1`)

  At literal `q = 1` the balanced form is the `0/0` indeterminate (`q − q⁻¹ = 0`;
  Lean's junk division makes it `0`, not `k`), so the balanced identities carry
  the hypothesis `q^2 ≠ 1` (equivalently `q − q⁻¹ ≠ 0` when `q ≠ 0`). The clean
  `q = 1` LIMIT lives on the polynomial side (`qIntPoly 1 k = k`), already proved
  in the sibling; nothing here touches those `q = 1` theorems.

  ## Ratio cancellation — the exact condition (honest scope)

  The balanced hook dimension is NOT unconditionally equal to the `q^2`-Gaussian
  one. Twisting the numerator factorial `(n` cells) and the hook denominator
  (`hooks.card` cells) leaves a residual monomial
  `dimQ_bal q n hooks = q^{E} · dimQ (q^2) n hooks`,
  `E = (Σ_{i<n} i) − (Σ_{h ∈ hooks} (h−1))`
  (numerator twist exponent minus denominator twist exponent). The twist CANCELS
  — i.e. `dimQ_bal = dimQ(q^2)` — exactly when `E = 0`, i.e. when
  `Σ_{h ∈ hooks} (h−1) = Σ_{i<n} i`. For a genuine partition `λ ⊢ n` with
  `hooks.card = n` this is `Σ h = n(n+1)/2`, which holds for hook / single-row /
  single-column shapes but NOT for every partition (e.g. `λ = (2,1)`, `n=3`:
  `Σ h = 5 ≠ 6`, so `E = −1` and `dim_bal = q^{−1} dim_poly(q^2)`). The
  cancellation theorem below states and proves the `E = 0` condition explicitly
  rather than over-claiming an unconditional identity.

  ## References
  - [stanley1999] Enumerative Combinatorics 2 (q-hook / fake degrees)
  - [leitner2026] §mass-theory/binding-period-involution-statistic

  Ground ring (§7c): every declaration is over a commutative ring, with `q⁻¹` and
  the divisions read as `Ring.inverse` and the hypotheses `IsUnit q`,
  `IsUnit (q^2 − 1)`. The field statements (`q ≠ 0`, `q^2 ≠ 1`, `q⁻¹`, `/`) are
  kept as corollaries in the last section. No `ℝ`, no ordering, no archimedean
  construct.
-/

import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.Mass
namespace QHookDimensionBalanced

open Finset

/-! ## Minimal restatement of the Gaussian pieces (self-contained; Mathlib-only)

These mirror `QOU.Mass.QHookDimension` so this brick needs no QOU library on the
Lean path — only Mathlib. They are the only Gaussian objects the balanced twist
relations refer to. -/

/-- The polynomial (Gaussian) q-integer `[n]_q = Σ_{i<n} q^i`. -/
def qIntPoly {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  ∑ i ∈ Finset.range n, q ^ i

@[simp] theorem qIntPoly_zero {R : Type*} [CommRing R] (q : R) :
    qIntPoly q 0 = 0 := by simp [qIntPoly]

/-- `(q − 1) · [n]_q = q^n − 1` — the geometric-sum relation in multiplicative
form (over any commutative ring; no division). -/
theorem sub_one_mul_qIntPoly {R : Type*} [CommRing R] (q : R) (n : ℕ) :
    (q - 1) * qIntPoly q n = q ^ n - 1 := by
  unfold qIntPoly
  rw [mul_comm]
  exact geom_sum_mul q n

/-- The q-factorial `[n]_q! = ∏_{i<n} [i+1]_q`. -/
def qFactPoly {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  ∏ i ∈ Finset.range n, qIntPoly q (i + 1)

@[simp] theorem qFactPoly_zero {R : Type*} [CommRing R] (q : R) :
    qFactPoly q 0 = 1 := by simp [qFactPoly]

/-- The q-hook dimension `dim_q(λ) = [n]_q! / ∏_{h ∈ hooks} [h]_q` (polynomial
normalization), over a commutative ring: the division is `Ring.inverse`, so the
value is the quotient whenever the hook product is a unit. -/
noncomputable def dimQ {R : Type*} [CommRing R] (q : R) (n : ℕ) (hooks : Multiset ℕ) : R :=
  qFactPoly q n * Ring.inverse (hooks.map (qIntPoly q)).prod

/-! ## The balanced quantum integer `[n]_bal = (q^n − q^{−n})/(q − q^{−1})` -/

/-- The balanced quantum integer `[n]_bal = (q^n − q^{−n})/(q − q^{−1})`, over a
commutative ring: `q⁻¹` and the division are `Ring.inverse` (owner card 2026-12-04,
"Restate with unit hypotheses", which covers `qIntBalZ` and so its restriction `qIntBal`).
Over a field it is the displayed quotient (`qIntBal_eq_div`). Singular only where
`q − q⁻¹` is not a unit; the balanced identities below carry `IsUnit q`,
`IsUnit (q^2 − 1)`. -/
noncomputable def qIntBal {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q)

section Ring

variable {R : Type*} [CommRing R]

/-- `q − q⁻¹ = q⁻¹ · (q² − 1)` for a unit `q`. -/
theorem sub_inverse_eq_mul {q : R} (hq : IsUnit q) :
    q - Ring.inverse q = Ring.inverse q * (q ^ 2 - 1) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  linear_combination (-q) * e

/-- `q − q⁻¹` is a unit when `q` and `q^2 − 1` are. The only place the
singularity of the balanced form is excluded. -/
theorem sub_inverse_isUnit {q : R} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    IsUnit (q - Ring.inverse q) := by
  rw [sub_inverse_eq_mul hq]
  exact hq.ringInverse.mul hq2

/-- **Balanced defining identity**: `(q − q⁻¹) · [n]_bal = q^n − q^{−n}`, given
that `q − q⁻¹` is a unit. -/
theorem sub_inverse_mul_qIntBal (q : R) (n : ℕ) (hu : IsUnit (q - Ring.inverse q)) :
    (q - Ring.inverse q) * qIntBal q n = q ^ n - Ring.inverse q ^ n := by
  have e := Ring.mul_inverse_cancel _ hu
  rw [qIntBal]
  linear_combination (q ^ n - Ring.inverse q ^ n) * e

/-- **The exact monomial twist relation**, over a commutative ring:
`[n]_bal = q^{−(n−1)} · qIntPoly(q^2) n`, given `IsUnit q`, `IsUnit (q^2 − 1)`. -/
theorem qIntBal_eq_twist_of_isUnit (q : R) (n : ℕ) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 - 1)) :
    qIntBal q n = Ring.inverse q ^ (n - 1) * qIntPoly (q ^ 2) n := by
  have hu := sub_inverse_isUnit hq hq2
  refine hu.mul_left_cancel ?_
  rw [sub_inverse_mul_qIntBal q n hu]
  set r := Ring.inverse q with hr
  have e : q * r = 1 := Ring.mul_inverse_cancel q hq
  cases n with
  | zero => simp [qIntPoly]
  | succ m =>
      simp only [Nat.add_sub_cancel]
      have hgeom : (q ^ 2 - 1) * qIntPoly (q ^ 2) (m + 1) = (q ^ 2) ^ (m + 1) - 1 :=
        sub_one_mul_qIntPoly (q ^ 2) (m + 1)
      have hp : (q * r) ^ (m + 1) = 1 := by rw [e, one_pow]
      linear_combination -(r ^ (m + 1) * hgeom) - q ^ (m + 1) * hp
        + q * r ^ m * qIntPoly (q ^ 2) (m + 1) * e

/-! ## Factorial-level twist and the balanced q-hook dimension -/

/-- The balanced q-factorial `[n]_bal! = ∏_{i<n} [i+1]_bal`. -/
noncomputable def qFactPoly_bal (q : R) (n : ℕ) : R :=
  ∏ i ∈ Finset.range n, qIntBal q (i + 1)

/-- **Factorial-level twist**, over a commutative ring:
`[n]_bal! = q^{−Σ_{i<n} i} · qFactPoly(q^2) n`. -/
theorem qFactPoly_bal_eq_twist_of_isUnit (q : R) (n : ℕ) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 - 1)) :
    qFactPoly_bal q n
      = Ring.inverse q ^ (∑ i ∈ Finset.range n, i) * qFactPoly (q ^ 2) n := by
  unfold qFactPoly_bal qFactPoly
  rw [← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl (fun i _ => ?_)
  rw [qIntBal_eq_twist_of_isUnit q (i + 1) hq hq2, Nat.add_sub_cancel]

/-- The q-hook dimension in the balanced normalization:
`dim_bal(λ) = [n]_bal! / ∏_{h ∈ hooks} [h]_bal`, the division through `Ring.inverse`. -/
noncomputable def dimQ_bal (q : R) (n : ℕ) (hooks : Multiset ℕ) : R :=
  qFactPoly_bal q n * Ring.inverse (hooks.map (qIntBal q)).prod

/-- The hook-product twist split over a commutative ring:
`∏_{h} [h]_bal = (∏_{h} q^{−(h−1)}) · ∏_{h} [h]_{q^2}`. -/
theorem hookprod_bal_split_of_isUnit (q : R) (hooks : Multiset ℕ) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 - 1)) :
    (hooks.map (qIntBal q)).prod
      = (hooks.map (fun h => Ring.inverse q ^ (h - 1))).prod
          * (hooks.map (qIntPoly (q ^ 2))).prod := by
  rw [show hooks.map (qIntBal q)
        = hooks.map (fun h => Ring.inverse q ^ (h - 1) * qIntPoly (q ^ 2) h) from
      Multiset.map_congr rfl (fun h _ => qIntBal_eq_twist_of_isUnit q h hq hq2)]
  rw [Multiset.prod_map_mul]

/-- **Balanced ↔ Gaussian hook-dimension cancellation (exact condition)**, over a
commutative ring. When the accumulated hook-denominator twist matches the
numerator twist, `∏_{h ∈ hooks} q^{−(h−1)} = q^{−Σ_{i<n} i}`, the overall
balanced twist cancels and `dim_bal(λ) = dim_{q^2}(λ)`. -/
theorem dimQ_bal_eq_dimQ_of_twist_cancel_of_isUnit (q : R) (n : ℕ)
    (hooks : Multiset ℕ) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1))
    (htw : (hooks.map (fun h => Ring.inverse q ^ (h - 1))).prod
      = Ring.inverse q ^ (∑ i ∈ Finset.range n, i)) :
    dimQ_bal q n hooks = dimQ (q ^ 2) n hooks := by
  unfold dimQ_bal dimQ
  have hs : IsUnit (Ring.inverse q ^ (∑ i ∈ Finset.range n, i)) :=
    hq.ringInverse.pow _
  have es := Ring.mul_inverse_cancel _ hs
  rw [qFactPoly_bal_eq_twist_of_isUnit q n hq hq2, hookprod_bal_split_of_isUnit q hooks hq hq2,
    htw, Ring.mul_inverse_rev]
  linear_combination (qFactPoly (q ^ 2) n * Ring.inverse (hooks.map (qIntPoly (q ^ 2))).prod) * es

end Ring

/-! ## Field forms

Over a field `Ring.inverse` is `⁻¹`, `IsUnit q` is `q ≠ 0` and `IsUnit (q^2 − 1)` is
`q^2 ≠ 1`; these are the ring statements above read there. -/

section Field

variable {R : Type*} [Field R]

/-- Over a field `qIntBal` is the displayed quotient. -/
theorem qIntBal_eq_div (q : R) (n : ℕ) :
    qIntBal q n = (q ^ n - q⁻¹ ^ n) / (q - q⁻¹) := by
  rw [qIntBal, Ring.inverse_eq_inv', div_eq_mul_inv]

private theorem isUnit_sq_sub_one {q : R} (hq2 : q ^ 2 ≠ 1) : IsUnit (q ^ 2 - 1) :=
  isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hq2)

/-- `q − q⁻¹ ≠ 0` when `q ≠ 0` and `q^2 ≠ 1`. -/
theorem sub_inv_ne_zero {q : R} (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    q - q⁻¹ ≠ 0 := by
  have h := sub_inverse_isUnit hq.isUnit (isUnit_sq_sub_one hq2)
  rw [Ring.inverse_eq_inv'] at h
  exact h.ne_zero

/-- **Balanced defining identity**: `(q − q⁻¹) · [n]_bal = q^n − q^{−n}`, given
`q ≠ 0`, `q^2 ≠ 1`. -/
theorem sub_inv_mul_qIntBal (q : R) (n : ℕ)
    (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    (q - q⁻¹) * qIntBal q n = q ^ n - q⁻¹ ^ n := by
  have h := sub_inverse_mul_qIntBal q n (sub_inverse_isUnit hq.isUnit (isUnit_sq_sub_one hq2))
  rwa [Ring.inverse_eq_inv'] at h

/-- **The exact monomial twist relation** (turns the sibling docstring's prose
claim into a lemma): `[n]_bal = q^{−(n−1)} · qIntPoly(q^2) n`, written with
`(q⁻¹)^(n−1)`. Given `q ≠ 0`, `q^2 ≠ 1`.

Verified small cases: `n=1 ↦ 1 = 1`; `n=2 ↦ q + q⁻¹ = q⁻¹ · (1 + q^2)`. -/
theorem qIntBal_eq_twist (q : R) (n : ℕ)
    (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    qIntBal q n = q⁻¹ ^ (n - 1) * qIntPoly (q ^ 2) n := by
  have h := qIntBal_eq_twist_of_isUnit q n hq.isUnit (isUnit_sq_sub_one hq2)
  rwa [Ring.inverse_eq_inv'] at h

/-- **Factorial-level twist**: `[n]_bal! = q^{−Σ_{i<n} i} · qFactPoly(q^2) n`
(written `(q⁻¹)^(Σ_{i<n} i) · …`). The per-factor monomial twists accumulate to
the triangular exponent `Σ_{i<n} i = n(n−1)/2`. Given `q ≠ 0`, `q^2 ≠ 1`. -/
theorem qFactPoly_bal_eq_twist (q : R) (n : ℕ)
    (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    qFactPoly_bal q n
      = q⁻¹ ^ (∑ i ∈ Finset.range n, i) * qFactPoly (q ^ 2) n := by
  have h := qFactPoly_bal_eq_twist_of_isUnit q n hq.isUnit (isUnit_sq_sub_one hq2)
  rwa [Ring.inverse_eq_inv'] at h

/-- The hook-product twist split: `∏_{h} [h]_bal = (∏_{h} q^{−(h−1)}) · ∏_{h} [h]_{q^2}`.
Given `q ≠ 0`, `q^2 ≠ 1`. -/
theorem hookprod_bal_split (q : R) (hooks : Multiset ℕ)
    (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) :
    (hooks.map (qIntBal q)).prod
      = (hooks.map (fun h => q⁻¹ ^ (h - 1))).prod * (hooks.map (qIntPoly (q ^ 2))).prod := by
  have h := hookprod_bal_split_of_isUnit q hooks hq.isUnit (isUnit_sq_sub_one hq2)
  rwa [Ring.inverse_eq_inv'] at h

/-- **Balanced ↔ Gaussian hook-dimension cancellation (exact condition).** When
the accumulated hook-denominator twist matches the numerator (factorial) twist —
`∏_{h ∈ hooks} q^{−(h−1)} = q^{−Σ_{i<n} i}` — the overall balanced twist cancels
and `dim_bal(λ) = dim_{q^2}(λ)`. The hypothesis holds exactly when
`Σ_{h ∈ hooks} (h−1) = Σ_{i<n} i` (for a genuine partition `λ ⊢ n`,
`hooks.card = n`, this is `Σ h = n(n+1)/2` — true for hook / row / column shapes,
false in general, e.g. `λ = (2,1)`; see the module docstring). Given
`q ≠ 0`, `q^2 ≠ 1`. -/
theorem dimQ_bal_eq_dimQ_of_twist_cancel (q : R) (n : ℕ)
    (hooks : Multiset ℕ) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1)
    (htw : (hooks.map (fun h => q⁻¹ ^ (h - 1))).prod = q⁻¹ ^ (∑ i ∈ Finset.range n, i)) :
    dimQ_bal q n hooks = dimQ (q ^ 2) n hooks :=
  dimQ_bal_eq_dimQ_of_twist_cancel_of_isUnit q n hooks hq.isUnit (isUnit_sq_sub_one hq2)
    (by rw [Ring.inverse_eq_inv']; exact htw)

end Field

end QHookDimensionBalanced
end QOU.Mass
