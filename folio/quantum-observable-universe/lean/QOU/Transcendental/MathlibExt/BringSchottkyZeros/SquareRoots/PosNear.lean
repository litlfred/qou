import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.NegPoint

/-!
# The sign of the first product near the cusp: `pos_near`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T3 `pos_near`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- High up on the line the first product is positive. -/
theorem pos_near : ∀ᶠ x : ℝ in 𝓝 0,
    let p := ser3 (I * (x ^ 5 : ℝ)) ^ 3 * ser3 (I * (x : ℝ))
    let u := ser3 (-(I * (x ^ 5 : ℝ))) ^ 2 * ser3 (I * (x ^ 5 : ℝ)) * ser3 (I * (x : ℝ))
    let r := 16 * x ^ 4 * (serU (I * (x ^ 5 : ℝ))).re ^ 3 * (serU (I * (x : ℝ))).re
    0 < (4 * p.re ^ 2 - r ^ 2) * (2 * u.re) ^ 6 := by
  have s3 := (isSer_ser3 (A := ⊤)).continuousAt
  have sU := (isSer_serU (A := ⊤)).continuousAt
  have h30 : ser3 0 = 1 := by simp [ser3, serX_zero]
  have k1 : Tendsto (fun x : ℝ => I * (x : ℂ)) (𝓝 0) (𝓝 0) := by
    have : Continuous fun x : ℝ => I * (x : ℂ) := by fun_prop
    simpa using this.tendsto 0
  have k5 : Tendsto (fun x : ℝ => I * ((x ^ 5 : ℝ) : ℂ)) (𝓝 0) (𝓝 0) := by
    have : Continuous fun x : ℝ => I * ((x ^ 5 : ℝ) : ℂ) := by fun_prop
    simpa using this.tendsto 0
  have k5' : Tendsto (fun x : ℝ => -(I * ((x ^ 5 : ℝ) : ℂ))) (𝓝 0) (𝓝 0) := by simpa using k5.neg
  have a := s3.tendsto.comp k1
  have A := s3.tendsto.comp k5
  have B := s3.tendsto.comp k5'
  have U := (continuous_re.tendsto _).comp (sU.tendsto.comp k1)
  have V := (continuous_re.tendsto _).comp (sU.tendsto.comp k5)
  have hx : Tendsto (fun x : ℝ => 16 * x ^ 4) (𝓝 0) (𝓝 0) := by
    have : Continuous fun x : ℝ => 16 * x ^ 4 := by fun_prop
    simpa using this.tendsto 0
  have hp := (continuous_re.tendsto _).comp ((A.pow 3).mul a)
  have hu := (continuous_re.tendsto _).comp (((B.pow 2).mul A).mul a)
  have hr := (hx.mul (V.pow 3)).mul U
  have h := (((hp.pow 2).const_mul 4).sub (hr.pow 2)).mul ((hu.const_mul 2).pow 6)
  exact h.eventually_const_lt (u := 0) (by rw [h30]; norm_num)

end

end MathlibExt.BringSchottkyZeros
