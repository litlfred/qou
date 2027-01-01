import QOU.Transcendental.MathlibExt.CauchyHeine.BorelDefs
import QOU.Transcendental.MathlibExt.CauchyHeine.ExistsBorelData
import QOU.Transcendental.MathlibExt.CauchyHeine.SlitLocal
import QOU.Transcendental.MathlibExt.CauchyHeine.CoeffUnique

/-!
# The local form at the singular points

One step of the chain in `SeveralSaddles.lean`.

Archimedean step: T3 borel_local
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The local form**: the slit continuation of `L` is `b₀/δ + B(δ) log δ` near `0`, up to a holomorphic function, where `B` is the Borel
transform of the series of `L`. So the jump of the function at a singular point is the Borel transform itself. -/
theorem borel_local {ι : Type*} [Fintype ι] {r A a a₁ ω : ℝ} {κ : ℂ} {L U D Φ₀ : ℂ → ℂ} {σ : ι → ℤˣ} {p : ι → ℕ → ℂ} {c : ι → ℂ}
    {Φ : ι → ℂ → ℂ} {b : ℕ → ℂ} {B Ψ : ℂ → ℂ} (S : Sectors r A a L U D) (haA : a ≤ A) (hB : IsBorelSum r A a a₁ ω κ L Φ₀ σ p c Φ b B)
    (hΨ : IsSlitContinuation (r / 2) L Ψ) {s₀ : ℝ} (h0 : 0 < s₀) (h1 : s₀ < a) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 s₀) ∧
      ∀ δ ∈ Metric.ball (0 : ℂ) s₀, δ ∈ slitPlane → Ψ δ = b 0 / δ + B δ * log δ + h δ := by
  obtain ⟨c', B', asy, dB, sB, -, loc⟩ := exists_borel_data S haA
  obtain rfl : c' = b := coeff_unique (f := fun t => L (-(t : ℂ))) (half_pos S.r_pos) asy hB.asymptotic
  have sub : Metric.ball (0 : ℂ) s₀ ⊆ Metric.ball 0 a := Metric.ball_subset_ball h1.le
  have e : ∀ ζ ∈ Metric.ball (0 : ℂ) s₀, B' ζ = B ζ := fun ζ hζ => (sB ζ (sub hζ)).unique (hB.hasSum ζ (sub hζ))
  refine hΨ.local_eq h0 (hB.diff.mono sub) ?_
  obtain ⟨h, dh, hh⟩ := loc s₀ h0 h1
  exact ⟨h, dh, fun δ hδ hr => by rw [hh δ hδ hr, e δ hδ]⟩

end Complex.CauchyHeine
