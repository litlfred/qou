/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TraceQuotGeneric

/-!
# The descended Markov trace on `H_n(q)/rad` is not a counit — and what the mass is

`prop:categorical-mass-markov` (bean `qou-mlun`) passes from `H_n(q)` to the quotient
`A := H_n(q)/rad` by the radical of the Ocneanu Markov trace form at convention D
(`z = q³/(q²+1)`), and then **assumes** that the descended trace `∫_A` is the counit `ε`.
Two of the three steps the bean asks for are already on disk, sorry-free, over a generic
`CharZero` field:

* the radical as a two-sided ideal and the quotient with its descended trace:
  `QOU.QBeta.MarkovTraceQuotient.traceRadicalIdeal`, `TraceQuot`, `quotTrace`;
* the descended pairing is non-degenerate: `quot_pairing_nondegenerate`;
* the radical is exactly the three-row part, and the quotient is the product of the
  at-most-two-row Wedderburn blocks, of dimension `catalan (n+1)`:
  `QOU.SchurWeyl.TraceQuotGeneric.traceRadicalIdeal_eq_ker`, `traceQuotEquiv`,
  `finrank_traceQuot_eq_catalan`.

This file adds the missing third step, in two parts.

## 1. The hypothesis `∫_A = ε` cannot hold for a bialgebra counit (scope (b))

A bialgebra or Hopf counit is an **algebra homomorphism** `A → K`.  The abstract lemma
`eq_algebraMap_of_multiplicative_of_nondegenerate` shows that a multiplicative linear form
with non-degenerate trace pairing forces **every** element to be a scalar: `x = τ(x)·1`.
The quotient `H_n/rad` has two distinct at-most-two-row blocks as soon as the Hecke algebra
has at least two strands, so it is not `K·1`.  Hence (`no_algHom_eq_quotTrace`) no algebra
homomorphism `H_n/rad → K` equals the descended Markov trace.  The invariant is the
non-degeneracy of the descended form together with the presence of two blocks; this is a
structural exclusion, not a failed numerical probe.

The counit that **does** equal the Frobenius form is the counit of the *Frobenius coalgebra*
of `(A, ∫_A)` (comultiplication through the dual basis of the non-degenerate pairing).  For
that coalgebra `∫_A = ε` holds by construction, so it carries no information; it is not a
bialgebra counit, by the theorem above.  This is the content-free reading, and with it the
mass integrand `Ψ = (∫ ⊗ id) ∘ Δ` is the identity by the counit law
(`QOU.Torsion.MassTraceIdentity.massIntegrand_eq_id_of_frobeniusForm_eq_counit`).

## 2. The mass, stated as a definition

`singleLevelMass` is the absolute value of the descended trace on `H_n/rad`, over `ℝ`
(an absolute value needs an order, AGENTS.md §7c).  It is a **definition**.  Nothing here, or
anywhere in the corpus, derives "mass equals the modulus of the Markov trace"; the two lemmas
below say only that it is well defined on the quotient and agrees with `|wtrace|` on
representatives.

## What this file does NOT do

* It does not construct any Hopf or bialgebra structure on `H_n/rad`; it rules out the one in
  which the descended trace is the counit.
* It does not identify `H_n/rad` with `TL_n(δ)` by a presentation. (That isomorphism is now
  `JimboKernelGeneric.tlTraceQuotEquiv`; the Frobenius data transported to `TL` are in
  `TraceQuotFrobeniusGram`, section `TemperleyLieb`.)
* It does not relate `ρ(β)` for a braid `β` to an element here; the argument `x` is any
  element of the Hecke algebra.

Ref: [jones1987] (the Ocneanu trace and its Temperley–Lieb quotient); [kock2004] §2.3
(the Frobenius form is the counit of the Frobenius coalgebra).
LaTeX label: `prop:categorical-mass-markov` (supporting file).
-/

namespace QOU.SchurWeyl.MarkovQuotientCounit

open QOU.Mathlib _root_.PermInversion QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.TraceQuotGeneric
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient

/-! ## The abstract collapse -/

section Abstract

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **For a multiplicative linear form, `x − τ(x)·1` is invisible to the trace pairing.**
`τ((x − τ(x)·1)·b) = τ(x)τ(b) − τ(x)τ(b) = 0`. -/
theorem sub_algebraMap_mem_traceRadical (tau : A →ₗ[R] R)
    (hmul : ∀ x y : A, tau (x * y) = tau x * tau y) (x : A) :
    x - algebraMap R A (tau x) ∈ traceRadical (⇑tau) := by
  intro b
  rw [sub_mul, map_sub, ← Algebra.smul_def, map_smul, smul_eq_mul, hmul, sub_self]

/-- **A multiplicative form with non-degenerate pairing collapses the algebra to scalars.**
Every element equals `τ(x)·1`.  So a Frobenius algebra whose Frobenius form is an algebra
homomorphism (as a bialgebra counit is) is spanned by its unit. -/
theorem eq_algebraMap_of_multiplicative_of_nondegenerate (tau : A →ₗ[R] R)
    (hmul : ∀ x y : A, tau (x * y) = tau x * tau y)
    (hnd : ∀ x : A, (∀ y : A, tau (x * y) = 0) → x = 0) (x : A) :
    x = algebraMap R A (tau x) :=
  sub_eq_zero.mp (hnd _ (sub_algebraMap_mem_traceRadical tau hmul x))

end Abstract

/-! ## At the Ocneanu trace on `H_n(q)`, convention D -/

section Hecke

variable {K : Type*} [Field K] [CharZero K]

/-- The two distinct at-most-two-row partitions `(m+2)` and `(m+1,1)` of `m+2`. -/
theorem ofSecondRow_zero_ne_one (m : ℕ) :
    ofSecondRow (m + 1) 0 (by omega) ≠ ofSecondRow (m + 1) 1 (by omega) := by
  intro h
  have := congrArg (fun l : TwoRowIdx (m + 1) => (partitionShape l.1).rowLen 1) h
  simp only [secondRow_ofSecondRow] at this
  exact zero_ne_one this

/-- **The Ocneanu Markov trace at convention D is not multiplicative** on `H_{m+2}(q)`, over
any `CharZero` field, for `q ≠ 0` not a root of unity.

If it were, `e − τ(e)·1` would lie in the radical for every `e`
(`sub_algebraMap_mem_traceRadical`), so its image under the two-row projection would vanish
(`traceRadicalIdeal_eq_ker`).  Take `e` with two-row image the identity on block `(m+2)` and
zero on block `(m+1,1)`: the first block gives `τ(e) = 1`, the second `τ(e) = 0`. -/
theorem wtrace_not_multiplicative {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    ¬ ∀ x y : Hecke K q q⁻¹ (m + 1),
        wtrace q hq0 hq2 (m + 1) (x * y)
          = wtrace q hq0 hq2 (m + 1) x * wtrace q hq0 hq2 (m + 1) y := by
  classical
  intro hmul
  have hne := ofSecondRow_zero_ne_one m
  set i0 := ofSecondRow (m + 1) 0 (by omega)
  set i1 := ofSecondRow (m + 1) 1 (by omega)
  obtain ⟨e, he⟩ := twoRowProduct_surjective q hq0 hq2 (m + 1)
    (Pi.single i0 (1 : Matrix (StandardYoungTableau (partitionShape i0.1))
      (StandardYoungTableau (partitionShape i0.1)) K))
  have hrad := sub_algebraMap_mem_traceRadical (wtrace q hq0 hq2 (m + 1)) hmul e
  have hker : e - algebraMap K _ (wtrace q hq0 hq2 (m + 1) e)
      ∈ TwoSidedIdeal.ker (twoRowProduct q hq0 hq2 (m + 1)) := by
    rw [← traceRadicalIdeal_eq_ker hq0 hq2 (m + 1), mem_traceRadicalIdeal]
    exact hrad
  rw [TwoSidedIdeal.mem_ker, map_sub, AlgHom.commutes, he, sub_eq_zero] at hker
  obtain ⟨T0⟩ : Nonempty (StandardYoungTableau (partitionShape i0.1)) := inferInstance
  obtain ⟨T1⟩ : Nonempty (StandardYoungTableau (partitionShape i1.1)) := inferInstance
  have h0 := congrFun (congrFun (congrFun hker i0) T0) T0
  have h1 := congrFun (congrFun (congrFun hker i1) T1) T1
  rw [Pi.single_eq_same, Pi.algebraMap_apply, Matrix.algebraMap_matrix_apply,
    Matrix.one_apply_eq, if_pos rfl, Algebra.algebraMap_self, RingHom.id_apply] at h0
  rw [Pi.single_eq_of_ne hne.symm, Pi.algebraMap_apply, Matrix.algebraMap_matrix_apply,
    if_pos rfl, Algebra.algebraMap_self, RingHom.id_apply, Matrix.zero_apply] at h1
  exact one_ne_zero (h0.trans h1.symm)

/-- **No algebra homomorphism `H_n(q)/rad → K` is the descended Markov trace** (`n ≥ 2`
strands, convention D).  So `∫_A` is not the counit of any bialgebra or Hopf structure on
`A = H_n(q)/rad`: a bialgebra counit is an algebra homomorphism. -/
theorem no_algHom_eq_quotTrace {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    ¬ ∃ ε : TraceQuot (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)) →ₐ[K] K,
        ∀ a, ε a = quotTrace (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)) a := by
  rintro ⟨ε, hε⟩
  refine wtrace_not_multiplicative hq0 hq2 m fun x y => ?_
  have hx := hε (x : TraceQuot (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)))
  have hy := hε (y : TraceQuot (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)))
  have hxy := hε ((x * y : Hecke K q q⁻¹ (m + 1)) :
    TraceQuot (wtrace q hq0 hq2 (m + 1)) (wtrace_cyclic q hq0 hq2 (m + 1)))
  rw [quotTrace_mk] at hx hy hxy
  rw [← hx, ← hy, ← hxy, ← map_mul]
  rfl

end Hecke

/-! ## The single-level mass, as a definition -/

section Mass

/-- **Single-level categorical mass on `H_n(q)/rad`** (convention D): the absolute value of
the descended Ocneanu Markov trace.  A **definition**, not a derived identity. -/
noncomputable def singleLevelMass {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (a : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) : ℝ :=
  |quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) a|

/-- On a representative, the mass is `|wtrace x|`. -/
theorem singleLevelMass_mk {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    singleLevelMass hq0 hq2 n
        (x : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n))
      = |wtrace q hq0 hq2 n x| := rfl

/-- **The mass does not see the radical**: shifting a representative by a radical element
(an element supported on the three-row blocks) leaves `|wtrace|` unchanged. -/
theorem abs_wtrace_add_radical {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x r : Hecke ℝ q q⁻¹ n)
    (hr : r ∈ traceRadical (⇑(wtrace q hq0 hq2 n))) :
    |wtrace q hq0 hq2 n (x + r)| = |wtrace q hq0 hq2 n x| := by
  rw [map_add, traceRadical_apply_eq_zero _ hr, add_zero]

end Mass

end QOU.SchurWeyl.MarkovQuotientCounit
