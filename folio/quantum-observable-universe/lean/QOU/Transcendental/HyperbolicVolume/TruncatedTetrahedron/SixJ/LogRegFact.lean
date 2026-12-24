import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactFactorPos

/-!
# The logarithm of a quantum factorial

Archimedean step: T3 log_regFact

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem log_regFact {n k : ℕ} (hk : k < n) :
    log (regFact n k) = ∑ j ∈ Finset.Icc 1 k, log (2 * sin ((j : ℝ) * (π / n))) := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  rw [regFact, log_prod _ _ fun j hj =>
    (regFact_factor_pos (by have := Finset.mem_range.1 hj; omega)).ne']
  refine Finset.sum_nbij (· + 1) (fun j hj => ?_) (fun a _ b _ h => by simpa using h)
    (fun j hj => ?_) fun j hj => ?_
  · have := Finset.mem_range.1 hj
    exact Finset.mem_Icc.2 ⟨Nat.succ_pos j, this⟩
  · have := Finset.mem_Icc.1 (Finset.mem_coe.1 hj)
    exact ⟨j - 1, Finset.mem_coe.2 (Finset.mem_range.2 (by omega)), Nat.sub_add_cancel this.1⟩
  · have hj := Finset.mem_range.1 hj
    have h : ((j + 1 : ℕ) : ℝ) < n := by exact_mod_cast (by omega : j + 1 < n)
    push_cast at h ⊢
    rw [if_neg (show ¬j + 1 = n by omega), show π * ((j : ℝ) + 1) / n = (j + 1) * (π / n) by ring,
      abs_of_pos (sin_pos_of_pos_of_lt_pi (by positivity) ?_)]
    rw [← mul_div_assoc, div_lt_iff₀ hn]
    nlinarith [pi_pos]

end QOU.HyperbolicVolume.TruncatedTetrahedron
