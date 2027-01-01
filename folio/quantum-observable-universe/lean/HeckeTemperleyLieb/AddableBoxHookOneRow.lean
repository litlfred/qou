import HeckeTemperleyLieb.QPartitionCombinatorics

/-!
# QOU.MathlibExt.AddableBoxHookOneRow — the one-row case of the addable-box hook identity (B)

The general-`n` fake-degree gap (`MolienFakeDegreeInduction`, bean `qou-x4zl`) reduces to the
**addable-box hook identity (B)**

```text
  Σ_{b addable to μ} q^{−c(b)} · hookProd(μ) / hookProd(μ+b)  =  1        (B')
```

(equivalently `Σ_b q^{−c(b)} qDim(μ+b)/qDim(μ) = [|μ|+1]_q`). This file records the **one-row**
case `μ = (n)` in closed form, which is the honest base of an induction on row count.

## The one-row case IS the balanced q-integer recurrence

For `μ = (n)` there are exactly two addable boxes:
`(0,n)` (content `n`, giving `(n+1)`) and `(1,0)` (content `−1`, giving `(n,1)`). Using
`hookProd((n)) = [n]_q!`, `hookProd((n+1)) = [n+1]_q!` and `hookProd((n,1)) = [n+1]_q·[n−1]_q!`,
`(B')` collapses to

```text
  q^{−n} · [n]_q!/[n+1]_q!  +  q^{1} · [n]_q!/([n+1]_q·[n−1]_q!)  =  1
  ⇔  q^{−n}/[n+1]_q + q·[n]_q/[n+1]_q = 1
  ⇔  [n+1]_q  =  q·[n]_q + q^{−n}.
```

That last line is exactly `QPartitionCombinatorics.qBracket_add` at `(a,b) = (n,1)` (`[1]_q = 1`).
So the one-row (B) is already corpus infrastructure; `oneRow_addable_hook_recurrence` below is the
direct proof, recorded as the base case and as documentation that the small-row cases are not the
open content.

**The general case.** Identity (B) for every Young diagram is `HookProductAddBox.sum_balanced` in
`BraidKnotOctonion/HookProductAddBox.lean`, proved from the branching rule of the Wenzl weights.

Base ring: generic `[CommRing R]` with the unit hypothesis `IsUnit (q - Ring.inverse q)` (§7c —
purely algebraic, no ordering).

-- Ref: content/.../QOU/MathlibExt/MolienFakeDegreeInduction.lean (the induction this feeds)
-- Ref: computations/qbeta/fake_degree_addable_box_recursion_probe.py (identity (B), exact n ≤ 6)
-/

namespace QOU.MathlibExt.AddableBoxHookOneRow

open QOU.MathlibExt.QPartitionCombinatorics

variable {R : Type*} [CommRing R]

/-- **The one-row addable-box hook recurrence** `[n+1]_q = q·[n]_q + q^{−n}`, the content of the
identity (B) at `μ = (n)`. Direct proof from the balanced formula over any commutative ring;
equivalently `qBracket_add_inverse q n 1` with `[1]_q = 1`. -/
theorem oneRow_addable_hook_recurrence (q : R) (hden : IsUnit (q - Ring.inverse q)) (n : ℕ) :
    qBracket q (n + 1) = q * qBracket q n + Ring.inverse q ^ n := by
  have h := qBracket_add_inverse q n 1
  rw [qBracket_one_of_isUnit hden] at h
  simpa using h
