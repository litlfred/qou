import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Theorem15.TypeFive

/-!
# McSpirit–Rolen, Theorem 1.5: `type_six`

A step of `Theorem15`.

Archimedean step: T2 type_six
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **Type 6.** The periodic function of `E_{1/2}` (errata (d) and (h)). The singular part of the
expansion is split off, and in the obstruction also the constant term of the second summand. -/
theorem type_six : IsHolQMF type6 1 Set.univ (fun _ => 1) ∧
    ∀ γ : SL2Z, γ.c ≠ 0 → ∃ φ : PowerSeries ℂ,
      IsAsymptoticAt (fun z => type6 z - type6SingularAt γ.c (z + γ.d / γ.c))
        (-(γ.d / γ.c : ℝ)) φ ∧
      ∀ z ∈ upperHalf, ∀ θ : ℝ, 0 < Real.cos (θ - (z + γ.d / γ.c).arg) →
        0 < (γ.c : ℝ) * Real.cos θ → IsBorelLaplaceSum φ θ (z + γ.d / γ.c)
          (type6 z - 1 * ((γ.c : ℂ) * z + γ.d) ^ (-1 : ℂ) * type6 (moebius γ z) -
            (type6SingularAt γ.c (z + γ.d / γ.c) - 1 / ((γ.c : ℂ) * z + γ.d))) := by
  refine ⟨type6_isHolQMF, fun γ hc => ?_⟩
  obtain ⟨φ, hφ⟩ := type6_obstruction hc
  refine ⟨φ, type6_asymptotic hc hφ, fun z hz θ h1 h2 => ?_⟩
  have him : 0 < (z + γ.d / γ.c).im := by simpa [upperHalf] using hz
  have h3 := hφ θ _ him h1 h2
  have hcC : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  rw [show -((γ.d : ℂ) / γ.c) + (z + γ.d / γ.c) = z by ring,
    show (γ.c : ℂ) * (z + γ.d / γ.c) = γ.c * z + γ.d by field_simp] at h3
  rwa [one_mul, cpow_neg_one, one_div]

end QOU.MassTheory.McSpiritRolenModularResurgence
