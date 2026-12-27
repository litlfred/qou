import QOU.Transcendental.MathlibExt.QAlien.StokesLog.LogOpTensor

/-!
# Stokes operators and their logarithms: `isUnit_of_up`

A step of `StokesLog`.

Archimedean step: T1 isUnit_of_up
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

/-- The Stokes operator `F⁻¹ F'` of two unipotent operators. -/
noncomputable def stokes (F F' : A.E →L[ℂ] A.E) : A.E →L[ℂ] A.E := Ring.inverse F * F'

theorem isUnit_of_up {F : A.E →L[ℂ] A.E} (hF : Up A.σ A.σ 1 (F - 1)) : IsUnit F := by
  have h := hF.isNilpotent.isUnit_one_add
  rwa [add_sub_cancel] at h

end QModule

end MathlibExt.QAlien
