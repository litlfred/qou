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
generic field `K` (AGENTS.md §7c base-ring rule — the identities are
purely algebraic; no ordering or square root is used):

* **(i)** `T_pp * T_nn = 1` and `T_nn * T_pp = 1` — these hold for
  every `q : K` (they are ring identities in `h = q − q⁻¹`).
* **(ii)** `T_pn * T_pn = ((q + q⁻¹)^2 / 4) • 1` — requires `q ≠ 0`
  (so `q·q⁻¹ = 1`, giving `1 + (q − q⁻¹)²/4 = (q + q⁻¹)²/4`) and
  `(2 : K) ≠ 0` (the mixed crossing has half-integer coefficients).

Supporting lemmas record the corollary facts stated in the `.md`:
`det T_pp = det T_nn = −1` (unimodularity, forced by the Hecke
eigenvalues `q·(−q⁻¹) = −1`), `trace T_pn = 0`, and
`det T_pn = −(1 + (q − q⁻¹)²/4)`.

The `lean.ref` URI `qou:QOU.Confinement.transfer_matrix_identities`
resolves to the bundled theorem `transfer_matrix_identities` below.
-/

namespace QOU.Confinement

open Matrix

variable {K : Type*} [Field K]

/-- General crossing transfer matrix
`T(c, d) = !![c·(q − q⁻¹) + d, c; c, d]` of
`prop:beta-decay-transfer-matrix`, over a generic field `K`. -/
def transferMatrix (q c d : K) : Matrix (Fin 2) (Fin 2) K :=
  !![c * (q - q⁻¹) + d, c; c, d]

/-- Proton–proton crossing transfer matrix `T_pp = T(1, 0)`. -/
def T_pp (q : K) : Matrix (Fin 2) (Fin 2) K :=
  transferMatrix q 1 0

/-- Neutron–neutron crossing transfer matrix `T_nn = T(1, −(q − q⁻¹))` —
the unique convention consistent with the Hecke inverse relation
`σ⁻¹ = σ − (q − q⁻¹)`. -/
def T_nn (q : K) : Matrix (Fin 2) (Fin 2) K :=
  transferMatrix q 1 (-(q - q⁻¹))

/-- Mixed (proton–neutron) crossing transfer matrix
`T_pn = T(1, −(q − q⁻¹)/2)`, from the algebraic average
`½(σ + σ⁻¹)` of the two Hecke crossings. -/
def T_pn (q : K) : Matrix (Fin 2) (Fin 2) K :=
  transferMatrix q 1 (-((q - q⁻¹) / 2))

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
`(h/2)·1 + 1·(−h/2) = 0`. -/
theorem T_pn_sq (q : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) :
    T_pn q * T_pn q = ((q + q⁻¹) ^ 2 / 4) • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  unfold T_pn transferMatrix
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.smul_apply,
          Fin.sum_univ_two, smul_eq_mul] <;>
    field_simp <;>
    ring

/-- Unimodularity of the pp crossing: `det T_pp = −1` (forced by the
Hecke eigenvalues `q·(−q⁻¹) = −1`). -/
theorem T_pp_det (q : K) : (T_pp q).det = -1 := by
  unfold T_pp transferMatrix
  simp [Matrix.det_fin_two_of]

/-- Unimodularity of the nn crossing: `det T_nn = −1`. -/
theorem T_nn_det (q : K) : (T_nn q).det = -1 := by
  unfold T_nn transferMatrix
  simp [Matrix.det_fin_two_of]

/-- The mixed crossing is traceless: `trace T_pn = 0`.  Needs
`(2 : K) ≠ 0` — in characteristic 2 the half-integer coefficients of
the mixed crossing collapse and the trace is `q − q⁻¹` instead. -/
theorem T_pn_trace (q : K) (h2 : (2 : K) ≠ 0) : (T_pn q).trace = 0 := by
  unfold T_pn transferMatrix
  simp [Matrix.trace_fin_two_of]
  field_simp
  ring_nf

/-- The mixed crossing is not unimodular:
`det T_pn = −(1 + (q − q⁻¹)²/4)` — the algebraic average `½(σ + σ⁻¹)`
is not a group element.  Needs `(2 : K) ≠ 0`. -/
theorem T_pn_det (q : K) (h2 : (2 : K) ≠ 0) :
    (T_pn q).det = -(1 + (q - q⁻¹) ^ 2 / 4) := by
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  unfold T_pn transferMatrix
  simp [Matrix.det_fin_two_of]
  field_simp
  ring

/-- **Transfer matrix identities** (`prop:transfer-matrix-identities`):

**(i)** `T_pp · T_nn = T_nn · T_pp = I`;

**(ii)** `T_pn² = ([2]_q²/4) · I` where `[2]_q = q + q⁻¹`.

Stated over a generic field `K` with `q ≠ 0` and `(2 : K) ≠ 0`
(AGENTS.md §7c). This is the declaration resolved by the block's
`lean.ref` URI `qou:QOU.Confinement.transfer_matrix_identities`. -/
theorem transfer_matrix_identities (q : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) :
    (T_pp q * T_nn q = 1 ∧ T_nn q * T_pp q = 1) ∧
      T_pn q * T_pn q = ((q + q⁻¹) ^ 2 / 4) • (1 : Matrix (Fin 2) (Fin 2) K) :=
  ⟨⟨T_pp_mul_T_nn q, T_nn_mul_T_pp q⟩, T_pn_sq q hq h2⟩

/-! ## Ring-first form: `M₂(ℤ[q^{±1}])` and its localisation at `2`

The statement places the identities in `M₂(ℤ[q^{±1}])`.  Identity (i) lives there: it needs
only a commutative ring and `h = q − q⁻¹` for a unit `q`.  Identity (ii) has the half-integer
matrix `T_pn` on its left, so as written it needs `2` invertible; its content over
`ℤ[q^{±1}]` itself is the cleared identity `(2 T_pn)² = [2]_q² · I` for the integral matrix
`2 T_pn = !![h, 2; 2, −h]`.  Both forms are proved below over any `CommRing R` with no
division. -/

section RingFirst

variable {R : Type*} [CommRing R]

/-- `h = q − q⁻¹` for a unit `q` of a commutative ring. -/
def heckeParamR (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- `T_pp = !![h, 1; 1, 0]` over a commutative ring. -/
def T_ppR (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![heckeParamR q, 1; 1, 0]

/-- `T_nn = !![0, 1; 1, −h]` over a commutative ring. -/
def T_nnR (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![0, 1; 1, -heckeParamR q]

/-- The integral matrix `2 T_pn = !![h, 2; 2, −h]`. -/
def twoT_pnR (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![heckeParamR q, 2; 2, -heckeParamR q]

/-- `T_pn = !![h/2, 1; 1, −h/2]` once `2` is a unit (`half = 2⁻¹`). -/
def T_pnR (q : Rˣ) (half : R) : Matrix (Fin 2) (Fin 2) R :=
  !![heckeParamR q * half, 1; 1, -(heckeParamR q * half)]

/-- **(i) over any commutative ring**: `T_pp T_nn = T_nn T_pp = I`. -/
theorem T_ppR_mul_T_nnR (q : Rˣ) : T_ppR q * T_nnR q = 1 ∧ T_nnR q * T_ppR q = 1 := by
  constructor <;>
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [T_ppR, T_nnR, Matrix.mul_apply, Fin.sum_univ_two]

/-- `h² + 4 = [2]_q²` for a unit `q`: the identity behind (ii). -/
theorem heckeParamR_sq_add_four (q : Rˣ) : heckeParamR q ^ 2 + 4 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  have hu : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  unfold heckeParamR
  linear_combination (-4 : R) * hu

/-- **(ii), cleared, over any commutative ring**: `(2 T_pn)² = [2]_q² · I`. -/
theorem twoT_pnR_sq (q : Rˣ) :
    twoT_pnR q * twoT_pnR q = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 • (1 : Matrix (Fin 2) (Fin 2) R) := by
  have e := heckeParamR_sq_add_four q
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [twoT_pnR, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination e

/-- **(ii) with `2` invertible**: if `2 · half = 1` then `T_pn = half · (2 T_pn)` and
`4 · T_pn² = [2]_q² · I`, i.e. `T_pn² = ([2]_q²/4) · I`. -/
theorem T_pnR_sq (q : Rˣ) {half : R} (hhalf : 2 * half = 1) :
    T_pnR q half = half • twoT_pnR q ∧
    (4 : R) • (T_pnR q half * T_pnR q half)
      = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 • (1 : Matrix (Fin 2) (Fin 2) R) := by
  have hT : T_pnR q half = half • twoT_pnR q := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [T_pnR, twoT_pnR] <;> first | ring1 | linear_combination -hhalf
  refine ⟨hT, ?_⟩
  rw [hT, smul_mul_smul_comm, twoT_pnR_sq, smul_smul, smul_smul]
  congr 1
  linear_combination ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 * (2 * half + 1) * hhalf

/-- **`prop:transfer-matrix-identities`, ring-first.** Over any commutative ring with `q` a
unit: (i) `T_pp T_nn = T_nn T_pp = I`; (ii) `(2 T_pn)² = [2]_q² · I`, and, when `2` has an
inverse `half`, `4 · T_pn² = [2]_q² · I`.  At `R = ℤ[q^{±1}]` part (i) and the cleared part
(ii) hold as stated; the uncleared part (ii) holds in `ℤ[½][q^{±1}]`. -/
theorem transfer_matrix_identities_ring (q : Rˣ) :
    (T_ppR q * T_nnR q = 1 ∧ T_nnR q * T_ppR q = 1) ∧
    twoT_pnR q * twoT_pnR q = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 • (1 : Matrix (Fin 2) (Fin 2) R) ∧
    (∀ half : R, 2 * half = 1 →
      (4 : R) • (T_pnR q half * T_pnR q half)
        = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 • (1 : Matrix (Fin 2) (Fin 2) R)) :=
  ⟨T_ppR_mul_T_nnR q, twoT_pnR_sq q, fun _ hh => (T_pnR_sq q hh).2⟩

end RingFirst

end QOU.Confinement
