import MathlibExt.KashaevJones.KashaevMixed

/-!
# Proposition 4.2 of Murakami–Murakami: `R_K` is conjugate to `R_J`

Let `r` be a root of `Φ_{4N}`, `s = r²`, `q = r⁴`, `N` invertible, `P = N⁻¹ four (-1)` the inverse Fourier operator and
`D = wt (1 - N)`. Then

`R_K (P ⊗ P D) = s^{-(N+1)(N-3)/2} (P ⊗ P D) R_J` (`kashaev_twist`), `μ_K P D = P D μ_J` (`mu_twist`).

*Proof.* Multiply `mixed_op` by `P` on the left and by `P D` on the right, both in the second factor. In the mixed form each
side has one summation less than in the source, and no case distinction on the order of the indices is needed. ∎

-- Ref: [murakami-murakami2001] Proposition 4.2, Lemma 4.7
-/

namespace MathlibExt.KashaevJones

open Polynomial Finset
open Finsupp (single linearCombination linearCombination_single smul_single)

variable {R : Type*} [CommRing R] {r : Rˣ} {N : ℕ} [NeZero N] (hr : (cyclotomic (4 * N) R).IsRoot (r : R))
  [Invertible (N : R)]

/-- `D = wt (1 - N)`. -/
noncomputable def diagU (r : Rˣ) (N : ℕ) : (Op R (Fin N))ˣ := wtU r N (1 - N)

omit [NeZero N] [Invertible (N : R)] in
/-- From the mixed form to the twist. -/
theorem twist_of_mixed (P D : (Op R (Fin N))ˣ) (c : R) (K J : Op R (Fin N × Fin N))
    (h : ampR (P⁻¹).1 * K * ampL P.1 = c • (ampL P.1 * ampR D.1 * J * (ampR (D⁻¹).1 * ampR (P⁻¹).1))) :
    K * (ampL P.1 * ampR (P * D : (Op R (Fin N))ˣ).1) = c • (ampL P.1 * ampR (P * D : (Op R (Fin N))ˣ).1 * J) := by
  have hc : (ampL P.1 * ampR P.1 : Op R (Fin N × Fin N)) = ampR P.1 * ampL P.1 := ampL_comm_ampR _ _
  have h1 : (ampR P.1 * ampR (P⁻¹).1 : Op R (Fin N × Fin N)) = 1 := by rw [← map_mul, Units.mul_inv, map_one]
  have h2 : (ampR (P⁻¹).1 * ampR P.1 : Op R (Fin N × Fin N)) = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  have h3 : (ampR (D⁻¹).1 * ampR D.1 : Op R (Fin N × Fin N)) = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  rw [Units.val_mul, map_mul]
  generalize (ampR P.1 : Op R (Fin N × Fin N)) = p at *
  generalize (ampR (P⁻¹).1 : Op R (Fin N × Fin N)) = p' at *
  generalize (ampR D.1 : Op R (Fin N × Fin N)) = d at *
  generalize (ampR (D⁻¹).1 : Op R (Fin N × Fin N)) = d' at *
  generalize (ampL P.1 : Op R (Fin N × Fin N)) = l at *
  calc K * (l * (p * d)) = p * p' * K * l * (p * d) := by rw [h1, one_mul, mul_assoc]
    _ = p * (p' * K * l) * (p * d) := by simp only [mul_assoc]
    _ = c • (p * l * d * J * (d' * (p' * p) * d)) := by
        rw [h, mul_smul_comm, smul_mul_assoc]; simp only [mul_assoc]
    _ = c • (l * (p * d) * J) := by rw [h2, mul_one, h3, mul_one, ← hc]; simp only [mul_assoc]

include hr in
/-- **Proposition 4.2**: `R_K (P ⊗ P D) = s^{-(N+1)(N-3)/2} (P ⊗ P D) R_J`. -/
theorem kashaev_twist : kashaevOp r N * (ampL (fourU hr).1 * ampR (fourU hr * diagU r N : (Op R (Fin N))ˣ).1) =
    zp r (-((N + 1) * (N - 3))) •
      (ampL (fourU hr).1 * ampR (fourU hr * diagU r N : (Op R (Fin N))ˣ).1 * jonesOp r N) := by
  refine twist_of_mixed _ _ _ _ _ ?_
  have h2 := congrArg (⅟(N : R) • ·) (mixed_op hr)
  dsimp only at h2
  have hP : (ampL (fourU hr).1 : Op R (Fin N × Fin N)) = ⅟(N : R) • ampL (four r N (-1)) := map_smul ampL _ _
  have hD : ((diagU r N)⁻¹).1 = wt r N (N - 1) := by change wt r N (-(1 - N)) = _; rw [neg_sub]
  have hD' : (diagU r N).1 = wt r N (1 - N) := rfl
  have hQ : ((fourU hr)⁻¹).1 = four r N 1 := rfl
  rw [hP, hQ, mul_smul_comm, h2, hD, hD', smul_comm]
  simp only [smul_mul_assoc]

include hr in
/-- `μ_K P D = P D μ_J`. -/
theorem mu_twist : kashaevMu r N * (fourU hr * diagU r N : (Op R (Fin N))ˣ).1 =
    (fourU hr * diagU r N : (Op R (Fin N))ˣ).1 * jonesMu r N := by
  have h1 : kashaevMu r N * four r N (-1) = four r N (-1) * wt r N 2 := by
    refine op_ext fun a => ?_
    ext x
    have hx : ∀ y : Fin N, kashaevMu r N (single y 1) x = if ((x : ℕ) : ZMod N) = ((y : ℕ) : ZMod N) + 1 then -zp r 2 else 0 := by
      intro y
      rw [kashaevMu, linearCombination_single, one_smul, Finsupp.finset_sum_apply, sum_eq_single x]
      · split_ifs <;> simp
      · intro z _ hz; split_ifs <;> simp [hz]
      · simp
    have h2 : wt r N 2 (single a 1) = zp r (2 * wx N a) • single a (1 : R) := by rw [← e_fin, wt_e]
    rw [Module.End.mul_apply, Module.End.mul_apply, h2, map_smul, Finsupp.smul_apply, op_apply, four_apply, smul_eq_mul]
    simp only [four_apply, hx]
    -- the predecessor of `x` modulo `N`
    obtain ⟨y, z, hy⟩ : ∃ (y : Fin N) (z : ℤ), ((x : ℕ) : ℤ) = (y : ℕ) + 1 + N * z := by
      have hN := NeZero.pos N
      by_cases h : (x : ℕ) = 0
      · exact ⟨⟨N - 1, by omega⟩, -1, by dsimp only; rw [h]; push_cast [hN]; ring⟩
      · exact ⟨⟨x - 1, by omega⟩, 0, by dsimp only; omega⟩
    have hy' : ((x : ℕ) : ZMod N) = ((y : ℕ) : ZMod N) + 1 := by
      have := congrArg (Int.cast : ℤ → ZMod N) hy
      push_cast at this
      rw [this]; simp
    rw [sum_eq_single y]
    · rw [if_pos hy', hy, ← zp_half hr 2, ← zp_add, ← zp_add,
        ← zp_period hr (4 * -1 * ((a : ℕ) : ℤ) * (y : ℕ) + (2 + 2 * N)) (-(a : ℕ) * z - 1)]
      congr 1; simp only [wx]; ring
    · intro w _ hw
      rw [if_neg, mul_zero]
      intro h
      rw [hy', add_right_cancel_iff, ZMod.natCast_eq_natCast_iff, Nat.ModEq, Nat.mod_eq_of_lt y.2,
        Nat.mod_eq_of_lt w.2] at h
      exact hw (Fin.ext h.symm)
    · simp
  have h2 : (fourU hr).1 = ⅟(N : R) • four r N (-1) := rfl
  have h3 : (diagU r N).1 = wt r N (1 - N) := rfl
  rw [Units.val_mul, h2, h3, jonesMu_eq, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, ← mul_assoc, h1, mul_assoc,
    mul_assoc, (wt_comm r N 2 (1 - N)).eq]

end MathlibExt.KashaevJones
