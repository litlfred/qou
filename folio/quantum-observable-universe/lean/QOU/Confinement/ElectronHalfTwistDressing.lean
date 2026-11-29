/-
  The electron word `e = σ₁σ₂σ₁` (the half twist of `B₃`) on the two-dimensional
  (2,1) module of `PhotonVertexCubic`, and its photon dressing.

  * `electronRho_eq`: with `q * qi = 1`, `ρ(e)` is the swap matrix `!![0, 1; 1, 0]`.
  * `electronRho_sq`: hence `ρ(e)² = 1`.
  * `electron_dressed_trace`: `tr (ρ(e) · Vᵏ) = 0` for every `k`, where
    `V = σ₁σ₂⁻¹` is the photon vertex.  So every photon-dressed electron
    `e·Vᵏ` sits exactly on the boundary `χ_(2,1) = 0` of the single-site
    confinement rule, for every `q`.

  Generic over `{R : Type*} [CommRing R]`: no ordering, no roots.  No measured
  number enters any statement.

  Ref: [leitner2026] chapter "Braids and knots", electron word `σ₀σ₁σ₀`,
  photon vertex `σ₀σ₁⁻¹`.
-/
import QOU.Confinement.PhotonVertexCubic

namespace QOU.Confinement

open Matrix

variable {R : Type*} [CommRing R]

/-- The electron word `σ₁σ₂σ₁` on the (2,1) module. -/
def electronRho (q qi : R) : Matrix (Fin 2) (Fin 2) R :=
  heckeSigma q (tlE₁ (q + qi)) * heckeSigma q (tlE₂ (q + qi)) *
    heckeSigma q (tlE₁ (q + qi))

/-- `ρ(σ₁σ₂σ₁)` is the swap matrix. -/
theorem electronRho_eq (q qi : R) (hq : q * qi = 1) :
    electronRho q qi = !![0, 1; 1, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [electronRho, heckeSigma, tlE₁, tlE₂, Matrix.mul_apply,
      Fin.sum_univ_two] <;>
    first
    | linear_combination (-qi) * hq
    | linear_combination (2 : R) * hq
    | linear_combination hq
    | linear_combination (-q) * hq

/-- `ρ(e)² = 1`. -/
theorem electronRho_sq (q qi : R) (hq : q * qi = 1) :
    electronRho q qi ^ 2 = 1 := by
  rw [electronRho_eq q qi hq]
  ext i j; fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_two]

/-- Trace against the swap: `tr (S · M) = M₀₁ + M₁₀`. -/
theorem trace_swap_mul (M : Matrix (Fin 2) (Fin 2) R) :
    ((!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) R) * M).trace = M 1 0 + M 0 1 := by
  simp [Matrix.trace_fin_two, Matrix.vecMul, dotProduct, Fin.sum_univ_two]

/-- **Every photon-dressed electron is on the confinement boundary.**
`tr (ρ(e) · Vᵏ) = 0` for all `k`. -/
theorem electron_dressed_trace (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    (electronRho q qi * photonVertex q qi ^ k).trace = 0 := by
  have key : ∀ n : ℕ, (electronRho q qi * photonVertex q qi ^ n).trace = 0 ∧
      (electronRho q qi * photonVertex q qi ^ (n + 1)).trace = 0 := by
    intro n
    induction n with
    | zero =>
      refine ⟨?_, ?_⟩
      · rw [pow_zero, mul_one, electronRho_eq q qi hq]; simp [Matrix.trace_fin_two]
      · rw [zero_add, pow_one, electronRho_eq q qi hq, trace_swap_mul,
          photonVertex_eq q qi]
        simp
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      rw [show n + 1 + 1 = n + 2 from rfl,
        pow_add_two_of_det_eq_one (photonVertex q qi) (photonVertex_det q qi hq) n,
        Matrix.mul_sub, Matrix.mul_smul, Matrix.trace_sub, Matrix.trace_smul,
        ih.1, ih.2, smul_zero, sub_zero]
  exact (key k).1

end QOU.Confinement
