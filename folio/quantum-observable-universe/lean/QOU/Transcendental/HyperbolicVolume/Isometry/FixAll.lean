import QOU.Transcendental.HyperbolicVolume.Isometry.FixDist

/-!
# The isometries of H³: `fix_all`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `fix_all`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- An isometry that fixes four points in general position is the identity. -/
theorem fix_all {ψ : H3 → H3} (hψ : ∀ p q, dist (ψ p) (ψ q) = dist p q) (hO : ψ pO = pO)
    (hQ : ψ pQ = pQ) (hR : ψ pR = pR) (hI : ψ pI = pI) (p : H3) : ψ p = p := by
  refine H3.ext ?_ (fix_t hψ hO hQ p).1
  have h1 := (fix_t hψ hO hQ p).2
  have h2 := fix_dist hψ hO hQ p pR
  have h3 := fix_dist hψ hO hQ p pI
  rw [hR] at h2; rw [hI] at h3
  have e : ∀ {a b : ℂ}, ‖a‖ = ‖b‖ → a.re ^ 2 + a.im ^ 2 = b.re ^ 2 + b.im ^ 2 := fun {a b} h => by
    rw [← sq_norm_eq, ← sq_norm_eq, h]
  have k1 := e h1; have k2 := e h2; have k3 := e h3
  simp only [pR, pI, Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im, Complex.I_re, Complex.I_im] at k2 k3
  exact Complex.ext (by linarith) (by linarith)

end QOU.HyperbolicVolume
