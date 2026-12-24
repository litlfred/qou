/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import QOU.Transcendental.MathlibExt.GromovSeminorm

/-!
# The Gromov seminorm under the transfer of a finite cover

Archimedean step: T3 gromovNorm_tr

For a covering map `p : E → X` whose fibres all have `k` points, the transfer multiplies the
Gromov seminorm by `k`: `‖tr z‖ = k ‖z‖`. Applied to a fundamental class, whose transfer is
the fundamental class of the cover, this is the multiplicativity of simplicial volume under
finite covers. The two bounds on representatives are `GromovNorm.exists_rep_tr_le` and
`GromovNorm.exists_rep_le_tr`.
-/

namespace GromovNorm

/-- **Transfer for finite covers.** `‖tr z‖ = k ‖z‖` for a cover with `k`-point fibres. -/
theorem gromovNorm_tr {E X : TopCat.{0}} (p : E ⟶ X) (hp : IsCoveringMap p)
    (hfin : ∀ x, (p ⁻¹' {x}).Finite) (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) (n : ℕ)
    (z : Chain ℝ X n) :
    gromovNorm E n (tr ℝ p hp hfin _ z) = k * gromovNorm X n z := by
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  obtain ⟨hnn, hup⟩ := abs_mul_gromovNorm_le (tr ℝ p hp hfin _ z) z one_ne_zero hk0
    (fun b hb => by simpa using exists_rep_tr_le p hp hfin k hk n z b hb)
  rcases Nat.eq_zero_or_pos k with rfl | hpos
  · simp only [Nat.cast_zero, zero_mul, abs_one, one_mul] at hup ⊢
    exact le_antisymm hup hnn
  · have hk' : (k : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hpos.ne'
    obtain ⟨-, hdown⟩ := abs_mul_gromovNorm_le z (tr ℝ p hp hfin _ z) hk' zero_le_one
      (fun b hb => by simpa using exists_rep_le_tr p hp hfin k hk n z b hb)
    rw [abs_of_nonneg hk0, one_mul] at hdown
    rw [abs_one, one_mul] at hup
    exact le_antisymm hup hdown

end GromovNorm
