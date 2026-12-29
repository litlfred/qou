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

This file adds the missing third step, in two parts.  The exclusion is proved over any
nontrivial commutative ring with `q * qi = 1` and `GenericUnits q` (`wtraceOf`), from the Markov
property and the quadratic relation on the last generator alone; its field forms
`wtrace_not_multiplicative` and `no_algHom_eq_quotTrace` sit beside their importer in
`CategoricalMassMarkovStatement`.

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

`singleLevelMass` is the descended trace on `H_n/rad`.  It is a **definition**, with values in the
field: no absolute value is taken.  Up to the factor `[2]^n` it is the mass of the cycle that names
the operator of the braid (`BraidKnotOctonion.BraidMassTrace.mass_eq_markov`).  The lemmas below say
that it agrees with `wtrace` on representatives and does not see the radical.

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

/-- **No algebra homomorphism out of the quotient is the descended trace**, for any cyclic
linear form `τ` that is not multiplicative.  A bialgebra counit is an algebra homomorphism, and
`quotTrace` on representatives is `τ`, so such an `ε` would make `τ` multiplicative. -/
theorem no_algHom_eq_quotTrace_of_not_multiplicative {R : Type*} [CommRing R] {A : Type*}
    [Ring A] [Algebra R A] (tau : A →ₗ[R] R) (hcyc : ∀ x y : A, tau (x * y) = tau (y * x))
    (hnm : ¬ ∀ x y : A, tau (x * y) = tau x * tau y) :
    ¬ ∃ ε : TraceQuot tau hcyc →ₐ[R] R, ∀ a, ε a = quotTrace tau hcyc a := by
  rintro ⟨ε, hε⟩
  refine hnm fun x y => ?_
  have hx := hε (x : TraceQuot tau hcyc)
  have hy := hε (y : TraceQuot tau hcyc)
  have hxy := hε ((x * y : A) : TraceQuot tau hcyc)
  rw [quotTrace_mk] at hx hy hxy
  rw [← hx, ← hy, ← hxy, ← map_mul]
  rfl

/-! ## At the Ocneanu trace on `H_n(q)`, convention D -/

/-- The two distinct at-most-two-row partitions `(m+2)` and `(m+1,1)` of `m+2`. -/
theorem ofSecondRow_zero_ne_one (m : ℕ) :
    ofSecondRow (m + 1) 0 (by omega) ≠ ofSecondRow (m + 1) 1 (by omega) := by
  intro h
  have := congrArg (fun l : TwoRowIdx (m + 1) => (partitionShape l.1).rowLen 1) h
  simp only [secondRow_ofSecondRow] at this
  exact zero_ne_one this

section Hecke

variable {K : Type*} [CommRing K] [Nontrivial K]

/-- **The Ocneanu Markov trace at convention D is not multiplicative** on `H_{m+2}(q)`, over
any nontrivial commutative ring, for `q * qi = 1` with `GenericUnits q`.

On the last generator `σ`, the Markov property and `τ(1) = 1` give `τ(σ) = z` with
`z = q³/(q²+1)`, and the quadratic relation gives `τ(σ²) = (q − qi)·z + 1`.  If `τ` were
multiplicative then `(z − q)(z + qi) = z² − (q − qi)z − 1 = 0`.  But `z − q = −q/(q²+1)` is a
unit, and `q(q²+1)(z + qi) = q⁴ + q² + 1` is a unit because `(q² − 1)(q⁴ + q² + 1) = q⁶ − 1`.
A product of units is not zero in a nontrivial ring. -/
theorem wtraceOf_not_multiplicative {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) :
    ¬ ∀ x y : Hecke K q qi (m + 1),
        wtraceOf q qi hqi hq2 (m + 1) (x * y)
          = wtraceOf q qi hqi hq2 (m + 1) x * wtraceOf q qi hqi hq2 (m + 1) y := by
  intro hmul
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i) := by
    intro i hi
    have h := hq2.isUnit (m := ((2 * i : ℕ) : ℤ)) (by omega)
    rwa [GenericParameter.rzpow_natCast, pow_mul] at h
  have hq21 : IsUnit (q ^ 2 + 1) := by
    have h := hgen 2 (by norm_num)
    have he : 1 - (q ^ 2) ^ 2 = (q ^ 2 + 1) * (1 - q ^ 2) := by ring
    rw [he] at h
    exact isUnit_of_mul_isUnit_left h
  have h6 : IsUnit (q ^ 4 + q ^ 2 + 1) := by
    have h := hgen 3 (by norm_num)
    have he : 1 - (q ^ 2) ^ 3 = (q ^ 4 + q ^ 2 + 1) * (1 - q ^ 2) := by ring
    rw [he] at h
    exact isUnit_of_mul_isUnit_left h
  set z := q ^ 3 * Ring.inverse (q ^ 2 + 1) with hz
  set σ := Hecke.σ K q qi (m + 1) (Fin.last m)
  have hone : wtraceOf q qi hqi hq2 m 1 = 1 := wtraceOf_one q qi hqi hq2 hq21 hgen m
  have hσ : wtraceOf q qi hqi hq2 (m + 1) σ = z := by
    have h := wtraceOf_markov q qi hqi hq2 hq21 hgen m 1
    rw [map_one, one_mul, hone, mul_one] at h
    exact h
  have h1 : wtraceOf q qi hqi hq2 (m + 1) 1 = 1 := wtraceOf_one q qi hqi hq2 hq21 hgen (m + 1)
  have hsq : wtraceOf q qi hqi hq2 (m + 1) (σ * σ) = (q - qi) * z + 1 := by
    rw [Hecke.σ_quadratic_qou K q qi (m + 1) hqi, map_add, map_smul, hσ, h1, smul_eq_mul]
  have hzz : z * z = (q - qi) * z + 1 := by rw [← hsq, hmul, hσ]
  have e1 := Ring.mul_inverse_cancel _ hq21
  have hzq : z - q = -(q * Ring.inverse (q ^ 2 + 1)) := by
    rw [hz]; linear_combination q * e1
  have hu1 : IsUnit (z - q) := by
    rw [hzq]
    exact (hq.mul hq21.ringInverse).neg
  have hzqi : (z + qi) * (q * (q ^ 2 + 1)) = q ^ 4 + q ^ 2 + 1 := by
    rw [hz]; linear_combination q ^ 4 * e1 + (q ^ 2 + 1) * hqi
  have hu2 : IsUnit (z + qi) := by
    have h := h6
    rw [← hzqi] at h
    exact isUnit_of_mul_isUnit_left h
  have hzero : (z - q) * (z + qi) = 0 := by
    linear_combination hzz - hqi
  exact not_isUnit_zero (hzero ▸ hu1.mul hu2)

/-- **No algebra homomorphism `H_n(q)/rad → K` is the descended Markov trace** (`n ≥ 2`
strands, convention D), over any nontrivial commutative ring with `GenericUnits q`.  So `∫_A`
is not the counit of any bialgebra or Hopf structure on `A = H_n(q)/rad`: a bialgebra counit
is an algebra homomorphism. -/
theorem no_algHom_eq_quotTraceOf {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) :
    ¬ ∃ ε : TraceQuot (wtraceOf q qi hqi hq2 (m + 1)) (wtraceOf_cyclic q qi hqi hq2 (m + 1))
        →ₐ[K] K,
        ∀ a, ε a = quotTrace (wtraceOf q qi hqi hq2 (m + 1))
          (wtraceOf_cyclic q qi hqi hq2 (m + 1)) a :=
  no_algHom_eq_quotTrace_of_not_multiplicative _ _ (wtraceOf_not_multiplicative hqi hq2 m)

end Hecke

/-! ## The single-level mass, as a definition -/

section Mass

/-- **Single-level categorical mass on `H_n(q)/rad`** (convention D), over any commutative ring
with `q * qi = 1` and `GenericUnits q`: the descended Ocneanu Markov trace, an element of the
ring. -/
noncomputable def singleLevelMassOf {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (a : TraceQuot (wtraceOf q qi hqi hq2 n) (wtraceOf_cyclic q qi hqi hq2 n)) : K :=
  quotTrace (wtraceOf q qi hqi hq2 n) (wtraceOf_cyclic q qi hqi hq2 n) a

/-- On a representative, the mass is `wtraceOf x`. -/
theorem singleLevelMassOf_mk {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (x : Hecke K q qi n) :
    singleLevelMassOf hqi hq2 n
        (x : TraceQuot (wtraceOf q qi hqi hq2 n) (wtraceOf_cyclic q qi hqi hq2 n))
      = wtraceOf q qi hqi hq2 n x := rfl

/-- **The real case of `singleLevelMassOf`**: the descended Ocneanu Markov
trace, an element of the field. -/
noncomputable def singleLevelMass {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (a : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)) : ℝ :=
  quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) a

/-- On a representative, the mass is `wtrace x`. -/
theorem singleLevelMass_mk {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    singleLevelMass hq0 hq2 n
        (x : TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n))
      = wtrace q hq0 hq2 n x := rfl

/-- **The mass does not see the radical**: shifting a representative by a radical element
(an element supported on the three-row blocks) leaves `wtrace` unchanged. -/
theorem wtrace_add_radical {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x r : Hecke ℝ q q⁻¹ n)
    (hr : r ∈ traceRadical (⇑(wtrace q hq0 hq2 n))) :
    wtrace q hq0 hq2 n (x + r) = wtrace q hq0 hq2 n x := by
  rw [map_add, traceRadical_apply_eq_zero _ hr, add_zero]

end Mass

end QOU.SchurWeyl.MarkovQuotientCounit
