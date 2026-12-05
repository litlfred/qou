/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TraceQuotGeneric
import MathlibExt.WeightedTraceGram

/-!
# The Markov Frobenius form on `H_n(q)/rad` is a weighted block trace with invertible Gram

Red-team gap 4 (`docs/audits/2026-12-04-gg-derivation-chain-red-team.md`, report C rows 6a/6c)
says the Frobenius form `⟨a, b⟩ = tr_D(ab)` is degenerate on `H_n(q)` under convention D, and
asks for the non-degenerate form on the quotient `H_n/rad`. The quotient and its descended
trace are already built over any `CharZero` field (`TraceQuotGeneric`): the radical is the
three-row part and `H_n/rad ≃ₐ ∏_{ℓ(λ) ≤ 2} M_{f^λ}`. What was missing is the explicit shape
of the descended form under that isomorphism. This file supplies it.

* `wtrace_eq_weightedTrace`: on `H_n(q)` itself,
  `tr_D(x) = Σ_{ℓ(λ) ≤ 2} y_λ · tr ρ_λ(x)`; the three-row blocks drop out because their
  convention-D weights are zero.
* `quotTrace_symm_eq_weightedTrace`: through `traceQuotEquiv`, the descended trace **is** the
  weighted trace `Σ_λ y_λ tr(f_λ)` on the product of two-row matrix blocks.
* `twoRowWeight_ne_zero`: every two-row weight `y_λ` is nonzero (generic `q`).
* `quotTrace_gram_eq_weightedGram` and `quotGram_det_ne_zero`: in the matrix-unit basis of the
  quotient, the Gram matrix of the descended form is `weightedGram y`, with determinant
  `∏_λ (−1)^(f^λ(f^λ−1)/2) y_λ^((f^λ)²) ≠ 0`. So `G⁻¹` exists on the quotient: this is the
  invertibility the master formula `T^∨ = Σ x_i^* (G⁻¹)_{ij} b_j` needs, and which fails on
  `H_n(q)` itself.
* `quotTrace_comm` and `quot_pairing_nondegenerate_left`: the descended form is symmetric and
  non-degenerate on both sides.

Human statement. Let `K` be a field of characteristic zero and `q ∈ K` non-zero and not a root
of unity. Let `tr_D` be the Ocneanu–Markov trace on the Hecke algebra `H_{n+1}(q)` at
`z = q³/(q²+1)`. Then `tr_D` vanishes on every Wedderburn block with three or more rows; on the
quotient `A = H_{n+1}(q)/rad(tr_D) ≅ ∏_{ℓ(λ) ≤ 2} M_{f^λ}(K)` the descended trace is
`Σ_λ y_λ tr_λ` with all `y_λ ≠ 0`; hence `(a, b) ↦ tr_D(ab)` is a symmetric non-degenerate
bilinear form on `A` (a symmetric Frobenius form), and its Gram matrix in the matrix-unit
basis has determinant `∏_λ ± y_λ^{(f^λ)²} ≠ 0`.

## Scope

* Convention D only, generic `q` only (as `TraceQuotGeneric`).
* This is the **Frobenius algebra** structure. It is not a Hopf or bialgebra structure, and
  `MarkovQuotientCounit.no_algHom_eq_quotTrace` proves the descended trace is not a bialgebra
  counit. Mass `= |tr|` remains a definition (`MarkovQuotientCounit.singleLevelMass`).
* No measured value, no order, no `ℝ`: the statement is over any `CharZero` field.

Human-readable equivalent: `docs/audits/2026-12-04-gg-derivation-chain-red-team.md` §6.
-/

namespace QOU.SchurWeyl.TraceQuotFrobeniusGram

open YoungDiagram QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl.TraceQuotGeneric
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient
open MathlibExt

variable {K : Type*} [Field K] [CharZero K]

/-- The block index type of the quotient, as a family for `weightedGram`. -/
abbrev TwoRowSYT (n : ℕ) (lam : TwoRowIdx n) : Type :=
  StandardYoungTableau (partitionShape lam.1)

/-- **The convention-D weight of a two-row block**, `y_λ = ocneanuWeight q z_D λ`. -/
noncomputable def twoRowWeight (q : K) (n : ℕ) (lam : TwoRowIdx n) : K :=
  ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (partitionShape lam.1)

/-- **Every two-row weight is nonzero** at generic `q`. -/
theorem twoRowWeight_ne_zero {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (lam : TwoRowIdx n) :
    twoRowWeight q n lam ≠ 0 :=
  ocneanuWeight_ne_zero_of_two_rows q hq0 hq2 _ lam.2

/-- **`tr_D` is the weighted trace of the two-row projection.** The three-row blocks have
weight zero under convention D, so they drop out of `tr_D = Σ_λ y_λ tr ρ_λ`. -/
theorem wtrace_eq_weightedTrace {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : Hecke K q q⁻¹ n) :
    wtrace q hq0 hq2 n x
      = weightedTrace (J := TwoRowSYT n) (twoRowWeight q n) (twoRowProduct q hq0 hq2 n x) := by
  classical
  rw [wtrace_apply]
  rw [← Equiv.sum_comp (partitionShapeEquiv (n + 1))
    (fun ν : {ν : YoungDiagram // ν.cells.card = n + 1} =>
      ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1
        * (seminormalRep q hq0 hq2 n ν.2 x).trace)]
  rw [← Fintype.sum_subtype_add_sum_subtype
    (fun lam : Nat.Partition (n + 1) => (partitionShape lam).rowLen 2 = 0)]
  have hthree : ∑ lam : {lam : Nat.Partition (n + 1) // ¬ (partitionShape lam).rowLen 2 = 0},
      ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (partitionShapeEquiv (n + 1) lam.1).1
        * (seminormalRep q hq0 hq2 n (partitionShapeEquiv (n + 1) lam.1).2 x).trace = 0 := by
    refine Finset.sum_eq_zero fun lam _ => ?_
    have hw : ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (partitionShapeEquiv (n + 1) lam.1).1 = 0 :=
      ocneanuWeight_conventionD_eq_zero_of_three_rows q (hq21_of_notRootOfUnity hq2) _
        (Nat.pos_of_ne_zero lam.2)
    rw [hw, zero_mul]
  rw [hthree, add_zero, weightedTrace]
  rfl

/-- **The descended trace, transported to the two-row blocks, is the weighted trace.** -/
theorem quotTrace_symm_eq_weightedTrace {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (f : TwoRowBlocks K n) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
        ((traceQuotEquiv hq0 hq2 n).symm f)
      = weightedTrace (J := TwoRowSYT n) (twoRowWeight q n) f := by
  obtain ⟨b, rfl⟩ := twoRowProduct_surjective q hq0 hq2 n f
  have hsymm : (traceQuotEquiv hq0 hq2 n).symm (twoRowProduct q hq0 hq2 n b)
      = (b : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) := by
    rw [AlgEquiv.symm_apply_eq, traceQuotEquiv_coe]
  rw [hsymm, quotTrace_mk, wtrace_eq_weightedTrace]

/-- **The matrix-unit basis of the quotient**: `E^λ_{ab}` pulled back through
`traceQuotEquiv`. -/
noncomputable def quotUnit {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (p : (lam : TwoRowIdx n) × (TwoRowSYT n lam × TwoRowSYT n lam)) :
    TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) :=
  (traceQuotEquiv hq0 hq2 n).symm (blockUnit (J := TwoRowSYT n) p.1 p.2.1 p.2.2)

/-- **The Gram matrix of the descended Markov form in the matrix-unit basis is the
weighted-trace Gram `weightedGram y`.** -/
theorem quotTrace_gram_eq_weightedGram {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (p p' : (lam : TwoRowIdx n) × (TwoRowSYT n lam × TwoRowSYT n lam)) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
        (quotUnit hq0 hq2 n p * quotUnit hq0 hq2 n p')
      = weightedGram (J := TwoRowSYT n) (twoRowWeight q n) p p' := by
  rw [quotUnit, quotUnit, ← map_mul, quotTrace_symm_eq_weightedTrace]
  rfl

/-- **The Gram determinant of the descended form, explicitly**:
`∏_λ (−1)^(f^λ(f^λ−1)/2) · y_λ^((f^λ)²)`. -/
theorem quotGram_det {q : K} (n : ℕ) :
    (weightedGram (J := TwoRowSYT n) (twoRowWeight q n)).det
      = ∏ lam : TwoRowIdx n,
          ((-1 : K) ^ (Fintype.card (TwoRowSYT n lam) * (Fintype.card (TwoRowSYT n lam) - 1) / 2))
            * twoRowWeight q n lam
                ^ (Fintype.card (TwoRowSYT n lam) * Fintype.card (TwoRowSYT n lam)) :=
  weightedGram_det_explicit (J := TwoRowSYT n) _

/-- **The Gram matrix of the descended Markov form is invertible.** On `H_n(q)` it is singular
(`OcneanuTraceNotFaithful.exists_nonzero_wtrace_orthogonal`); on the quotient it is not. -/
theorem quotGram_det_ne_zero {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (weightedGram (J := TwoRowSYT n) (twoRowWeight q n)).det ≠ 0 :=
  (weightedGram_det_ne_zero_iff (J := TwoRowSYT n) _).mpr
    (twoRowWeight_ne_zero hq0 hq2 n)

/-- **The descended form is symmetric**: `tr(xy) = tr(yx)` on the quotient. -/
theorem quotTrace_comm {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x y : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) (x * y)
      = quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) (y * x) := by
  induction x using Quotient.inductionOn with
  | h a =>
    induction y using Quotient.inductionOn with
    | h b => exact wtrace_cyclic q hq0 hq2 n a b

/-- **Non-degenerate on the left as well**: a nonzero class `x` has some `y` with
`tr(y x) ≠ 0`. With `quot_pairing_nondegenerate` (right side) the descended form is a
symmetric Frobenius form on `H_n/rad`. -/
theorem quot_pairing_nondegenerate_left {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) (hx : x ≠ 0) :
    ∃ y, quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) (y * x) ≠ 0 := by
  obtain ⟨y, hy⟩ := quot_pairing_nondegenerate (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
    x hx
  exact ⟨y, by rwa [quotTrace_comm]⟩

end QOU.SchurWeyl.TraceQuotFrobeniusGram
