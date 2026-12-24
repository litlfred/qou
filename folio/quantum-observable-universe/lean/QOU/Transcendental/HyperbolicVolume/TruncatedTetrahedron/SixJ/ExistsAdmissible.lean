import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# Admissible entries with a given limit

Archimedean step: T3 exists_admissible

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Theorems 1.2, 2.5 and 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky QOU.FluidDynamics

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- Every `θ` of hyperbolic type is the limit of admissible entries. -/
theorem exists_admissible (hθ : IsHyperbolicType θ) : ∃ c : ℕ → Fin 6 → ℕ,
    (∀ n i, Admissible (c n ∘ triple i)) ∧
      ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i)) := by
  have hf : ∀ i, Tendsto (fun n : ℕ => (⌊θ i * n⌋₊ : ℝ) / n) atTop (𝓝 (θ i)) := fun i =>
    (tendsto_nat_floor_mul_div_atTop (hθ.1 i).1).comp tendsto_natCast_atTop_atTop
  have hN : ∀ᶠ n : ℕ in atTop, ∀ i k,
      2 * (2 * ⌊θ (triple i k) * n⌋₊) ≤ ∑ j, 2 * ⌊θ (triple i j) * n⌋₊ := by
    refine eventually_all.2 fun i => eventually_all.2 fun k => ?_
    have := ((tendsto_finset_sum Finset.univ fun j _ => hf (triple i j)).sub
      ((hf (triple i k)).const_mul 2)).eventually_const_lt ((hθ.2 i).2.2 k).1
    filter_upwards [this, eventually_gt_atTop 0] with n h hn
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    rw [← Finset.sum_div, mul_div_assoc', ← sub_div, lt_div_iff₀ hn0, zero_mul, sub_pos] at h
    have h' : 2 * ⌊θ (triple i k) * n⌋₊ < ∑ j, ⌊θ (triple i j) * n⌋₊ := by exact_mod_cast h
    rw [← Finset.mul_sum]
    omega
  obtain ⟨N, hN⟩ := eventually_atTop.1 hN
  refine ⟨fun n i => if N ≤ n then 2 * ⌊θ i * n⌋₊ else 0, fun n i => ?_, fun i => ?_⟩
  · by_cases h : N ≤ n
    · simp only [Admissible, Function.comp, if_pos h]
      exact ⟨Finset.dvd_sum fun j _ => dvd_mul_right _ _, hN n h i⟩
    · simp [Admissible, Function.comp, if_neg h]
  · refine (hf i).congr' ?_
    filter_upwards [eventually_ge_atTop N] with n hn
    rw [if_pos hn]
    push_cast
    ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
