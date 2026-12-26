import QOU.BraidsAndKnots.KZShiftFormal

/-!
# Formal KZ solutions of commuting pairs multiply

Bean `qou-tnz5`. If `H` solves `kzM0 A B` and `H'` solves `kzM0 A' B'`, where `A', B'` commute with
every `H_k` and `A` with every `H'_k`, then the Cauchy product `H H'` solves `kzM0 (A + A') (B + B')`
(`isFormalGauge_mul`). This is the algebraic half of the group-likeness of the KZ associator.

Base: generic ring. Sorry-free.
-/

namespace QOU.KZ.KZShift

open QOU.KZ.FuchsianFormal PowerSeries

variable {R : Type*} [Ring R]

/-- **Solutions of commuting pairs multiply.** -/
theorem isFormalGauge_mul (A B A' B' : R) (H H' : ℕ → R) (hH : IsFormalGauge (kzM0 A B) H)
    (hH' : IsFormalGauge (kzM0 A' B') H') (hA' : ∀ k, Commute A' (H k))
    (hB' : ∀ k, Commute B' (H k)) (hA : ∀ k, Commute A (H' k)) :
    IsFormalGauge (kzM0 (A + A') (B + B')) (conv H H') := by
  rw [isFormalGauge_iff_euler] at hH hH' ⊢
  have e : ser (kzM0 (A + A') (B + B')) = ser (kzM0 A B) + ser (kzM0 A' B') := by
    ext k; rcases k with _ | k <;> simp [kzM0, add_comm]
  have e0 : kzM0 (A + A') (B + B') 0 = kzM0 A B 0 + kzM0 A' B' 0 := rfl
  have h1 : ser H * ser (kzM0 A' B') = ser (kzM0 A' B') * ser H := by
    refine ser_mul_comm fun i j => ?_
    rcases j with _ | j
    · exact (hA' i).symm
    · exact (hB' i).symm.neg_right
  have h2 : ser H' * C (kzM0 A B 0) = C (kzM0 A B 0) * ser H' := by
    ext k; rw [coeff_mul_C, coeff_C_mul]; simp only [ser, coeff_mk]; exact (hA k).eq.symm
  rw [ser_conv, euler_mul, e, e0, map_add, eq_sub_of_add_eq hH, eq_sub_of_add_eq hH']
  calc _ = ser (kzM0 A B) * ser H * ser H' + (ser H * ser (kzM0 A' B')) * ser H' +
        ser H * (ser H' * C (kzM0 A B 0) - C (kzM0 A B 0) * ser H') := by noncomm_ring
    _ = _ := by rw [h1, h2]; noncomm_ring

end QOU.KZ.KZShift
