import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction.TensorRepSigma

/-!
# No density on the full tensor power

An operator that commutes with the image of a group commutes with the closure of the image, and only
scalars commute with the whole special unitary group. So a group whose image commutes with an operator
that is not a scalar is never dense in the special unitary group (`not_dense_of_commute`).

On `(ℂ²)^{⊗(n+1)}` the braid group acts through the Temperley–Lieb generators `E i` by
`σ i ↦ q - E i`, with the eigenvalues `q` and `-q⁻¹`. This action commutes with the operator `K` of
the quantum group `U_q(sl₂)`, which is not a scalar when `q ^ 2 ≠ 1`. So the image is not dense in
`SU(2^(n+1))` (`tensor_not_dense`).

Archimedean step: T3 `tensor_not_dense`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Tensor

open QOU.HeckeTemperleyLieb.TLSpinChainMarkov QOU.MathlibExt.TemperleyLiebSpinChainTwo

variable {q : ℂ} (hq : q ≠ 0) {n : ℕ}

include hq

/-- **No density on the full tensor power.** Let `q ≠ 0` with `q ^ 2 ≠ 1`. The image of the braid
group on `n + 1` strands in the invertible operators of `(ℂ²)^{⊗(n+1)}` is not dense in
`SU(2^(n+1))`, because it commutes with the operator `K` of the quantum group. -/
theorem tensor_not_dense (hq2 : q ^ 2 ≠ 1) (n : ℕ) :
    ¬ FLWJonesWenzlDensity.BraidDense (tensorRep hq n) (specialUnitary (Qubits n)) := by
  let s0 : Spin n := fun _ => 0
  let s1 : Spin n := Function.update s0 0 1
  have h01 : s0 ≠ s1 := fun h => by
    have := congrFun h 0
    simp [s0, s1] at this
  refine not_dense_of_commute (tensorRep hq n) (T := cartan q n)
    (v := WithLp.toLp 2 (fun s => if s = s0 ∨ s = s1 then 1 else 0 : Spin n → ℂ)) (fun i => ?_) fun c hc => ?_
  · rw [tensorRep_σ]
    have h1 : cartan q n * tl q i = tl q i * cartan q n :=
      ContinuousLinearMap.ext fun v => WithLp.ofLp_injective 2 (LinearMap.congr_fun (Wop_comm_Eq (mul_inv_cancel₀ hq) i) v.ofLp)
    show (q • 1 - tl q i) * cartan q n = cartan q n * (q • 1 - tl q i)
    rw [sub_mul, mul_sub, h1, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  · have h0 : wt q q⁻¹ s0 * 1 = c * 1 := by
      have := congrArg (fun w : Qubits n => w s0) hc
      have h2 : wt q q⁻¹ s0 * (if s0 = s0 ∨ s0 = s1 then 1 else 0) =
        c * (if s0 = s0 ∨ s0 = s1 then 1 else 0) := this
      rwa [if_pos (Or.inl rfl)] at h2
    have h1 : wt q q⁻¹ s1 * 1 = c * 1 := by
      have := congrArg (fun w : Qubits n => w s1) hc
      have h2 : wt q q⁻¹ s1 * (if s1 = s0 ∨ s1 = s1 then 1 else 0) =
        c * (if s1 = s0 ∨ s1 = s1 then 1 else 0) := this
      rwa [if_pos (Or.inr rfl)] at h2
    have h2 : wt q q⁻¹ s1 * g q q⁻¹ 0 = wt q q⁻¹ s0 * g q q⁻¹ 1 := wt_update s0 0 1
    have hw : wt q q⁻¹ s0 ≠ 0 := by
      refine Finset.prod_ne_zero_iff.2 fun t _ => ?_
      show g q q⁻¹ 0 ≠ 0
      simpa [g] using hq
    have h3 : wt q q⁻¹ s0 * (q - q⁻¹) = 0 := by
      have e0 : g q q⁻¹ 0 = q := by simp [g]
      have e1 : g q q⁻¹ 1 = q⁻¹ := by simp [g]
      rw [e0, e1] at h2
      linear_combination h2 - q * h1 + q * h0
    have h4 := (mul_eq_zero.1 h3).resolve_left hw
    apply hq2
    have h5 := mul_inv_cancel₀ hq
    linear_combination q * h4 + h5

end Tensor

end QOU.PathTower
