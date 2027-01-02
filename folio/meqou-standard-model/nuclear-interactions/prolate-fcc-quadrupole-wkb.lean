import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Prolate FCC quadrupole for the WKB barrier (`def:prolate-fcc-quadrupole-wkb`)

Carrier of a choice of the model (bean qou-prop3b).

`β₂^FCC` is defined from the centred cluster inertia tensor. The class
asserts, for GIVEN inertia moments and a GIVEN daughter deformation
`βd`, that the prolate placement makes the cluster prolate
(`I_z < I_⊥`) and that `βd` is `β₂^FCC`. A positive deformation follows.
NOT encoded: the WKB transmission and preformation coupling, which are
statements about decay rates.
-/

namespace QOU.NuclearInteractions

/-- `β₂^FCC = 4√(π/5) (I_⊥ − I_z)/(I_z + 2 I_⊥)`. -/
noncomputable def beta2FCC (Iperp Iz : ℝ) : ℝ :=
  4 * Real.sqrt (Real.pi / 5) * (Iperp - Iz) / (Iz + 2 * Iperp)

/-- **Carrier of the chosen terms** of `def:prolate-fcc-quadrupole-wkb`. -/
-- Ref: [leitner2026] def:prolate-fcc-quadrupole-wkb
class ProlateFCCQuadrupole (Iperp Iz βd : ℕ → ℝ) : Prop where
  iz_pos : ∀ A, 208 < A → 0 < Iz A
  prolate : ∀ A, 208 < A → Iz A < Iperp A
  deformation : ∀ A, 208 < A → βd A = beta2FCC (Iperp A) (Iz A)

/-- With the polar placement, the daughter deformation is positive. -/
theorem ProlateFCCQuadrupole.beta_pos (Iperp Iz βd : ℕ → ℝ)
    [h : ProlateFCCQuadrupole Iperp Iz βd] (A : ℕ) (hA : 208 < A) : 0 < βd A := by
  rw [h.deformation A hA]
  unfold beta2FCC
  have h1 := h.iz_pos A hA; have h2 := h.prolate A hA
  have hs : 0 < Real.sqrt (Real.pi / 5) := Real.sqrt_pos.mpr (by positivity)
  apply div_pos
  · have : 0 < Iperp A - Iz A := by linarith
    positivity
  · linarith

end QOU.NuclearInteractions
