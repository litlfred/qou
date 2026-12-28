import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic
import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut
import Mathlib.NumberTheory.ModularForms.LevelOne
import Mathlib.NumberTheory.ModularForms.JacobiTheta.Manifold
import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerInv

/-!
# Theta nullvalues: `norm_nome_lt`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `norm_nome_lt`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

/-- The nome `exp (π i τ)`. -/
def nome (τ : ℂ) : ℂ := cexp (π * I * τ)

theorem norm_nome_lt {τ : ℂ} (h : 0 < τ.im) : ‖nome τ‖ < 1 := by
  rw [nome, Complex.norm_exp, Real.exp_lt_one_iff]
  simpa using mul_pos Real.pi_pos h

end

end MathlibExt.SingularModuli
