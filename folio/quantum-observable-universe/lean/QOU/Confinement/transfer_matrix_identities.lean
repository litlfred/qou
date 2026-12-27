import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

/-!
# QOU.Confinement.transfer_matrix_identities

Canonical Lean formalization for content block
[`prop:transfer-matrix-identities`](../../../quantum-observable-universe/mass-theory/transfer-matrix-identities.md):
*Transfer matrix identities: $T_{pp}T_{nn} = I$ and $T_{pn}^2 = [2]_q^2/4 \cdot I$*.

Per `prop:beta-decay-transfer-matrix`
(`mass-theory/beta-decay-transfer-matrix.md`), each nucleon pair
contributes a crossing transfer matrix

  `T(c, d) = !![c·(q − q⁻¹) + d, c; c, d]`

with crossing coefficients `(c, d)` depending on the pair type:

  `T_pp = T(1, 0)`,
  `T_nn = T(1, −(q − q⁻¹))`,
  `T_pn = T(1, −(q − q⁻¹)/2)`  (the mixed crossing `½(σ + σ⁻¹)`).

This file **proves** the two identities of the proposition over a
generic commutative ring `K` (AGENTS.md §7c base-ring rule — the identities
are purely algebraic; no ordering or square root is used). `q⁻¹` and the
halves are the ring inverses `Ring.inverse q`, `Ring.inverse 2`,
`Ring.inverse 4`; over a field they are `q⁻¹`, `2⁻¹`, `4⁻¹`
(`Ring.inverse_eq_inv'`):

* **(i)** `T_pp * T_nn = 1` and `T_nn * T_pp = 1` — these hold for
  every `q : K` (they are ring identities in `h = q − q⁻¹`).
* **(ii)** `T_pn * T_pn = ((q + q⁻¹)^2 / 4) • 1` — requires `q` a unit
  (so `q·q⁻¹ = 1`, giving `1 + (q − q⁻¹)²/4 = (q + q⁻¹)²/4`) and
  `2` a unit (the mixed crossing has half-integer coefficients).

Supporting lemmas record the corollary facts stated in the `.md`:
`det T_pp = det T_nn = −1` (unimodularity, forced by the Hecke
eigenvalues `q·(−q⁻¹) = −1`), `trace T_pn = 0`, and
`det T_pn = −(1 + (q − q⁻¹)²/4)`.

The `lean.ref` URI `qou:QOU.Confinement.transfer_matrix_identities`
resolves to the bundled theorem `transfer_matrix_identities` below.
-/

namespace QOU.Confinement

open Matrix

variable {K : Type*} [CommRing K]

/-- General crossing transfer matrix
`T(c, d) = !![c·(q − q⁻¹) + d, c; c, d]` of
`prop:beta-decay-transfer-matrix`, over a commutative ring `K` with
`q⁻¹ = Ring.inverse q`. -/
noncomputable def transferMatrix (q c d : K) : Matrix (Fin 2) (Fin 2) K :=
  !![c * (q - Ring.inverse q) + d, c; c, d]

/-- Proton–proton crossing transfer matrix `T_pp = T(1, 0)`. -/
noncomputable def T_pp (q : K) : Matrix (Fin 2) (Fin 2) K :=
  transferMatrix q 1 0

/-- Neutron–neutron crossing transfer matrix `T_nn = T(1, −(q − q⁻¹))` —
the unique convention consistent with the Hecke inverse relation
`σ⁻¹ = σ − (q − q⁻¹)`. -/
noncomputable def T_nn (q : K) : Matrix (Fin 2) (Fin 2) K :=
  transferMatrix q 1 (-(q - Ring.inverse q))

/-- Mixed (proton–neutron) crossing transfer matrix
`T_pn = T(1, −(q − q⁻¹)/2)`, from the algebraic average
`½(σ + σ⁻¹)` of the two Hecke crossings (`1/2 = Ring.inverse 2`). -/
noncomputable def T_pn (q : K) : Matrix (Fin 2) (Fin 2) K :=
  transferMatrix q 1 (-((q - Ring.inverse q) * Ring.inverse 2))

/-- **Identity (i), left factor**: `T_pp · T_nn = I`.  A ring identity
in `h = q − q⁻¹` — no hypothesis on `q` is needed. -/
theorem T_pp_mul_T_nn (q : K) : T_pp q * T_nn q = 1 := by
  unfold T_pp T_nn transferMatrix
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- **Identity (i), right factor**: `T_nn · T_pp = I`. -/
theorem T_nn_mul_T_pp (q : K) : T_nn q * T_pp q = 1 := by
  unfold T_pp T_nn transferMatrix
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- **Identity (ii)**: `T_pn² = ([2]_q²/4) · I` with `[2]_q = q + q⁻¹`.
The diagonal entry is `1 + (q − q⁻¹)²/4 = (q + q⁻¹)²/4` (using
`q·q⁻¹ = 1`), and the off-diagonal entries cancel:
`(h/2)·1 + 1·(−h/2) = 0`. Needs `q` and `2` to be units. -/
theorem T_pn_sq (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    T_pn q * T_pn q =
      ((q + Ring.inverse q) ^ 2 * Ring.inverse 4) • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have h4 : IsUnit (4 : K) := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact h2.mul h2
  have eq := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have e4 := Ring.mul_inverse_cancel (4 : K) h4
  unfold T_pn transferMatrix
  generalize Ring.inverse q = r at *
  generalize Ring.inverse (2 : K) = a at *
  generalize Ring.inverse (4 : K) = b at *
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.smul_apply, Fin.sum_univ_two, smul_eq_mul] <;>
    first
      | ring1
      | linear_combination (-16 * a ^ 2 * b) * eq + (b * (2 * r ^ 2 * a - 3 * r ^ 2 + 4 * r * a * q
          + 10 * r * q + 2 * a * q ^ 2 - 8 * a - 3 * q ^ 2 - 4)) * e2 + (-r ^ 2 * a ^ 2
          + 2 * r ^ 2 * a - r ^ 2 + 2 * r * a ^ 2 * q - 4 * r * a * q + 2 * r * q - a ^ 2 * q ^ 2
          + 2 * a * q ^ 2 - q ^ 2 - 1) * e4
      | linear_combination (r - q) * e2
      | linear_combination (-16 * a ^ 2 * b) * eq + (b * (2 * a + 1) * (r + q - 2) * (r + q + 2))
          * e2 + (-r ^ 2 * a ^ 2 + 2 * r * a ^ 2 * q - a ^ 2 * q ^ 2 - 1) * e4

/-- Unimodularity of the pp crossing: `det T_pp = −1` (forced by the
Hecke eigenvalues `q·(−q⁻¹) = −1`). -/
theorem T_pp_det (q : K) : (T_pp q).det = -1 := by
  unfold T_pp transferMatrix
  simp [Matrix.det_fin_two_of]

/-- Unimodularity of the nn crossing: `det T_nn = −1`. -/
theorem T_nn_det (q : K) : (T_nn q).det = -1 := by
  unfold T_nn transferMatrix
  simp [Matrix.det_fin_two_of]

/-- The mixed crossing is traceless: `trace T_pn = 0`.  Needs `2` to be a
unit — in characteristic 2 the half-integer coefficients of the mixed
crossing collapse and the trace is `q − q⁻¹` instead. -/
theorem T_pn_trace (q : K) (h2 : IsUnit (2 : K)) : (T_pn q).trace = 0 := by
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  unfold T_pn transferMatrix
  simp [Matrix.trace_fin_two_of]
  linear_combination (-q + Ring.inverse q) * e2

/-- The mixed crossing is not unimodular:
`det T_pn = −(1 + (q − q⁻¹)²/4)` — the algebraic average `½(σ + σ⁻¹)`
is not a group element.  Needs `2` to be a unit. -/
theorem T_pn_det (q : K) (h2 : IsUnit (2 : K)) :
    (T_pn q).det = -(1 + (q - Ring.inverse q) ^ 2 * Ring.inverse 4) := by
  have h4 : IsUnit (4 : K) := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact h2.mul h2
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have e4 := Ring.mul_inverse_cancel (4 : K) h4
  unfold T_pn transferMatrix
  generalize Ring.inverse q = r at *
  generalize Ring.inverse (2 : K) = a at *
  generalize Ring.inverse (4 : K) = b at *
  simp [Matrix.det_fin_two_of]
  linear_combination ((q - r) ^ 2 * (8 * a ^ 3 * b - 2 * a ^ 3 - 4 * a ^ 2 * b + a ^ 2 - 2 * a * b
    + a - b)) * e2 + (-4 * a ^ 3 * (q - r) ^ 2 * (a - 1)) * e4

/-- **Transfer matrix identities** (`prop:transfer-matrix-identities`):

**(i)** `T_pp · T_nn = T_nn · T_pp = I`;

**(ii)** `T_pn² = ([2]_q²/4) · I` where `[2]_q = q + q⁻¹`.

Stated over a commutative ring `K` with `q` and `2` units, `q⁻¹`, `1/4` the
ring inverses (AGENTS.md §7c); over a field this is the statement with
`q ≠ 0`, `(2 : K) ≠ 0`. This is the declaration resolved by the block's
`lean.ref` URI `qou:QOU.Confinement.transfer_matrix_identities`. -/
theorem transfer_matrix_identities (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    (T_pp q * T_nn q = 1 ∧ T_nn q * T_pp q = 1) ∧
      T_pn q * T_pn q =
        ((q + Ring.inverse q) ^ 2 * Ring.inverse 4) • (1 : Matrix (Fin 2) (Fin 2) K) :=
  ⟨⟨T_pp_mul_T_nn q, T_nn_mul_T_pp q⟩, T_pn_sq q hq h2⟩

end QOU.Confinement
