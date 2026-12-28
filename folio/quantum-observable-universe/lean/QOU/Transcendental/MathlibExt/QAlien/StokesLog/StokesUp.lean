import QOU.Transcendental.MathlibExt.QAlien.StokesLog.StokesUnique

/-!
# Stokes operators and their logarithms: `stokes_up`

A step of `StokesLog`.

Archimedean step: T1 stokes_up
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem stokes_up {F F' : A.E →L[ℂ] A.E} (hF : Up A.σ A.σ 1 (F - 1))
    (hF' : Up A.σ A.σ 1 (F' - 1)) : Up A.σ A.σ 1 (stokes F F' - 1) := by
  obtain ⟨n, hn⟩ := hF.neg.isNilpotent
  have h1 : (∑ i ∈ Finset.range n, (-(F - 1)) ^ i) * F = 1 := by
    have h2 := geom_sum_mul_neg (-(F - 1)) n
    rwa [hn, sub_zero, sub_neg_eq_add, add_sub_cancel] at h2
  have h2 : Ring.inverse F = ∑ i ∈ Finset.range n, (-(F - 1)) ^ i := by
    have h3 := congrArg (· * Ring.inverse F) h1
    simp only [mul_assoc, Ring.mul_inverse_cancel _ (isUnit_of_up hF), mul_one, one_mul] at h3
    exact h3.symm
  have h3 : stokes F F' - 1 = Ring.inverse F * ((F' - 1) - (F - 1)) := by
    rw [sub_sub_sub_cancel_right, mul_sub, Ring.inverse_mul_cancel _ (isUnit_of_up hF)]; rfl
  rw [h3, h2]
  have h4 : Up A.σ A.σ 0 (∑ i ∈ Finset.range n, (-(F - 1)) ^ i) :=
    Up.sum fun i _ => (hF.neg.pow i).mono (by positivity)
  exact (h4.comp (hF'.sub hF)).mono (by norm_num)

end QModule

end MathlibExt.QAlien
