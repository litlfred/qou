import QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal

/-!
# `QCDTwoLoopExactIntegralReal`, step 1 of 4: `qcdTwoLoopExactPotential_integrated`

Split from `QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal` so that each module carries one archimedean step
(transcendental per-theorem strangler). The file's overview is in
`QCDTwoLoopExactIntegralReal.lean`.

Archimedean step: T3 qcdTwoLoopExactPotential_integrated
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- **Integrated two-loop identity.** Let `u(t) > 0` solve the exact two-loop equation
`du/dt = β₀ (u + r)/u` in `t = ln μ²` (this is `dα/dt = −β₀α² − β₁α³` for `u = 1/α`,
`r = β₁/β₀`). Then `Φ(u(t₂)) − Φ(u(t₁)) = β₀ (t₂ − t₁)`. -/
theorem qcdTwoLoopExactPotential_integrated {r β₀ : ℝ} (hr : 0 < r) (u : ℝ → ℝ)
    (hu : ∀ t, 0 < u t) (hode : ∀ t, HasDerivAt u (β₀ * (u t + r) / u t) t) (t₁ t₂ : ℝ) :
    qcdTwoLoopPotential r (u t₂) - qcdTwoLoopPotential r (u t₁) = β₀ * (t₂ - t₁) := by
  have hd : ∀ t, HasDerivAt (fun s => qcdTwoLoopPotential r (u s) - β₀ * s) 0 t := by
    intro t
    have h1 := (qcdTwoLoopExactPotential_hasDerivAt hr (hu t)).comp t (hode t)
    have h2 := h1.sub ((hasDerivAt_id t).const_mul β₀)
    convert h2 using 1
    all_goals try (funext w; rfl)
    have hut : u t ≠ 0 := (hu t).ne'
    have hur : u t + r ≠ 0 := (add_pos (hu t) hr).ne'
    field_simp
    ring
  have hdiff : Differentiable ℝ (fun s => qcdTwoLoopPotential r (u s) - β₀ * s) :=
    fun t => (hd t).differentiableAt
  have hconst := is_const_of_deriv_eq_zero hdiff (fun t => (hd t).deriv) t₂ t₁
  try simp only at hconst
  linarith

end QOU.Transcendental.StandardModel
