import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactPos

/-!
# The logarithm of a term

Archimedean step: T3 absTerm_pos_and_log

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem absTerm_pos_and_log {n : ℕ} {c : Fin 6 → ℕ} {z : ℕ}
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n) (hz : z ∈ racahRange c)
    (hz2 : z + 1 < 2 * n) : 0 < absTerm n c z ∧
      π / n * log (absTerm n c z) = π / n * log (regFact n (z + 1)) -
        ∑ i, π / n * log (regFact n (z - halfSum (c ∘ triple i))) -
          ∑ i, π / n * log (regFact n (quadSum c i - z)) := by
  obtain ⟨-, a, b⟩ := Finset.mem_filter.1 hz
  have p0 := regFact_pos hz2
  have p1 : ∀ i, 0 < regFact n (z - halfSum (c ∘ triple i)) := fun i =>
    regFact_pos (by have := h2 i 0; have := b 0; omega)
  have p2 : ∀ i, 0 < regFact n (quadSum c i - z) := fun i =>
    regFact_pos (by have := h2 0 i; have := a 0; omega)
  have q1 := Finset.prod_pos fun i (_ : i ∈ Finset.univ) => p1 i
  have q2 := Finset.prod_pos fun i (_ : i ∈ Finset.univ) => p2 i
  refine ⟨div_pos p0 (mul_pos q1 q2), ?_⟩
  rw [absTerm, log_div p0.ne' (mul_pos q1 q2).ne', log_mul q1.ne' q2.ne',
    log_prod _ _ fun i _ => (p1 i).ne', log_prod _ _ fun i _ => (p2 i).ne', ← Finset.mul_sum,
    ← Finset.mul_sum]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
