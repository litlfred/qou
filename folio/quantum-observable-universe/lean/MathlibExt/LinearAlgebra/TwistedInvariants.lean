/-
Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license.
-/
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.Trace

/-!
# The rank of twisted invariant functions

Let `σ` be an injective map of a finite set `D`, and `a` a family of units of a principal ideal
domain `R`. The functions `f : D → R` with `f (σ e) = a e * f e` form a submodule
`Submodule.twistedInvariants σ a`. If the units multiply to `1` along each cycle of `σ`, its rank is
the number of cycles. `Submodule.mul_finrank_twistedInvariants` states this without cycles: if the
weights `p` add up to `w` along each cycle, then `w` times the rank is the sum of all weights.

The proof takes the trace of the weighted sum along the cycles.
-/

set_option autoImplicit false

open Module

variable {D R : Type*} [CommRing R]

/-- If `P` maps into `S` and is multiplication by `k` on `S`, then its trace is `k` times the rank
of `S`. -/
theorem LinearMap.mul_finrank_eq_sum [IsDomain R] [IsPrincipalIdealRing R] [Fintype D]
    [DecidableEq D] (k : R) (P : (D → R) →ₗ[R] (D → R)) (S : Submodule R (D → R))
    (h1 : ∀ f, P f ∈ S) (h2 : ∀ f ∈ S, P f = k • f) :
    k * finrank R S = ∑ e, P (Pi.single e 1) e := by
  have h := LinearMap.trace_comp_comm' (P.codRestrict S h1) S.subtype
  have e : P.codRestrict S h1 ∘ₗ S.subtype = k • (LinearMap.id : S →ₗ[R] S) := by
    ext f : 1
    exact Subtype.ext (h2 f f.2)
  rw [e, map_smul, LinearMap.trace_id, smul_eq_mul, LinearMap.subtype_comp_codRestrict] at h
  rw [← h, LinearMap.trace_eq_matrix_trace R (Pi.basisFun R D)]
  change ∑ e, LinearMap.toMatrix (Pi.basisFun R D) (Pi.basisFun R D) P e e = _
  simp only [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

namespace Submodule

/-- The functions that change by the units `a` under the map `σ`. -/
def twistedInvariants (σ : D → D) (a : D → Rˣ) : Submodule R (D → R) where
  carrier := {f | ∀ e, f (σ e) = a e * f e}
  add_mem' {f g} hf hg e := by
    simp only [Set.mem_setOf_eq] at hf hg
    simp only [Pi.add_apply, hf e, hg e, mul_add]
  zero_mem' e := by simp
  smul_mem' r f hf e := by
    simp only [Set.mem_setOf_eq] at hf
    simp only [Pi.smul_apply, smul_eq_mul, hf e]
    ring

theorem mem_twistedInvariants {σ : D → D} {a : D → Rˣ} {f : D → R} :
    f ∈ twistedInvariants σ a ↔ ∀ e, f (σ e) = a e * f e := Iff.rfl

/-- **The rank of the twisted invariants**, for weights that add up to `w` along every cycle. -/
theorem mul_finrank_twistedInvariants [IsDomain R] [IsPrincipalIdealRing R] [Fintype D]
    [DecidableEq D] {σ : D → D} (hσ : Function.Injective σ) {a : D → Rˣ}
    (ha : ∀ e, ∏ i ∈ Finset.range (Function.minimalPeriod σ e), a (σ^[i] e) = 1) {p : D → R}
    {w : R} (hp : ∀ e, ∑ i ∈ Finset.range (Function.minimalPeriod σ e), p (σ^[i] e) = w) :
    w * finrank R (twistedInvariants σ a) = ∑ e, p e := by
  let P : (D → R) →ₗ[R] (D → R) := LinearMap.pi fun e =>
    ∑ j ∈ Finset.range (Function.minimalPeriod σ e),
      (p (σ^[j] e) * ((∏ i ∈ Finset.range j, a (σ^[i] e))⁻¹ : Rˣ)) • LinearMap.proj (σ^[j] e)
  have hP : ∀ f e, P f e = ∑ j ∈ Finset.range (Function.minimalPeriod σ e),
      p (σ^[j] e) * ((∏ i ∈ Finset.range j, a (σ^[i] e))⁻¹ : Rˣ) * f (σ^[j] e) := fun f e => by
    simp [P, LinearMap.sum_apply]
  have hpos : ∀ e, 0 < Function.minimalPeriod σ e := fun e =>
    Function.minimalPeriod_pos_of_mem_periodicPts (hσ.mem_periodicPts e)
  rw [LinearMap.mul_finrank_eq_sum w P (twistedInvariants σ a) (fun f e => ?_) fun f hf => ?_]
  · refine Finset.sum_congr rfl fun e _ => ?_
    rw [hP, Finset.sum_eq_single 0]
    · simp
    · intro j hj h0
      have : σ^[j] e ≠ e := fun h' =>
        Function.not_isPeriodicPt_of_pos_of_lt_minimalPeriod h0 (Finset.mem_range.1 hj) h'
      rw [Pi.single_eq_of_ne this, mul_zero]
    · intro h'
      exact absurd (Finset.mem_range.2 (hpos e)) h'
  · have hN : Function.minimalPeriod σ (σ e) = Function.minimalPeriod σ e :=
      Function.minimalPeriod_apply (hσ.mem_periodicPts e)
    rw [← Units.inv_mul_eq_iff_eq_mul, hP, hP, hN, Finset.mul_sum]
    have s := Finset.sum_range_succ' (fun j => p (σ^[j] e) *
      ((∏ i ∈ Finset.range j, a (σ^[i] e))⁻¹ : Rˣ) * f (σ^[j] e)) (Function.minimalPeriod σ e)
    rw [Finset.sum_range_succ, ha, Function.iterate_minimalPeriod] at s
    simp only [Function.iterate_zero, id, Finset.range_zero, Finset.prod_empty] at s
    rw [add_right_cancel s]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.prod_range_succ', Function.iterate_succ_apply, mul_inv, Units.val_mul]
    simp only [Function.iterate_succ_apply, Function.iterate_zero, id]
    ring
  · ext e
    have hj : ∀ j, f (σ^[j] e) = (∏ i ∈ Finset.range j, a (σ^[i] e) : Rˣ) * f e := by
      intro j
      induction j with
      | zero => simp
      | succ j ih =>
        rw [Function.iterate_succ_apply', hf, ih, Finset.prod_range_succ, Units.val_mul]
        ring
    rw [hP, Pi.smul_apply, smul_eq_mul, ← hp e, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hj, mul_assoc, Units.inv_mul_cancel_left]

end Submodule
