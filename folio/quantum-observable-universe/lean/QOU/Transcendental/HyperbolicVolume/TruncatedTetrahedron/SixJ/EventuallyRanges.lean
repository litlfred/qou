import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SqSumSubTriSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoExcess
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoHalfSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoQuadSum

/-!
# The ranges of the factorials for large `n`

Archimedean step: T3 eventually_ranges

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- For large `n` all factorials lie in the expected ranges. -/
theorem eventually_ranges (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) :
    ∀ᶠ n in atTop, 3 ≤ n ∧ (∀ i, n ≤ halfSum (c n ∘ triple i) + 1) ∧
      (∀ i, halfSum (c n ∘ triple i) + 1 < 2 * n) ∧
      (∀ i j, quadSum (c n) j < halfSum (c n ∘ triple i) + n) ∧
      ∀ i j, excess (c n ∘ triple i) j < n := by
  have hone : Tendsto (fun n : ℕ => (1 : ℝ) / n) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have a1 : ∀ i, ∀ᶠ n : ℕ in atTop, (1 : ℝ) < (halfSum (c n ∘ triple i) : ℝ) / n := fun i =>
    (tendsto_halfSum hc h i).eventually_const_lt (hθ.2 i).1
  have a2 : ∀ i, ∀ᶠ n : ℕ in atTop, (halfSum (c n ∘ triple i) : ℝ) / n + 1 / n < 2 := fun i =>
    ((tendsto_halfSum hc h i).add hone).eventually_lt_const (by
      rw [add_zero]; exact (hθ.2 i).2.1)
  have a3 : ∀ i j, ∀ᶠ n : ℕ in atTop,
      (quadSum (c n) j : ℝ) / n - (halfSum (c n ∘ triple i) : ℝ) / n < 1 := fun i j =>
    ((tendsto_quadSum hc h j).sub (tendsto_halfSum hc h i)).eventually_lt_const
      (sqSum_sub_triSum hθ i j).2
  have a4 : ∀ i j, ∀ᶠ n : ℕ in atTop, (excess (c n ∘ triple i) j : ℝ) / n < 1 := fun i j =>
    (tendsto_excess hc h i j).eventually_lt_const ((hθ.2 i).2.2 j).2
  filter_upwards [eventually_ge_atTop 3, eventually_all.2 a1, eventually_all.2 a2,
    eventually_all.2 fun i => eventually_all.2 (a3 i),
    eventually_all.2 fun i => eventually_all.2 (a4 i)] with n hn b1 b2 b3 b4
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  refine ⟨hn, fun i => ?_, fun i => ?_, fun i j => ?_, fun i j => ?_⟩
  · have := b1 i
    rw [lt_div_iff₀ hn0, one_mul] at this
    have : n < halfSum (c n ∘ triple i) := by exact_mod_cast this
    omega
  · have := b2 i
    rw [← add_div, div_lt_iff₀ hn0] at this
    exact_mod_cast this
  · have := b3 i j
    rw [← sub_div, div_lt_iff₀ hn0, one_mul, sub_lt_iff_lt_add'] at this
    exact_mod_cast this
  · have := b4 i j
    rw [div_lt_iff₀ hn0, one_mul] at this
    exact_mod_cast this

end QOU.HyperbolicVolume.TruncatedTetrahedron
