import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.FDeriv.Prod

/-!
# The derivative of a maximum

If `f s ·` is largest at `X s`, and `X` is continuous at `t`, then `s ↦ f s (X s)` has at `t` the
partial derivative of `f` in `s` at the point `(t, X t)`. It is not assumed that `X` is
differentiable.

Archimedean step: T3 hasDerivAt_max
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology

/-- **The derivative of a maximum.** -/
theorem hasDerivAt_max {f : ℝ × ℝ → ℝ} {L : ℝ × ℝ →L[ℝ] ℝ} {X : ℝ → ℝ} {t : ℝ}
    (hf : HasStrictFDerivAt f L (t, X t)) (hX : ContinuousAt X t)
    (h1 : ∀ᶠ s in 𝓝 t, f (s, X t) ≤ f (s, X s)) (h2 : ∀ᶠ s in 𝓝 t, f (t, X s) ≤ f (t, X t)) :
    HasDerivAt (fun s => f (s, X s)) (L (1, 0)) t := by
  rw [hasDerivAt_iff_isLittleO, Asymptotics.isLittleO_iff]
  intro c hc
  have key := hf.isLittleO.def hc
  have c1 : Tendsto (fun s : ℝ => ((s, X t), (t, X t))) (𝓝 t) (𝓝 ((t, X t), (t, X t))) :=
    ((tendsto_id.prodMk_nhds tendsto_const_nhds).prodMk_nhds tendsto_const_nhds)
  have c2 : Tendsto (fun s : ℝ => ((s, X s), (t, X s))) (𝓝 t) (𝓝 ((t, X t), (t, X t))) :=
    ((tendsto_id.prodMk_nhds hX).prodMk_nhds (tendsto_const_nhds.prodMk_nhds hX))
  have hL : ∀ s y : ℝ, L ((s, y) - (t, y)) = (s - t) * L (1, 0) := fun s y => by
    rw [show ((s, y) : ℝ × ℝ) - (t, y) = (s - t) • ((1, 0) : ℝ × ℝ) by ext <;> simp, map_smul,
      smul_eq_mul]
  have hn : ∀ s y : ℝ, ‖((s, y) : ℝ × ℝ) - (t, y)‖ = ‖s - t‖ := fun s y => by
    simp [Prod.norm_def]
  filter_upwards [c1.eventually key, c2.eventually key, h1, h2] with s k1 k2 k3 k4
  simp only [hL, hn] at k1 k2
  rw [Real.norm_eq_abs, abs_le] at k1 k2 ⊢
  rw [smul_eq_mul]
  constructor <;> linarith [k1.1, k1.2, k2.1, k2.2]

end QOU.HyperbolicVolume.TruncatedTetrahedron
