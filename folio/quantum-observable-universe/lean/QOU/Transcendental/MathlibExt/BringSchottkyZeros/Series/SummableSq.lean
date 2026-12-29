import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvQs

/-!
# Convergence of the theta constants: `summable_sq`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `summable_sq`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem summable_sq (e : ℤ) {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) :
    Summable fun n : ℤ => r ^ ((2 * n + e) ^ 2).toNat := by
  have h2 : Summable fun n : ℤ => r ^ n.natAbs := by
    refine Summable.of_nat_of_neg ?_ ?_ <;>
      simpa using summable_geometric_of_lt_one h0 h1
  have h3 : Function.Injective fun n : ℤ => 2 * n + e := fun a b h => by simpa using h
  refine .of_nonneg_of_le (fun _ => by positivity) (fun n => ?_) (h2.comp_injective h3)
  refine pow_le_pow_of_le_one h0 h1.le ?_
  have : ((2 * n + e).natAbs : ℤ) ≤ (2 * n + e) ^ 2 := by
    rw [← Int.natAbs_sq]
    exact_mod_cast Nat.le_self_pow two_ne_zero _
  exact (Int.le_toNat (sq_nonneg _)).2 this

end

end MathlibExt.BringSchottkyZeros
