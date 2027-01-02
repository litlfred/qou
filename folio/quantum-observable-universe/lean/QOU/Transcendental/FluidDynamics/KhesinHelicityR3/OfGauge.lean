import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.HasCompactSupportPushVF

/-!
# `KhesinHelicityR3`: Khesin's Theorem 2.2 from gauge invariance

The statement of Theorem 2.2 on `ℝ³`, and its proof from the statement that the helicity does not
depend on the potential.

Archimedean step: T1 `khesinTheorem22_of_gauge`
-/

namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- **Gauge invariance of helicity** (statement). For a compactly supported field `ξ`
on `ℝ³` and any two `C¹` potentials with `curl A = curl A' = ξ`, `H(ξ, A) = H(ξ, A')`.

It is proved in `GaugeInvariance.lean`. It is the
"independent of the choice of primitive" clause of Khesin's Def. 2.1. -/
def HelicityGaugeInvariance : Prop :=
  ∀ ξ A A' : E3 → E3, HasCompactSupport ξ → ContDiff ℝ 1 A → ContDiff ℝ 1 A' →
    (∀ y, curl A y = ξ y) → (∀ y, curl A' y = ξ y) → helicity ξ A = helicity ξ A'

/-- **Khesin Thm. 2.2 on `ℝ³`**: for a volume-preserving `C²` diffeomorphism `φ` and a compactly
supported field `ξ = curl A`, the helicity of `φ_* ξ`, computed with *any* `C¹` potential, equals
the helicity of `ξ`.

Cited result: helicity03mmj#theorem:2.2 -/
def KhesinTheorem22 (φ : VolDiffeo) : Prop :=
  ∀ ξ A A' : E3 → E3, HasCompactSupport ξ → ContDiff ℝ 1 A → ContDiff ℝ 1 A' →
    (∀ y, curl A y = ξ y) → (∀ y, curl A' y = φ.pushVF ξ y) →
    helicity (φ.pushVF ξ) A' = helicity ξ A

/-- Thm. 2.2 on `ℝ³` follows from gauge invariance: the transported potential `(φ⁻¹)^* A` is a
`C¹` potential of `φ_* ξ` (`curl_pullPot`), with the same helicity (`helicity_pushVF_pullPot`). -/
theorem khesinTheorem22_of_gauge (hG : HelicityGaugeInvariance) (φ : VolDiffeo) :
    KhesinTheorem22 φ := by
  intro ξ A A' hξ hA hA' hcurl hcurl'
  rw [hG (φ.pushVF ξ) A' (φ.pullPot A) (φ.hasCompactSupport_pushVF hξ) hA'
      (φ.contDiff_pullPot hA) hcurl' (φ.curl_pullPot (hA.differentiable (by simp)) hcurl),
    helicity_pushVF_pullPot]

end QOU.FluidDynamics.KhesinHelicityR3
