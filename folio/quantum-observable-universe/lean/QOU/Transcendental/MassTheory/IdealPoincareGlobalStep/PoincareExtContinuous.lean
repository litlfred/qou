/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Quaternion
import QOU.Core.GeodesicHermitianMobius

/-!
# The Poincaré extension is continuous on `ℍ³`

For `g ∈ SL(2, ℂ)`, the Poincaré extension `p ↦ (a w + b)(c w + d)⁻¹`, `w = p₀ + p₁ i + p₂ j`,
is continuous on the upper half-space: there `c w + d ≠ 0`
(`QOU.Core.GeodesicHermitianMobius.emb_poincareExt_mul_den`), and the quaternion product and
inverse are continuous (`ℍ` is a normed division ring). So every element of `SL(2, ℂ)` acts on
`ℍ³` by a homeomorphism, the inverse acting by the inverse map; this is what lets a local
picture drawn with a cusp at `∞` be moved back.

Archimedean step: T3 continuousOn_poincareExt

-- Ref: [ratcliffe] §4.4 (the Poincaré extension of a Möbius transformation)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianMobius Quaternion

/-- **The Poincaré extension of an element of `SL(2, ℂ)` is continuous on `ℍ³`.** -/
theorem continuousOn_poincareExt (g : SL2C) :
    ContinuousOn (poincareExt g) upperHalf := by
  -- `emb` is continuous
  have hemb : Continuous (emb : (Fin 3 → ℝ) → ℍ[ℝ]) := by
    have e : (emb : (Fin 3 → ℝ) → ℍ[ℝ]) = fun p => ((p 0 : ℝ) : ℍ[ℝ]) +
        ((p 1 : ℝ) : ℍ[ℝ]) * emb ![0, 1, 0] + ((p 2 : ℝ) : ℍ[ℝ]) * emb ![0, 0, 1] := by
      funext p; ext <;> simp [emb]
    rw [e]
    have c : ∀ i : Fin 3, Continuous fun p : Fin 3 → ℝ => ((p i : ℝ) : ℍ[ℝ]) :=
      fun i => continuous_coe.comp (continuous_apply i)
    exact ((c 0).add ((c 1).mul continuous_const)).add ((c 2).mul continuous_const)
  -- `coords` is continuous
  have hco : Continuous (coords : ℍ[ℝ] → Fin 3 → ℝ) := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact continuous_re
    · exact continuous_imI
    · exact continuous_imJ
  set f : (Fin 3 → ℝ) → Fin 3 → ℝ := fun p => coords ((cq (g 0 0) * emb p + cq (g 0 1)) *
    (cq (g 1 0) * emb p + cq (g 1 1))⁻¹) with hf
  have hfc : ContinuousOn f upperHalf := by
    refine hco.comp_continuousOn (ContinuousOn.mul (by fun_prop) ?_)
    intro p hp
    refine (ContinuousAt.inv₀ (by fun_prop) ?_).continuousWithinAt
    intro h0
    have := (emb_poincareExt_mul_den g hp).2
    rw [h0, map_zero] at this
    exact lt_irrefl _ this
  refine hfc.congr fun p hp => ?_
  obtain ⟨h1, h2⟩ := emb_poincareExt_mul_den g hp
  have hne : cq (g 1 0) * emb p + cq (g 1 1) ≠ 0 := fun h0 => by
    rw [h0, map_zero] at h2; exact lt_irrefl _ h2
  have : emb (poincareExt g p) = (cq (g 0 0) * emb p + cq (g 0 1)) *
      (cq (g 1 0) * emb p + cq (g 1 1))⁻¹ := by
    rw [← h1, mul_assoc, mul_inv_cancel₀ hne, mul_one]
  rw [hf]
  simp only
  rw [← this]
  funext i
  fin_cases i <;> rfl

end QOU.Archimedean.IdealPoincareGlobalStep
