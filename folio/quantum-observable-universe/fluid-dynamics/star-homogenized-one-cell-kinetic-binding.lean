import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Star-homogenized one-cell kinetic binding
(`conj:star-homogenized-one-cell-kinetic-binding`)

Draft conjecture carrier for owner review (bean qou-prop3b).

The class asserts, for GIVEN functions, that the model binding `B` is the
four-term functional: valence-homogenized strong energy, minus the
pion-sphere kinetic symmetry term, plus the tetrahedral pairing step,
minus the Coulomb energy. `a_kin > 0` and `w_tet > 0` exclude the zero
data (the kinetic term is nonzero when `N ≠ Z`). The isobaric `Q_β`
difference follows. NOT encoded: the absence of placement step
discontinuities, which the block also claims; it needs a precise
statement first. No measured value enters.
-/

namespace QOU.FluidDynamics

/-- The pairing parity `u = (Z mod 2) + (N mod 2)`. -/
def pairingParity (Z N : ℕ) : ℕ := Z % 2 + N % 2

/-- The four-term functional `B⋆(Z, N)`. -/
noncomputable def starBinding (Estrong EC : ℕ → ℕ → ℝ) (akin wtet : ℝ) (Z N : ℕ) : ℝ :=
  Estrong Z N - akin * ((N : ℝ) - Z) ^ 2 / ((Z + N : ℕ) : ℝ)
    + (1 - (pairingParity Z N : ℝ)) * (3 * wtet) / (2 * Real.sqrt ((Z + N : ℕ) : ℝ))
    - EC Z N

/-- **Conjecture carrier** for `conj:star-homogenized-one-cell-kinetic-binding`. -/
-- Ref: [leitner2026] conj:star-homogenized-one-cell-kinetic-binding
class StarHomogenizedBinding (B Estrong EC : ℕ → ℕ → ℝ) (akin wtet : ℝ) : Prop where
  akin_pos : 0 < akin
  wtet_pos : 0 < wtet
  binding : ∀ Z N, 0 < Z + N → B Z N = starBinding Estrong EC akin wtet Z N

/-- Under the conjecture, the isobaric `Q_β⁻` difference is the
    difference of the functional. -/
theorem StarHomogenizedBinding.qbeta (B Estrong EC : ℕ → ℕ → ℝ) (akin wtet : ℝ)
    [h : StarHomogenizedBinding B Estrong EC akin wtet] (Qn : ℝ) (Z N : ℕ) (hN : 0 < N) :
    Qn + B (Z + 1) (N - 1) - B Z N =
      Qn + starBinding Estrong EC akin wtet (Z + 1) (N - 1)
        - starBinding Estrong EC akin wtet Z N := by
  rw [h.binding (Z + 1) (N - 1) (by omega), h.binding Z N (by omega)]

end QOU.FluidDynamics
