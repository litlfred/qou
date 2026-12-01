import QOU.MassTheory.MTower.SuqStates
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp

/-!
# F12m: where the states on the K₀-valued mass come from (upstream, categorical)

Owner, 2026-12-01: "push this viewpoint as far as poisisble (up and downstream ... catefgridcal),...
Scalar masses become states on that ring: "which trace" turns into "which state", each forced by a
named structural axiom: lean prove all assertions". Classification of all traces is F12n; this file
derives each state used from a structure of `def:quantum-universe` / `def:quantum-observable-universe`.

## 1. Fibre functor ⇒ a multiplicative state (`fibre_state_forced`)
The transcription functor τ of a quantum universe is R-linear, faithful and MONOIDAL (item 3 of
`def:quantum-universe`). Rank of a free module is additive on ⊕ and multiplicative on ⊗, so
`d_k = rank τ(V_k)` satisfies `d₀ = 1` and the Clebsch–Gordan recursion. We take those two facts as
the hypotheses (the categorical input) and conclude `d_k = [k+1]_{d₁}` by
`SuqStates.multiplicative_state_forced`; `d₁ = 2` gives `k + 1` (`fibre_state_two`).

## 2. Every δ is realised (`chebyshev_multiplicative`, `multiplicative_states_iff`)
For every δ the Chebyshev sequence is a multiplicative state. So multiplicative states are in
bijection with the value δ = φ[V₁]: nothing in the K₀ product fixes δ.

## 3. What the volume constraint (axiom 5) pins at the level of states
`V₁ ⊗ V₁ = V₂ ⊕ Λ²V₁` with `Λ²V₁ ≅ 𝟙`. For EVERY δ the multiplicative state gives the complement of
`V₂` in `V₁ ⊗ V₁` the value `δ² − [3]_δ = 1` (`volume_summand_one`). So the categorical
statement `Λ²V ≅ 𝟙` holds for every δ and does not by itself fix `δ = 2`. The step
`exteriorSquareDim N = 1 ⇒ N = 2` of `VolumeConstraintForcesFibreTwo.lean` needs the fibre functor to
send the q-exterior square to the CLASSICAL `Λ²(τ V)` (rank `N(N−1)/2`), which is the bridge that
file's caveat records as unavailable. We record (`classical_exterior_pins_two`) that WITH that bridge
the rank is 2, and (`volume_summand_one`) that WITHOUT it every δ passes.

## 4. Pivotal structure ⇒ quantum dimension (`pivotal_trace_V1`)
On the fundamental `ℂ²` the pivotal element is `K = diag(q, q⁻¹)`; the pivotal (categorical) trace of
`id_{V₁}` is `tr K = q + q⁻¹ = δ`, and with §1 the state is the quantum dimension (`qdim_bridge`). The
other pivotal structure `−K` (the ℤ/2 torsor; classification is F12n) gives `δ = −(q + q⁻¹)`.
At `q = 1`, `tr K = 2`, the classical dimension (`pivotal_trace_V1_at_one`).

## 5. Frobenius structure ⇒ symmetrising trace? Only with a normalisation (`frobenius_gram_det`)
On `H₂ = span{1, T}` with `T² = (q − q⁻¹)T + 1`, a unital trace `t(T) = z` has Gram determinant
`1 + (q − q⁻¹)z − z²` in the basis `{1, T}`. The symmetric (left = right) and non-degenerate axioms
of a symmetric Frobenius form therefore admit a one-parameter family: `z = 0` (τ₀, det 1) AND
`z = z_D` (det `21/25` at `q = 2`, `frobenius_axioms_admit_zD`). What picks τ₀ is the additional
normalisation `t(T_w) = δ_{w,1}`, i.e. that `{T_w}` and `{T_{w⁻¹}}` be dual bases
(`SuqStates.frobenius_h2_iff`). That normalisation is a CHOICE relative to the axioms of
`def:quantum-universe`; it is the Molien ruling (owner, 2026-09-05; extended to the slot 2026-12-01).

No `sorry`, no axiom.
-/

namespace QOU.MTower.SuqStatesUpstream

open QOU.MTower.SuqStates Matrix

/-- §2: for every δ, the Chebyshev sequence satisfies the Clebsch–Gordan recursion. -/
theorem chebyshev_multiplicative {R : Type*} [CommRing R] (δ : R) :
    qi δ (0 + 1) = 1 ∧ ∀ k, qi δ (1 + 1) * qi δ (k + 1 + 1) = qi δ (k + 2 + 1) + qi δ (k + 1) := by
  refine ⟨by simp [qi], fun k => ?_⟩
  have h2 : qi δ (1 + 1) = δ := by simp [qi]
  rw [h2, show qi δ (k + 2 + 1) = δ * qi δ (k + 2) - qi δ (k + 1) from rfl]
  ring

/-- §1–2: a sequence with `φ 0 = 1` is a multiplicative state iff it is the Chebyshev sequence at
`δ = φ 1`. -/
theorem multiplicative_states_iff {R : Type*} [CommRing R] (φ : ℕ → R) :
    (φ 0 = 1 ∧ ∀ k, φ 1 * φ (k + 1) = φ (k + 2) + φ k) ↔ ∀ k, φ k = qi (φ 1) (k + 1) := by
  constructor
  · rintro ⟨h0, hCG⟩; exact multiplicative_state_forced φ h0 hCG
  · intro h
    have h1 : φ 1 = qi (φ 1) (1 + 1) := h 1
    refine ⟨by rw [h 0]; simp [qi], fun k => ?_⟩
    rw [h (k + 1), h (k + 2), h k]
    have := (chebyshev_multiplicative (φ 1)).2 k
    rw [show qi (φ 1) (1 + 1) = φ 1 by simp [qi]] at this
    simpa [add_assoc] using this

/-- §1: ranks of a monoidal fibre functor (`d 0 = 1`, Clebsch–Gordan) are Chebyshev in `d 1`. -/
theorem fibre_state_forced (d : ℕ → ℤ) (h0 : d 0 = 1)
    (hCG : ∀ k, d 1 * d (k + 1) = d (k + 2) + d k) : ∀ k, d k = qi (d 1) (k + 1) :=
  multiplicative_state_forced d h0 hCG

/-- §1: fibre rank 2 on `V₁` gives the classical dimension `k + 1`. -/
theorem fibre_state_two (d : ℕ → ℤ) (h0 : d 0 = 1)
    (hCG : ∀ k, d 1 * d (k + 1) = d (k + 2) + d k) (h1 : d 1 = 2) : ∀ k, d k = k + 1 := by
  intro k
  rw [fibre_state_forced d h0 hCG k, h1, classical_dim]
  push_cast; ring

/-- §3: for every δ the complement of `V₂` in `V₁ ⊗ V₁` has state value 1, so `Λ²V ≅ 𝟙` holds at the
level of states for every δ. -/
theorem volume_summand_one {R : Type*} [CommRing R] (δ : R) :
    qi δ 2 * qi δ 2 - qi δ 3 = 1 := by
  simp [qi]

/-- §3: with the classical exterior square (`rank Λ²(ℂᴺ) = N choose 2`), rank 1 forces `N = 2`. -/
theorem classical_exterior_pins_two (N : ℕ) (h : N.choose 2 = 1) : N = 2 := by
  rcases N with _ | _ | _ | N
  · simp at h
  · simp at h
  · rfl
  · exfalso
    have hc : (N + 3).choose 2 = (N + 3) * (N + 2) / 2 := Nat.choose_two_right (N + 3)
    have h6 : 6 ≤ (N + 3) * (N + 2) := by nlinarith
    have hge : 3 ≤ (N + 3) * (N + 2) / 2 := (Nat.le_div_iff_mul_le (by norm_num)).2 (by omega)
    have h' : (N + 3).choose 2 = 1 := h
    omega

/-- **`conj:transcription-fibre-rank-two`** (named open premise; owner card 2026-12-01
"Named open premise (Rec.)"). For the ranks `d k = rank τ(V_k)` of the transcription functor, the
rank on the fundamental object is 2. The class carries only this hypothesis; the classical
dimension is derived from it below. No instance is given: the premise is open. -/
class TranscriptionFibreRankTwo (d : ℕ → ℤ) : Prop where
  rank_fundamental : d 1 = 2

/-- Conditional on the premise: the ranks of a monoidal fibre functor are the classical dimensions. -/
theorem classical_dim_of_fibreRankTwo (d : ℕ → ℤ) [h : TranscriptionFibreRankTwo d]
    (h0 : d 0 = 1) (hCG : ∀ k, d 1 * d (k + 1) = d (k + 2) + d k) : ∀ k, d k = k + 1 :=
  fibre_state_two d h0 hCG h.rank_fundamental

/-- The premise is not vacuous and not implied by the multiplicative-state axioms: the Chebyshev
sequence at `δ = 3` is a multiplicative state (`chebyshev_multiplicative`) whose rank on `V₁` is 3. -/
theorem fibreRankTwo_not_forced : qi (3 : ℤ) (1 + 1) ≠ 2 := by
  simp [qi]

/-- §4: the pivotal element on the fundamental two-dimensional module. -/
def pivotalK {K : Type*} [Field K] (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, q⁻¹]

theorem pivotal_trace_V1 {K : Type*} [Field K] (q : K) : trace (pivotalK q) = q + q⁻¹ := by
  simp [pivotalK, trace, Fin.sum_univ_two]

theorem pivotal_trace_V1_neg {K : Type*} [Field K] (q : K) :
    trace (-pivotalK q) = -(q + q⁻¹) := by
  rw [trace_neg, pivotal_trace_V1]

theorem pivotal_trace_V1_at_one {K : Type*} [Field K] : trace (pivotalK (1 : K)) = 2 := by
  rw [pivotal_trace_V1]; norm_num

/-- §5: Gram determinant of a unital trace `t(T) = z` on `H₂` in the basis `{1, T}`,
using `t(T²) = t((q − q⁻¹)T + 1) = (q − q⁻¹)z + 1`. -/
def gramDetH2 {K : Type*} [Field K] (q z : K) : K := 1 * ((q - q⁻¹) * z + 1) - z * z

theorem frobenius_gram_det_tau0 {K : Type*} [Field K] (q : K) : gramDetH2 q 0 = 1 := by
  simp [gramDetH2]

/-- §5: the symmetric Frobenius axioms (symmetry is automatic on the commutative `H₂`;
non-degeneracy) also admit the convention-D trace `z_D = q³/(q²+1)`: at `q = 2`, det = 21/25. -/
theorem frobenius_axioms_admit_zD :
    gramDetH2 (2 : ℚ) ((2 : ℚ) ^ 3 / ((2 : ℚ) ^ 2 + 1)) = 21 / 25 := by
  norm_num [gramDetH2]

end QOU.MTower.SuqStatesUpstream
