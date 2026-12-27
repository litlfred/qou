import HeckeTemperleyLieb.QPartitionCombinatorics
import BraidKnotOctonion.SYTEnumerationFintype

/-!
# QOU.MathlibExt.MolienFakeDegree — the correct q-analogue of `Σ_λ (f^λ)² = n!`

Lean side of `docs/audits/2026-08-21-molien-mining-the-correct-q-analogue-of-rsk.md`,
and the companion to `QOU.MathlibExt.QPlancherel`.

## What this establishes

For `n = 2, 3, 4`, in the **balanced** convention this corpus already uses
(`qBracket q m = (q^m − q^{-m})/(q − q^{-1})`):

```text
  Σ_{λ ⊢ n}  f^λ · q^{−κ_λ} · qDim q λ  =  qFactorial q n
```

`f^λ` is the **classical** number of standard Young tableaux, `κ_λ = Σ_x c(x)` is the
content statistic, and `qDim` is the corpus's own q-hook-length dimension. In the
standard convention this is the textbook identity `Σ_λ f^λ R_λ(q) = [n]_q!` with
`R_λ(q) = q^{n(λ)} d_q(λ)` the **fake degree** — the graded multiplicity of `V_λ` in
the coinvariant algebra, whose Poincaré polynomial is `[n]_q!` for `S_n`.

**The contrast is proved too.** `sum_qDim_sq_ne_qFactorial_n3_at_two` shows
`Σ_λ qDim q λ ² ≠ qFactorial q n`, which is the whole of the `Z(n)` defect measured
in `docs/audits/2026-06-20-keystone-wlambda-Z-defect-n-scaling.md`. The classical
identity has TWO factors of `f^λ`; the graded identity deforms exactly ONE of them
into the graded multiplicity and leaves the other classical, whereas `Σ qDim²`
deforms both and squares. They agree only at `q = 1`. Having both proved here — same
`n`, same convention, same hook data — is what makes the identities non-vacuous.

## Deliberately reusing the corpus's definitions

Everything is stated in terms of `QPartitionCombinatorics.qDim`, `qFactorial`,
`qBracket` and `Partition.hookLength`. An earlier draft of this file introduced its
own `balQInt`/`balQFact`; that was discarded on finding `qBracket` is *definitionally
the same object*. A second q-bracket in the corpus would be exactly the divergence
surface bean `qou-m7py` removed from the Rust engine.

The `qDim_*` bridge lemmas hold by `rfl`: `qDim` on a concrete partition reduces
definitionally to `qFactorial / ∏_cells qBracket (hookLength …)`.

## Scope — read before extending

These are the **concrete cases `n ≤ 4`**, kernel-checked. The general-`n` statement is
not here. Mathlib as of `v4.24.0` has `YoungDiagram` and `Nat.Partition` but no hook lengths,
tableaux, or hook-length formula (probed by name, all absent). **The corpus supplies
all three of the combinatorial ingredients**, which an earlier draft of this note
wrongly listed as missing: `Partition.hookLength` and `qDim` in
`QPartitionCombinatorics`, and `#SYT` in `QOU.Mathlib.SYTEnum` — `numSYTenum` is
kernel-computable (the `numSYT_*` lemmas below are `by decide`) and is bridged to the
structure-level count by `numSYTenum_eq_numStandardYoungTableaux`.

So the genuinely missing piece for a general-`n` proof is narrower than "hook-length
theory": it is the **graded decomposition of the coinvariant algebra**
(Chevalley/Steinberg) plus an induction over `Finset`-many partitions. Tracked as
bean `qou-3quc` rather than faked with a `sorry`.

The identity is standard (Chevalley/Steinberg + fake degrees); what is corpus-new is
the diagnosis that `Σ qDim²` is the wrong q-analogue.

The identities hold over any commutative ring in which `q`, `q − q⁻¹` and `[n]_q!` are units.
-/

namespace QOU.MathlibExt.MolienFakeDegree
open QOU.MathlibExt.QPartitionCombinatorics
open QOU.Mathlib.SYTEnum

variable {R : Type*} [CommRing R]

/-! ### Bridge lemmas: `qDim` on concrete partitions, by `rfl` -/

@[simp] theorem qDim_2 (q : R) :
    qDim q [2] = qFactorial q 2
      * Ring.inverse (1 * (1 * qBracket q 2 * qBracket q 1)) := rfl

@[simp] theorem qDim_1_1 (q : R) :
    qDim q [1, 1] = qFactorial q 2
      * Ring.inverse (1 * (1 * qBracket q 2) * (1 * qBracket q 1)) := rfl

@[simp] theorem qDim_3 (q : R) :
    qDim q [3] = qFactorial q 3
      * Ring.inverse (1 * (1 * qBracket q 3 * qBracket q 2 * qBracket q 1)) := rfl

@[simp] theorem qDim_2_1 (q : R) :
    qDim q [2, 1] = qFactorial q 3
      * Ring.inverse (1 * (1 * qBracket q 3 * qBracket q 1) * (1 * qBracket q 1)) := rfl

@[simp] theorem qDim_1_1_1 (q : R) :
    qDim q [1, 1, 1] = qFactorial q 3
      * Ring.inverse (1 * (1 * qBracket q 3) * (1 * qBracket q 2) * (1 * qBracket q 1)) := rfl

@[simp] theorem qDim_4 (q : R) :
    qDim q [4] = qFactorial q 4
      * Ring.inverse (1 * (1 * qBracket q 4 * qBracket q 3 * qBracket q 2 * qBracket q 1)) := rfl

@[simp] theorem qDim_3_1 (q : R) :
    qDim q [3, 1] = qFactorial q 4
      * Ring.inverse (1 * (1 * qBracket q 4 * qBracket q 2 * qBracket q 1) * (1 * qBracket q 1)) := rfl

@[simp] theorem qDim_2_2 (q : R) :
    qDim q [2, 2] = qFactorial q 4
      * Ring.inverse (1 * (1 * qBracket q 3 * qBracket q 2) * (1 * qBracket q 2 * qBracket q 1)) := rfl

@[simp] theorem qDim_2_1_1 (q : R) :
    qDim q [2, 1, 1] = qFactorial q 4
      * Ring.inverse (1 * (1 * qBracket q 4 * qBracket q 1) * (1 * qBracket q 2) * (1 * qBracket q 1)) := rfl

@[simp] theorem qDim_1_1_1_1 (q : R) :
    qDim q [1, 1, 1, 1] = qFactorial q 4
      * Ring.inverse (1 * (1 * qBracket q 4) * (1 * qBracket q 3) * (1 * qBracket q 2) * (1 * qBracket q 1)) := rfl

/-! ### The SYT counts, COMPUTED by the kernel

`f^lam` is not typed in as a literal below: `numSYTenum` enumerates the standard
Young tableaux and `decide` evaluates it, so a mis-counted `f^lam` cannot silently
produce a true theorem about a wrong coefficient. `numSYTenum` is bridged to the
structure-level count by `numSYTenum_eq_numStandardYoungTableaux` upstream. -/

@[simp] theorem numSYT_2 : numSYTenum [2] = 1 := by decide

@[simp] theorem numSYT_1_1 : numSYTenum [1, 1] = 1 := by decide

@[simp] theorem numSYT_3 : numSYTenum [3] = 1 := by decide

@[simp] theorem numSYT_2_1 : numSYTenum [2, 1] = 2 := by decide

@[simp] theorem numSYT_1_1_1 : numSYTenum [1, 1, 1] = 1 := by decide

@[simp] theorem numSYT_4 : numSYTenum [4] = 1 := by decide

@[simp] theorem numSYT_3_1 : numSYTenum [3, 1] = 3 := by decide

@[simp] theorem numSYT_2_2 : numSYTenum [2, 2] = 2 := by decide

@[simp] theorem numSYT_2_1_1 : numSYTenum [2, 1, 1] = 3 := by decide

@[simp] theorem numSYT_1_1_1_1 : numSYTenum [1, 1, 1, 1] = 1 := by decide

/-! ### The identity

Each `qDim` is first reduced to a product of brackets. Write `r` for `q⁻¹`; then
`[2] = q + r`, `[3] = q² + 1 + r²` and `[4] = [2](q² + r²)`, and the identity is one between
polynomials in `q` and `r` modulo `q r = 1`. -/

/-- `[4]_q = [2]_q (q² + q⁻²)` when `q − q⁻¹` is a unit. -/
theorem qBracket_four_of_isUnit {q : R} (hd : IsUnit (q - Ring.inverse q)) :
    qBracket q 4 = (q + Ring.inverse q) * (q ^ 2 + Ring.inverse q ^ 2) := by
  rw [qBracket_eq_inverse]
  linear_combination
    (q + Ring.inverse q) * (q ^ 2 + Ring.inverse q ^ 2) * Ring.mul_inverse_cancel _ hd

/-- `[3]_q = q² + 1 + q⁻²` when `q` and `q − q⁻¹` are units. -/
theorem qBracket_three_of_isUnit {q : R} (hq : IsUnit q) (hd : IsUnit (q - Ring.inverse q)) :
    qBracket q 3 = q ^ 2 + 1 + Ring.inverse q ^ 2 :=
  QOU.QInteger.qIntBal_three_of_isUnit q hq hd

/-- **Molien / fake-degree q-analogue at `n = 2`** (2 partitions), over a commutative ring in
which `q`, `q − q⁻¹` and `[2]_q!` are units.

    `f^lam` is the kernel-computed `numSYTenum`, not a typed literal. -/
theorem molien_qanalogue_n2 (q : R) (hd : IsUnit (q - Ring.inverse q))
    (hF : IsUnit (qFactorial q 2)) :
      (numSYTenum [2] : R) * (Ring.inverse q ^ 1) * qDim q [2] +
      (numSYTenum [1, 1] : R) * (q ^ 1) * qDim q [1, 1]
      = qFactorial q 2 := by
  have b1 := qBracket_one_of_isUnit hd
  have b2 := qBracket_two_of_isUnit hd
  have e : qFactorial q 2 = qBracket q 2 := by simp [qFactorial, b1]
  rw [e] at hF
  have d1 : qDim q [2] = 1 := by
    rw [qDim_2, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simpa [b1] using hF), e, b1]; ring
  have d2 : qDim q [1, 1] = 1 := by
    rw [qDim_1_1, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simpa [b1] using hF), e, b1]
    ring
  rw [d1, d2, numSYT_2, numSYT_1_1, e, b2]
  push_cast; ring

/-- **Molien / fake-degree q-analogue at `n = 3`** (3 partitions), over a commutative ring in
which `q`, `q − q⁻¹` and `[3]_q!` are units.

    `f^lam` is the kernel-computed `numSYTenum`, not a typed literal. -/
theorem molien_qanalogue_n3 (q : R) (hq : IsUnit q) (hd : IsUnit (q - Ring.inverse q))
    (hF : IsUnit (qFactorial q 3)) :
      (numSYTenum [3] : R) * (Ring.inverse q ^ 3) * qDim q [3] +
      (numSYTenum [2, 1] : R) * (1) * qDim q [2, 1] +
      (numSYTenum [1, 1, 1] : R) * (q ^ 3) * qDim q [1, 1, 1]
      = qFactorial q 3 := by
  have b1 := qBracket_one_of_isUnit hd
  have b2 := qBracket_two_of_isUnit hd
  have b3 := qBracket_three_of_isUnit hq hd
  have e : qFactorial q 3 = qBracket q 3 * qBracket q 2 := by simp [qFactorial, b1]
  rw [e, IsUnit.mul_iff] at hF
  obtain ⟨h3, h2⟩ := hF
  have d1 : qDim q [3] = 1 := by
    rw [qDim_3, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h2, h3]), e, b1]; ring
  have d2 : qDim q [2, 1] = qBracket q 2 := by
    rw [qDim_2_1, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h3]), e, b1]; ring
  have d3 : qDim q [1, 1, 1] = 1 := by
    rw [qDim_1_1_1, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h2, h3]), e, b1]
    ring
  rw [d1, d2, d3, numSYT_3, numSYT_2_1, numSYT_1_1_1, e, b2, b3]
  push_cast
  linear_combination (-(q + Ring.inverse q)) * Ring.mul_inverse_cancel q hq

/-- **Molien / fake-degree q-analogue at `n = 4`** (5 partitions), over a commutative ring in
which `q`, `q − q⁻¹` and `[4]_q!` are units.

    `f^lam` is the kernel-computed `numSYTenum`, not a typed literal. -/
theorem molien_qanalogue_n4 (q : R) (hq : IsUnit q) (hd : IsUnit (q - Ring.inverse q))
    (hF : IsUnit (qFactorial q 4)) :
      (numSYTenum [4] : R) * (Ring.inverse q ^ 6) * qDim q [4] +
      (numSYTenum [3, 1] : R) * (Ring.inverse q ^ 2) * qDim q [3, 1] +
      (numSYTenum [2, 2] : R) * (1) * qDim q [2, 2] +
      (numSYTenum [2, 1, 1] : R) * (q ^ 2) * qDim q [2, 1, 1] +
      (numSYTenum [1, 1, 1, 1] : R) * (q ^ 6) * qDim q [1, 1, 1, 1]
      = qFactorial q 4 := by
  have b1 := qBracket_one_of_isUnit hd
  have b2 := qBracket_two_of_isUnit hd
  have b3 := qBracket_three_of_isUnit hq hd
  have b4 := qBracket_four_of_isUnit hd
  have e : qFactorial q 4 = qBracket q 4 * (qBracket q 3 * qBracket q 2) := by
    simp [qFactorial, b1]
  rw [e, IsUnit.mul_iff, IsUnit.mul_iff] at hF
  obtain ⟨h4, h3, h2⟩ := hF
  have d1 : qDim q [4] = 1 := by
    rw [qDim_4, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h2, h3, h4]), e, b1]
    ring
  have d2 : qDim q [3, 1] = qBracket q 3 := by
    rw [qDim_3_1, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h2, h4]), e, b1]
    ring
  have d3 : qDim q [2, 2] = q ^ 2 + Ring.inverse q ^ 2 := by
    rw [qDim_2_2, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h2, h3]), e, b1, b4,
      b2]
    ring
  have d4 : qDim q [2, 1, 1] = qBracket q 3 := by
    rw [qDim_2_1_1, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h2, h4]), e, b1]
    ring
  have d5 : qDim q [1, 1, 1, 1] = 1 := by
    rw [qDim_1_1_1_1, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (by simp [b1, h2, h3, h4]), e,
      b1]
    ring
  rw [d1, d2, d3, d4, d5, numSYT_4, numSYT_3_1, numSYT_2_2, numSYT_2_1_1, numSYT_1_1_1_1, e, b2,
    b3, b4]
  push_cast
  have h := Ring.mul_inverse_cancel q hq
  generalize Ring.inverse q = r at h ⊢
  linear_combination
    (-2 * q ^ 4 - 3 * q ^ 3 * r - 4 * q ^ 2 * r ^ 2 - 5 * q ^ 2 - 3 * q * r ^ 3 - 2 * r ^ 4
      - 5 * r ^ 2) * h

/-! ### The contrast: the corpus's `Σ qDim²` is NOT the q-factorial -/

/-- **The `Z(n) ≠ 1` defect, in its smallest exact form.** At `n = 3`, `q = 2`:

      Σ_λ qDim q λ ²  =  33/4        while        qFactorial q 3  =  105/8.

    Together with `molien_qanalogue_n3` — same `n`, same convention, same hook data —
    this shows the two sums are genuinely different objects, so the identities above
    are not vacuous. -/
theorem sum_qDim_sq_ne_qFactorial_n3_at_two :
    qDim (2:ℝ) [3] ^ 2 + qDim (2:ℝ) [2, 1] ^ 2 + qDim (2:ℝ) [1, 1, 1] ^ 2
      ≠ qFactorial (2:ℝ) 3 := by
  simp only [qDim_3, qDim_2_1, qDim_1_1_1, qFactorial, Ring.inverse_eq_inv']
  norm_num [qBracket_eq_formula]

end QOU.MathlibExt.MolienFakeDegree
