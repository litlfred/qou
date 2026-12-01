import QOU.MassTheory.MTower.SuqStates
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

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

## 3. What the volume constraint (axiom 5) pins at the level of states (rank two itself: §3a)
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

/-! ### `prop:transcription-fibre-rank-two`: unitarity forces rank two (ported from F20, PR #10667)

Owner ruling 2026-12-01 (relayed by the M_tower lead): rank τ(V₁) = 2 is DERIVED from unitarity
plus Bichon–De Rijdt–Vaes. By BDV (Comm. Math. Phys. 262 (2006), arXiv math/0502018) the unitary
fibre functors on Rep SU_q(2) are the A_o(F₁) with F₁F̄₁ = c·1, c < 0 for q > 0, and
Tr(F₁*F₁) = q + q⁻¹. The eigenvalues of F₁*F₁ are positive with product |det F₁|² = 1, so
n ≤ q + q⁻¹ (`n_le_sum_of_prod_one`), and c < 0 with c^n = |det F₁|² > 0 forces n even
(`even_of_neg_pow_pos`). With 2 ≤ n, [2]_q < 4 forces n = 2 (`unitary_rank_two`); q₀ qualifies
(`q0_qtwo_lt_four`). The BDV classification itself is cited, not formalised. -/

/-- AM–GM in the form needed: positive reals with product 1 sum to at least their number. -/
theorem n_le_sum_of_prod_one {n : ℕ} (x : Fin n → ℝ) (hx : ∀ i, 0 < x i)
    (hp : ∏ i, x i = 1) : (n : ℝ) ≤ ∑ i, x i := by
  have hlog : ∑ i, Real.log (x i) = 0 := by
    rw [← Real.log_prod Finset.univ x (fun i _ => (hx i).ne'), hp, Real.log_one]
  have : ∑ i, Real.log (x i) ≤ ∑ i, (x i - 1) :=
    Finset.sum_le_sum fun i _ => Real.log_le_sub_one_of_pos (hx i)
  rw [hlog, Finset.sum_sub_distrib] at this
  simpa using this

/-- `c < 0` and `c^n > 0` (`c^n = |det F|²`) force `n` even. -/
theorem even_of_neg_pow_pos {c : ℝ} (hc : c < 0) {n : ℕ} (h : 0 < c ^ n) : Even n := by
  rcases Nat.even_or_odd n with he | ho
  · exact he
  · exact absurd h (not_lt.2 (Odd.pow_nonpos ho hc.le))

/-- **Unitarity forces rank 2 whenever `[2]_q < 4`.** -/
theorem unitary_rank_two (n : ℕ) (q : ℝ) (h2 : 2 ≤ n) (he : Even n)
    (hle : (n : ℝ) ≤ q + q⁻¹) (h4 : q + q⁻¹ < 4) : n = 2 := by
  have : (n : ℝ) < 4 := lt_of_le_of_lt hle h4
  have hn : n < 4 := by exact_mod_cast this
  obtain ⟨k, rfl⟩ := he
  omega

theorem q0_qtwo_lt_four : (110998 / 100000 : ℝ) + (110998 / 100000 : ℝ)⁻¹ < 4 := by norm_num

/-- With rank two derived, the ranks of the fibre functor are the classical dimensions. -/
theorem classical_dim_of_unitary (d : ℕ → ℤ) (q : ℝ) (h0 : d 0 = 1)
    (hCG : ∀ k, d 1 * d (k + 1) = d (k + 2) + d k)
    (h2 : 2 ≤ (d 1).toNat) (he : Even (d 1).toNat) (hle : ((d 1).toNat : ℝ) ≤ q + q⁻¹)
    (h4 : q + q⁻¹ < 4) (hpos : 0 ≤ d 1) : ∀ k, d k = k + 1 := by
  have hn := unitary_rank_two _ q h2 he hle h4
  have h1 : d 1 = 2 := by omega
  exact fibre_state_two d h0 hCG h1

/-- The rank is not forced by the multiplicative-state axioms alone: the Chebyshev state at
`δ = 3` satisfies them (`chebyshev_multiplicative`) with rank 3 on `V₁`. -/
theorem rank_two_not_from_states_alone : qi (3 : ℤ) (1 + 1) ≠ 2 := by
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
