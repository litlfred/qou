import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.SerXTail

/-!
# The tail of the series of `θ₂`: `serU_tail`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T2 `serU_tail`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem serU_tail {z : ℂ} {r : ℝ} (hz : ‖z‖ ≤ r) (hr : r < 1) :
    ‖serU z - (1 + z ^ 2 + z ^ 6)‖ ≤ r ^ 12 / (1 - r) := by
  have h0 : 0 ≤ r := (norm_nonneg z).trans hz
  have hg := (hasSum_geometric_of_lt_one h0 hr).mul_left (r ^ 12)
  have hb : ∀ n : ℕ, ‖z ^ ((n + 3) * (n + 3 + 1))‖ ≤ r ^ 12 * r ^ n := fun n => by
    rw [norm_pow, ← pow_add]
    exact (pow_le_pow_left₀ (norm_nonneg z) hz _).trans
      (pow_le_pow_of_le_one h0 hr.le (by nlinarith))
  have hs : Summable fun n : ℕ => z ^ (n * (n + 1)) :=
    (summable_nat_add_iff 3).1 (Summable.of_norm_bounded hg.summable hb)
  have e := hs.sum_add_tsum_nat_add 3
  have e2 : serU z - (1 + z ^ 2 + z ^ 6) = ∑' n : ℕ, z ^ ((n + 3) * (n + 3 + 1)) := by
    rw [serU, ← e, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one]
    norm_num
  rw [e2, div_eq_mul_inv]
  exact tsum_of_norm_bounded hg hb

end

end MathlibExt.BringSchottkyZeros
