import QOU.Transcendental.BringsSurface.CurveTriangulation.HeronShape

/-!
# The symmetries of the curve

Archimedean step: T3 `IsModel.exists_symmetries`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The symmetries of the curve: `act g` permutes the coordinates by `g`, and `kappa` conjugates them. -/
structure Symmetries (E : X → Fin 5 → ℂ) where
  act : Perm (Fin 5) → X → X
  kappa : X → X
  act_spec : ∀ g x, ∃ c : ℂ, c ≠ 0 ∧ E (act g x) = c • (E x ∘ (g⁻¹ : Perm (Fin 5)))
  kappa_spec : ∀ x, ∃ c : ℂ, c ≠ 0 ∧ E (kappa x) = c • conjugate (E x)

/-- The symmetries of the coordinates act on the curve. -/
theorem IsModel.exists_symmetries (h : IsModel E) : Nonempty (Symmetries E) := by
  have key : ∀ v : Fin 5 → ℂ, v ≠ 0 → IsB v → ∃ y, ∃ c : ℂ, c ≠ 0 ∧ E y = c • v := fun v hv hB => by
    obtain ⟨y, c, hc, hy⟩ := h.surj v hv hB
    exact ⟨y, c⁻¹, inv_ne_zero hc, by rw [hy, smul_smul, inv_mul_cancel₀ hc, one_smul]⟩
  choose act hact using fun (g : Perm (Fin 5)) (x : X) => key (E x ∘ (g⁻¹ : Perm (Fin 5)))
    (fun h0 => h.ne x (funext fun i => by have := congrFun h0 (g i); simpa using this)) ((h.isB x).comp _)
  choose kappa hkappa using fun x : X => key (conjugate (E x))
    (fun h0 => h.ne x (funext fun i => by have := congrFun h0 i; simpa [conjugate] using this))
    ((h.isB x).map (starRingEnd ℂ))
  exact ⟨⟨act, kappa, hact, hkappa⟩⟩

end QOU.Brings.CurveChambers
