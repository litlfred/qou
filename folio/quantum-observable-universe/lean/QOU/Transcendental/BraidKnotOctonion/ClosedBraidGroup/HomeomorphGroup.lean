/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.LoopClass

set_option autoImplicit false

/-!
# Homeomorphic spaces have isomorphic fundamental groups

Archimedean step: T3 `nonempty_mulEquiv_of_homeomorph`
-/

namespace MathlibExt

open Set Topology



/-- A homeomorphism gives an isomorphism of fundamental groups. -/
theorem nonempty_mulEquiv_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (h : X ≃ₜ Y) (x : X) :
    Nonempty (FundamentalGroup X x ≃* FundamentalGroup Y (h x)) := by
  let f : C(X, Y) := ⟨h, h.continuous⟩
  suffices H : Function.Bijective (VanKampen.piMap f x) from ⟨MulEquiv.ofBijective _ H⟩
  constructor
  · rw [injective_iff_map_eq_one]
    intro g hg
    obtain ⟨q, rfl⟩ := VanKampen.ofLoop_surjective g
    rw [VanKampen.piMap_ofLoop] at hg
    have h1 : loopCls (q.map f.continuous) = loopCls (Path.refl (f x)) := by
      rw [loopCls_refl, loopCls, inv_eq_one]; exact hg
    obtain ⟨G⟩ := loopCls_eq_iff.1 h1
    have h3 : q.Homotopic (Path.refl x) := ⟨
      { toFun := fun p => h.symm (G p)
        continuous_toFun := h.symm.continuous.comp G.continuous
        map_zero_left := fun t => by rw [G.apply_zero]; exact h.symm_apply_apply _
        map_one_left := fun t => by rw [G.apply_one]; exact h.symm_apply_apply _
        prop' := fun t s hs => by
          have := G.eq_fst t hs
          exact (congrArg h.symm this).trans (h.symm_apply_apply _) }⟩
    have := loopCls_eq h3
    rw [loopCls_refl, loopCls, inv_eq_one] at this
    exact this
  · intro g
    obtain ⟨q, rfl⟩ := VanKampen.ofLoop_surjective g
    refine ⟨VanKampen.ofLoop ((q.map h.symm.continuous).cast (h.symm_apply_apply x).symm (h.symm_apply_apply x).symm), ?_⟩
    rw [VanKampen.piMap_ofLoop]
    congr 1
    ext t
    exact h.apply_symm_apply _

end MathlibExt
