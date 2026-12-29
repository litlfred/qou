/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ContactManifold
import MathlibExt.ContactForms

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The standard contact form on the manifold `ℝ³` and its Reeb field

Non-vacuity for `QOU.Transcendental.MathlibExt.ContactManifold` (bean qou-vspi): the form
`dz − y dx` (`ContactForms.alphaStd`), read as a manifold form on `ℝ³` with its trivial model
`𝓘(ℝ, ℝ³)`, is a contact form in the sense of `ManifoldForm.IsContactForm`, and its Reeb field is
`∂_z` at every point.

Archimedean step: T3 `alphaStd_isContactForm_reeb`   `dz − y dx` is contact on the manifold `ℝ³`
with Reeb field `∂_z` (geometric step: Mathlib's exterior derivative of `dz − y dx`, through
`ManifoldForm.extDeriv_modelSpace`).

The proof reads the manifold condition as `ContactForms.IsContactForm3` (the shuffle wedge is
`ContactForms.wedge12` by `ContactForms.shuffleWedge_eq_wedge12`, and on the model space
`ManifoldForm.extDeriv` is Mathlib's `extDeriv`), uses `ContactForms.alphaStd_isContact`, and
identifies the Reeb vector by `ReebVector.eq_reeb`: `α(∂_z) = 1` and `dα = dx ∧ dy` kills `∂_z`.

No `sorry`, no axiom.
-/

open ContactForms
open scoped Manifold

namespace ManifoldForms

/-- `dz − y dx`, as a form on the manifold `ℝ³`. -/
noncomputable def alphaStdForm : ManifoldForm 𝓘(ℝ, R3) R3 ℝ 1 := alphaStd

/-- **`dz − y dx` is a contact form on the manifold `ℝ³`, and its Reeb field is `∂_z`.** -/
theorem alphaStd_isContactForm_reeb :
    ∃ h : alphaStdForm.IsContactForm,
      ∀ p : R3, h.reeb (Module.finrank_fin_fun ℝ) p = (Pi.single 2 1 : R3) := by
  have hc : alphaStdForm.IsContactForm := by
    intro p hp
    refine alphaStd_isContact p (Set.mem_univ p) ?_
    apply ContinuousAlternatingMap.toAlternatingMap_injective
    rw [← shuffleWedge_eq_wedge12, ← ManifoldForm.extDeriv_modelSpace]
    exact congrArg ContinuousAlternatingMap.toAlternatingMap hp
  refine ⟨hc, fun p ↦ (ReebVector.eq_reeb _ ?_ fun w ↦ ?_).symm⟩
  · change alphaStd p ![Pi.single 2 1] = 1
    simp [alphaStd_apply]
  · change alphaStdForm.extDeriv p ![Pi.single 2 1, w] = 0
    rw [ManifoldForm.extDeriv_modelSpace]
    change extDeriv alphaStd p ![Pi.single 2 1, w] = 0
    rw [extDeriv_alphaStd_apply]
    simp

end ManifoldForms
