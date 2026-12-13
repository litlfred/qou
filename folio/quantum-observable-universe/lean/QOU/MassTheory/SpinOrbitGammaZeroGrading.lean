/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# N43: the γ⁰ grading of the corpus spinor object, and the scalar/vector split of the well

Thread "Find a γ0 grading for the N43 vector well" (2026-12-13), attack C3 of the structural-gaps
synthesis (PR 14200). Audit `docs/audits/2026-12-13-n43-gamma0-grading.md`, probe
`computations/probes/n43_gamma0_grading/` (preregistered). No measured value enters.

**Braided-monoidal setting.** In `C = Rep U_q(su(2))` (generic `q`, ribbon) the Podleś spinor
object of spin `l` is `S_l = V_l ⊗ (𝟙 ⊕ 𝟙)` (Dąbrowski–Sitarz, arXiv math/0209048: two copies of
every half-integer spin), with chirality `Γ = id ⊕ (−id)` on the multiplicity factor and the spin
rotations acting on `V_l`. Since `V_l` is simple, `End_C(V_l) = R` (Schur), so the commutant of
the spin rotations on `S_l` is the multiplicity algebra `Matrix (Fin 2) (Fin 2) R`. Everything
below is stated in that algebra over a generic commutative ring `R`; the probe checks the
commutant dimension 4 and `Γ ∉ span(spin image)` for `l = 1/2, 1, 3/2` exactly.

* `even_iff` : an element commutes with `Γ` iff it is diagonal (2 invertible).
* `grading_unique` : an even involution anticommuting with an odd `D` (unit off-diagonal entry)
  is `Γ` or `−Γ`. So the γ⁰ grading exists and is unique up to sign: it is the corpus `Γ`.
* `channel_split`, `channel_split_unique` : every even `W` is uniquely `V • 1 + S • Γ`, with
  `V = ½ tr W` (vector channel: ordinary trace) and `S = ½ str W` (scalar channel: supertrace,
  the categorical trace of the super category). Its value on the `Γ = −1` summand is
  `wellLS S V = V − S` (`lower_eq_wellLS`), the Ginocchio quantity of
  `SpinOrbitLorentzChannel`.
* `corpus_vector_part_zero` : the corpus Reeb lift `m • Γ` (audit 2026-12-07, S2: the Reeb
  derivation acts as `Γ`) has zero trace, so the corpus potential lies in the scalar channel only.
* `balanced_iff`, `balanced_eq_two_proj`, `balanced_trace`, `balanced_lower` : `S = −V` iff `W`
  vanishes on the `Γ = +1` summand, and then `W = (2V) • P₋`. At equal trace the balanced well has
  twice the vector-only lower value; the 2 is the rank ratio of the two equal summands, not `[2]_q`.

Verdict (scope a): the grading exists; the vector half of the well is absent because the corpus
builds no identity-coupled potential, not because a grading is missing.
-/
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NoncommRing
import QOU.MassTheory.SpinOrbitLorentzChannel

namespace QOU.MassTheory.SpinOrbitGammaZeroGrading

open Matrix
open QOU.MassTheory.SpinOrbitLorentzChannel (wellLS)

variable {R : Type*} [CommRing R]

/-- The chirality grading on the multiplicity factor `𝟙 ⊕ 𝟙`. -/
def Γ : Matrix (Fin 2) (Fin 2) R := !![1, 0; 0, -1]

/-- Projector onto the `Γ = −1` summand. -/
def Pminus : Matrix (Fin 2) (Fin 2) R := !![0, 0; 0, 1]

/-- The vector (identity-coupled) plus scalar (`Γ`-coupled) well. -/
def well (V S : R) : Matrix (Fin 2) (Fin 2) R := V • (1 : Matrix (Fin 2) (Fin 2) R) + S • Γ

theorem Γ_sq : (Γ : Matrix (Fin 2) (Fin 2) R) * Γ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Γ]

/-- An element commutes with `Γ` iff it is diagonal. -/
theorem even_iff [Invertible (2 : R)] (W : Matrix (Fin 2) (Fin 2) R) :
    W * Γ = Γ * W ↔ W 0 1 = 0 ∧ W 1 0 = 0 := by
  constructor
  · intro h
    have h01 := congrFun (congrFun h 0) 1
    have h10 := congrFun (congrFun h 1) 0
    simp [Γ, Matrix.mul_apply, Fin.sum_univ_two] at h01 h10
    have a : (2 : R) * W 0 1 = 0 := by linear_combination -h01
    have b : (2 : R) * W 1 0 = 0 := by linear_combination h10
    refine ⟨?_, ?_⟩
    · simpa using congrArg (fun x => ⅟(2 : R) * x) a
    · simpa using congrArg (fun x => ⅟(2 : R) * x) b
  · rintro ⟨h01, h10⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [Γ, Matrix.mul_apply, Fin.sum_univ_two, h01, h10]

/-- **Uniqueness of the grading.** An even involution anticommuting with an odd `D` whose upper
off-diagonal entry is a unit is `Γ` or `−Γ`. -/
theorem grading_unique [IsDomain R] [Invertible (2 : R)] (J : Matrix (Fin 2) (Fin 2) R) (u v : R)
    (hu : IsUnit u) (hJ2 : J * J = 1) (hJΓ : J * Γ = Γ * J)
    (hJD : J * !![0, u; v, 0] = -(!![0, u; v, 0] * J)) : J = Γ ∨ J = -Γ := by
  obtain ⟨h01, h10⟩ := (even_iff J).1 hJΓ
  have hd : J 0 0 + J 1 1 = 0 := by
    have e := congrFun (congrFun hJD 0) 1
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul, dotProduct, h01, h10] at e
    have : (J 0 0 + J 1 1) * u = 0 := by linear_combination e
    exact (hu.mul_left_eq_zero).1 this
  have hsq : J 0 0 * J 0 0 = 1 := by
    have e := congrFun (congrFun hJ2 0) 0
    simpa [Matrix.mul_apply, Fin.sum_univ_two, h01, h10] using e
  have h11 : J 1 1 = -J 0 0 := by linear_combination hd
  have hpm : J 0 0 = 1 ∨ J 0 0 = -1 := by
    have : (J 0 0 - 1) * (J 0 0 + 1) = 0 := by linear_combination hsq
    rcases mul_eq_zero.1 this with h | h
    · left; linear_combination h
    · right; linear_combination h
  rcases hpm with h | h
  · left
    ext i j; fin_cases i <;> fin_cases j <;> simp [Γ, h01, h10, h11, h]
  · right
    ext i j; fin_cases i <;> fin_cases j <;> simp [Γ, h01, h10, h11, h]

/-- **Channel split.** A diagonal `W` is the well with `V = ½ tr W`, `S = ½ str W`. -/
theorem channel_split [Invertible (2 : R)] (W : Matrix (Fin 2) (Fin 2) R)
    (h01 : W 0 1 = 0) (h10 : W 1 0 = 0) :
    W = well (⅟(2 : R) * Matrix.trace W) (⅟(2 : R) * Matrix.trace (Γ * W)) := by
  have h2 : ⅟(2 : R) * 2 = 1 := invOf_mul_self 2
  ext i j; fin_cases i <;> fin_cases j
  · simp [well, Γ, Matrix.trace, Fin.sum_univ_two, Matrix.mul_apply, Matrix.vecMul, dotProduct, h01, h10]
    linear_combination (-W 0 0) * h2
  · simp [well, Γ, h01]
  · simp [well, Γ, h10]
  · simp [well, Γ, Matrix.trace, Fin.sum_univ_two, Matrix.mul_apply, Matrix.vecMul, dotProduct, h01, h10]
    linear_combination (-W 1 1) * h2

/-- The split is unique: `V` and `S` are read off the two diagonal entries. -/
theorem channel_split_unique [Invertible (2 : R)] (V S V' S' : R)
    (h : well V S = well V' S') : V = V' ∧ S = S' := by
  have e0 := congrFun (congrFun h 0) 0
  have e1 := congrFun (congrFun h 1) 1
  simp [well, Γ] at e0 e1
  have hS : (2 : R) * S = 2 * S' := by linear_combination e0 - e1
  have hS' : S = S' := by
    simpa using congrArg (fun x => ⅟(2 : R) * x) hS
  exact ⟨by linear_combination e0 - hS', hS'⟩

/-- The value of the well on the `Γ = −1` summand is the Ginocchio quantity `V − S`. -/
theorem lower_eq_wellLS (V S : R) : well V S 1 1 = wellLS S V := by
  simp [well, Γ, wellLS]; ring

/-- The corpus Reeb lift `m • Γ` has zero trace: no vector-channel part. -/
theorem corpus_vector_part_zero (m : R) : Matrix.trace (m • (Γ : Matrix (Fin 2) (Fin 2) R)) = 0 := by
  simp [Γ, Matrix.trace, Fin.sum_univ_two]

/-- The corpus Reeb lift is the well with `V = 0`, `S = m`. -/
theorem corpus_is_scalar_channel (m : R) : m • (Γ : Matrix (Fin 2) (Fin 2) R) = well 0 m := by
  simp [well]

/-- Balance `S = −V` iff the well vanishes on the `Γ = +1` summand. -/
theorem balanced_iff (V S : R) : well V S 0 0 = 0 ↔ S = -V := by
  simp [well, Γ]
  constructor <;> intro h <;> linear_combination h

/-- The balanced well is `2V` times the projector onto the `Γ = −1` summand. -/
theorem balanced_eq_two_proj (V : R) : well V (-V) = (2 * V) • Pminus := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [well, Γ, Pminus] <;> ring

/-- At equal trace, the balanced well and the vector-only well. -/
theorem balanced_trace (V : R) : Matrix.trace (well V (-V)) = Matrix.trace (well V 0) := by
  simp [well, Γ, Matrix.trace, Fin.sum_univ_two]
  ring

/-- ... and the balanced lower value is twice the vector-only one. -/
theorem balanced_lower (V : R) : well V (-V) 1 1 = 2 * well V 0 1 1 := by
  simp [well, Γ]; ring

section NaturalShift

/-! **F3: a natural (twist-built) term gives no spin-orbit source.** On an operator algebra `E`, an
element `X` that commutes with the odd `D`, the well `M` and `Γ` (any function of the ribbon twist,
which is natural, hence commutes with every equivariant morphism) commutes with the whole operator
`a • D + M * Γ`, and adding it only adds `2 X Y + X²`: the Reeb cross term `a [D, M] Γ` inside `Y²`
is unchanged and no new commutator appears. -/

variable {E : Type*} [Ring E] [Algebra R E]

theorem natural_commutes_operator {D M Γ' X : E} (a : R) (hD : X * D = D * X) (hM : X * M = M * X)
    (hΓ : X * Γ' = Γ' * X) : X * (a • D + M * Γ') = (a • D + M * Γ') * X := by
  rw [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, hD, ← mul_assoc, hM, mul_assoc, hΓ, mul_assoc]

theorem natural_shift_sq {Y X : E} (h : X * Y = Y * X) :
    (Y + X) * (Y + X) = Y * Y + 2 * (X * Y) + X * X := by
  rw [two_mul]; noncomm_ring; rw [h]; abel

end NaturalShift

end QOU.MassTheory.SpinOrbitGammaZeroGrading
