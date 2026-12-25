import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.FundSol

/-!
# The KZ holonomy is an entire function of the coupling

For a complete normed `ℂ`-algebra `A` and `B : ℝ → A` continuous on `[0,1]`, the endpoint `U κ 1` of
the fundamental solution of `U' = (κ • B) U`, `U 0 = 1`, is complex differentiable in `κ`
(`differentiable_fundSol_param`). So the image of every braid generator under `kzBraidRep ρ κ c` is
entire in `κ` (`differentiable_kzBraidRep_σ`).

**Proof.** The candidate for the derivative is the solution of `V' = κ B V + B U_κ`, `V 0 = 0`; the
pair `(U_κ, V)` solves a linear equation on `A × A`, so it exists (`Variation`). The remainder
`U_{κ'} - U_κ - (κ' - κ) V` has defect `(κ' - κ) B (U_{κ'} - U_κ)` against `κ B`, which is
`O(|κ' - κ|²)`, and Grönwall's inequality (`LinearDefect`) bounds its endpoint (`FundSol`).

Archimedean step: T1 differentiable_kzBraidRep_σ
-/

set_option autoImplicit false

open Set Filter Topology
namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (c : ℂ)

/-- The image of a braid generator under the KZ holonomy representation is entire in `κ`. -/
theorem differentiable_kzBraidRep_σ (j : Fin m) :
    Differentiable ℂ (fun κ : ℂ => (kzBraidRep ρ κ c (σ j) : A)) := by
  simp only [kzBraidRep_σ]
  refine (differentiable_const _).mul ?_
  set B : ℝ → A := fun t => kzOp ρ c (genPath j t) (genPath' j t)
  have hB : ContinuousOn B (Icc 0 1) := by
    have := continuousOn_genCoeff ρ 1 c j
    simpa only [kzForm_apply, one_smul] using this
  refine differentiable_fundSol_param hB (U := fun κ => genFund ρ κ c j) fun κ => ?_
  have h := genFund_spec ρ κ c j
  unfold IsTransport at h
  simpa only [kzForm_apply] using h

end KZHolonomy
