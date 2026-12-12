import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic
import QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm

/-!
# The weak-vertex form factor under the two-term Lagrangian trace (bean `qou-99qc`)

Owner ruling 2026-11-21: the two-term Lagrangian trace covers the β-decay half-life rate. The rate
`Γ_β` of `prf:hadron-half-life` carries the weak-vertex form factor `𝒲(q)`, which was the
one-term (convention-D Markov) trace of the `T(3,5)` braid `(σ₀σ₁)⁵ ∈ H₃(q)`. This file states
the two-term version and derives it.

**The two-term trace** (`QOU.QBeta.BetaRoutesTwoTerm`, audit
`docs/audits/2026-11-21-beta-routes-two-term-rerun.md`) of an element `X` on `N` strands is
`t₁(X) + c_em · t₂(X)`, with

    t₁(X) = Σ_m q^m Tr_{W_m}(ρ(X)) / [2]_q^N,
    t₂(X) = Σ_m q^m Tr_{W_m}(E(Q)^conn ρ(X)) / [2]_q^N,

`W_m` the weight spaces of `V^{⊗N}` (`m = #u − #d`, `V = span(u, d)`), `ρ` the Jimbo
representation, `Q = Σ_{i<j} Q_i Q_j` the all-pairs charge insertion (diagonal), `E` its
expectation onto the commutant of `H_N(q)` on `W_m`, and `E(Q)^conn = E(Q) − (Tr Q / dim W_m)·1`.

**What is derived here, for `N = 3`.**
* `W_{±3}` are one-dimensional, so the connected part vanishes there.
* `W_{±1}` are three-dimensional. `ρ(σ₀)`, `ρ(σ₁)` are the matrices `A`, `B` below (on `W_{−1}`
  their roles swap). The trivial isotypic idempotent is the rank-one `P₃ = v vᵀ / (q⁴ + q² + 1)`,
  `v = (1, q, q²)`, the common `q`-eigenvector of both generators (`A_mul_P3`, `P3_mul_A`, …,
  `P3_idem`); its complement `1 − P₃` is the `(2,1)` idempotent.
* For **any** diagonal charge insertion `Q` on such a block, the connected expectation is
  `E(Q)^conn = κ(Q)·((3/2)P₃ − (1/2)·1)` with `κ(Q) = Σ_b Q_b (d_b − 1/3)`,
  `d = (1, q², q⁴)/(q⁴ + q² + 1)` (`Econn_eq`, `kappa_eq`).
* Against the vertex, `Tr(E(Q)^conn (σ₀σ₁)⁵) = κ(Q)·(2q¹⁰ + 1)/2` on both blocks
  (`trace_Econn_AB_pow_five`, `trace_Econn_BA_pow_five`), because `Tr(P₃ (σ₀σ₁)⁵) = q¹⁰` and
  `Tr((σ₀σ₁)⁵) = q¹⁰ − 1` on `W_{±1}`.
* So `t₂ = (q κ₊ + q⁻¹ κ₋)(2q¹⁰ + 1) / (2 [2]_q³)` (`tTwo_eq`), and the one-term part is the
  closed form already proved, `t₁ = 𝒲(q) = q²(q¹² + q⁸ − 1)/(q² + 1)²` (`tOne_eq_weakVertexTrace`).

**Consequences.**
* **One charge type on the three vertex strands ⇒ two-term = one-term** for every `c_em`
  (`twoTerm_eq_of_uniform`), because `κ` vanishes on a constant insertion (`kappa_const`). This
  is the `N = 3`, `T(3,5)` instance of `BetaRoutesTwoTerm.pairSum_eq_of_total_eq`.
* **Mixed charges ⇒ a non-zero correction, and it depends on which strand carries which charge.**
  `tTwo_lepton_first` gives the lepton-on-strand-0 colouring:
  `t₂ = −2q²(q² − 1)(2q¹⁰ + 1) / (9(q² + 1)³)`, which vanishes at `q = 1`.

**What is NOT derived and enters only as hypotheses or a labelled example.**
* The charges on the three vertex strands. No ruling assigns quark or lepton colour to the
  strands of `(σ₀σ₁)⁵`; the lepton charges `(ν, e⁻) = (0, −1)` are the "C-lep" convention of the
  audit. So `κ₊`, `κ₋` are arguments, and the lepton-first colouring is an example, not a choice.
* The coefficient `c_em`. It is an argument; no value is selected.
* The covariance group. This file uses the `H_N`-covariant projection. Under the colour-block
  projection the connected part is `0` for every word (`BetaRoutesTwoTerm.pairSum_union`), so
  `𝒲` is unchanged there. Which projection defines "two-term" with lepton strands is an open owner
  decision (audit §4).

No numerical value enters.
-/

namespace QOU.QBeta.WeakVertexTwoTerm

open Matrix
open QOU.Braiding.WeakVertexT35 (weakVertexTraceR)

variable {R : Type*} [CommRing R]

/-! ## 1. The three-dimensional weight space -/

/-- `ρ(σ₀)` on `W_{+1} = span(uud, udu, duu)` (and `ρ(σ₁)` on `W_{−1}`), Jimbo `Ř`. -/
noncomputable def A (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![q, 0, 0; 0, 0, 1; 0, 1, q - Ring.inverse q]

/-- `ρ(σ₁)` on `W_{+1}` (and `ρ(σ₀)` on `W_{−1}`). -/
noncomputable def B (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, 1, 0; 1, q - Ring.inverse q, 0; 0, 0, q]

/-- `1 + q² + q⁴ = vᵀv` for `v = (1, q, q²)`. -/
def nrm (q : R) : R := 1 + q ^ 2 + q ^ 4

/-- `v vᵀ` for `v = (1, q, q²)`. -/
def vvT (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1, q, q ^ 2; q, q ^ 2, q ^ 3; q ^ 2, q ^ 3, q ^ 4]

/-- The trivial-isotypic idempotent `P₃ = v vᵀ (q⁴ + q² + 1)⁻¹`, `v = (1, q, q²)`. -/
noncomputable def P3 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  Ring.inverse (nrm q) • vvT q

theorem vvT_mul_vvT (q : R) : vvT q * vvT q = nrm q • vvT q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [vvT, nrm, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem A_mul_vvT (q : R) (hq : IsUnit q) : A q * vvT q = q • vvT q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [A, vvT, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals first
    | ring1
    | linear_combination (-1) * e | linear_combination (-q) * e
    | linear_combination (-q ^ 2) * e | linear_combination (-q ^ 3) * e
    | linear_combination e | linear_combination q * e
    | linear_combination q ^ 2 * e | linear_combination q ^ 3 * e

theorem vvT_mul_A (q : R) (hq : IsUnit q) : vvT q * A q = q • vvT q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [A, vvT, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals first
    | ring1
    | linear_combination (-1) * e | linear_combination (-q) * e
    | linear_combination (-q ^ 2) * e | linear_combination (-q ^ 3) * e
    | linear_combination e | linear_combination q * e
    | linear_combination q ^ 2 * e | linear_combination q ^ 3 * e

theorem B_mul_vvT (q : R) (hq : IsUnit q) : B q * vvT q = q • vvT q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [B, vvT, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals first
    | ring1
    | linear_combination (-1) * e | linear_combination (-q) * e
    | linear_combination (-q ^ 2) * e | linear_combination (-q ^ 3) * e
    | linear_combination e | linear_combination q * e
    | linear_combination q ^ 2 * e | linear_combination q ^ 3 * e

theorem vvT_mul_B (q : R) (hq : IsUnit q) : vvT q * B q = q • vvT q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [B, vvT, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals first
    | ring1
    | linear_combination (-1) * e | linear_combination (-q) * e
    | linear_combination (-q ^ 2) * e | linear_combination (-q ^ 3) * e
    | linear_combination e | linear_combination q * e
    | linear_combination q ^ 2 * e | linear_combination q ^ 3 * e

theorem A_mul_P3 (q : R) (hq : IsUnit q) : A q * P3 q = q • P3 q := by
  rw [P3, Matrix.mul_smul, A_mul_vvT q hq, smul_comm]

theorem P3_mul_A (q : R) (hq : IsUnit q) : P3 q * A q = q • P3 q := by
  rw [P3, Matrix.smul_mul, vvT_mul_A q hq, smul_comm]

theorem B_mul_P3 (q : R) (hq : IsUnit q) : B q * P3 q = q • P3 q := by
  rw [P3, Matrix.mul_smul, B_mul_vvT q hq, smul_comm]

theorem P3_mul_B (q : R) (hq : IsUnit q) : P3 q * B q = q • P3 q := by
  rw [P3, Matrix.smul_mul, vvT_mul_B q hq, smul_comm]

/-- `P₃` is an idempotent. -/
theorem P3_idem (q : R) (hn : IsUnit (nrm q)) : P3 q * P3 q = P3 q := by
  rw [P3, Matrix.smul_mul, Matrix.mul_smul, vvT_mul_vvT, smul_smul, smul_smul]
  congr 1
  rw [mul_assoc, Ring.inverse_mul_cancel _ hn, mul_one]

theorem trace_P3 (q : R) (hn : IsUnit (nrm q)) : (P3 q).trace = 1 := by
  rw [P3, Matrix.trace_smul, smul_eq_mul]
  have : (vvT q).trace = nrm q := by
    simp [vvT, nrm, Matrix.trace_fin_three]
  rw [this, Ring.inverse_mul_cancel _ hn]

/-! ## 2. Traces of the vertex on `W_{±1}` -/

/-- `P₃ (σ₀σ₁)ⁿ = q²ⁿ P₃`. -/
theorem P3_mul_AB_pow (q : R) (hq : IsUnit q) (hn : IsUnit (nrm q)) (n : ℕ) :
    P3 q * (A q * B q) ^ n = (q ^ (2 * n)) • P3 q := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, ← mul_assoc, P3_mul_A q hq,
      smul_mul_assoc, P3_mul_B q hq, smul_smul, smul_smul]
    congr 1; ring

theorem P3_mul_BA_pow (q : R) (hq : IsUnit q) (hn : IsUnit (nrm q)) (n : ℕ) :
    P3 q * (B q * A q) ^ n = (q ^ (2 * n)) • P3 q := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, ← mul_assoc, P3_mul_B q hq,
      smul_mul_assoc, P3_mul_A q hq, smul_smul, smul_smul]
    congr 1; ring

theorem trace_P3_AB_pow_five (q : R) (hq : IsUnit q) (hn : IsUnit (nrm q)) :
    (P3 q * (A q * B q) ^ 5).trace = q ^ 10 := by
  rw [P3_mul_AB_pow q hq hn, Matrix.trace_smul, trace_P3 q hn]; simp

theorem trace_P3_BA_pow_five (q : R) (hq : IsUnit q) (hn : IsUnit (nrm q)) :
    (P3 q * (B q * A q) ^ 5).trace = q ^ 10 := by
  rw [P3_mul_BA_pow q hq hn, Matrix.trace_smul, trace_P3 q hn]; simp

/-- `Tr_{W_{+1}} ρ((σ₀σ₁)⁵) = q¹⁰ − 1` (the trivial block `q¹⁰` plus `χ₍₂₁₎ = −1`). -/
theorem trace_AB_pow_five (q : R) (hq : IsUnit q) : ((A q * B q) ^ 5).trace = q ^ 10 - 1 := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [pow_succ, pow_zero, one_mul]
  simp [A, B, Matrix.mul_apply, Fin.sum_univ_three, Matrix.trace_fin_three]
  linear_combination (-5 * q ^ 8 + 10 * q ^ 7 * Ring.inverse q - 10 * q ^ 6 * Ring.inverse q ^ 2
    - 10 * q ^ 6 + 5 * q ^ 5 * Ring.inverse q ^ 3 + 20 * q ^ 5 * Ring.inverse q
    - q ^ 4 * Ring.inverse q ^ 4 - 15 * q ^ 4 * Ring.inverse q ^ 2 - 5 * q ^ 4
    + 4 * q ^ 3 * Ring.inverse q ^ 3 + 5 * q ^ 3 * Ring.inverse q - q ^ 2 * Ring.inverse q ^ 2
    - q * Ring.inverse q - 1) * e

/-- On `W_{−1}` the generators swap; the trace is the same by cyclicity. -/
theorem trace_BA_pow_five (q : R) (hq : IsUnit q) : ((B q * A q) ^ 5).trace = q ^ 10 - 1 := by
  have h : (B q * A q) ^ 5 = B q * ((A q * B q) ^ 4 * A q) := by
    simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  rw [h, Matrix.trace_mul_comm, mul_assoc, ← pow_succ, trace_AB_pow_five q hq]

/-! ## 3. The connected expectation of a diagonal charge insertion -/

/-- The expectation onto the commutant: `E(Q) = Σ_λ (Tr(Q P_λ) (Tr P_λ)⁻¹) P_λ`,
with `P₍₃₎ = P₃` (trace 1) and `P₍₂₁₎ = 1 − P₃` (trace 2). -/
noncomputable def Eproj (q : R) (Q : Fin 3 → R) : Matrix (Fin 3) (Fin 3) R :=
  (diagonal Q * P3 q).trace • P3 q +
    ((diagonal Q * (1 - P3 q)).trace * Ring.inverse 2) • (1 - P3 q)

/-- The connected part: `E(Q) − (Tr Q · 3⁻¹)·1`. -/
noncomputable def Econn (q : R) (Q : Fin 3 → R) : Matrix (Fin 3) (Fin 3) R :=
  Eproj q Q - ((diagonal Q).trace * Ring.inverse 3) • (1 : Matrix (Fin 3) (Fin 3) R)

/-- `κ(Q) = Tr(Q P₃) − Tr Q · 3⁻¹`, the connected coefficient on the trivial block. -/
noncomputable def kappa (q : R) (Q : Fin 3 → R) : R :=
  (diagonal Q * P3 q).trace - (diagonal Q).trace * Ring.inverse 3

theorem kappa_eq (q : R) (Q : Fin 3 → R) (hn : IsUnit (nrm q)) :
    kappa q Q = Q 0 * (Ring.inverse (nrm q) - Ring.inverse 3) +
      Q 1 * (q ^ 2 * Ring.inverse (nrm q) - Ring.inverse 3) +
      Q 2 * (q ^ 4 * Ring.inverse (nrm q) - Ring.inverse 3) := by
  simp [kappa, P3, vvT, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three, diagonal]
  ring

/-- **A constant insertion has no connected part.** -/
theorem kappa_const (q : R) (Q : Fin 3 → R) (hn : IsUnit (nrm q)) (h3 : IsUnit (3 : R))
    (h1 : Q 1 = Q 0) (h2 : Q 2 = Q 0) : kappa q Q = 0 := by
  have en := Ring.mul_inverse_cancel _ hn
  have e3 := Ring.mul_inverse_cancel _ h3
  rw [kappa_eq q Q hn, h1, h2]
  unfold nrm at en hn ⊢
  refine (h3.mul hn).mul_left_cancel ?_
  linear_combination (3 * Q 0 * (1 + q ^ 2 + q ^ 4)) * en + (-(3 * Q 0) * (1 + q ^ 2 + q ^ 4)) * e3

theorem Econn_eq (q : R) (Q : Fin 3 → R) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    Econn q Q = kappa q Q • ((3 * Ring.inverse 2 : R) • P3 q -
      (Ring.inverse 2 : R) • (1 : Matrix (Fin 3) (Fin 3) R)) := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have htr : (diagonal Q * (1 - P3 q)).trace =
      (diagonal Q).trace - (diagonal Q * P3 q).trace := by
    rw [Matrix.mul_sub, mul_one, Matrix.trace_sub]
  simp only [Econn, Eproj, kappa, htr]
  ext i j
  simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  generalize (diagonal Q * P3 q).trace = t
  generalize (diagonal Q).trace = T
  generalize P3 q i j = P
  generalize (1 : Matrix (Fin 3) (Fin 3) R) i j = I
  refine ((h2.mul h3)).mul_left_cancel ?_
  linear_combination
    (-3 * (I * Ring.inverse 3 * T - I * T - 3 * Ring.inverse 3 * P * T + P * T + 2 * P * t)) * e2 +
    (-3 * T * (I - P)) * e3

/-- **Connected trace of the vertex on `W_{+1}`**: `κ(Q)(2q¹⁰ + 1) 2⁻¹`. -/
theorem trace_Econn_AB_pow_five (q : R) (Q : Fin 3 → R) (hq : IsUnit q) (hn : IsUnit (nrm q))
    (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    (Econn q Q * (A q * B q) ^ 5).trace = kappa q Q * (2 * q ^ 10 + 1) * Ring.inverse 2 := by
  rw [Econn_eq q Q h2 h3, Matrix.smul_mul, Matrix.trace_smul, Matrix.sub_mul, Matrix.trace_sub,
    Matrix.smul_mul, Matrix.smul_mul, Matrix.trace_smul, Matrix.trace_smul, one_mul,
    trace_P3_AB_pow_five q hq hn, trace_AB_pow_five q hq]
  simp only [smul_eq_mul]; ring

/-- **Connected trace of the vertex on `W_{−1}`**: the same form. -/
theorem trace_Econn_BA_pow_five (q : R) (Q : Fin 3 → R) (hq : IsUnit q) (hn : IsUnit (nrm q))
    (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    (Econn q Q * (B q * A q) ^ 5).trace = kappa q Q * (2 * q ^ 10 + 1) * Ring.inverse 2 := by
  rw [Econn_eq q Q h2 h3, Matrix.smul_mul, Matrix.trace_smul, Matrix.sub_mul, Matrix.trace_sub,
    Matrix.smul_mul, Matrix.smul_mul, Matrix.trace_smul, Matrix.trace_smul, one_mul,
    trace_P3_BA_pow_five q hq hn, trace_BA_pow_five q hq]
  simp only [smul_eq_mul]; ring

/-! ## 4. The two-term form factor -/

/-- `[2]_q = q + q⁻¹`. -/
noncomputable def qd2 (q : R) : R := q + Ring.inverse q

/-- `[2]_q = q⁻¹ (q² + 1)` is a unit when `q` and `q² + 1` are. -/
theorem isUnit_qd2 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) : IsUnit (qd2 q) := by
  have e := Ring.mul_inverse_cancel q hq
  have : qd2 q = Ring.inverse q * (q ^ 2 + 1) := by
    unfold qd2; linear_combination (-q) * e
  rw [this]
  exact hq.ringInverse.mul h2

/-- One-term trace of `(σ₀σ₁)⁵` on `V^{⊗3}`: `W_{±3}` contribute `q^{±3}·q¹⁰`, `W_{±1}` contribute
`q^{±1}·(q¹⁰ − 1)`. -/
noncomputable def tOne (q : R) : R :=
  (q ^ 3 * q ^ 10 + Ring.inverse q ^ 3 * q ^ 10 + q * ((A q * B q) ^ 5).trace +
    Ring.inverse q * ((B q * A q) ^ 5).trace) * Ring.inverse (qd2 q ^ 3)

/-- Connected (second) term: `W_{±3}` are one-dimensional and contribute `0`; `Qp`, `Qm` are the
charge insertions on `W_{+1}`, `W_{−1}`. -/
noncomputable def tTwo (q : R) (Qp Qm : Fin 3 → R) : R :=
  (q * (Econn q Qp * (A q * B q) ^ 5).trace +
    Ring.inverse q * (Econn q Qm * (B q * A q) ^ 5).trace) * Ring.inverse (qd2 q ^ 3)

/-- The two-term form factor `𝒲₂ = t₁ + c_em·t₂`. -/
noncomputable def twoTerm (q c : R) (Qp Qm : Fin 3 → R) : R :=
  tOne q + c * tTwo q Qp Qm

/-- **The one-term part is the convention-D closed form** `𝒲(q) = q²(q¹² + q⁸ − 1)(q² + 1)⁻²`. -/
theorem tOne_eq_weakVertexTrace (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tOne q = weakVertexTraceR q := by
  have e := Ring.mul_inverse_cancel q hq
  have ew := Ring.mul_inverse_cancel _ h2
  have hd := isUnit_qd2 q hq h2
  have eqd := Ring.mul_inverse_cancel _ (hd.pow 3)
  rw [tOne, trace_AB_pow_five q hq, trace_BA_pow_five q hq, weakVertexTraceR,
    ← Ring.inverse_pow (q ^ 2 + 1) 2]
  unfold qd2 at eqd hd ⊢
  refine ((hq.pow 3).mul ((hd.pow 3).mul (h2.pow 2))).mul_left_cancel ?_
  linear_combination
    (q ^ 3 * (Ring.inverse q + q) * (q ^ 2 + 1) ^ 2 * (Ring.inverse q ^ 2 * q ^ 10 -
      Ring.inverse q * q ^ 11 + q ^ 12 + q ^ 10 - 1)) * eqd +
    (-q ^ 5 * (Ring.inverse q + q) ^ 3 * (q ^ 12 + q ^ 8 - 1) *
      (Ring.inverse (q ^ 2 + 1) * q ^ 2 + Ring.inverse (q ^ 2 + 1) + 1)) * ew +
    (-q ^ 3 * (Ring.inverse q + q) * (-2 * Ring.inverse q * q ^ 11 - Ring.inverse q * q +
      3 * q ^ 14 + 2 * q ^ 12 + q ^ 10 - 2 * q ^ 2 - 1)) * e

theorem tTwo_eq (q : R) (Qp Qm : Fin 3 → R) (hq : IsUnit q) (hn : IsUnit (nrm q))
    (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    tTwo q Qp Qm =
      (q * kappa q Qp + Ring.inverse q * kappa q Qm) * (2 * q ^ 10 + 1) *
        Ring.inverse (2 * qd2 q ^ 3) := by
  rw [tTwo, trace_Econn_AB_pow_five q Qp hq hn h2 h3, trace_Econn_BA_pow_five q Qm hq hn h2 h3,
    Ring.mul_inverse_rev]
  ring

/-- **One charge type on the vertex strands: the two-term form factor is the one-term one**, for
every `c_em`. -/
theorem twoTerm_eq_of_uniform (q c : R) (Qp Qm : Fin 3 → R) (hq : IsUnit q)
    (hn : IsUnit (nrm q)) (h2 : IsUnit (q ^ 2 + 1)) (htwo : IsUnit (2 : R))
    (hthree : IsUnit (3 : R))
    (hp1 : Qp 1 = Qp 0) (hp2 : Qp 2 = Qp 0) (hm1 : Qm 1 = Qm 0) (hm2 : Qm 2 = Qm 0) :
    twoTerm q c Qp Qm = weakVertexTraceR q := by
  rw [twoTerm, tTwo_eq q Qp Qm hq hn htwo hthree, kappa_const q Qp hn hthree hp1 hp2,
    kappa_const q Qm hn hthree hm1 hm2, tOne_eq_weakVertexTrace q hq h2]
  ring

/-! ## 5. A labelled example: lepton on strand 0, quarks on strands 1, 2

Charges `quark (u, d) = (2/3, −1/3)`, `lepton (ν, e⁻) = (0, −1)` (the audit's C-lep assumption).
`Q_pair` on `W_{+1} = (uud, udu, duu)` is `(−2, −2, −8)·9⁻¹`; on `W_{−1} = (udd, dud, ddu)` it is
`(1, −5, −5)·9⁻¹`. This colouring is an example; nothing selects it. -/

/-- `Q_pair` on `W_{+1}`, lepton on strand 0. -/
noncomputable def QpLeptonFirst : Fin 3 → R :=
  ![-2 * Ring.inverse 9, -2 * Ring.inverse 9, -8 * Ring.inverse 9]

/-- `Q_pair` on `W_{−1}`, lepton on strand 0. -/
noncomputable def QmLeptonFirst : Fin 3 → R :=
  ![Ring.inverse 9, -5 * Ring.inverse 9, -5 * Ring.inverse 9]

theorem tTwo_lepton_first (q : R) (hq : IsUnit q) (hn : IsUnit (nrm q)) (h2 : IsUnit (q ^ 2 + 1))
    (htwo : IsUnit (2 : R)) (hthree : IsUnit (3 : R)) :
    tTwo q QpLeptonFirst QmLeptonFirst =
      -2 * q ^ 2 * (q ^ 2 - 1) * (2 * q ^ 10 + 1) * Ring.inverse (9 * (q ^ 2 + 1) ^ 3) := by
  have h9 : IsUnit (9 : R) := by
    have h := hthree.mul hthree
    norm_num at h
    exact h
  have h9w : IsUnit (9 * (q ^ 2 + 1) ^ 3) := h9.mul (h2.pow 3)
  have hqd : IsUnit (2 * qd2 q ^ 3) := htwo.mul ((isUnit_qd2 q hq h2).pow 3)
  have e := Ring.mul_inverse_cancel q hq
  have en := Ring.mul_inverse_cancel _ hn
  have e3 := Ring.mul_inverse_cancel _ hthree
  have e9 := Ring.mul_inverse_cancel _ h9
  have e9w := Ring.mul_inverse_cancel _ h9w
  have eqd2 := Ring.mul_inverse_cancel _ hqd
  rw [tTwo_eq q _ _ hq hn htwo hthree, kappa_eq q _ hn, kappa_eq q _ hn]
  simp only [QpLeptonFirst, QmLeptonFirst, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  unfold nrm at en ⊢
  unfold qd2 at eqd2 ⊢
  have hM : IsUnit ((486 : R) * q ^ 3 * (Ring.inverse q + q) ^ 3 * (q ^ 2 + 1) ^ 3 *
      (q ^ 4 + q ^ 2 + 1)) := by
    have h486 : IsUnit (486 : R) := by
      have h := htwo.mul (((hthree.mul hthree).mul (hthree.mul hthree)).mul hthree)
      norm_num at h
      exact h
    have hqd1 : IsUnit (Ring.inverse q + q) := by
      have := isUnit_qd2 q hq h2
      unfold qd2 at this
      rwa [add_comm] at this
    have hn' : IsUnit (q ^ 4 + q ^ 2 + 1) := by
      unfold nrm at hn
      convert hn using 1
      ring
    exact (((h486.mul (hq.pow 3)).mul (hqd1.pow 3)).mul (h2.pow 3)).mul hn'
  refine hM.mul_left_cancel ?_
  linear_combination
    (108 * q ^ 5 * (Ring.inverse q + q) ^ 3 * (q - 1) * (q + 1) * (2 * q ^ 10 + 1) *
      (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) * e9w +
    (-243 * Ring.inverse 9 * q ^ 3 * (q ^ 2 + 1) ^ 3 * (2 * q ^ 10 + 1) * (q ^ 2 - q + 1) *
      (q ^ 2 + q + 1) * (-9 * Ring.inverse 3 * Ring.inverse q - 12 * Ring.inverse 3 * q +
      5 * Ring.inverse q * Ring.inverse (1 + q ^ 2 + q ^ 4) * q ^ 4 +
      5 * Ring.inverse q * Ring.inverse (1 + q ^ 2 + q ^ 4) * q ^ 2 -
      Ring.inverse q * Ring.inverse (1 + q ^ 2 + q ^ 4) +
      8 * Ring.inverse (1 + q ^ 2 + q ^ 4) * q ^ 5 + 2 * Ring.inverse (1 + q ^ 2 + q ^ 4) * q ^ 3 +
      2 * Ring.inverse (1 + q ^ 2 + q ^ 4) * q)) * eqd2 +
    (-243 * Ring.inverse 9 * q ^ 3 * (q ^ 2 + 1) ^ 3 * (2 * q ^ 10 + 1) *
      (5 * Ring.inverse q * q ^ 4 + 5 * Ring.inverse q * q ^ 2 - Ring.inverse q + 8 * q ^ 5 +
      2 * q ^ 3 + 2 * q)) * en +
    (27 * q ^ 3 * (q ^ 2 + 1) ^ 3 * (2 * q ^ 10 + 1) *
      (9 * Ring.inverse 3 * Ring.inverse q * q ^ 4 + 9 * Ring.inverse 3 * Ring.inverse q * q ^ 2 +
      9 * Ring.inverse 3 * Ring.inverse q + 12 * Ring.inverse 3 * q ^ 5 +
      12 * Ring.inverse 3 * q ^ 3 + 12 * Ring.inverse 3 * q - 5 * Ring.inverse q * q ^ 4 -
      5 * Ring.inverse q * q ^ 2 + Ring.inverse q - 8 * q ^ 5 - 2 * q ^ 3 - 2 * q)) * e9 +
    (27 * q ^ 3 * (3 * Ring.inverse q + 4 * q) * (q ^ 2 + 1) ^ 3 * (2 * q ^ 10 + 1) *
      (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) * e3 +
    (54 * q ^ 3 * (q - 1) * (q + 1) * (2 * q ^ 10 + 1) *
      (2 * Ring.inverse q ^ 2 * q ^ 5 + 2 * Ring.inverse q ^ 2 * q ^ 3 +
      2 * Ring.inverse q ^ 2 * q + 6 * Ring.inverse q * q ^ 6 + 8 * Ring.inverse q * q ^ 4 +
      8 * Ring.inverse q * q ^ 2 + 2 * Ring.inverse q + 5 * q ^ 7 + 7 * q ^ 5 + 5 * q ^ 3 + q)) * e

end QOU.QBeta.WeakVertexTwoTerm
