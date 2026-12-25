import Mathlib.Analysis.LocallyConvex.SeparatingDual
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.Complex.Basic

/-!
# The factor of proportionality is continuous

If `m x = c x • e x`, `e x → E ≠ 0` and `m x → c₀ • E`, then `c x → c₀`: divide the values of a
continuous functional that does not vanish at `E`.

Archimedean step: T1 `tendsto_scalar`
-/

namespace QOU.KohnoBCD

open Filter Topology

/-- **The factor of proportionality is continuous.** -/
theorem tendsto_scalar {X V : Type*} [NormedAddCommGroup V] [NormedSpace ℂ V] {l : Filter X}
    {e m : X → V} {c : X → ℂ} {E : V} {c₀ : ℂ} (hE : E ≠ 0) (he : Tendsto e l (𝓝 E))
    (hm : Tendsto m l (𝓝 (c₀ • E))) (h : ∀ᶠ x in l, m x = c x • e x) : Tendsto c l (𝓝 c₀) := by
  obtain ⟨φ, hφ⟩ := SeparatingDual.exists_ne_zero (R := ℂ) hE
  have h1 : Tendsto (fun x => φ (m x) / φ (e x)) l (𝓝 (φ (c₀ • E) / φ E)) :=
    ((φ.continuous.tendsto _).comp hm).div ((φ.continuous.tendsto _).comp he) hφ
  rw [map_smul, smul_eq_mul, mul_div_cancel_right₀ _ hφ] at h1
  refine h1.congr' ?_
  filter_upwards [h, ((φ.continuous.tendsto _).comp he).eventually_ne hφ] with x hx hx'
  have hx'' : φ (e x) ≠ 0 := hx'
  rw [hx, map_smul, smul_eq_mul, mul_div_cancel_right₀ _ hx'']

end QOU.KohnoBCD
