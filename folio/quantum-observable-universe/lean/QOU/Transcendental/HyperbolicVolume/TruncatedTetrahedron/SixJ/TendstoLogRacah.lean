import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.AbsTermNonneg
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.AbsTermPosAndLog
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.EventuallyExistsIndex
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.EventuallyExistsMem
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.EventuallyRanges
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsClose
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactEqZero
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoLogSum

/-!
# The growth of the sum in the 6j-symbol

Archimedean step: T3 tendsto_log_racah

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- **The sum in the `6j`-symbol grows at the rate given by the maximum of the phase
function.** -/
theorem tendsto_log_racah (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {x₀ : ℝ}
    (hx₀ : x₀ ∈ racahInterval θ) (hmax : IsMaxOn (phase θ) (racahInterval θ) x₀) :
    Tendsto (fun n : ℕ => π / n * log (∑ z ∈ racahRange (c n), absTerm n (c n) z)) atTop
      (𝓝 (phase θ x₀)) := by
  have e1 : ∀ (n : ℕ) (x : ℝ), 0 < n → (n : ℝ) / π * (π / n * x) = x := fun n x hn => by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp
  refine tendsto_log_sum (fun n z => absTerm_nonneg n (c n) z) ?_ (fun δ hδ => ?_) fun δ hδ => ?_
  · filter_upwards [eventually_ranges hθ hc h] with n ⟨hn, _, h1', h2, _⟩
    refine (Finset.card_filter_le _ _).trans ?_
    rw [Finset.card_range]
    have := h1' 0
    have := h2 0 0
    omega
  · obtain ⟨ε, hε, H⟩ := exists_close hθ hc h hδ
    filter_upwards [H, eventually_exists_mem hθ hc h hε, eventually_ranges hθ hc h]
      with n H H' ⟨hn, _, _, h2, _⟩ z hz
    rcases lt_or_ge (z + 1) (2 * n) with hz2 | hz2
    · obtain ⟨x, hx, hzx⟩ := H' z hz hz2
      have b := abs_le.1 (H z hz hz2 x hx hzx)
      have m : phase θ x ≤ phase θ x₀ := hmax hx
      rw [← log_le_iff_le_exp (absTerm_pos_and_log h2 hz hz2).1, ← e1 n (log _) (by omega)]
      gcongr
      linarith [b.2]
    · rw [absTerm, regFact_eq_zero (by omega) hz2, zero_div]
      exact (exp_pos _).le
  · obtain ⟨ε, hε, H⟩ := exists_close hθ hc h hδ
    filter_upwards [H, eventually_exists_index hθ hc h hε hx₀, eventually_ranges hθ hc h]
      with n H ⟨z, hz, hz2, hzx⟩ ⟨hn, _, _, h2, _⟩
    refine ⟨z, hz, ?_⟩
    have b := abs_le.1 (H z hz hz2 x₀ hx₀ hzx)
    rw [← le_log_iff_exp_le (absTerm_pos_and_log h2 hz hz2).1, ← e1 n (log _) (by omega)]
    gcongr
    linarith [b.1]

end QOU.HyperbolicVolume.TruncatedTetrahedron
