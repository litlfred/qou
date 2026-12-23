import QOU.Transcendental.MathlibExt.FormGrowth.Zero

/-!
# Forms whose derivatives grow at most like a power of a weight, step 10 of 11: `d`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.Growth.d`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

/-- The exterior derivative raises the growth by one. -/
theorem d (ho : o ∈ U) (h : Growth a ha o H e η) :
    Growth a ha o H (e + 1) (SmoothForms.d η) := fun j => by
  obtain ⟨C, hC, h⟩ := h (j + 1)
  let T := ContinuousAlternatingMap.alternatizeUncurryFinCLM ℝ E F (n := n)
  obtain ⟨B, hB, hT⟩ := exists_norm_iteratedFDeriv_clm_comp_le (E := E)
    (V := E →L[ℝ] E [⋀^Fin n]→L[ℝ] F) (Z := E [⋀^Fin (n + 1)]→L[ℝ] F) T
  refine ⟨B * C, mul_nonneg hB hC, fun x => ?_⟩
  rw [← d_pull (a x).contDiff.contDiffOn (ha x) η]
  set θ := pull (a x) (a x).contDiff.contDiffOn (ha x) η
  have he : (SmoothForms.d θ).1 =ᶠ[𝓝 o] fun y => T (fderiv ℝ θ.1 y) :=
    Filter.eventually_of_mem (U.isOpen.mem_nhds ho) fun y hy => d_apply θ hy
  rw [(he.iteratedFDeriv ℝ j).eq_of_nhds]
  refine (hT _ o ((contDiffAt θ ho).fderiv_right (m := ∞) le_rfl) j).trans ?_
  rw [norm_iteratedFDeriv_fderiv, mul_assoc, add_assoc, add_comm 1 j]
  exact mul_le_mul_of_nonneg_left (h x) hB

end Growth

end MathlibExt.SmoothForms
