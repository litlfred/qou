import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic


/-!
# Quantum dilogarithm stratifies by partition GB-depth

Formal claim: Φ_q(z_i) decomposes as a sum of depth-graded
Frobenius-dual coefficients φ_q^(k)(z_i) ∈ Z^(k)(A), and the
Frobenius pairing with T_w of NF-support depth k★(T_w) truncates to
the partial product Φ_q^[≤k★(T_w)](z_i).

The Lean here mirrors the Frobenius-paired truncation identity at the
level of finite sums over a graded R-module, with the depth-grading
and orthogonality packaged as a typeclass-style record.

-- Ref: [leitner2026] conj:quantum-dilogarithm-stratified
-- Ref: [leitner2026] prop:curvature-rank-gb-stratification
-- Ref: [leitner2026] prop:spectral-sequence-collapse
-/

namespace QOU.WedderburnMass

/-- A depth-graded R-module with Frobenius pairing: the centre Z(A) of
    a Hecke algebra, with GB-depth grading and Frobenius-orthogonality
    of strata at depths j ≠ k★(T_w) under the T_w-pairing. -/
-- Ref: [leitner2026] prop:curvature-rank-gb-stratification
structure DepthGradedFrobeniusModule (R : Type*) [CommRing R] where
  /-- The depth-k Frobenius-dual coefficient (a function of the
      exceptional divisor index i). -/
  phi_at_depth : ℕ → ℕ → R   -- (depth k) (divisor index i) → R-value
  /-- The pairing of phi_at_depth k i with T_w. -/
  pairing : ℕ → R   -- depth k → R-value of ⟨phi_at_depth k _, T_w⟩
  /-- The NF-support depth k★(T_w). -/
  k_star : ℕ
  /-- Frobenius-orthogonality: pairing vanishes for depths > k★(T_w). -/
  -- Ref: [leitner2026] prop:spectral-sequence-collapse §Frobenius duality
  vanish_above_kstar : ∀ k, k > k_star → pairing k = 0

/-- The truncated brane-tower Frobenius pairing:
    Σ_{k ≤ N} pairing k. -/
-- Ref: [leitner2026] conj:quantum-dilogarithm-stratified
def truncatedPairing {R : Type*} [CommRing R]
    (M : DepthGradedFrobeniusModule R) (N : ℕ) : R :=
  Finset.sum (Finset.range (N + 1)) M.pairing

/-- **Frobenius truncation theorem.** For any N ≥ k★(T_w), the
    truncated pairing equals the k★(T_w)-truncated pairing. This is
    the Lean-formalised corollary of `conj:quantum-dilogarithm-stratified`:
    replacing Φ_q(z_i) by its k★(T_w)-truncation in the Frobenius
    pairing with T_w gives the same result. -/
-- Ref: [leitner2026] conj:quantum-dilogarithm-stratified
theorem phi_q_frobenius_truncation {R : Type*} [CommRing R]
    (M : DepthGradedFrobeniusModule R)
    (N : ℕ) (h : N ≥ M.k_star) :
    truncatedPairing M N = truncatedPairing M M.k_star := by
  unfold truncatedPairing
  -- Split Finset.range (N + 1) at k_star + 1; the tail vanishes
  -- termwise by M.vanish_above_kstar.
  -- Ref: [leitner2026] prop:spectral-sequence-collapse §Frobenius duality
  have hsub : Finset.range (M.k_star + 1) ⊆ Finset.range (N + 1) := by
    intro j hj
    simp only [Finset.mem_range] at *
    omega
  rw [← Finset.sum_sdiff hsub]
  have htail : ∀ j ∈ Finset.range (N + 1) \ Finset.range (M.k_star + 1),
      M.pairing j = 0 := by
    intro j hj
    simp only [Finset.mem_sdiff, Finset.mem_range] at hj
    apply M.vanish_above_kstar
    omega
  rw [Finset.sum_eq_zero htail, zero_add]

/-- The partial product Φ_q^[≤N](z_i) corresponds to truncatedPairing
    M N. The key statement of the stratified proposition is that this
    partial product captures exactly the depth-≤N strata of the
    Frobenius-dual decomposition. -/
-- Ref: [leitner2026] conj:quantum-dilogarithm-stratified, Step 3
def partialProductPairing {R : Type*} [CommRing R]
    (M : DepthGradedFrobeniusModule R) (N : ℕ) : R :=
  truncatedPairing M N

/-- Depth-orthogonality at NF-support depth k★(T_w): partial products
    above k★(T_w) all give the same value (the analytic Φ_q evaluation
    truncates to the categorical k★ truncation under Frobenius
    pairing with T_w). -/
-- Ref: [leitner2026] conj:quantum-dilogarithm-stratified, Step 4
theorem partial_product_truncation {R : Type*} [CommRing R]
    (M : DepthGradedFrobeniusModule R)
    (N : ℕ) (h : N ≥ M.k_star) :
    partialProductPairing M N = partialProductPairing M M.k_star :=
  phi_q_frobenius_truncation M N h

/-- **Conjecture carrier** for `conj:quantum-dilogarithm-stratified`
    (draft for owner review, bean qou-prop3b).

    Given the analytic value `traceValue = tr_M(Φ_q(z_i) · T_w)` and the
    traces `partialTrace k = tr_M(Φ_q^[≤k](z_i) · T_w)` of the
    depth-truncated products, the open claim is that the depth strata
    of `M` are exactly the truncation increments, and that they sum to
    the analytic value. The structure `DepthGradedFrobeniusModule`
    alone carries only the vanishing above `k★`, which a zero pairing
    satisfies; this class ties the pairing to the actual traces, so a
    zero pairing is excluded whenever the trace is nonzero. -/
-- Ref: [leitner2026] conj:quantum-dilogarithm-stratified
class DilogStratified {R : Type*} [CommRing R]
    (M : DepthGradedFrobeniusModule R) (partialTrace : ℕ → R)
    (traceValue : R) : Prop where
  base : M.pairing 0 = partialTrace 0
  increment : ∀ k, M.pairing (k + 1) = partialTrace (k + 1) - partialTrace k
  sums : traceValue = truncatedPairing M M.k_star

/-- The truncated pairing telescopes to the partial trace. -/
theorem truncatedPairing_eq_partialTrace {R : Type*} [CommRing R]
    (M : DepthGradedFrobeniusModule R) (partialTrace : ℕ → R)
    (h0 : M.pairing 0 = partialTrace 0)
    (hs : ∀ k, M.pairing (k + 1) = partialTrace (k + 1) - partialTrace k) :
    ∀ N, truncatedPairing M N = partialTrace N := by
  intro N
  induction N with
  | zero => simp [truncatedPairing, h0]
  | succ n ih =>
    unfold truncatedPairing at *
    rw [Finset.sum_range_succ, ih, hs]; ring

/-- **Truncation consequence**, if the conjecture holds: the analytic
    trace equals the trace of the `k★(T_w)`-truncated product. -/
theorem DilogStratified.trace_eq_truncated {R : Type*} [CommRing R]
    (M : DepthGradedFrobeniusModule R) (partialTrace : ℕ → R)
    (traceValue : R) [h : DilogStratified M partialTrace traceValue] :
    traceValue = partialTrace M.k_star := by
  rw [h.sums]
  exact truncatedPairing_eq_partialTrace M partialTrace h.base h.increment _

end QOU.WedderburnMass
