/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingQuotNeZero

set_option autoImplicit false

/-!
# Quotients of homogeneous coordinates: `value_iff`

Archimedean step: T3 `value_iff`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField.IsEmbedding

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [CompactSpace X] [ConnectedSpace X]
  [IsManifold 𝓘(ℂ) 1 X] {ι : Type*} {F : X → X → ι → ℂ} (h : IsEmbedding F)

omit [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X] in
/-- `xᵢ/xⱼ - c` vanishes at `p` exactly when `c` is the value of `xᵢ/xⱼ` at `p`. -/
theorem value_iff {p : X} {j : ι} (hj : F p p j ≠ 0) (i : ι) (c : ℂ) :
    (h.quot i j - algebraMap ℂ (MeroFun X) c = 0 ∨ 1 ≤ MeroFun.ordAt p (h.quot i j - algebraMap ℂ (MeroFun X) c)) ↔
      c = F p p i / F p p j := by
  have hm := mero_sub (h.mero_ratio i j p) (mero_const c p)
  have hnb := punctured_neBot p
  have key : (h.quot i j - algebraMap ℂ (MeroFun X) c = 0 ∨ 1 ≤ MeroFun.ordAt p (h.quot i j - algebraMap ℂ (MeroFun X) c)) ↔
      Tendsto (ratio F i j - fun _ => c) (𝓝[≠] p) (𝓝 0) := by
    rw [quot, MeroFun.algebraMap_eq,
      show MeroFun.ofMap (ratio F i j) (h.mero_ratio i j) - MeroFun.ofMap (fun _ => c) (mero_const c) = _ from
        MeroFun.ofMap_sub]
    constructor
    · rintro (h0 | h1)
      · exact tendsto_const_nhds.congr' ((MeroFun.ofMap_eq_zero.1 h0 p).mono fun x hx => hx.symm)
      · have hne : MeroFun.ofMap (ratio F i j - fun _ => c) (fun p => mero_sub (h.mero_ratio i j p) (mero_const c p)) ≠ 0 := fun e => by
          rw [e, MeroFun.ordAt_zero] at h1
          exact absurd h1 (by decide)
        refine (orderAt_pos hm).1 ?_
        rw [← MeroFun.coe_ordAt hne]
        exact_mod_cast h1
    · intro ht
      refine or_iff_not_imp_left.2 fun hne => ?_
      have := (orderAt_pos hm).2 ht
      rw [← MeroFun.coe_ordAt hne] at this
      exact_mod_cast this
  rw [key]
  have h2 := (h.tendsto_ratio hj i).sub_const c
  constructor
  · exact fun h3 => (sub_eq_zero.1 (tendsto_nhds_unique h2 h3)).symm
  · rintro rfl
    rw [sub_self] at h2
    exact h2

end RiemannSurfaceField.IsEmbedding
