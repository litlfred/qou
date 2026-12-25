import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoHalfSum

/-!
# The limit of the excesses

Archimedean step: T3 tendsto_excess

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem tendsto_excess (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) (i : Fin 4)
    (j : Fin 3) : Tendsto (fun n : ℕ => (excess (c n ∘ triple i) j : ℝ) / n) atTop
      (𝓝 (triSum θ i - 2 * θ (triple i j))) := by
  refine ((tendsto_halfSum hc h i).sub ((h (triple i j)).const_mul 2)).congr fun n => ?_
  have e1 := two_mul_halfSum (hc n i)
  have e2 : (excess (c n ∘ triple i) j : ℝ) + c n (triple i j) = halfSum (c n ∘ triple i) := by
    have := two_mul_excess (hc n i) j
    exact_mod_cast (by simp only [Function.comp] at *; omega :
      excess (c n ∘ triple i) j + c n (triple i j) = halfSum (c n ∘ triple i))
  rw [← e2]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
