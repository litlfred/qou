/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.Covering.Basic

/-!
# A covering map followed by a homeomorphism is a covering map
-/

set_option autoImplicit false

namespace MathlibExt.CoveringCompHomeomorph

theorem _root_.Homeomorph.comp_isCoveringMap {E X X' : Type*} [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace X']
    (h : X ≃ₜ X') {p : E → X} (hp : IsCoveringMap p) : IsCoveringMap (h ∘ p) := fun x' => by
  obtain ⟨hI, U, hxU, hU, hfU, H, hH⟩ := hp (h.symm x')
  have e : (h ∘ p) ⁻¹' (h.symm ⁻¹' U) = p ⁻¹' U := by
    ext y; show h.symm (h (p y)) ∈ U ↔ _; rw [h.symm_apply_apply]; rfl
  refine IsEvenlyCovered.to_isEvenlyCovered_preimage (I := p ⁻¹' {h.symm x'})
    ⟨hI, h.symm ⁻¹' U, hxU, hU.preimage h.symm.continuous, by rw [e]; exact hfU,
      (Homeomorph.setCongr e).trans (H.trans ((h.subtype fun x => by
        show _ ↔ h.symm (h x) ∈ U; rw [h.symm_apply_apply]).prodCongr (.refl _))), fun y => ?_⟩
  exact congrArg h (hH _)

end MathlibExt.CoveringCompHomeomorph
