import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactPos

/-!
# The evaluation is not zero

Archimedean step: T3 absSixJ_ne_zero

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem absSixJ_ne_zero {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) (hS : ∑ z ∈ racahRange c, absTerm n c z ≠ 0) :
    absSixJ n c ≠ 0 := by
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hsin : 0 < Real.sin (Real.pi / n) := by
    refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
    rw [div_lt_iff₀ (by linarith)]
    nlinarith [Real.pi_pos]
  exact div_ne_zero (mul_ne_zero (mul_ne_zero (by positivity) (prod_ne_zero_iff.2 fun i _ =>
    div_ne_zero (prod_ne_zero_iff.2 fun j _ =>
      (regFact_pos (lt_of_lt_of_le (h3 i j) (by omega))).ne')
        (regFact_pos (h1' i)).ne')) (pow_ne_zero _ hS)) (by positivity)

end QOU.HyperbolicVolume.TruncatedTetrahedron
