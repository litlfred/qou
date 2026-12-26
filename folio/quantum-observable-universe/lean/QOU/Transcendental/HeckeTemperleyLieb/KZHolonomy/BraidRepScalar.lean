import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolScalar
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfApply

/-!
# A braid generator acts as a scalar where every residue does

Let `e` be an element on which every residue acts as one scalar, `Ω_ab e = r e`, and which the
permutation `s_j` fixes, `P(s_j) e = e`. Then the KZ holonomy of the generator `σ_j` acts on `e` as a
scalar: `θ(σ_j) e = g(1) e`, where `g` solves the scalar equation `g' = κ r (Σ_{a,b} dlog(z_a − z_b))
g` along the half-turn `γ_j`. Along `γ_j` the KZ coefficient acts on `e` as that scalar
(`kzFormOf_apply`), so the transport does too (`IsFundSol.mul_eq_smul_of_mul_eq_smul`), and
`θ(σ_j) = P(s_j) T_j(1)`.

For a block of `k + 1` strands with residues `P_st − c` (a `𝔤𝔩_d` tensor power) and `e` the
symmetriser, `r = 1 − c`: the KZ monodromy of the block acts on its symmetric corner by scalars.
Step 2b of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

Archimedean step: T3 kzBraidRepOf_mul_eq_smul
-/

open Set

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}

/-- **A braid generator acts as a scalar where every residue does.** -/
theorem kzBraidRepOf_mul_eq_smul (hΩ : General.FourT Ω) (κ : ℂ) (hP : General.Equivariant P Ω)
    (j : Fin m) {e : A} {r : ℂ} (hΩe : ∀ a b, Ω a b * e = r • e) (hPe : P (adjSwap j) * e = e)
    {g : ℝ → ℂ}
    (hg : IsFundSol (fun t => κ * (∑ a, ∑ b, dlogPair (genPath j t) (genPath' j t) a b) * r) g) :
    (kzBraidRepOf hΩ κ hP (σ j) : A) * e = g 1 • e := by
  have hXe : ∀ t ∈ Icc (0:ℝ) 1, kzFormOf Ω κ (genPath j t) (genPath' j t) * e =
      (κ * (∑ a, ∑ b, dlogPair (genPath j t) (genPath' j t) a b) * r) • e := by
    intro t _
    rw [kzFormOf_apply, smul_mul_assoc, General.kzOpOf]
    simp only [Finset.sum_mul, smul_mul_assoc, hΩe, smul_smul]
    rw [mul_assoc, mul_smul, Finset.sum_mul, Finset.sum_smul]
    simp only [Finset.sum_mul, Finset.sum_smul]
  have h := IsFundSol.mul_eq_smul_of_mul_eq_smul (continuousOn_genCoeffOf hΩ κ j)
    (genFundOf_spec hΩ κ j) hg hXe 1 ⟨zero_le_one, le_rfl⟩
  rw [kzBraidRepOf_σ, mul_assoc, h, mul_smul_comm, hPe]

end KZHolonomy
