import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# Quadruples and triples of hyperbolic type

Archimedean step: T3 sqSum_sub_triSum

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem sqSum_sub_triSum {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) (i : Fin 4) (j : Fin 3) :
    0 < sqSum θ j - triSum θ i ∧ sqSum θ j - triSum θ i < 1 := by
  have h0 := (h.2 0).2.2
  have h1 := (h.2 1).2.2
  have h2 := (h.2 2).2.2
  have h3 := (h.2 3).2.2
  simp only [Fin.forall_fin_succ, Fin.sum_univ_succ, triple] at h0 h1 h2 h3
  simp at h0 h1 h2 h3
  fin_cases i <;> fin_cases j <;>
    simp [sqSum, triSum, Fin.sum_univ_succ, triple, square] <;> constructor <;> linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
