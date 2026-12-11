/-!
# The nucleon charge vector splits into the trivial and the 2-dim block of S₃

Audit `docs/audits/2026-12-05-coulomb-two-dim-cross-term.md`; probe
`computations/probes/coulomb_two_dim_cross_term/`. Core Lean only, integers, charges scaled by 3
(proton: `2,2,-1`, odd strand `k` carries the `-1`). No measured value enters.

`v k a = c k a - 1` is the part in the standard 2-dim irrep. Facts proved:
the total charge is the trivial part, `v` sums to zero over strands, `v` averages to zero over
the odd-strand choice (so the trivial·v cross term vanishes under the S₃ average), and the
second moment over the choice is `2` on the diagonal and `-1` off it (times `3`), i.e. the
projector onto the 2-dim block.
-/
namespace QOU.Nuclear.StrandCharge

/-- Charge of strand `a` times 3 when the odd (down) strand is `k`. -/
def c (k a : Fin 3) : Int := if a = k then -1 else 2
/-- The 2-dim block part: `c - 1`, entries `(1,1,-2)` up to permutation. -/
def v (k a : Fin 3) : Int := c k a - 1

theorem total_charge (k : Fin 3) : c k 0 + c k 1 + c k 2 = 3 := by revert k; decide
theorem v_sum_strands (k : Fin 3) : v k 0 + v k 1 + v k 2 = 0 := by revert k; decide
theorem v_avg_over_choice (a : Fin 3) : v 0 a + v 1 a + v 2 a = 0 := by revert a; decide
theorem v_second_moment_diag (a : Fin 3) : v 0 a * v 0 a + v 1 a * v 1 a + v 2 a * v 2 a = 6 := by
  revert a; decide
theorem v_second_moment_off (a b : Fin 3) (h : a ≠ b) :
    v 0 a * v 0 b + v 1 a * v 1 b + v 2 a * v 2 b = -3 := by revert a b; decide

end QOU.Nuclear.StrandCharge
