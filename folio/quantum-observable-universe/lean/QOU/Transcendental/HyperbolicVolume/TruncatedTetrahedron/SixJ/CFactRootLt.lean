import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RootPowSub

/-!
# The phase of a quantum factorial below `n`

Archimedean step: T3 cFact_root_lt

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem cFact_root_lt {n k : ℕ} (hk : k < n) :
    cFact n (root n) k = Complex.I ^ k * regFact n k := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hI : Complex.I ^ k = ∏ _j ∈ range k, Complex.I := by simp
  rw [cFact, dropFactor, regFact, Complex.ofReal_prod, hI, ← prod_mul_distrib]
  refine prod_congr rfl fun j hj => ?_
  have hj := mem_range.1 hj
  have h : ((j : ℝ) + 1) < n := by exact_mod_cast (by omega : j + 1 < n)
  rw [if_neg (by omega), if_neg (by omega)]
  beta_reduce
  rw [root_pow_sub, abs_of_pos]
  · push_cast
    ring
  refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
  rw [div_lt_iff₀ hn]
  nlinarith [Real.pi_pos]

end QOU.HyperbolicVolume.TruncatedTetrahedron
