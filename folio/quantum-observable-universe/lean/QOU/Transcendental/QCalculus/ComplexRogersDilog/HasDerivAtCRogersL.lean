import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Core.DilogArgumentMaps

/-!
# `ComplexRogersDilog`, step 1 of 18: `hasDerivAt_cRogersL`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 hasDerivAt_cRogersL
-/

namespace QOU.MathlibExt

open Complex

/-- The **Rogers dilogarithm** on `ℂ`, built on the integral continuation
`cLiTwoExt` so that it is defined off `[1,∞)` rather than only on the disc.

Neumann writes `R(z) = ½·log z·log(1−z) − ∫₀^z log(1−t)/t dt`; the integral is
`−Li₂(z)`, so this is the same function. -/
noncomputable def cRogersL (z : ℂ) : ℂ :=
  cLiTwoExt z + Complex.log z * Complex.log (1 - z) / 2

/-- **The derivative of the Rogers dilogarithm.**

    L′(z) = −½·( log(1−z)/z + log z/(1−z) )

The `Li₂` term contributes `−log(1−z)/z` and the `½·log·log` term contributes
`½·log(1−z)/z − ½·log z/(1−z)`; the two `log(1−z)/z` pieces combine to halve it.
This is exactly the `rogersDeriv` that
`FiveTwo.pentagon_deriv_x_eq_zero` takes as given. -/
theorem hasDerivAt_cRogersL {z : ℂ} (hz : z ∈ notCut) (hz0 : z ≠ 0)
    (hs : z ∈ slitPlane) (hs1 : (1 : ℂ) - z ∈ slitPlane) :
    HasDerivAt cRogersL
      (-(1 / 2) * (Complex.log (1 - z) / z + Complex.log z / (1 - z))) z := by
  have h1z : (1 : ℂ) - z ≠ 0 := one_sub_ne_zero_of_mem_slitPlane hs1
  have hli : HasDerivAt cLiTwoExt (-(Complex.log (1 - z) / z)) z :=
    hasDerivAt_cLiTwoExt' hz hz0
  have hlog : HasDerivAt Complex.log z⁻¹ z := Complex.hasDerivAt_log hs
  have hinner : HasDerivAt (fun w : ℂ => 1 - w) (-1) z := by
    exact ((hasDerivAt_const z (1 : ℂ)).sub (hasDerivAt_id z)).congr_deriv (by ring)
  have hlog1 : HasDerivAt (fun w : ℂ => Complex.log (1 - w)) (-((1 - z)⁻¹)) z := by
    exact ((Complex.hasDerivAt_log hs1).comp z hinner).congr_deriv (by ring)
  have hprod : HasDerivAt (fun w : ℂ => Complex.log w * Complex.log (1 - w) / 2)
      ((z⁻¹ * Complex.log (1 - z) + Complex.log z * -((1 - z)⁻¹)) / 2) z :=
    (hlog.mul hlog1).div_const 2
  have hsum := hli.add hprod
  convert hsum using 1
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  field_simp
  ring

end QOU.MathlibExt
