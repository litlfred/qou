import QOU.Nuclear.SpectralDualityTransfer
import QOU.MassTheory.QTetrahedronAlgebraBridge
import MathlibExt.QuantumSixJ.QInt

/-!
# One fusion step: stationary harmonic weights are eigencolumns

The spectral-duality thread states the fusion step of the two-row Bratteli diagram as
`IsStationaryHarmonic l w`.  The `q`-Askey thread states the eigen-equation of a tridiagonal
channel operator as `IsEigencolumn a b c θ v`.  With constant data `a = 1`, `b = 0`, `c = 1` and
`θ = l` they are the same equation, and its normalised solution is the quantum integer
`MathlibExt.QuantumSixJ.qInt l (m + 1)`.  This file proves both, joining the two threads at the
Chebyshev corner (audit `docs/audits/2026-12-17-sixj-askey-vs-spectral-duality-connection.md`,
connection 1).

No statement on either side is changed.  No `sorry`, no axiom, no real numbers.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SpectralDualityTransfer

open QOU.MassEndomorphism MathlibExt.QuantumSixJ

variable {R : Type*} [CommRing R]

/-- **The fusion step is a tridiagonal eigen-equation.**  Stationary harmonic weights with
parameter `l` are exactly the `l`-eigencolumns of the tridiagonal operator with super- and
sub-diagonal `1` and zero diagonal: the adjacency operator of the half-line. -/
theorem isStationaryHarmonic_iff_isEigencolumn (l : R) (w : ℕ → R) :
    IsStationaryHarmonic l w ↔
      IsEigencolumn (fun _ => (1 : Rˣ)) (fun _ => (0 : R)) (fun _ => (1 : R)) l w := by
  unfold IsStationaryHarmonic IsEigencolumn
  constructor
  · rintro ⟨h0, h⟩
    refine ⟨?_, fun n => ?_⟩
    · simp only [Units.val_one]; linear_combination -h0
    · simp only [Units.val_one]; linear_combination -(h n)
  · rintro ⟨h0, h⟩
    refine ⟨?_, fun n => ?_⟩
    · simp only [Units.val_one] at h0; linear_combination -h0
    · have := h n
      simp only [Units.val_one] at this; linear_combination -this

/-- The character sequence of this file is the quantum integer, shifted by one:
`chebU l m = [m + 1]` at loop value `l`. -/
theorem chebU_eq_qInt_succ (l : R) : ∀ m, chebU l m = qInt l (m + 1)
  | 0 => by simp [chebU]
  | 1 => by simp [chebU]
  | m + 2 => by
    rw [chebU, chebU_eq_qInt_succ l (m + 1), chebU_eq_qInt_succ l m]
    exact (qInt_add_two l (m + 1)).symm

/-- The quantum integers `[m + 1]` are stationary harmonic at every loop value. -/
theorem qInt_succ_isStationaryHarmonic (l : R) :
    IsStationaryHarmonic l (fun m => qInt l (m + 1)) := by
  refine ⟨by simp, fun m => ?_⟩
  have h : qInt l (m + 2 + 1) = l * qInt l (m + 1 + 1) - qInt l (m + 1) := qInt_add_two l (m + 1)
  linear_combination -h

/-- Hence every stationary harmonic weight is `w 0` times the quantum integers. -/
theorem harmonic_eq_qInt_succ {l : R} {w : ℕ → R} (hw : IsStationaryHarmonic l w) (m : ℕ) :
    w m = w 0 * qInt l (m + 1) := by
  rw [harmonic_eq_chebU hw m, chebU_eq_qInt_succ]

end QOU.Nuclear.SpectralDualityTransfer
