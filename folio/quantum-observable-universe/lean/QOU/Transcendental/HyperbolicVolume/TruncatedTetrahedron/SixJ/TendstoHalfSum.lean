import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The limit of the half sums of triples

Archimedean step: T3 tendsto_halfSum

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem tendsto_halfSum (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) (i : Fin 4) :
    Tendsto (fun n : ℕ => (halfSum (c n ∘ triple i) : ℝ) / n) atTop (𝓝 (triSum θ i)) := by
  refine (tendsto_finset_sum _ fun j _ => h (triple i j)).congr fun n => ?_
  have e : (2 : ℝ) * halfSum (c n ∘ triple i) = ∑ j, (c n (triple i j) : ℝ) := by
    exact_mod_cast two_mul_halfSum (hc n i)
  rw [← Finset.sum_div, ← Finset.sum_div, ← e]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
