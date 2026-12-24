import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactPos

/-!
# The logarithm of the evaluation

Archimedean step: T3 log_absSixJ

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Theorems 1.2, 2.5 and 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky QOU.FluidDynamics

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem log_absSixJ {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) (hS : 0 < ∑ z ∈ racahRange c, absTerm n c z) :
    π / n * log (absSixJ n c) = 2 * (π / n * log (regFact n 1)) +
      ∑ i, (∑ j, π / n * log (regFact n (excess (c ∘ triple i) j)) -
        π / n * log (regFact n (halfSum (c ∘ triple i) + 1))) +
      2 * (π / n * log (∑ z ∈ racahRange c, absTerm n c z)) - 2 * (π * (log n / n)) := by
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hsin : regFact n 1 = 2 * sin (π / n) := by
    rw [regFact, Finset.prod_range_one, if_neg (by omega), abs_of_pos]
    · simp
    refine sin_pos_of_pos_of_lt_pi (by positivity) ?_
    rw [div_lt_iff₀ (by linarith)]
    push_cast
    nlinarith [pi_pos]
  have p0 : 0 < regFact n 1 := regFact_pos (by omega)
  have p1 : ∀ i j, 0 < regFact n (excess (c ∘ triple i) j) := fun i j =>
    regFact_pos (by have := h3 i j; omega)
  have p2 : ∀ i, 0 < regFact n (halfSum (c ∘ triple i) + 1) := fun i => regFact_pos (h1' i)
  have p3 : ∀ i, 0 < ∏ j, regFact n (excess (c ∘ triple i) j) := fun i =>
    Finset.prod_pos fun j _ => p1 i j
  have p4 := Finset.prod_pos fun i (_ : i ∈ Finset.univ) => div_pos (p3 i) (p2 i)
  rw [absSixJ, ← hsin, log_div (by positivity) (by positivity), log_mul (by positivity)
    (by positivity), log_mul (by positivity) p4.ne', log_pow, log_pow, log_pow,
    log_prod _ _ fun i _ => (div_pos (p3 i) (p2 i)).ne',
    Finset.sum_congr rfl fun i _ => by
      rw [log_div (p3 i).ne' (p2 i).ne', log_prod _ _ fun j _ => (p1 i j).ne']]
  simp only [← Finset.mul_sum, ← mul_sub]
  push_cast
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
