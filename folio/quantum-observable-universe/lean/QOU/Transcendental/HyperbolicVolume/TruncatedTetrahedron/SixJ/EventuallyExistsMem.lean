import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsRacahIntervalEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoHalfSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoQuadSum

/-!
# Indices are close to the interval

Archimedean step: T3 eventually_exists_mem

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- Every index of the sum is close to the interval. -/
theorem eventually_exists_mem (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ z ∈ racahRange (c n), z + 1 < 2 * n →
      ∃ x ∈ racahInterval θ, |(z : ℝ) / n - x| < ε := by
  obtain ⟨i, j, hI, hij⟩ := exists_racahInterval_eq hθ
  filter_upwards [(Metric.tendsto_nhds.1 (tendsto_halfSum hc h i)) _ hε,
    (Metric.tendsto_nhds.1 (tendsto_quadSum hc h j)) _ hε, eventually_gt_atTop 0]
    with n t1 t2 hn z hz hz2
  obtain ⟨-, a, b⟩ := Finset.mem_filter.1 hz
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.dist_eq, abs_lt] at t1 t2
  have a' : (halfSum (c n ∘ triple i) : ℝ) / n ≤ z / n := by
    gcongr
    exact a i
  have b' : (z : ℝ) / n ≤ quadSum (c n) j / n := by
    gcongr
    exact b j
  have d : (z : ℝ) / n < 2 := by
    rw [div_lt_iff₀ hn0]
    exact_mod_cast (by omega : z < 2 * n)
  rw [hI]
  refine ⟨max (triSum θ i) (min (z / n) (min (sqSum θ j) 2)),
    ⟨le_max_left _ _, max_le hij.le (min_le_right _ _)⟩, ?_⟩
  rw [abs_lt]
  rcases max_cases (triSum θ i) (min ((z : ℝ) / n) (min (sqSum θ j) 2)) with ⟨e, q⟩ | ⟨e, q⟩ <;>
  rcases min_cases ((z : ℝ) / n) (min (sqSum θ j) 2) with ⟨e', q'⟩ | ⟨e', q'⟩ <;>
  rcases min_cases (sqSum θ j) 2 with ⟨e'', q''⟩ | ⟨e'', q''⟩ <;>
  rw [e] <;> constructor <;> linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
