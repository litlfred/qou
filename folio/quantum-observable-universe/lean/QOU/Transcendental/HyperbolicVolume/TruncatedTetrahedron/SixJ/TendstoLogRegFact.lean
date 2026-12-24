import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsFactorialGrowth

/-!
# The growth rate of one quantum factorial

Archimedean step: T3 tendsto_log_regFact

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemmas 3.7 and 3.11.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

/-- If `kₙ / n → κ` and `kₙ < 2n`, then `(π/n) log |{kₙ}!| → -Λ(πκ)`. -/
theorem tendsto_log_regFact {k : ℕ → ℕ} {κ : ℝ} (hk : ∀ᶠ n in atTop, k n < 2 * n)
    (h : Tendsto (fun n : ℕ => (k n : ℝ) / n) atTop (𝓝 κ)) :
    Tendsto (fun n : ℕ => π / n * log (regFact n (k n))) atTop (𝓝 (-Lob (π * κ))) := by
  obtain ⟨e, he, H⟩ := exists_factorial_growth
  have h1 : Tendsto (fun n : ℕ => π / n * log (regFact n (k n)) + Lob (π * k n / n)) atTop
      (𝓝 0) := by
    refine squeeze_zero_norm' ?_ he
    filter_upwards [H, hk] with n hn hkn using hn _ hkn
  have h2 : Tendsto (fun n : ℕ => Lob (π * k n / n)) atTop (𝓝 (Lob (π * κ))) := by
    refine (IdealTetrahedronConcavity.continuous_Lob.tendsto _).comp ?_
    simpa only [mul_div_assoc] using h.const_mul π
  simpa using h1.sub h2

end QOU.HyperbolicVolume.TruncatedTetrahedron
