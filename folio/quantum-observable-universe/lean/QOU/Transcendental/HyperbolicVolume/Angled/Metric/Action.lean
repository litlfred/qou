import QOU.Core.DevelopedTets
import QOU.Core.CuspScaling
import QOU.Transcendental.MassTheory.IdealGluingQuotient.IsometryPoincareExt

/-!
# `SL₂(ℂ)` on `ℍ³`

The Poincaré extension of a matrix as a map of the points `(z, t)`: it is an isometry, products go to
composites, and `diag(κ, κ⁻¹)` moves `(z, t)` to `(κ² z, |κ|² t)`.

Archimedean step: T3 act_props
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Core.CuspScaling QOU.FluidDynamics

/-- The Poincaré extension of a matrix, on `ℍ³`. -/
noncomputable def act (g : SL2C) (p : H3) : H3 :=
  vecHomeo.symm ⟨poincareExt g (vecHomeo p).1, poincareExt_mapsTo g.2 (vecHomeo p).2⟩

/-- **The action of `SL₂(ℂ)` on `ℍ³`.** -/
theorem act_props : (∀ g, Isometry (act g)) ∧ (∀ g h p, act (g * h) p = act g (act h p)) ∧
    (∀ p, act 1 p = p) ∧ ∀ (κ : ℂ) (hκ : κ ≠ 0) (z : ℂ) (t : ℝ) (ht : 0 < t),
      act (diagSL hκ) ⟨z, t, ht⟩ =
        ⟨κ ^ 2 * z, Complex.normSq κ * t, mul_pos (Complex.normSq_pos.2 hκ) ht⟩ := by
  refine ⟨fun g => ?_, fun g h p => ?_, fun p => ?_, fun κ hκ z t ht => ?_⟩
  · exact isometry_poincareExt g
  · simp only [act, Homeomorph.apply_symm_apply, poincareExt_mul_SL g h (vecHomeo p).2]
  · refine (congrArg vecHomeo.symm (Subtype.ext ?_)).trans (vecHomeo.symm_apply_apply p)
    exact poincareExt_one _
  · refine (vecHomeo.symm_apply_eq).2 (Subtype.ext ?_)
    exact poincareExt_diagSL hκ z t

end QOU.HyperbolicVolume.Angled
