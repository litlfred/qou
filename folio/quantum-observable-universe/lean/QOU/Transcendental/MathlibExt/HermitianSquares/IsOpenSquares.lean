import QOU.Transcendental.MathlibExt.HermitianSquares.MemSquaresOfSq

/-!
# The open set of Hermitian squares of units, step 11 of 18: `isOpen_squares`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.isOpen_squares`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

variable (A) in
/-- The set of the elements `g g*` is open. -/
theorem isOpen_squares : IsOpen (squares A) := by
  obtain ⟨r, V, hV, h1, -, hr⟩ := exists_sqrt (A := A)
  rw [isOpen_iff_mem_nhds]
  rintro a ⟨g, hg⟩
  have ha : sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A)) a = 1 := by
    refine Subtype.ext ?_
    rw [coe_sandwich, hg, ← mul_assoc, Units.inv_mul, one_mul, ← star_mul, Units.inv_mul, star_one,
      coe_one]
  have hc := (sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A))).continuous.continuousAt (x := a)
  filter_upwards [hc.preimage_mem_nhds (by rw [ha]; exact hV.mem_nhds h1)] with x hx
  have h := sandwich_mem_squares g (mem_squares_of_sq (hr _ hx).1 (hr _ hx).2)
  rwa [← sandwich_mul, Units.mul_inv, sandwich_one_one] at h

end MathlibExt.HermitianSquares
