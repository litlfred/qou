import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction.TlBraid

/-!
# tensorRep σ

One step of `CommutantObstruction.lean`.

Archimedean step: T3 `tensorRep_σ`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Tensor

open QOU.HeckeTemperleyLieb.TLSpinChainMarkov QOU.MathlibExt.TemperleyLiebSpinChainTwo

variable {q : ℂ} (hq : q ≠ 0) {n : ℕ}

include hq

/-- The braid generator `q - E i`, with the inverse `q⁻¹ - E i`. -/
noncomputable def tensorGate (i : Fin n) : (Qubits n →L[ℂ] Qubits n)ˣ where
  val := q • 1 - tl q i
  inv := q⁻¹ • 1 - tl q i
  val_inv := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, tl_sq hq]
    have h : (q * q⁻¹) • (1 : Qubits n →L[ℂ] Qubits n) = 1 := by rw [mul_inv_cancel₀ hq, one_smul]
    linear_combination (norm := module) h
  inv_val := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, tl_sq hq]
    have h : (q * q⁻¹) • (1 : Qubits n →L[ℂ] Qubits n) = 1 := by rw [mul_inv_cancel₀ hq, one_smul]
    linear_combination (norm := module) h

/-- The braid group on `n + 1` strands acting on `(ℂ²)^{⊗(n+1)}`. -/
noncomputable def tensorRep (n : ℕ) : BraidGroup n →* (Qubits n →L[ℂ] Qubits n)ˣ :=
  PresentedGroup.toGroup (f := fun i => tensorGate hq i) (by
    rintro _ (⟨i, j, h, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have hc : tl q i * tl q j = tl q j * tl q i :=
        ContinuousLinearMap.ext fun v => WithLp.ofLp_injective 2 (LinearMap.congr_fun (Eq_comm (q := q) (Or.inl h)) v.ofLp)
      have e : tensorGate hq i * tensorGate hq j = tensorGate hq j * tensorGate hq i := by
        refine Units.ext ?_
        show (q • 1 - tl q i) * (q • 1 - tl q j) = (q • 1 - tl q j) * (q • 1 - tl q i)
        simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hc]
        module
      rw [e, mul_inv_cancel_right, mul_inv_cancel]
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      obtain ⟨h1, h2⟩ := tl_braid hq (i := i) (j := ⟨i.val + 1, h⟩) rfl
      have h3 := tl_sq hq i
      have h4 := tl_sq hq (⟨i.val + 1, h⟩ : Fin n)
      have e : tensorGate hq i * tensorGate hq ⟨i.val + 1, h⟩ * tensorGate hq i =
          tensorGate hq ⟨i.val + 1, h⟩ * tensorGate hq i * tensorGate hq ⟨i.val + 1, h⟩ := by
        refine Units.ext ?_
        show (q • 1 - tl q i) * (q • 1 - tl q _) * (q • 1 - tl q i) =
          (q • 1 - tl q _) * (q • 1 - tl q i) * (q • 1 - tl q _)
        simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h1, h2, h3, h4]
        have hz : ∀ X : Qubits n →L[ℂ] Qubits n, (q * q⁻¹ - 1) • X = 0 := fun X => by
          rw [mul_inv_cancel₀ hq, sub_self]; exact zero_smul ℂ X
        linear_combination (norm := module) hz (tl q i) - hz (tl q ⟨i.val + 1, h⟩)
      rw [e, mul_inv_cancel])

theorem tensorRep_σ (i : Fin n) : tensorRep hq n (σ i) = tensorGate hq i :=
  PresentedGroup.toGroup.of _

end Tensor

end QOU.PathTower
