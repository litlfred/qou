import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The factors of a quantum factorial are positive

Archimedean step: T3 regFact_factor_pos

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem regFact_factor_pos {n j : ℕ} (hj : j + 1 < 2 * n) :
    0 < if j + 1 = n then (1 : ℝ) else 2 * |sin (π * (j + 1) / n)| := by
  split_ifs with h
  · exact one_pos
  have hn : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  refine mul_pos two_pos (abs_pos.2 fun h0 => ?_)
  obtain ⟨m, hm⟩ := sin_eq_zero_iff.1 h0
  have h1 : (m : ℝ) * n = (j + 1 : ℕ) := by
    push_cast
    field_simp at hm
    linarith
  have h2 : m * n = (j + 1 : ℕ) := by exact_mod_cast h1
  have h3 : 0 < m := by
    by_contra h3
    nlinarith [(by exact_mod_cast (by omega : 0 < n) : (0 : ℤ) < n),
      (by exact_mod_cast Nat.succ_pos j : (0 : ℤ) < (j + 1 : ℕ))]
  have h4 : m < 2 := by
    by_contra h4
    have : (2 * n : ℤ) ≤ (j + 1 : ℕ) := by nlinarith [(by positivity : (0 : ℤ) ≤ n)]
    omega
  obtain rfl : m = 1 := by omega
  exact h (by omega)

end QOU.HyperbolicVolume.TruncatedTetrahedron
