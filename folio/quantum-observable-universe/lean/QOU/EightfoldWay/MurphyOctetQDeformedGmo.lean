import Mathlib.Tactic
import QOU.BraidsAndKnots.IsospinMurphyOctetThreeStrand

/-!
# q-deformed Gell-Mann–Okubo and the `Λ`–`Σ⁰` order of the weighted Murphy operator

Bean `qou-s9zb` (stability epic `qou-5vkl`, sibling S1).  Turns the exact symbolic probe of
`docs/audits/2026-11-21-octet-gmo-operator-level.md` (`computations/flavour_strange_strand/
octet_gmo_operator_probe.py`) into theorems.

## Setting

Jimbo braiding on three strands, flavour order `u < d < s` (an **input**: the corpus does not
derive it).  Weighted Jucys–Murphy operator `M_w = Σ_k D_k L_k`, `L₁ = 1`, `L₂ = σ₁²`,
`L₃ = σ₂σ₁²σ₂`, `D_k` the weight of the flavour on strand `k`.  The "mass" of a state is
`tr(Q M_w) / tr(Q)` with `Q` the octet ⋅ isospin ⋅ weight projector (rank 2: the octet has
multiplicity 2 in `W^{⊗3}`).

Every operator preserves weight spaces, so everything is computed on blocks:

* the 3-dim blocks `{a, a, b}` (`N = uud`, `Σ⁺ = uus`, `Ξ⁰ = uss`), with the repo's
  `IsospinMurphyOctetThreeStrand.blockS1 / blockS2` (already bridged to
  `StrangeStrandOctet.jimbo` there, `sigma1_block`);
* the 6-dim block `uds` (basis `uds, usd, dus, dsu, sud, sdu`), bridged here
  (`sigma1_block6`, `sigma2_block6`).

Both time orientations are proved (owner ruling 2026-12-04, *"Record both, adopt neither"*):
the forward operator uses `σ` in `L₂, L₃`, the reversed one `σ⁻¹ = σ − (q − q⁻¹)`.  The
orientation is **one bit** `χ`, and `signs_of_orientation` shows it decides both the GMO sign
and the `Λ`–`Σ⁰` order, which are locked together (`gmo_sign_iff_lambda_above_sigma0`).

The octet projector is `1 − P_sym − P_anti`, with `P_sym`, `P_anti` the central idempotents
of `H₃(q)` (normalised Hecke sums over the six braid words); on the `uds` block the
isospin projectors come from the `U_q(sl₂)` on `(u, d)` whose coproduct commutes with
`σ₁, σ₂`: `P_{I=1} = FE / [2]`, `P_{I=0} = 1 − FE / [2]` (the Casimir has only the two
eigenvalues there).  Idempotency and commutation are proved, so the projectors are what they
are named.

## Results (order `u < d < s`, isospin-symmetric weights `w_u = w_d = a`, `w_s = a + δ`)

* `xi_minus_n`: `Ξ − N = δ (q² + 3) / 2`.
* `gmo_isospin_symmetric`: `2(N + Ξ) − 3Λ − Σ = δ (q² − 1)² (2q² + 3) / (2(q⁴ + q² + 1))`.
  At `q = 1` it vanishes (`gmo_at_one`, general weights: the defect is `w_u − w_d`); the
  q-deformation gives a definite second-order GMO term of order `h²`, no fitted coefficient.
* `sigma0_minus_lambda`: `Σ⁰ − Λ = −3δ (q⁴ − 1) / (2(q⁴ + q² + 1))`.
* `lambda_above_sigma0`: over an ordered field, for `q > 1` and `δ > 0` (strange heavier,
  `Ξ > N`), `Λ > Σ⁰`.  **The data have `Σ⁰ > Λ`** (comparison only, never upstream), so this
  operator orders the pair the wrong way.  Scope (a): this operator, this flavour order.

Tier: a fixed operator, exact algebra over a `[Field K]`; no measured value, no `ℝ`.  Not a
prediction of the GMO deviation: the sign of the GMO term is set by the flavour order, which
is an input.
-/

namespace QOU.EightfoldWay.MurphyOctetQDeformedGmo

open Matrix QOU.BraidsAndKnots.IsospinMurphyOctetThreeStrand

variable {K : Type*} [Field K]

set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

/-! ## The `uds` block -/

/-- `σ₁` on the `uds` weight block, basis `uds, usd, dus, dsu, sud, sdu` (column = input). -/
def blk6S1 (q : K) : Matrix (Fin 6) (Fin 6) K :=
  !![0, 0, 1, 0, 0, 0; 0, 0, 0, 0, 1, 0; 1, 0, q - q⁻¹, 0, 0, 0;
     0, 0, 0, 0, 0, 1; 0, 1, 0, 0, q - q⁻¹, 0; 0, 0, 0, 1, 0, q - q⁻¹]

/-- `σ₂` on the `uds` weight block. -/
def blk6S2 (q : K) : Matrix (Fin 6) (Fin 6) K :=
  !![0, 1, 0, 0, 0, 0; 1, q - q⁻¹, 0, 0, 0, 0; 0, 0, 0, 1, 0, 0;
     0, 0, 1, q - q⁻¹, 0, 0; 0, 0, 0, 0, 0, 1; 0, 0, 0, 0, 1, q - q⁻¹]

/-- The isospin raising operator `Δ(E) = E ⊗ K ⊗ K + 1 ⊗ E ⊗ K + 1 ⊗ 1 ⊗ E` (`E : d ↦ u`,
`K = diag(q, q⁻¹, 1)`) from the `uds` block to the `uus` block (basis `uus, usu, suu`). -/
def isoE (q : K) : Matrix (Fin 3) (Fin 6) K :=
  !![1, 0, q, 0, 0, 0; 0, 1, 0, q, 0, 0; 0, 0, 0, 0, 1, q]

/-- The lowering operator `Δ(F) = F ⊗ 1 ⊗ 1 + K⁻¹ ⊗ F ⊗ 1 + K⁻¹ ⊗ K⁻¹ ⊗ F` from `uus` back to
`uds`. -/
def isoF (q : K) : Matrix (Fin 6) (Fin 3) K :=
  !![q⁻¹, 0, 0; 0, q⁻¹, 0; 1, 0, 0; 0, 1, 0; 0, 0, q⁻¹; 0, 0, 1]

/-- The Hecke sum `Σ_w c^{ℓ(w)} T_w` over the six braid words. `c = q` gives the symmetriser,
`c = −q⁻¹` the antisymmetriser. -/
def heckeSum6 (q c : K) : Matrix (Fin 6) (Fin 6) K :=
  1 + c • (blk6S1 q + blk6S2 q) + c ^ 2 • (blk6S1 q * blk6S2 q + blk6S2 q * blk6S1 q)
    + c ^ 3 • (blk6S1 q * blk6S2 q * blk6S1 q)

/-- The normaliser `Σ_w q^{2ℓ(w)} = (q² + 1)(q⁴ + q² + 1)`. -/
def heckeNorm (q : K) : K := (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)

/-- The octet projector `1 − P_sym − P_anti` on the `uds` block (`Σ_w q^{−2ℓ(w)} =
q⁻⁶ · heckeNorm q`). -/
def octetProj6 (q : K) : Matrix (Fin 6) (Fin 6) K :=
  1 - (heckeNorm q)⁻¹ • heckeSum6 q q - (q ^ 6 * (heckeNorm q)⁻¹) • heckeSum6 q (-q⁻¹)

/-- Isospin `I = 0` projector on the `uds` block. -/
def isoSinglet6 (q : K) : Matrix (Fin 6) (Fin 6) K := 1 - (q + q⁻¹)⁻¹ • (isoF q * isoE q)

/-- Isospin `I = 1` projector on the `uds` block. -/
def isoTriplet6 (q : K) : Matrix (Fin 6) (Fin 6) K := (q + q⁻¹)⁻¹ • (isoF q * isoE q)

/-- The weighted Murphy operator on the `uds` block. -/
def murphy6 (q wu wd ws : K) : Matrix (Fin 6) (Fin 6) K :=
  Matrix.diagonal ![wu, wu, wd, wd, ws, ws]
    + Matrix.diagonal ![wd, ws, wu, ws, wu, wd] * (blk6S1 q * blk6S1 q)
    + Matrix.diagonal ![ws, wd, ws, wu, wd, wu] * (blk6S2 q * blk6S1 q * blk6S1 q * blk6S2 q)

/-! ### Explicit forms (each entry checked by `field_simp; ring`) -/

theorem s1s2_eq (q : K) (hq : q ≠ 0) :
    blk6S1 q * blk6S2 q =
    (!![(0), (0), (0), (1), (0), (0);
     (0), (0), (0), (0), (0), (1);
     (0), (1), (0), (q^2 - 1)/(q), (0), (0);
     (0), (0), (0), (0), (1), (q^2 - 1)/(q);
     (1), (q^2 - 1)/(q), (0), (0), (0), (q^2 - 1)/(q);
     (0), (0), (1), (q^2 - 1)/(q), (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2)] : Matrix (Fin 6) (Fin 6) K) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1, blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem s2s1_eq (q : K) (hq : q ≠ 0) :
    blk6S2 q * blk6S1 q =
    (!![(0), (0), (0), (0), (1), (0);
     (0), (0), (1), (0), (q^2 - 1)/(q), (0);
     (0), (0), (0), (0), (0), (1);
     (1), (0), (q^2 - 1)/(q), (0), (0), (q^2 - 1)/(q);
     (0), (0), (0), (1), (0), (q^2 - 1)/(q);
     (0), (1), (0), (q^2 - 1)/(q), (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2)] : Matrix (Fin 6) (Fin 6) K) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1, blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem s1s2s1_eq (q : K) (hq : q ≠ 0) :
    blk6S1 q * blk6S2 q * blk6S1 q =
    (!![(0), (0), (0), (0), (0), (1);
     (0), (0), (0), (1), (0), (q^2 - 1)/(q);
     (0), (0), (0), (0), (1), (q^2 - 1)/(q);
     (0), (1), (0), (q^2 - 1)/(q), (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2);
     (0), (0), (1), (q^2 - 1)/(q), (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2);
     (1), (q^2 - 1)/(q), (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2), (q^4 - 2*q^2 + 1)/(q^2), (q^6 - 2*q^4 + 2*q^2 - 1)/(q^3)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [s1s2_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem s1s1_eq (q : K) (hq : q ≠ 0) :
    blk6S1 q * blk6S1 q =
    (!![(1), (0), (q^2 - 1)/(q), (0), (0), (0);
     (0), (1), (0), (0), (q^2 - 1)/(q), (0);
     (q^2 - 1)/(q), (0), (q^4 - q^2 + 1)/(q^2), (0), (0), (0);
     (0), (0), (0), (1), (0), (q^2 - 1)/(q);
     (0), (q^2 - 1)/(q), (0), (0), (q^4 - q^2 + 1)/(q^2), (0);
     (0), (0), (0), (q^2 - 1)/(q), (0), (q^4 - q^2 + 1)/(q^2)] : Matrix (Fin 6) (Fin 6) K) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem s2s1s1_eq (q : K) (hq : q ≠ 0) :
    blk6S2 q * blk6S1 q * blk6S1 q =
    (!![(0), (1), (0), (0), (q^2 - 1)/(q), (0);
     (1), (q^2 - 1)/(q), (q^2 - 1)/(q), (0), (q^4 - 2*q^2 + 1)/(q^2), (0);
     (0), (0), (0), (1), (0), (q^2 - 1)/(q);
     (q^2 - 1)/(q), (0), (q^4 - q^2 + 1)/(q^2), (q^2 - 1)/(q), (0), (q^4 - 2*q^2 + 1)/(q^2);
     (0), (0), (0), (q^2 - 1)/(q), (0), (q^4 - q^2 + 1)/(q^2);
     (0), (q^2 - 1)/(q), (0), (q^4 - 2*q^2 + 1)/(q^2), (q^4 - q^2 + 1)/(q^2), (q^6 - 2*q^4 + 2*q^2 - 1)/(q^3)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [s2s1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem L3_eq (q : K) (hq : q ≠ 0) :
    blk6S2 q * blk6S1 q * blk6S1 q * blk6S2 q =
    (!![(1), (q^2 - 1)/(q), (0), (0), (0), (q^2 - 1)/(q);
     (q^2 - 1)/(q), (q^4 - q^2 + 1)/(q^2), (0), (q^2 - 1)/(q), (0), (q^4 - 2*q^2 + 1)/(q^2);
     (0), (0), (1), (q^2 - 1)/(q), (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2);
     (0), (q^2 - 1)/(q), (q^2 - 1)/(q), (2*q^4 - 3*q^2 + 2)/(q^2), (q^4 - 2*q^2 + 1)/(q^2), (q^6 - 3*q^4 + 3*q^2 - 1)/(q^3);
     (0), (0), (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2), (q^4 - q^2 + 1)/(q^2), (q^6 - 2*q^4 + 2*q^2 - 1)/(q^3);
     (q^2 - 1)/(q), (q^4 - 2*q^2 + 1)/(q^2), (q^4 - 2*q^2 + 1)/(q^2), (q^6 - 3*q^4 + 3*q^2 - 1)/(q^3), (q^6 - 2*q^4 + 2*q^2 - 1)/(q^3), (q^8 - 2*q^6 + 3*q^4 - 2*q^2 + 1)/(q^4)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [s2s1s1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem heckeSym_eq (q : K) (hq : q ≠ 0) :
    heckeSum6 q q =
    (!![(1), (q), (q), (q^2), (q^2), (q^3);
     (q), (q^2), (q^2), (q^3), (q^3), (q^4);
     (q), (q^2), (q^2), (q^3), (q^3), (q^4);
     (q^2), (q^3), (q^3), (q^4), (q^4), (q^5);
     (q^2), (q^3), (q^3), (q^4), (q^4), (q^5);
     (q^3), (q^4), (q^4), (q^5), (q^5), (q^6)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [heckeSum6, s1s2s1_eq q hq, s1s2_eq q hq, s2s1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1, blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem heckeAnti_eq (q : K) (hq : q ≠ 0) :
    heckeSum6 q (-q⁻¹) =
    (!![(1), (-1)/(q), (-1)/(q), (1)/(q^2), (1)/(q^2), (-1)/(q^3);
     (-1)/(q), (1)/(q^2), (1)/(q^2), (-1)/(q^3), (-1)/(q^3), (1)/(q^4);
     (-1)/(q), (1)/(q^2), (1)/(q^2), (-1)/(q^3), (-1)/(q^3), (1)/(q^4);
     (1)/(q^2), (-1)/(q^3), (-1)/(q^3), (1)/(q^4), (1)/(q^4), (-1)/(q^5);
     (1)/(q^2), (-1)/(q^3), (-1)/(q^3), (1)/(q^4), (1)/(q^4), (-1)/(q^5);
     (-1)/(q^3), (1)/(q^4), (1)/(q^4), (-1)/(q^5), (-1)/(q^5), (1)/(q^6)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [heckeSum6, s1s2s1_eq q hq, s1s2_eq q hq, s2s1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1, blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem octetProj6_eq (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    octetProj6 q =
    (!![(2*q^2)/((q^4 + q^2 + 1)), (q^3 - q)/((q^4 + q^2 + 1)), (q^3 - q)/((q^4 + q^2 + 1)), (-q^2)/((q^4 + q^2 + 1)), (-q^2)/((q^4 + q^2 + 1)), (0);
     (q^3 - q)/((q^4 + q^2 + 1)), (q^4 + 1)/((q^4 + q^2 + 1)), (-q^2)/((q^4 + q^2 + 1)), (0), (0), (-q^2)/((q^4 + q^2 + 1));
     (q^3 - q)/((q^4 + q^2 + 1)), (-q^2)/((q^4 + q^2 + 1)), (q^4 + 1)/((q^4 + q^2 + 1)), (0), (0), (-q^2)/((q^4 + q^2 + 1));
     (-q^2)/((q^4 + q^2 + 1)), (0), (0), (q^4 + 1)/((q^4 + q^2 + 1)), (-q^2)/((q^4 + q^2 + 1)), (-q^3 + q)/((q^4 + q^2 + 1));
     (-q^2)/((q^4 + q^2 + 1)), (0), (0), (-q^2)/((q^4 + q^2 + 1)), (q^4 + 1)/((q^4 + q^2 + 1)), (-q^3 + q)/((q^4 + q^2 + 1));
     (0), (-q^2)/((q^4 + q^2 + 1)), (-q^2)/((q^4 + q^2 + 1)), (-q^3 + q)/((q^4 + q^2 + 1)), (-q^3 + q)/((q^4 + q^2 + 1)), (2*q^2)/((q^4 + q^2 + 1))] : Matrix (Fin 6) (Fin 6) K) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [octetProj6, heckeSym_eq q hq, heckeAnti_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [heckeNorm, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem FE_eq (q : K) (hq : q ≠ 0) :
    isoF q * isoE q =
    (!![(1)/(q), (0), (1), (0), (0), (0);
     (0), (1)/(q), (0), (1), (0), (0);
     (1), (0), (q), (0), (0), (0);
     (0), (1), (0), (q), (0), (0);
     (0), (0), (0), (0), (1)/(q), (1);
     (0), (0), (0), (0), (1), (q)] : Matrix (Fin 6) (Fin 6) K) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [isoF, isoE, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem isoSinglet6_eq (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    isoSinglet6 q =
    (!![(q^2)/(q^2 + 1), (0), (-q)/(q^2 + 1), (0), (0), (0);
     (0), (q^2)/(q^2 + 1), (0), (-q)/(q^2 + 1), (0), (0);
     (-q)/(q^2 + 1), (0), (1)/(q^2 + 1), (0), (0), (0);
     (0), (-q)/(q^2 + 1), (0), (1)/(q^2 + 1), (0), (0);
     (0), (0), (0), (0), (q^2)/(q^2 + 1), (-q)/(q^2 + 1);
     (0), (0), (0), (0), (-q)/(q^2 + 1), (1)/(q^2 + 1)] : Matrix (Fin 6) (Fin 6) K) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [isoSinglet6, FE_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem isoTriplet6_eq (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    isoTriplet6 q =
    (!![(1)/(q^2 + 1), (0), (q)/(q^2 + 1), (0), (0), (0);
     (0), (1)/(q^2 + 1), (0), (q)/(q^2 + 1), (0), (0);
     (q)/(q^2 + 1), (0), (q^2)/(q^2 + 1), (0), (0), (0);
     (0), (q)/(q^2 + 1), (0), (q^2)/(q^2 + 1), (0), (0);
     (0), (0), (0), (0), (1)/(q^2 + 1), (q)/(q^2 + 1);
     (0), (0), (0), (0), (q)/(q^2 + 1), (q^2)/(q^2 + 1)] : Matrix (Fin 6) (Fin 6) K) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [isoTriplet6, FE_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem lambdaProj_eq (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    octetProj6 q * isoSinglet6 q =
    (!![(q^2)/((q^4 + q^2 + 1)), (q^5)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q)/((q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^3)/((q^2 + 1)*(q^4 + q^2 + 1));
     (q^5)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^6 + q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^5 - q)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1));
     (-q)/((q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (1)/((q^4 + q^2 + 1)), (q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1));
     (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^5 - q)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^4 + 1)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (q)/((q^2 + 1)*(q^4 + q^2 + 1));
     (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^4)/((q^4 + q^2 + 1)), (-q^3)/((q^4 + q^2 + 1));
     (q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (q)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^3)/((q^4 + q^2 + 1)), (q^2)/((q^4 + q^2 + 1))] : Matrix (Fin 6) (Fin 6) K) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [octetProj6_eq q hq hq1 hq3, isoSinglet6_eq q hq hq1 hq3]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem sigma0Proj_eq (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    octetProj6 q * isoTriplet6 q =
    (!![(q^2)/((q^4 + q^2 + 1)), (-q)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^3)/((q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1));
     (-q)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^4 + 1)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^5 + q)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1));
     (q^3)/((q^4 + q^2 + 1)), (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^4)/((q^4 + q^2 + 1)), (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1));
     (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^5 + q)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (q^6 + q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^5)/((q^2 + 1)*(q^4 + q^2 + 1));
     (-q^2)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (1)/((q^4 + q^2 + 1)), (q)/((q^4 + q^2 + 1));
     (-q^3)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^4)/((q^2 + 1)*(q^4 + q^2 + 1)), (-q^5)/((q^2 + 1)*(q^4 + q^2 + 1)), (q)/((q^4 + q^2 + 1)), (q^2)/((q^4 + q^2 + 1))] : Matrix (Fin 6) (Fin 6) K) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [octetProj6_eq q hq hq1 hq3, isoTriplet6_eq q hq hq1 hq3]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct] <;>
    (try field_simp) <;> ring

theorem murphy6_eq (q wu wd ws : K) (hq : q ≠ 0) :
    murphy6 q wu wd ws =
    (!![(wd + ws + wu), (q^2*ws - ws)/(q), (q^2*wd - wd)/(q), (0), (0), (q^2*ws - ws)/(q);
     (q^2*wd - wd)/(q), (q^4*wd - q^2*wd + q^2*ws + q^2*wu + wd)/(q^2), (0), (q^2*wd - wd)/(q), (q^2*ws - ws)/(q), (q^4*wd - 2*q^2*wd + wd)/(q^2);
     (q^2*wu - wu)/(q), (0), (q^4*wu + q^2*wd + q^2*ws - q^2*wu + wu)/(q^2), (q^2*ws - ws)/(q), (q^2*ws - ws)/(q), (q^4*ws - 2*q^2*ws + ws)/(q^2);
     (0), (q^2*wu - wu)/(q), (q^2*wu - wu)/(q), (2*q^4*wu + q^2*wd + q^2*ws - 3*q^2*wu + 2*wu)/(q^2), (q^4*wu - 2*q^2*wu + wu)/(q^2), (q^6*wu + q^4*ws - 3*q^4*wu - q^2*ws + 3*q^2*wu - wu)/(q^3);
     (0), (q^2*wu - wu)/(q), (q^2*wd - wd)/(q), (q^4*wd - 2*q^2*wd + wd)/(q^2), (q^4*wd + q^4*wu - q^2*wd + q^2*ws - q^2*wu + wd + wu)/(q^2), (q^6*wd - 2*q^4*wd + 2*q^2*wd - wd)/(q^3);
     (q^2*wu - wu)/(q), (q^4*wu - 2*q^2*wu + wu)/(q^2), (q^4*wu - 2*q^2*wu + wu)/(q^2), (q^6*wu + q^4*wd - 3*q^4*wu - q^2*wd + 3*q^2*wu - wu)/(q^3), (q^6*wu - 2*q^4*wu + 2*q^2*wu - wu)/(q^3), (q^8*wu + q^6*wd - 2*q^6*wu - q^4*wd + q^4*ws + 3*q^4*wu + q^2*wd - 2*q^2*wu + wu)/(q^4)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [murphy6, L3_eq q hq, s1s1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_six, Matrix.diagonal] <;>
    (try field_simp) <;> ring

/-! ### Projector checks -/

theorem octetProj6_idem (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    octetProj6 q * octetProj6 q = octetProj6 q := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [octetProj6_eq q hq hq1 hq3]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three] <;>
    (try field_simp) <;> ring

theorem octetProj6_comm_s1 (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    octetProj6 q * blk6S1 q = blk6S1 q * octetProj6 q := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [octetProj6_eq q hq hq1 hq3]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [blk6S1, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three] <;>
    (try field_simp) <;> ring

theorem octetProj6_comm_s2 (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    octetProj6 q * blk6S2 q = blk6S2 q * octetProj6 q := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [octetProj6_eq q hq hq1 hq3]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three] <;>
    (try field_simp) <;> ring

theorem isoSinglet6_idem (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    isoSinglet6 q * isoSinglet6 q = isoSinglet6 q := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [isoSinglet6_eq q hq hq1 hq3]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three] <;>
    (try field_simp) <;> ring

/-- The isospin Casimir part `FE` commutes with `σ₁` (the coproduct is the one that commutes
with the braiding). -/
theorem FE_comm_s1 (q : K) (hq : q ≠ 0) :
    (isoF q * isoE q) * blk6S1 q = blk6S1 q * (isoF q * isoE q) := by
  rw [FE_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [blk6S1, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three] <;>
    (try field_simp) <;> ring

theorem FE_comm_s2 (q : K) (hq : q ≠ 0) :
    (isoF q * isoE q) * blk6S2 q = blk6S2 q * (isoF q * isoE q) := by
  rw [FE_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three] <;>
    (try field_simp) <;> ring

/-! ### `Λ` and `Σ⁰` -/

/-- Mass of `Λ`: `tr(P_oct P_{I=0} M_w) / tr(P_oct P_{I=0})`. -/
def massLambda (q wu wd ws : K) : K :=
  (octetProj6 q * isoSinglet6 q * murphy6 q wu wd ws).trace / (octetProj6 q * isoSinglet6 q).trace

/-- Mass of `Σ⁰`: `tr(P_oct P_{I=1} M_w) / tr(P_oct P_{I=1})`. -/
def massSigma0 (q wu wd ws : K) : K :=
  (octetProj6 q * isoTriplet6 q * murphy6 q wu wd ws).trace / (octetProj6 q * isoTriplet6 q).trace

theorem tr_lambdaProj (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (octetProj6 q * isoSinglet6 q).trace = 2 := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [lambdaProj_eq q hq hq1 hq3]
  simp [Matrix.trace, Fin.sum_univ_six, Fin.sum_univ_three]
  field_simp
  ring

theorem tr_sigma0Proj (q : K) (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (octetProj6 q * isoTriplet6 q).trace = 2 := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [sigma0Proj_eq q hq hq1 hq3]
  simp [Matrix.trace, Fin.sum_univ_six, Fin.sum_univ_three]
  field_simp
  ring

theorem massLambda_eq (q wu wd ws : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massLambda q wu wd ws = (q^10*wd + q^10*wu + q^8*wd + 3*q^8*ws + 2*q^8*wu + 2*q^6*wd + 6*q^6*ws + 2*q^6*wu + 4*q^4*wd + 3*q^4*ws + 3*q^4*wu + 4*q^2*wd + 2*q^2*wu + 2*wu)/(q^2*(q^2 + 1)*(q^4 + q^2 + 1)) / 2 := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hd : q ^ 8 + 2 * q ^ 6 + 2 * q ^ 4 + q ^ 2 ≠ 0 := by
    have : q ^ 8 + 2 * q ^ 6 + 2 * q ^ 4 + q ^ 2 = q ^ 2 * ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
      ring
    rw [this]; exact mul_ne_zero (pow_ne_zero 2 hq) (mul_ne_zero hq1 hq3)
  rw [massLambda, tr_lambdaProj q hq hq1 hq3, lambdaProj_eq q hq hq1 hq3, murphy6_eq q wu wd ws hq]
  simp [Matrix.trace, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.mul_apply, Matrix.vecMul, dotProduct]
  field_simp
  ring

theorem massSigma0_eq (q wu wd ws : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massSigma0 q wu wd ws = (2*q^10*wu + 4*q^8*wd + 2*q^8*wu + 4*q^6*wd + 3*q^6*ws + 3*q^6*wu + 2*q^4*wd + 6*q^4*ws + 2*q^4*wu + q^2*wd + 3*q^2*ws + 2*q^2*wu + wd + wu)/(q^2*(q^2 + 1)*(q^4 + q^2 + 1)) / 2 := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hd : q ^ 8 + 2 * q ^ 6 + 2 * q ^ 4 + q ^ 2 ≠ 0 := by
    have : q ^ 8 + 2 * q ^ 6 + 2 * q ^ 4 + q ^ 2 = q ^ 2 * ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
      ring
    rw [this]; exact mul_ne_zero (pow_ne_zero 2 hq) (mul_ne_zero hq1 hq3)
  rw [massSigma0, tr_sigma0Proj q hq hq1 hq3, sigma0Proj_eq q hq hq1 hq3, murphy6_eq q wu wd ws hq]
  simp [Matrix.trace, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.mul_apply, Matrix.vecMul, dotProduct]
  field_simp
  ring

/-! ## The `{a, a, b}` blocks: `N`, `Σ⁺`, `Ξ⁰` -/

/-- Hecke sum on a 3-dim block. -/
def heckeSum3 (q ea eb c : K) : Matrix (Fin 3) (Fin 3) K :=
  1 + c • (blockS1 q ea eb + blockS2 q ea eb)
    + c ^ 2 • (blockS1 q ea eb * blockS2 q ea eb + blockS2 q ea eb * blockS1 q ea eb)
    + c ^ 3 • (blockS1 q ea eb * blockS2 q ea eb * blockS1 q ea eb)

/-- Octet projector on a 3-dim block (same normalisation as `octetProj6`). -/
def octetProj3 (q ea eb : K) : Matrix (Fin 3) (Fin 3) K :=
  1 - (heckeNorm q)⁻¹ • heckeSum3 q ea eb q - (q ^ 6 * (heckeNorm q)⁻¹) • heckeSum3 q ea eb (-q⁻¹)

/-- Weighted Murphy operator on the block `aab, aba, baa` (weight `A` on `a`, `B` on `b`). -/
def murphy3 (q ea eb A B : K) : Matrix (Fin 3) (Fin 3) K :=
  Matrix.diagonal ![A, A, B] + Matrix.diagonal ![A, B, A] * (blockS1 q ea eb * blockS1 q ea eb)
    + Matrix.diagonal ![B, A, A]
      * (blockS2 q ea eb * blockS1 q ea eb * blockS1 q ea eb * blockS2 q ea eb)

def octetMass3 (q ea eb A B : K) : K :=
  (octetProj3 q ea eb * murphy3 q ea eb A B).trace / (octetProj3 q ea eb).trace

/-- `N = uud`: block `{u, u, d}`, Jimbo coefficients `(jc q u d, jc q d u) = (0, h)`. -/
def massN (q wu wd : K) : K := octetMass3 q 0 (q - q⁻¹) wu wd
/-- `Σ⁺ = uus`: block `{u, u, s}`, coefficients `(0, h)`. -/
def massSigmaPlus (q wu ws : K) : K := octetMass3 q 0 (q - q⁻¹) wu ws
/-- `Ξ⁰ = uss`: block `{s, s, u}` (`a = s`, `b = u`), coefficients `(h, 0)`. -/
def massXi (q wu ws : K) : K := octetMass3 q (q - q⁻¹) 0 ws wu

theorem massSigmaPlus_eq_massN (q A B : K) : massSigmaPlus q A B = massN q A B := rfl

theorem massN_eq (q A B : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massN q A B = (2*A*q^8 + 4*A*q^6 + 3*A*q^4 + A*q^2 + 2*A + 3*B*q^4 + 3*B*q^2)
      / (2 * q ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have htr : (octetProj3 q 0 (q - q⁻¹)).trace = 2 := by
    simp [octetProj3, heckeNorm, heckeSum3, blockS1, blockS2, Matrix.trace, Fin.sum_univ_three,
      Matrix.mul_apply]
    field_simp
    ring
  rw [massN, octetMass3, htr]
  simp [octetProj3, heckeNorm, heckeSum3, murphy3, blockS1, blockS2, Matrix.trace,
    Fin.sum_univ_three, Matrix.mul_apply, Matrix.diagonal]
  field_simp
  ring

theorem massXi_eq (q wu ws : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massXi q wu ws = (ws*q^4 + 3*ws*q^2 + wu*q^4 - wu*q^2 + 2*wu) / (2 * q ^ 2) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have htr : (octetProj3 q (q - q⁻¹) 0).trace = 2 := by
    simp [octetProj3, heckeNorm, heckeSum3, blockS1, blockS2, Matrix.trace, Fin.sum_univ_three,
      Matrix.mul_apply]
    field_simp
    ring
  rw [massXi, octetMass3, htr]
  simp [octetProj3, heckeNorm, heckeSum3, murphy3, blockS1, blockS2, Matrix.trace,
    Fin.sum_univ_three, Matrix.mul_apply, Matrix.diagonal]
  field_simp
  ring

/-! ## GMO and the `Λ`–`Σ⁰` order -/

/-- **`Ξ − N`** at isospin-symmetric weights `w_u = w_d = a`, `w_s = a + δ`. -/
theorem xi_minus_n (q a δ : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massXi q a (a + δ) - massN q a a = δ * (q ^ 2 + 3) / 2 := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massXi_eq q a (a + δ) hq h2 hq1 hq3, massN_eq q a a hq h2 hq1 hq3]
  field_simp
  ring

/-- **q-deformed GMO** of the weighted Murphy operator (order `u < d < s`). -/
theorem gmo_isospin_symmetric (q a δ : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    2 * (massN q a a + massXi q a (a + δ)) - 3 * massLambda q a a (a + δ)
        - massSigmaPlus q a (a + δ)
      = δ * (q ^ 2 - 1) ^ 2 * (2 * q ^ 2 + 3) / (2 * (q ^ 4 + q ^ 2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massSigmaPlus_eq_massN, massN_eq q a a hq h2 hq1 hq3, massN_eq q a (a + δ) hq h2 hq1 hq3,
    massXi_eq q a (a + δ) hq h2 hq1 hq3, massLambda_eq q a a (a + δ) hq h2 hq1 hq3]
  field_simp
  ring

/-- **`Σ⁰ − Λ`** at isospin-symmetric weights. -/
theorem sigma0_minus_lambda (q a δ : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massSigma0 q a a (a + δ) - massLambda q a a (a + δ)
      = -(3 * δ * (q ^ 4 - 1)) / (2 * (q ^ 4 + q ^ 2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massSigma0_eq q a a (a + δ) hq h2 hq1 hq3, massLambda_eq q a a (a + δ) hq h2 hq1 hq3]
  field_simp
  ring

/-- **At `q = 1` GMO holds for isospin-symmetric weights**; for general weights the defect is
pure isospin breaking `w_u − w_d`. -/
theorem gmo_at_one (wu wd ws : K) (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) :
    2 * (massN 1 wu wd + massXi 1 wu ws) - 3 * massLambda 1 wu wd ws - massSigmaPlus 1 wu ws
      = wu - wd := by
  have hq1 : (1 : K) ^ 2 + 1 ≠ 0 := by norm_num; exact h2
  have hq3 : (1 : K) ^ 4 + 1 ^ 2 + 1 ≠ 0 := by norm_num; exact h3
  rw [massSigmaPlus_eq_massN, massN_eq 1 wu wd one_ne_zero h2 hq1 hq3, massN_eq 1 wu ws one_ne_zero h2 hq1 hq3,
    massXi_eq 1 wu ws one_ne_zero h2 hq1 hq3, massLambda_eq 1 wu wd ws one_ne_zero h2 hq1 hq3]
  have h6 : (6 : K) ≠ 0 := by
    have := mul_ne_zero h2 h3; norm_num at this; exact this
  have h12 : (12 : K) ≠ 0 := by
    have := mul_ne_zero h2 h6; norm_num at this; exact this
  norm_num
  field_simp
  ring

/-- **The operator puts `Λ` above `Σ⁰`.**  For `q > 1` and the strange weight heavier
(`δ > 0`, so `Ξ > N` by `xi_minus_n`), `Σ⁰ − Λ < 0`.  The data have `Σ⁰ > Λ`. -/
theorem lambda_above_sigma0 {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (q a δ : F) (hq : 1 < q) (hδ : 0 < δ) :
    massSigma0 q a a (a + δ) < massLambda q a a (a + δ) ∧ massN q a a < massXi q a (a + δ) := by
  have hq0 : q ≠ 0 := by positivity
  have h2 : (2 : F) ≠ 0 := two_ne_zero
  have hq1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0 := by positivity
  constructor
  · have h := sigma0_minus_lambda q a δ hq0 h2 hq1 hq3
    have hneg : -(3 * δ * (q ^ 4 - 1)) / (2 * (q ^ 4 + q ^ 2 + 1)) < 0 := by
      apply div_neg_of_neg_of_pos
      · have : 1 < q ^ 4 := one_lt_pow₀ hq (by norm_num)
        nlinarith
      · positivity
    linarith
  · have h := xi_minus_n q a δ hq0 h2 hq1 hq3
    have : 0 < δ * (q ^ 2 + 3) / 2 := by positivity
    linarith

/-! ## Time orientation: the reversed operator (`σ⁻¹` in the Murphy elements)

Owner ruling 2026-12-04 (card "Which time orientation should the Murphy mass operator use for
GMO and Λ–Σ?", answer *"Record both, adopt neither"*): both orientations are proved; neither
is adopted.  By the Hecke relation `σ² = (q − q⁻¹)σ + 1`, `σ⁻¹ = σ − (q − q⁻¹)`, so no matrix
inverse is needed. -/

/-- `σ₁⁻¹` on the `uds` block. -/
def blk6S1inv (q : K) : Matrix (Fin 6) (Fin 6) K := blk6S1 q - (q - q⁻¹) • (1 : Matrix (Fin 6) (Fin 6) K)
/-- `σ₂⁻¹` on the `uds` block. -/
def blk6S2inv (q : K) : Matrix (Fin 6) (Fin 6) K := blk6S2 q - (q - q⁻¹) • (1 : Matrix (Fin 6) (Fin 6) K)

theorem blk6S1_mul_inv (q : K) (hq : q ≠ 0) : blk6S1 q * blk6S1inv q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1inv, blk6S1, Matrix.mul_apply, Fin.sum_univ_six, Matrix.one_apply,
      Matrix.sub_apply, Matrix.smul_apply] <;> (try field_simp) <;> ring

theorem blk6S2_mul_inv (q : K) (hq : q ≠ 0) : blk6S2 q * blk6S2inv q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S2inv, blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Matrix.one_apply,
      Matrix.sub_apply, Matrix.smul_apply] <;> (try field_simp) <;> ring

/-- The reversed weighted Murphy operator on the `uds` block. -/
def murphy6Rev (q wu wd ws : K) : Matrix (Fin 6) (Fin 6) K :=
  Matrix.diagonal ![wu, wu, wd, wd, ws, ws]
    + Matrix.diagonal ![wd, ws, wu, ws, wu, wd] * (blk6S1inv q * blk6S1inv q)
    + Matrix.diagonal ![ws, wd, ws, wu, wd, wu]
      * (blk6S2inv q * blk6S1inv q * blk6S1inv q * blk6S2inv q)

theorem t1t1_eq (q : K) (hq : q ≠ 0) :
    blk6S1inv q * blk6S1inv q =
    (!![(q^4 - q^2 + 1)/(q^2), (0), (1 - q^2)/(q), (0), (0), (0);
     (0), (q^4 - q^2 + 1)/(q^2), (0), (0), (1 - q^2)/(q), (0);
     (1 - q^2)/(q), (0), (1)/(1), (0), (0), (0);
     (0), (0), (0), (q^4 - q^2 + 1)/(q^2), (0), (1 - q^2)/(q);
     (0), (1 - q^2)/(q), (0), (0), (1)/(1), (0);
     (0), (0), (0), (1 - q^2)/(q), (0), (1)/(1)] : Matrix (Fin 6) (Fin 6) K) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S1inv, blk6S1, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct, Matrix.sub_apply, Matrix.smul_apply] <;>
    (try field_simp) <;> ring

theorem t2t1t1_eq (q : K) (hq : q ≠ 0) :
    blk6S2inv q * blk6S1inv q * blk6S1inv q =
    (!![(-q^6 + 2*q^4 - 2*q^2 + 1)/(q^3), (q^4 - q^2 + 1)/(q^2), (q^4 - 2*q^2 + 1)/(q^2), (0), (1 - q^2)/(q), (0);
     (q^4 - q^2 + 1)/(q^2), (0), (1 - q^2)/(q), (0), (0), (0);
     (q^4 - 2*q^2 + 1)/(q^2), (0), (1 - q^2)/(q), (q^4 - q^2 + 1)/(q^2), (0), (1 - q^2)/(q);
     (1 - q^2)/(q), (0), (1)/(1), (0), (0), (0);
     (0), (q^4 - 2*q^2 + 1)/(q^2), (0), (1 - q^2)/(q), (1 - q^2)/(q), (1)/(1);
     (0), (1 - q^2)/(q), (0), (0), (1)/(1), (0)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [Matrix.mul_assoc, t1t1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S2inv, blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct, Matrix.sub_apply, Matrix.smul_apply] <;>
    (try field_simp) <;> ring

theorem tL3_eq (q : K) (hq : q ≠ 0) :
    blk6S2inv q * blk6S1inv q * blk6S1inv q * blk6S2inv q =
    (!![(q^8 - 2*q^6 + 3*q^4 - 2*q^2 + 1)/(q^4), (-q^6 + 2*q^4 - 2*q^2 + 1)/(q^3), (-q^6 + 3*q^4 - 3*q^2 + 1)/(q^3), (q^4 - 2*q^2 + 1)/(q^2), (q^4 - 2*q^2 + 1)/(q^2), (1 - q^2)/(q);
     (-q^6 + 2*q^4 - 2*q^2 + 1)/(q^3), (q^4 - q^2 + 1)/(q^2), (q^4 - 2*q^2 + 1)/(q^2), (1 - q^2)/(q), (0), (0);
     (-q^6 + 3*q^4 - 3*q^2 + 1)/(q^3), (q^4 - 2*q^2 + 1)/(q^2), (2*q^4 - 3*q^2 + 2)/(q^2), (1 - q^2)/(q), (1 - q^2)/(q), (0);
     (q^4 - 2*q^2 + 1)/(q^2), (1 - q^2)/(q), (1 - q^2)/(q), (1)/(1), (0), (0);
     (q^4 - 2*q^2 + 1)/(q^2), (0), (1 - q^2)/(q), (0), (q^4 - q^2 + 1)/(q^2), (1 - q^2)/(q);
     (1 - q^2)/(q), (0), (0), (0), (1 - q^2)/(q), (1)/(1)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [t2t1t1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [blk6S2inv, blk6S2, Matrix.mul_apply, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.vecMul, dotProduct, Matrix.sub_apply, Matrix.smul_apply] <;>
    (try field_simp) <;> ring

theorem murphy6Rev_eq (q wu wd ws : K) (hq : q ≠ 0) :
    murphy6Rev q wu wd ws =
    (!![(q^8*ws + q^6*wd - 2*q^6*ws - q^4*wd + 3*q^4*ws + q^4*wu + q^2*wd - 2*q^2*ws + ws)/(q^4), (-q^6*ws + 2*q^4*ws - 2*q^2*ws + ws)/(q^3), (-q^6*ws - q^4*wd + 3*q^4*ws + q^2*wd - 3*q^2*ws + ws)/(q^3), (q^4*ws - 2*q^2*ws + ws)/(q^2), (q^4*ws - 2*q^2*ws + ws)/(q^2), (-q^2*ws + ws)/(q);
     (-q^6*wd + 2*q^4*wd - 2*q^2*wd + wd)/(q^3), (q^4*wd + q^4*ws - q^2*wd - q^2*ws + q^2*wu + wd + ws)/(q^2), (q^4*wd - 2*q^2*wd + wd)/(q^2), (-q^2*wd + wd)/(q), (-q^2*ws + ws)/(q), (0);
     (-q^6*ws + 3*q^4*ws - q^4*wu - 3*q^2*ws + q^2*wu + ws)/(q^3), (q^4*ws - 2*q^2*ws + ws)/(q^2), (2*q^4*ws + q^2*wd - 3*q^2*ws + q^2*wu + 2*ws)/(q^2), (-q^2*ws + ws)/(q), (-q^2*ws + ws)/(q), (0);
     (q^4*wu - 2*q^2*wu + wu)/(q^2), (-q^2*wu + wu)/(q), (-q^2*wu + wu)/(q), (q^4*ws + q^2*wd - q^2*ws + q^2*wu + ws)/(q^2), (0), (-q^2*ws + ws)/(q);
     (q^4*wd - 2*q^2*wd + wd)/(q^2), (-q^2*wu + wu)/(q), (-q^2*wd + wd)/(q), (0), (q^4*wd - q^2*wd + q^2*ws + q^2*wu + wd)/(q^2), (-q^2*wd + wd)/(q);
     (-q^2*wu + wu)/(q), (0), (0), (-q^2*wd + wd)/(q), (-q^2*wu + wu)/(q), (wd + ws + wu)/(1)] : Matrix (Fin 6) (Fin 6) K) := by
  rw [murphy6Rev, tL3_eq q hq, t1t1_eq q hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_six, Matrix.diagonal] <;>
    (try field_simp) <;> ring

def massLambdaRev (q wu wd ws : K) : K :=
  (octetProj6 q * isoSinglet6 q * murphy6Rev q wu wd ws).trace / (octetProj6 q * isoSinglet6 q).trace

def massSigma0Rev (q wu wd ws : K) : K :=
  (octetProj6 q * isoTriplet6 q * murphy6Rev q wu wd ws).trace / (octetProj6 q * isoTriplet6 q).trace

theorem massLambdaRev_eq (q wu wd ws : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massLambdaRev q wu wd ws = (q^10*wd + q^10*ws + 2*q^8*wd + q^8*ws + 3*q^8*wu + 5*q^6*wd + 2*q^6*ws + 3*q^6*wu + q^4*wd + 3*q^4*ws + 6*q^4*wu + 3*q^2*wd + 3*q^2*ws + 2*ws)/(2*q^2*(q^2 + 1)*(q^4 + q^2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massLambdaRev, tr_lambdaProj q hq hq1 hq3, lambdaProj_eq q hq hq1 hq3, murphy6Rev_eq q wu wd ws hq]
  simp [Matrix.trace, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.mul_apply, Matrix.vecMul, dotProduct]
  field_simp
  ring

theorem massSigma0Rev_eq (q wu wd ws : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massSigma0Rev q wu wd ws = (2*q^10*ws + 3*q^8*wd + 3*q^8*ws + q^6*wd + 3*q^6*ws + 6*q^6*wu + 5*q^4*wd + 2*q^4*ws + 3*q^4*wu + 2*q^2*wd + q^2*ws + 3*q^2*wu + wd + ws)/(2*q^2*(q^2 + 1)*(q^4 + q^2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massSigma0Rev, tr_sigma0Proj q hq hq1 hq3, sigma0Proj_eq q hq hq1 hq3, murphy6Rev_eq q wu wd ws hq]
  simp [Matrix.trace, Fin.sum_univ_six, Fin.sum_univ_three, Matrix.mul_apply, Matrix.vecMul, dotProduct]
  field_simp
  ring

/-- Reversed Murphy operator on a 3-dim block (`σ⁻¹ = σ − (q − q⁻¹)`). -/
def murphy3Rev (q ea eb A B : K) : Matrix (Fin 3) (Fin 3) K :=
  let t1 := blockS1 q ea eb - (q - q⁻¹) • (1 : Matrix (Fin 3) (Fin 3) K)
  let t2 := blockS2 q ea eb - (q - q⁻¹) • (1 : Matrix (Fin 3) (Fin 3) K)
  Matrix.diagonal ![A, A, B] + Matrix.diagonal ![A, B, A] * (t1 * t1)
    + Matrix.diagonal ![B, A, A] * (t2 * t1 * t1 * t2)

def octetMass3Rev (q ea eb A B : K) : K :=
  (octetProj3 q ea eb * murphy3Rev q ea eb A B).trace / (octetProj3 q ea eb).trace

def massNRev (q wu wd : K) : K := octetMass3Rev q 0 (q - q⁻¹) wu wd
def massXiRev (q wu ws : K) : K := octetMass3Rev q (q - q⁻¹) 0 ws wu

theorem massNRev_eq (q wu wd : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massNRev q wu wd = (2*q^4*wd - q^2*wd + 3*q^2*wu + wd + wu)/(2*q^2) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have htr : (octetProj3 q 0 (q - q⁻¹)).trace = 2 := by
    simp [octetProj3, heckeNorm, heckeSum3, blockS1, blockS2, Matrix.trace, Fin.sum_univ_three,
      Matrix.mul_apply]
    field_simp
    ring
  rw [massNRev, octetMass3Rev, htr]
  simp [octetProj3, heckeNorm, heckeSum3, murphy3Rev, blockS1, blockS2, Matrix.trace,
    Fin.sum_univ_three, Matrix.mul_apply, Matrix.diagonal, Matrix.sub_apply, Matrix.one_apply]
  field_simp
  ring

theorem massXiRev_eq (q wu ws : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massXiRev q wu ws = (2*q^8*ws + q^6*ws + 3*q^6*wu + 3*q^4*ws + 3*q^4*wu + 4*q^2*ws + 2*ws)/(2*q^2*(q^4 + q^2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have htr : (octetProj3 q (q - q⁻¹) 0).trace = 2 := by
    simp [octetProj3, heckeNorm, heckeSum3, blockS1, blockS2, Matrix.trace, Fin.sum_univ_three,
      Matrix.mul_apply]
    field_simp
    ring
  rw [massXiRev, octetMass3Rev, htr]
  simp [octetProj3, heckeNorm, heckeSum3, murphy3Rev, blockS1, blockS2, Matrix.trace,
    Fin.sum_univ_three, Matrix.mul_apply, Matrix.diagonal, Matrix.sub_apply, Matrix.one_apply]
  field_simp
  ring

theorem xi_minus_n_rev (q a δ : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massXiRev q a (a + δ) - massNRev q a a
      = δ * (2 * q ^ 8 + q ^ 6 + 3 * q ^ 4 + 4 * q ^ 2 + 2) / (2 * q ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massXiRev_eq q a (a + δ) hq h2 hq1 hq3, massNRev_eq q a a hq h2 hq1 hq3]
  field_simp
  ring

/-- **q-deformed GMO, reversed orientation.** -/
theorem gmo_isospin_symmetric_rev (q a δ : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0)
    (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    2 * (massNRev q a a + massXiRev q a (a + δ)) - 3 * massLambdaRev q a a (a + δ)
        - massNRev q a (a + δ)
      = -(δ * (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 3)) / (2 * q ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massNRev_eq q a a hq h2 hq1 hq3, massNRev_eq q a (a + δ) hq h2 hq1 hq3,
    massXiRev_eq q a (a + δ) hq h2 hq1 hq3, massLambdaRev_eq q a a (a + δ) hq h2 hq1 hq3]
  field_simp
  ring

/-- **`Σ⁰ − Λ`, reversed orientation.** -/
theorem sigma0_minus_lambda_rev (q a δ : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0)
    (hq1 : q ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    massSigma0Rev q a a (a + δ) - massLambdaRev q a a (a + δ)
      = δ * (q ^ 4 - 1) / (2 * q ^ 2) := by
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have hq3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have e : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3'' : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have e : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  have hq3''' : q ^ 2 * (1 + q ^ 2) + 1 ≠ 0 := by
    have e : q ^ 2 * (1 + q ^ 2) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [e]
  rw [massSigma0Rev_eq q a a (a + δ) hq h2 hq1 hq3, massLambdaRev_eq q a a (a + δ) hq h2 hq1 hq3]
  field_simp
  ring

/-! ## One bit: the time orientation decides both signs

`χ = true` is the forward operator (`σ`), `χ = false` the reversed one (`σ⁻¹`).  The flavour
order is the deg-lex order `u < d < s` throughout.  With `q > 1` and `δ > 0` (so `Ξ > N` in
both orientations), the GMO sign and the `Λ`–`Σ⁰` order are **both functions of `χ`**, and
they are locked together: `GMO > 0 ↔ Λ > Σ⁰`.  So the two sign choices reduce to one. -/

/-- The four octet masses, as a function of the orientation bit. -/
def massNχ (χ : Bool) (q wu wd : K) : K := if χ then massN q wu wd else massNRev q wu wd
def massXiχ (χ : Bool) (q wu ws : K) : K := if χ then massXi q wu ws else massXiRev q wu ws
def massLambdaχ (χ : Bool) (q wu wd ws : K) : K :=
  if χ then massLambda q wu wd ws else massLambdaRev q wu wd ws
def massSigma0χ (χ : Bool) (q wu wd ws : K) : K :=
  if χ then massSigma0 q wu wd ws else massSigma0Rev q wu wd ws

/-- The GMO combination `2(N + Ξ) − 3Λ − Σ`, isospin-symmetric weights. -/
def gmoχ (χ : Bool) (q a δ : K) : K :=
  2 * (massNχ χ q a a + massXiχ χ q a (a + δ)) - 3 * massLambdaχ χ q a a (a + δ)
    - massNχ χ q a (a + δ)

/-- **One bit decides both signs.**  For `q > 1`, `δ > 0`: `Ξ > N` in both orientations;
GMO is positive iff `χ = true`; `Λ > Σ⁰` iff `χ = true`. -/
theorem signs_of_orientation {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (χ : Bool) (q a δ : F) (hq : 1 < q) (hδ : 0 < δ) :
    massNχ χ q a a < massXiχ χ q a (a + δ) ∧
    (0 < gmoχ χ q a δ ↔ χ = true) ∧
    (massSigma0χ χ q a a (a + δ) < massLambdaχ χ q a a (a + δ) ↔ χ = true) := by
  have hq0 : q ≠ 0 := by positivity
  have h2 : (2 : F) ≠ 0 := two_ne_zero
  have hq1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0 := by positivity
  have hsq : 0 < (q ^ 2 - 1) ^ 2 := by
    have : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
    have h' : 0 < q ^ 2 - 1 := by linarith
    positivity
  have hq4 : 0 < q ^ 4 - 1 := by
    have : 1 < q ^ 4 := one_lt_pow₀ hq (by norm_num)
    linarith
  cases χ
  · simp only [massNχ, massXiχ, massLambdaχ, massSigma0χ, gmoχ, Bool.false_eq_true, if_false]
    refine ⟨?_, ?_, ?_⟩
    · have h := xi_minus_n_rev q a δ hq0 h2 hq1 hq3
      have : 0 < δ * (2 * q ^ 8 + q ^ 6 + 3 * q ^ 4 + 4 * q ^ 2 + 2)
          / (2 * q ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by positivity
      linarith
    · rw [gmo_isospin_symmetric_rev q a δ hq0 h2 hq1 hq3]
      simp only [iff_false, not_lt]
      apply div_nonpos_of_nonpos_of_nonneg
      · have : 0 ≤ δ * (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 3) := by positivity
        linarith
      · positivity
    · simp only [iff_false, not_lt]
      have h := sigma0_minus_lambda_rev q a δ hq0 h2 hq1 hq3
      have : 0 < δ * (q ^ 4 - 1) / (2 * q ^ 2) := by positivity
      linarith
  · simp only [massNχ, massXiχ, massLambdaχ, massSigma0χ, gmoχ, if_true]
    refine ⟨?_, ?_, ?_⟩
    · exact (lambda_above_sigma0 q a δ hq hδ).2
    · simp only [iff_true]
      have hg := gmo_isospin_symmetric q a δ hq0 h2 hq1 hq3
      rw [massSigmaPlus_eq_massN] at hg
      rw [hg]
      apply div_pos
      · exact mul_pos (mul_pos hδ hsq) (by positivity)
      · positivity
    · simp only [iff_true]
      exact (lambda_above_sigma0 q a δ hq hδ).1

/-- **The two signs are locked**: whatever the orientation, `GMO > 0 ↔ Λ > Σ⁰`. -/
theorem gmo_sign_iff_lambda_above_sigma0 {F : Type*} [Field F] [LinearOrder F]
    [IsStrictOrderedRing F] (χ : Bool) (q a δ : F) (hq : 1 < q) (hδ : 0 < δ) :
    0 < gmoχ χ q a δ ↔ massSigma0χ χ q a a (a + δ) < massLambdaχ χ q a a (a + δ) := by
  obtain ⟨-, h1, h2⟩ := signs_of_orientation χ q a δ hq hδ
  rw [h1, h2]

/-! ## Bridge: the `uds` block is the repo's Jimbo braiding on three strands -/

section Bridge

open QOU.BraidsAndKnots.StrangeStrandOctet

/-- The six words of the `uds` weight space (`u = 0`, `d = 1`, `s = 2`, order `u < d < s`). -/
def udsEmb : Fin 6 → Word 3 := ![(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]

/-- **`σ₁` on the `uds` weight space is `blk6S1`**, for the repo's `StrangeStrandOctet.jimbo`. -/
theorem sigma1_block6 (q : K) : (sigma1 3 q).submatrix udsEmb udsEmb = blk6S1 q := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sigma1, udsEmb, jimbo, blk6S1]

/-- **`σ₂` on the `uds` weight space is `blk6S2`.** -/
theorem sigma2_block6 (q : K) : (sigma2 3 q).submatrix udsEmb udsEmb = blk6S2 q := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sigma2, udsEmb, jimbo, blk6S2]

end Bridge

end QOU.EightfoldWay.MurphyOctetQDeformedGmo
