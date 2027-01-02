/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TraceQuotGeneric
import MathlibExt.WeightedTraceGram
import MathlibExt.WeightedTraceCasimir
import BraidKnotOctonion.JimboKernelGeneric
import QOU.Core.BlockWeakCounit
import HeckeTemperleyLieb.OcneanuWeightTwoRowPositive
import HeckeTemperleyLieb.SeminormalCharBranching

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
* What that buys (via `MathlibExt.WeightedTraceCasimir`): the dual basis
  `E^λ_{ab} ↔ y_λ⁻¹ E^λ_{ba}` (`quotTrace_unit_mul_dualUnit`), so the Schur element of block `λ`
  is `1/y_λ`; the handle element `h`, central (`quotHandle_mul_comm`) and a unit
  (`isUnit_quotHandle`), so `(H_n/rad, tr_D)` is a **separable** symmetric Frobenius algebra; the
  genus-`g` sums `tr_D(h^g) = Σ_λ y_λ f^λ (f^λ/y_λ)^g` (`quotTrace_quotHandle_pow`), with
  genus one `Σ_λ (f^λ)²` (`quotTrace_quotHandle`) and genus zero the sum rule
  `Σ_{ℓ(λ) ≤ 2} y_λ f^λ = 1` (`twoRow_weight_dim_sum`).
* Braids: every class is its dual-basis expansion `x = Σ tr_D(x E^∨_p) E_p`
  (`quot_eq_sum_dualBasis`, the master formula with `G⁻¹` explicit); a braid word's class is a
  unit (`isUnit_quotMk_braidWord`); its closure functional is the two-row block sum
  `Σ_λ y_λ tr ρ_λ(w)` (`quotTrace_braidWord`); and its Hoefsmit matrix entries are Frobenius
  pairings `tr_D([w] E^{λ∨}_{ab}) = ρ_λ(w)_{ab}` (`quotTrace_braidWord_mul_quotDualUnit`).
* No weak-Hopf counit: for ordered `K`, `q > 0`, `q ≠ 1`, `n ≥ 1`, no multiplicative coproduct
  on the block centre has the descended trace as a two-sided counit
  (`no_weak_counit_blockCentre`, from `QOU.Core.BlockWeakCounit` and the sum rule).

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
  counit. The single-level mass is this trace (`MarkovQuotientCounit.singleLevelMass`).
* No measured value, no order, no `ℝ`: the statement is over any `CharZero` field.

Human-readable equivalent: `docs/audits/2026-12-04-gg-derivation-chain-red-team.md` §6.
-/

namespace QOU.SchurWeyl.TraceQuotFrobeniusGram

open YoungDiagram QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl.TraceQuotGeneric
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient
open _root_.MathlibExt

variable {K : Type*} [Field K] [CharZero K]

/-- The block index type of the quotient, as a family for `weightedGram`. -/
abbrev TwoRowSYT (n : ℕ) (lam : TwoRowIdx n) : Type :=
  StandardYoungTableau (partitionShape lam.1)

/-- **The convention-D weight of a two-row block**, `y_λ = ocneanuWeight q z_D λ`. -/
noncomputable def twoRowWeight (q : K) (n : ℕ) (lam : TwoRowIdx n) : K :=
  ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (partitionShape lam.1)

omit [CharZero K] in
/-- **Every two-row weight is nonzero** at generic `q`. -/
theorem twoRowWeight_ne_zero {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (lam : TwoRowIdx n) :
    twoRowWeight q n lam ≠ 0 :=
  ocneanuWeight_ne_zero_of_two_rows q hq0 hq2 _ lam.2

omit [CharZero K] in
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

omit [CharZero K] in
/-- **The Gram determinant of the descended form, explicitly**:
`∏_λ (−1)^(f^λ(f^λ−1)/2) · y_λ^((f^λ)²)`. -/
theorem quotGram_det {q : K} (n : ℕ) :
    (weightedGram (J := TwoRowSYT n) (twoRowWeight q n)).det
      = ∏ lam : TwoRowIdx n,
          ((-1 : K) ^ (Fintype.card (TwoRowSYT n lam) * (Fintype.card (TwoRowSYT n lam) - 1) / 2))
            * twoRowWeight q n lam
                ^ (Fintype.card (TwoRowSYT n lam) * Fintype.card (TwoRowSYT n lam)) :=
  weightedGram_det_explicit (J := TwoRowSYT n) _

omit [CharZero K] in
/-- **The Gram matrix of the descended Markov form is invertible.** On `H_n(q)` it is singular
(`OcneanuTraceNotFaithful.exists_nonzero_wtrace_orthogonal`); on the quotient it is not. -/
theorem quotGram_det_ne_zero {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (weightedGram (J := TwoRowSYT n) (twoRowWeight q n)).det ≠ 0 :=
  (weightedGram_det_ne_zero_iff (J := TwoRowSYT n) _).mpr
    (twoRowWeight_ne_zero hq0 hq2 n)

omit [CharZero K] in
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

omit [CharZero K] in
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

/-! ## What the Frobenius form buys: dual basis, Schur elements, handle element, genus sums

`MathlibExt.WeightedTraceCasimir` computes these for any weighted block trace with unit
weights. Here they are transported to `H_n/rad` through `traceQuotEquiv`. The Schur element of
the two-row block `λ` is `1/y_λ`; the handle element acts on block `λ` as `f^λ/y_λ`. -/

/-- The two-row weights as units of `K`. -/
noncomputable def twoRowWeightUnit {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) : TwoRowIdx n → Kˣ :=
  fun lam => Units.mk0 _ (twoRowWeight_ne_zero hq0 hq2 n lam)

omit [CharZero K] in
theorem twoRowWeightUnit_coe {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (fun lam => (twoRowWeightUnit hq0 hq2 n lam : K)) = twoRowWeight q n := rfl

omit [CharZero K] in
theorem twoRowWeightUnit_inv_coe {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (lam : TwoRowIdx n) :
    ((↑(twoRowWeightUnit hq0 hq2 n lam)⁻¹ : Kˣ) : K) = (twoRowWeight q n lam)⁻¹ := by
  rw [Units.val_inv_eq_inv_val]; rfl

/-- **Dual basis on the quotient**: `tr_D(E^λ_{ab} · y_λ⁻¹ E^λ_{b'a'}) = δ_{aa'} δ_{bb'}`.
So the Schur element of block `λ` is `1/y_λ`. -/
theorem quotTrace_unit_mul_dualUnit {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (lam : TwoRowIdx n)
    (a b a' b' : TwoRowSYT n lam) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
        ((traceQuotEquiv hq0 hq2 n).symm (WeightedTraceCasimir.unit (R := K) lam a b)
          * (traceQuotEquiv hq0 hq2 n).symm
              (WeightedTraceCasimir.dualUnit (twoRowWeightUnit hq0 hq2 n) lam a' b'))
      = if a = a' ∧ b = b' then 1 else 0 := by
  rw [← map_mul, quotTrace_symm_eq_weightedTrace]
  exact WeightedTraceCasimir.wTr_unit_mul_dualUnit_same (twoRowWeightUnit hq0 hq2 n) lam a b a' b'

/-- **The handle element of `(H_n/rad, tr_D)`**: `Σ_p E_p E_p^∨`, pulled back to the quotient. -/
noncomputable def quotHandle {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) :=
  (traceQuotEquiv hq0 hq2 n).symm
    (WeightedTraceCasimir.handle (J := TwoRowSYT n) (twoRowWeightUnit hq0 hq2 n))

/-- **The handle element is central.** -/
theorem quotHandle_mul_comm {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) :
    quotHandle hq0 hq2 n * x = x * quotHandle hq0 hq2 n := by
  obtain ⟨f, rfl⟩ := (traceQuotEquiv hq0 hq2 n).symm.surjective x
  rw [quotHandle, ← map_mul, ← map_mul, WeightedTraceCasimir.handle_mul_comm]

/-- **The handle element is a unit**: `(H_n/rad, tr_D)` is a separable Frobenius algebra. -/
theorem isUnit_quotHandle {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    IsUnit (quotHandle hq0 hq2 n) := by
  refine IsUnit.map (traceQuotEquiv hq0 hq2 n).symm
    (WeightedTraceCasimir.isUnit_handle _ fun lam => ?_)
  exact Ne.isUnit (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)

/-- **Genus-`g` sum of `(H_n/rad, tr_D)`**:
`tr_D(h^g) = Σ_{ℓ(λ) ≤ 2} y_λ f^λ (f^λ / y_λ)^g`. -/
theorem quotTrace_quotHandle_pow {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (g : ℕ) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) (quotHandle hq0 hq2 n ^ g)
      = ∑ lam : TwoRowIdx n, twoRowWeight q n lam * (Fintype.card (TwoRowSYT n lam) : K)
          * ((Fintype.card (TwoRowSYT n lam) : K) * (twoRowWeight q n lam)⁻¹) ^ g := by
  rw [quotHandle, ← map_pow, quotTrace_symm_eq_weightedTrace]
  refine (WeightedTraceCasimir.wTr_handle_pow (twoRowWeightUnit hq0 hq2 n) g).trans ?_
  simp_rw [twoRowWeightUnit_inv_coe]
  rfl

/-- **Genus one is the dimension**: `tr_D(h) = Σ_{ℓ(λ) ≤ 2} (f^λ)²`. -/
theorem quotTrace_quotHandle {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) (quotHandle hq0 hq2 n)
      = ∑ lam : TwoRowIdx n,
          (Fintype.card (TwoRowSYT n lam) : K) * (Fintype.card (TwoRowSYT n lam) : K) := by
  rw [quotHandle, quotTrace_symm_eq_weightedTrace]
  exact WeightedTraceCasimir.wTr_handle (twoRowWeightUnit hq0 hq2 n)

/-- **Genus-zero sum rule**: `Σ_{ℓ(λ) ≤ 2} y_λ f^λ = 1` at convention D. The weights of the
three-row blocks are zero, so the two-row blocks carry the whole normalisation `tr_D(1) = 1`. -/
theorem twoRow_weight_dim_sum {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    ∑ lam : TwoRowIdx n, twoRowWeight q n lam * (Fintype.card (TwoRowSYT n lam) : K) = 1 := by
  have h := quotTrace_quotHandle_pow hq0 hq2 n 0
  simp only [pow_zero, mul_one] at h
  rw [← h]
  have h1 : (1 : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n))
      = ((1 : Hecke K q q⁻¹ n) : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) := rfl
  rw [h1, quotTrace_mk, wtrace_one q hq0 hq2 (hq21_of_notRootOfUnity hq2)
    (hgen_of_notRootOfUnity hq2) n]

/-! ## Dual-basis expansion on the quotient, and braids

The inverse Gram matrix of the descended form is explicit: it sends `E^λ_{ab}` to
`y_λ⁻¹ E^λ_{ba}`. So every class has the expansion `x = Σ tr_D(x · E^∨_p) E_p`, which is the
master formula `T^∨ = Σ x_i^* (G⁻¹)_{ij} b_j` on `H_n/rad`. For a braid word `w`, the
coefficients are the matrix entries of the two-row Hoefsmit blocks `ρ_λ(w)`. -/

/-- The dual unit of the quotient, `y_λ⁻¹ E^λ_{ba}` pulled back. -/
noncomputable def quotDualUnit {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (lam : TwoRowIdx n)
    (a b : TwoRowSYT n lam) :
    TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) :=
  (traceQuotEquiv hq0 hq2 n).symm
    (WeightedTraceCasimir.dualUnit (twoRowWeightUnit hq0 hq2 n) lam a b)

/-- **Pairing with a dual unit reads off a block matrix entry**:
`tr_D(x · E^{λ∨}_{ab}) = (traceQuotEquiv x)_λ (a, b)`. -/
theorem quotTrace_mul_quotDualUnit {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n))
    (lam : TwoRowIdx n) (a b : TwoRowSYT n lam) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
        (x * quotDualUnit hq0 hq2 n lam a b)
      = traceQuotEquiv hq0 hq2 n x lam a b := by
  obtain ⟨f, rfl⟩ := (traceQuotEquiv hq0 hq2 n).symm.surjective x
  rw [quotDualUnit, ← map_mul, quotTrace_symm_eq_weightedTrace, AlgEquiv.apply_symm_apply]
  exact WeightedTraceCasimir.wTr_mul_dualUnit (twoRowWeightUnit hq0 hq2 n) f lam a b

/-- **Dual-basis expansion on `H_n/rad`**:
`x = Σ_{λ,a,b} tr_D(x · E^{λ∨}_{ab}) · E^λ_{ab}` (scalars enter through `algebraMap`). -/
theorem quot_eq_sum_dualBasis {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) :
    x = ∑ lam : TwoRowIdx n, ∑ a : TwoRowSYT n lam, ∑ b : TwoRowSYT n lam,
      algebraMap K (TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n))
          (quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
            (x * quotDualUnit hq0 hq2 n lam a b))
        * (traceQuotEquiv hq0 hq2 n).symm (WeightedTraceCasimir.unit (R := K) lam a b) := by
  apply (traceQuotEquiv hq0 hq2 n).injective
  rw [map_sum]
  conv_lhs => rw [WeightedTraceCasimir.eq_sum_wTr_mul_dualUnit (twoRowWeightUnit hq0 hq2 n)
    (traceQuotEquiv hq0 hq2 n x)]
  refine Finset.sum_congr rfl fun lam _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [map_mul, AlgEquiv.commutes, AlgEquiv.apply_symm_apply, quotTrace_mul_quotDualUnit,
    WeightedTraceCasimir.wTr_mul_dualUnit, Algebra.smul_def]

/-- **The Hecke image of a braid word**, `σ_i ↦ σ_i` as units of `H_{n+1}(q)`. -/
noncomputable def braidWord {q : K} (hq0 : q ≠ 0) (n : ℕ) :
    FreeGroup (Fin n) →* (Hecke K q q⁻¹ n)ˣ :=
  FreeGroup.lift (Hecke.σUnit K q q⁻¹ n (mul_inv_cancel₀ hq0))

omit [CharZero K] in
/-- **The class of a braid word in `H_n/rad` is a unit.** -/
theorem isUnit_quotMk_braidWord {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (w : FreeGroup (Fin n)) :
    IsUnit (quotMk (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
      ((braidWord hq0 n w : Hecke K q q⁻¹ n))) :=
  (Units.isUnit _).map _

omit [CharZero K] in
/-- **The closure functional of a braid word is a two-row block sum**:
`tr_D(w) = Σ_{ℓ(λ) ≤ 2} y_λ · tr ρ_λ(w)`, and it is the descended trace of the class of `w`. -/
theorem quotTrace_braidWord {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (w : FreeGroup (Fin n)) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
        ((braidWord hq0 n w : Hecke K q q⁻¹ n) :
          TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n))
      = ∑ lam : TwoRowIdx n, twoRowWeight q n lam
          * LinearMap.trace K _ (seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ lam.1)
              (braidWord hq0 n w : Hecke K q q⁻¹ n)) := by
  simp only [seminormalRepEnd, trace_seminormalRepEnd]
  rw [quotTrace_mk, wtrace_eq_weightedTrace]
  rfl

/-- **Matrix coefficients of a braid are Frobenius pairings**:
`tr_D([w] · E^{λ∨}_{ab}) = ρ_λ(w)_{ab}` on every two-row block. -/
theorem quotTrace_braidWord_mul_quotDualUnit {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (w : FreeGroup (Fin n))
    (lam : TwoRowIdx n) (a b : TwoRowSYT n lam) :
    quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
        (((braidWord hq0 n w : Hecke K q q⁻¹ n) :
          TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n))
          * quotDualUnit hq0 hq2 n lam a b)
      = seminormalRep q hq0 hq2 n (partitionShape_card_succ lam.1)
          (braidWord hq0 n w : Hecke K q q⁻¹ n) a b := by
  rw [quotTrace_mul_quotDualUnit, traceQuotEquiv_coe, twoRowProduct_apply]

/-! ## Transport to Temperley–Lieb

`JimboKernelGeneric.tlTraceQuotEquiv` identifies `TL_{n+1}(q + q⁻¹)` with `H_{n+1}(q)/rad`
(`e_i ↦ π(q − σ_i)`), and `ker(Jimbo) = rad`. So the Frobenius data above live on the
Temperley–Lieb algebra itself, with the descended Ocneanu trace as its trace. -/

section TemperleyLieb

open QOU.SchurWeyl.JimboKernelGeneric QOU.MathlibExt.TemperleyLieb

/-- **The descended Ocneanu trace on `TL_{n+1}(q + q⁻¹)`.** -/
noncomputable def tlTrace {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : TLFin K (q + q⁻¹) n) : K :=
  quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) (tlTraceQuotEquiv hq0 hq2 n x)

/-- On `TL`, the trace is symmetric. -/
theorem tlTrace_comm {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x y : TLFin K (q + q⁻¹) n) :
    tlTrace hq0 hq2 n (x * y) = tlTrace hq0 hq2 n (y * x) := by
  simp only [tlTrace, map_mul]
  exact quotTrace_comm hq0 hq2 n _ _

/-- **On `TL_{n+1}(q + q⁻¹)` the trace form is non-degenerate**: a nonzero `x` has some `y`
with `tr(x y) ≠ 0`. -/
theorem tl_pairing_nondegenerate {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : TLFin K (q + q⁻¹) n) (hx : x ≠ 0) :
    ∃ y, tlTrace hq0 hq2 n (x * y) ≠ 0 := by
  have hx' : tlTraceQuotEquiv hq0 hq2 n x ≠ 0 := by
    rwa [ne_eq, map_eq_zero_iff _ (tlTraceQuotEquiv hq0 hq2 n).injective]
  obtain ⟨y, hy⟩ := quot_pairing_nondegenerate (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
    _ hx'
  refine ⟨(tlTraceQuotEquiv hq0 hq2 n).symm y, ?_⟩
  rwa [tlTrace, map_mul, AlgEquiv.apply_symm_apply]

/-- **The handle element of `(TL_{n+1}, tr)`.** -/
noncomputable def tlHandle {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) : TLFin K (q + q⁻¹) n :=
  (tlTraceQuotEquiv hq0 hq2 n).symm (quotHandle hq0 hq2 n)

/-- **`(TL_{n+1}(q + q⁻¹), tr)` is separable**: its handle element is central and a unit. -/
theorem tlHandle_central_isUnit {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (∀ x, tlHandle hq0 hq2 n * x = x * tlHandle hq0 hq2 n) ∧ IsUnit (tlHandle hq0 hq2 n) := by
  refine ⟨fun x => ?_, (isUnit_quotHandle hq0 hq2 n).map _⟩
  apply (tlTraceQuotEquiv hq0 hq2 n).injective
  simp only [tlHandle, map_mul, AlgEquiv.apply_symm_apply]
  exact quotHandle_mul_comm hq0 hq2 n _

/-- **Genus sums on `TL_{n+1}`**: `tr(h^g) = Σ_{ℓ(λ) ≤ 2} y_λ f^λ (f^λ / y_λ)^g`. -/
theorem tlTrace_tlHandle_pow {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (g : ℕ) :
    tlTrace hq0 hq2 n (tlHandle hq0 hq2 n ^ g)
      = ∑ lam : TwoRowIdx n, twoRowWeight q n lam * (Fintype.card (TwoRowSYT n lam) : K)
          * ((Fintype.card (TwoRowSYT n lam) : K) * (twoRowWeight q n lam)⁻¹) ^ g := by
  rw [tlTrace, tlHandle, map_pow, AlgEquiv.apply_symm_apply, quotTrace_quotHandle_pow]

end TemperleyLieb

/-! ## No weak-Hopf counit on the block centre

`QOU.Core.BlockWeakCounit.no_weak_counit_of_sum_one`: on `K^m` with positive weights summing to
`1` and `m ≥ 2`, no multiplicative `Δ` has the weighted sum as a two-sided counit, even with
`Δ 1 ≠ 1 ⊗ 1` allowed. Here the weights are `w_λ = y_λ f^λ` on the two-row blocks, which are
positive for real-type `q > 0`, `q ≠ 1`, and sum to `1` by `twoRow_weight_dim_sum`. -/

section WeakCounit

variable [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The block weights `w_λ = y_λ f^λ`, indexed by `Fin ((n+1)/2 + 1)`. -/
noncomputable def blockCentreWeight (q : K) (n : ℕ) : Fin ((n + 1) / 2 + 1) → K :=
  fun i => twoRowWeight q n ((twoRowIdxEquiv n).symm i)
    * (Fintype.card (TwoRowSYT n ((twoRowIdxEquiv n).symm i)) : K)

omit [CharZero K] in
theorem blockCentreWeight_pos {q : K} (hq : 0 < q) (hq1 : q ≠ 1) (n : ℕ)
    (i : Fin ((n + 1) / 2 + 1)) : 0 < blockCentreWeight q n i := by
  refine mul_pos ?_ ?_
  · unfold twoRowWeight
    set μ := partitionShape ((twoRowIdxEquiv n).symm i).1
    have hpos := ocneanuWeight_conventionD_pos_of_two_rows q hq hq1 μ
      ((twoRowIdxEquiv n).symm i).2 (by positivity : (q ^ 2 + 1 : K) ≠ 0).isUnit
      (fun c hc => (sub_ne_zero.mpr (by
        rcases lt_or_gt_of_ne hq1 with hlt1 | hgt1
        · exact ne_of_lt (pow_lt_one₀ hq.le hlt1 (by have := hookLength_pos hc; omega))
        · exact ne_of_gt (one_lt_pow₀ hgt1 (by have := hookLength_pos hc; omega)))).isUnit)
    simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using hpos
  · exact_mod_cast Fintype.card_pos

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem blockCentreWeight_sum {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    ∑ i, blockCentreWeight q n i = 1 := by
  rw [← twoRow_weight_dim_sum hq0 hq2 n]
  exact Equiv.sum_comp (twoRowIdxEquiv n).symm
    (fun lam => twoRowWeight q n lam * (Fintype.card (TwoRowSYT n lam) : K))

/-- **No weak-Hopf counit on the block centre of `H_{n+1}(q)/rad`.** For `q > 0`, `q ≠ 1`
generic and `n ≥ 1` (so at least two two-row blocks), no multiplicative
`Δ : K^m → K^{m×m}` has the descended Markov trace, read on the block centre as
`f ↦ Σ_λ y_λ f^λ f_λ`, as a two-sided counit. -/
theorem no_weak_counit_blockCentre {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (hq : 0 < q) (hq1 : q ≠ 1) (n : ℕ) (hn : 1 ≤ n)
    (Δ : (Fin ((n + 1) / 2 + 1) → K) →ₗ[K] (Fin ((n + 1) / 2 + 1) × Fin ((n + 1) / 2 + 1) → K))
    (hmul : ∀ f g, Δ (f * g) = Δ f * Δ g)
    (hl : ∀ f j, ∑ a, blockCentreWeight q n a * Δ f (a, j) = f j)
    (hr : ∀ f j, ∑ b, blockCentreWeight q n b * Δ f (j, b) = f j) : False :=
  QOU.Core.BlockWeakCounit.no_weak_counit_of_sum_one (blockCentreWeight q n)
    (blockCentreWeight_pos hq hq1 n) (blockCentreWeight_sum hq0 hq2 n) (by omega) Δ hmul hl hr

end WeakCounit

end QOU.SchurWeyl.TraceQuotFrobeniusGram
