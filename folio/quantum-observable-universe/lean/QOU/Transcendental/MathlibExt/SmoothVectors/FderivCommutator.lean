import QOU.Transcendental.MathlibExt.SmoothVectors.FderivFderiv

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 11 of 16: `fderiv_commutator`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.fderiv_commutator`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

theorem fderiv_commutator {v : H} (hv : v ∈ smoothVectors π) (x y : A) :
    fderiv ℝ (orbit π v) 1 (x * y - y * x) =
      fderiv ℝ (orbit π (fderiv ℝ (orbit π v) 1 y)) 1 x -
        fderiv ℝ (orbit π (fderiv ℝ (orbit π v) 1 x)) 1 y := by
  have h : IsSymmSndFDerivAt ℝ (orbit π v) (1 : A) :=
    (contDiffAt_orbit hv 1).isSymmSndFDerivAt
      (by rw [minSmoothness_of_isRCLikeNormedField]; exact WithTop.coe_le_coe.2 (le_top (a := (2 : ℕ∞))))
  rw [fderiv_fderiv hv, fderiv_fderiv hv, h.eq x y, map_sub]
  abel

end MathlibExt.SmoothVectors
