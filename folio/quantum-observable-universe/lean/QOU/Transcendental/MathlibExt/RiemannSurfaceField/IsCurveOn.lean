/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsConst

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `isCurveOn`

Archimedean step: T3 `isCurveOn`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

variable [T1Space X] [CompactSpace X] [ConnectedSpace X] [IsManifold 𝓘(ℂ) 1 X]

/-- **The meromorphic functions on a compact connected Riemann surface, with their orders, are a field of functions on a
complete curve.** -/
theorem isCurveOn : FunctionPoints.IsCurveOn ℂ (fun p : X => MeroFun.ordAt p) where
  mul p x y hx hy := by
    obtain ⟨f, hf, rfl⟩ := x.exists_ofMap
    obtain ⟨g, hg, rfl⟩ := y.exists_ofMap
    have h1 := mul_ne_zero hx hy
    rw [MeroFun.ofMap_mul] at h1 ⊢
    have := mero_mul (hf p) (hg p)
    rw [← MeroFun.coe_ordAt h1, ← MeroFun.coe_ordAt hx, ← MeroFun.coe_ordAt hy] at this
    exact_mod_cast this
  add p x y hx hy h1 := by
    obtain ⟨f, hf, rfl⟩ := x.exists_ofMap
    obtain ⟨g, hg, rfl⟩ := y.exists_ofMap
    rw [MeroFun.ofMap_add] at h1 ⊢
    have := mero_add (hf p) (hg p)
    rw [← MeroFun.coe_ordAt h1, ← MeroFun.coe_ordAt hx, ← MeroFun.coe_ordAt hy] at this
    exact_mod_cast this
  const p c hc := by
    rw [MeroFun.algebraMap_eq, MeroFun.ordAt_mk, orderAt_eq_zero (mero_const c _) hc tendsto_const_nhds]; rfl
  finite x hx := by
    obtain ⟨f, hf, rfl⟩ := x.exists_ofMap
    refine (finite_poles hf).subset fun p hp => ?_
    rw [Set.mem_setOf_eq, ← MeroFun.coe_ordAt hx]
    exact_mod_cast hp
  regular x hx h := by
    obtain ⟨f, hf, rfl⟩ := x.exists_ofMap
    obtain ⟨c, hc⟩ := exists_const hf fun p => by
      rw [← MeroFun.coe_ordAt hx]
      exact_mod_cast h p
    exact ⟨c, (MeroFun.ofMap_eq (hg := mero_const c) |>.2 hc).symm⟩
  value p x hx h := by
    obtain ⟨f, hf, rfl⟩ := x.exists_ofMap
    obtain ⟨c, hc⟩ := (orderAt_nonneg (hf p)).1 (by
      rw [← MeroFun.coe_ordAt hx]
      exact_mod_cast h)
    refine ⟨c, ?_⟩
    rw [MeroFun.algebraMap_eq, MeroFun.ofMap_sub, or_iff_not_imp_left]
    intro h1
    have h2 := (orderAt_pos (mero_sub (hf p) (mero_const c p))).2 (by
      have := hc.sub_const c
      rw [sub_self] at this
      exact this)
    rw [← MeroFun.coe_ordAt h1] at h2
    exact_mod_cast h2

end RiemannSurfaceField
