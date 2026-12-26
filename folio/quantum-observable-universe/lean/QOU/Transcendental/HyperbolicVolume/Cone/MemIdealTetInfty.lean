import QOU.Transcendental.HyperbolicVolume.Cone.IdealTetPerm

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `mem_idealTet_infty`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `mem_idealTet_infty`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem mem_idealTet_infty (p : H3) (v1 v2 v3 : ℂ) :
    p ∈ idealTet ![none, some v1, some v2, some v3] ↔
      ∃ μ0, 0 ≤ μ0 ∧ ∃ μ1, 0 ≤ μ1 ∧ ∃ μ2, 0 ≤ μ2 ∧ ∃ μ3, 0 ≤ μ3 ∧
        ‖p.z‖ ^ 2 + p.t ^ 2 = μ0 + μ1 * ‖v1‖ ^ 2 + μ2 * ‖v2‖ ^ 2 + μ3 * ‖v3‖ ^ 2 ∧
        p.z = (μ1 : ℂ) * v1 + (μ2 : ℂ) * v2 + (μ3 : ℂ) * v3 ∧ 1 = μ1 + μ2 + μ3 := by
  simp only [idealTet, liftH, liftB, Fin.sum_univ_four, Prod.ext_iff]
  simp
  constructor
  · rintro ⟨μ, hμ, h1, h2, h3⟩
    exact ⟨μ 0, hμ 0, μ 1, hμ 1, μ 2, hμ 2, μ 3, hμ 3, h1, h2, h3⟩
  · rintro ⟨a, ha, b, hb, c, hc, d, hd, h1, h2, h3⟩
    refine ⟨![a, b, c, d], ?_, ?_⟩
    · intro i; fin_cases i <;> simpa
    · simpa using ⟨h1, h2, h3⟩

end QOU.HyperbolicVolume
