import QOU.Transcendental.FluidDynamics.Sphere3.Transport.FrameVel
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.FrameTransport

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `transport_parallel`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `transport_parallel`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- **The transported vector is parallel** along every curve whose velocity is a multiple of the
gradient of the distance from `x`, in particular along the geodesics from `x`: the derivative in `ℝ⁴`
has no tangential part. -/
theorem transport_parallel (x : S3) (a : T3) {γ : ℝ → S3} {s c : ℝ} (hne : (γ s).v ≠ -x.v)
    (h : FrameVel γ (c • comp (γ s).v (-x.v)) s) :
    ∃ W', HasDerivAt (fun r => frame (γ r).v (transport (γ r) x a)) W' s ∧ comp (γ s).v W' = 0 := by
  set y := (γ s).v
  set v := frame x.v a
  set q := ⟪x.v, y⟫ with hq
  have hxv : ⟪x.v, v⟫ = 0 := inner_frame _ _
  have h1q : 1 + q ≠ 0 := one_add_ne hne
  have hvel : frame y (c • comp y (-x.v)) = c • (q • y - x.v) := by
    rw [map_smul, frame_comp (γ s).norm_v, inner_neg_right, real_inner_comm, ← hq, neg_smul]
    congr 1; abel
  have hd : HasDerivAt (fun r => (γ r).v) (c • (q • y - x.v)) s := by rw [← hvel]; exact h
  have hnear : ∀ᶠ r in nhds s, (γ r).v ≠ -x.v := hd.continuousAt.eventually_ne hne
  have d1 : HasDerivAt (fun r => ⟪(γ r).v, v⟫) (c * (q * ⟪y, v⟫)) s := by
    have := hd.inner ℝ (hasDerivAt_const s v)
    simpa [real_inner_smul_left, inner_sub_left, hxv] using this
  have hxx : ⟪x.v, x.v⟫ = 1 := by rw [real_inner_self_eq_norm_sq, x.norm_v, one_pow]
  have d2 : HasDerivAt (fun r => 1 + ⟪x.v, (γ r).v⟫) (c * (q * q - 1)) s := by
    have := ((hasDerivAt_const s x.v).inner ℝ hd).const_add 1
    simpa [inner_smul_right, inner_sub_right, hxx, ← hq, x.norm_v] using this
  have d3 := ((d1.div d2 h1q).smul (hd.const_add x.v)).const_sub v
  refine ⟨_, d3.congr_of_eventuallyEq ?_, ?_⟩
  · filter_upwards [hnear] with r hr
    rw [frame_transport hr]; rfl
  · set k := ⟪y, v⟫ / (1 + q) with hk
    have e : -((((fun r => ⟪(γ r).v, v⟫) / fun r => 1 + ⟪x.v, (γ r).v⟫) s) • c • (q • y - x.v)
        + ((c * (q * ⟪y, v⟫) * (1 + ⟪x.v, (γ s).v⟫) - ⟪(γ s).v, v⟫ * (c * (q * q - 1)))
          / (1 + ⟪x.v, (γ s).v⟫) ^ 2) • (x.v + (γ s).v)) = (-(c * k * (1 + q))) • y := by
      change -(k • c • (q • y - x.v) + ((c * (q * ⟪y, v⟫) * (1 + q) - ⟪y, v⟫ * (c * (q * q - 1)))
          / (1 + q) ^ 2) • (x.v + y)) = _
      have e1 : (c * (q * ⟪y, v⟫) * (1 + q) - ⟪y, v⟫ * (c * (q * q - 1))) / (1 + q) ^ 2 = c * k := by
        rw [hk]; field_simp; ring
      rw [e1]; module
    rw [e, map_smul, comp_self, smul_zero]

end QOU.FluidDynamics.S3
