import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.HasDerivAtFundSol
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.ExistsPrimitive
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.KzFormOfSmul
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.Variation

/-!
# The first-order term of the KZ monodromy

For residues `Ω_ab` permuted by `P`, the monodromy `θ_κ(σ_j)` has at `κ = 0` the derivative
`P(s_j) X`, where `X` is the integral of the KZ form along the half-turn. The residues away from the
moving pair do contribute to `X`, but they cancel in `X + P(s_j) X P(s_j)`, which is
`4πi Ω_{j,j+1}`.

Archimedean step: T1 hasDerivAt_kzBraidRepOf_zero
-/

set_option autoImplicit false

open Set
namespace KZHolonomy

open Complex QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}

/-- **The first-order term of the monodromy of a generator**, up to the part that is odd under the
exchange of the two points. -/
theorem hasDerivAt_kzBraidRepOf_zero (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω)
    (j : Fin m) : ∃ X : A,
      HasDerivAt (fun κ : ℂ => (kzBraidRepOf hΩ κ hP (σ j) : A)) (P (adjSwap j) * X) 0 ∧
      X + P (adjSwap j) * X * P (adjSwap j) =
        (4 * (Real.pi * I)) • Ω j.castSucc j.succ := by
  have hB := continuousOn_genCoeffOf hΩ 1 j
  have hU : ∀ κ, IsFundSol
      (fun t => κ • kzFormOf Ω 1 (genPath j t) (genPath' j t)) (genFundOf hΩ κ j) := fun κ => by
    have h := genFundOf_spec hΩ κ j
    unfold IsTransport at h
    simpa only [kzFormOf_eq_smul Ω κ] using h
  obtain ⟨V, hV0, hV⟩ := exists_variation hB (hU 0)
  have h1 : EqOn (genFundOf hΩ 0 j) (fun _ => 1) (Icc 0 1) :=
    linear_eqOn_of_hasDerivWithinAt (hB.const_smul (0 : ℂ)) (hU 0).2
      (fun t _ => by simpa using hasDerivWithinAt_const t (Icc (0:ℝ) 1) (1 : A)) (hU 0).1
  refine ⟨V 1, ?_, ?_⟩
  · simp only [kzBraidRepOf_σ]
    exact (hasDerivAt_fundSol_param hB hU hV0 hV).const_mul _
  choose g g0 g1 hg using exists_primitive_dlog j
  have hss : P (adjSwap j) * P (adjSwap j) = 1 := by
    rw [← map_mul, adjSwap, Equiv.swap_mul_self, map_one]
  have conj (a b) : P (adjSwap j) * Ω a b * P (adjSwap j) = Ω (adjSwap j a) (adjSwap j b) := by
    rw [hP.1, mul_assoc, hss, mul_one]
  have hjj : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  -- both sides solve the same differential equation
  have hV' : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt
      (fun t => V t + P (adjSwap j) * V t * P (adjSwap j))
      (∑ a, ∑ b, (dlogPair (genPath j t) (genPath' j t) a b + dlogPair (genPath j t)
        (genPath' j t) (Equiv.swap j.castSucc j.succ a) (Equiv.swap j.castSucc j.succ b)) •
          Ω a b) (Icc 0 1) t := fun t ht => by
    have h := hV t ht
    rw [h1 ht, zero_smul, zero_mul, zero_add, mul_one, kzFormOf_apply, one_smul] at h
    refine (h.add ((h.const_mul (P (adjSwap j))).mul_const (P (adjSwap j)))).congr_deriv ?_
    simp only [add_smul, Finset.sum_add_distrib, General.kzOpOf, Finset.mul_sum, Finset.sum_mul,
      mul_smul_comm, smul_mul_assoc, conj]
    congr 1
    refine Fintype.sum_equiv (adjSwap j) _ _ fun a => Fintype.sum_equiv (adjSwap j) _ _ fun b => ?_
    simp only [adjSwap, Equiv.swap_apply_self]
  have hW : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt (fun t => ∑ a, ∑ b, g a b t • Ω a b)
      (∑ a, ∑ b, (dlogPair (genPath j t) (genPath' j t) a b + dlogPair (genPath j t)
        (genPath' j t) (Equiv.swap j.castSucc j.succ a) (Equiv.swap j.castSucc j.succ b)) •
          Ω a b) (Icc 0 1) t := fun t _ =>
    HasDerivWithinAt.fun_sum fun a _ => HasDerivWithinAt.fun_sum fun b _ =>
      ((hg a b t).smul_const (Ω a b)).hasDerivWithinAt
  have key : V 1 + P (adjSwap j) * V 1 * P (adjSwap j) = ∑ a, ∑ b, g a b 1 • Ω a b :=
    eq_of_has_deriv_right_eq
      (fun t ht => (hV' t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin
        (Icc_mem_nhdsGE_of_mem ht))
      (fun t ht => (hW t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin
        (Icc_mem_nhdsGE_of_mem ht))
      (fun t ht => (hV' t ht).continuousWithinAt) (fun t ht => (hW t ht).continuousWithinAt)
      (by simp only [hV0, g0, mul_zero, zero_mul, add_zero, zero_smul, Finset.sum_const_zero])
      1 ⟨zero_le_one, le_rfl⟩
  have split (a b : Fin (m + 1)) : g a b 1 • Ω a b =
      (if a = j.castSucc then if b = j.succ then
        (2 * (Real.pi * I)) • Ω j.castSucc j.succ else 0 else 0) +
      (if a = j.succ then if b = j.castSucc then
        (2 * (Real.pi * I)) • Ω j.castSucc j.succ else 0 else 0) := by
    rw [g1]
    by_cases a1 : a = j.castSucc
    · subst a1
      by_cases b2 : b = j.succ
      · subst b2; simp [hjj]
      · simp [hjj, b2]
    · by_cases a2 : a = j.succ
      · subst a2
        by_cases b1 : b = j.castSucc
        · subst b1; simp [hjj.symm, hΩ.symm j.succ]
        · simp [hjj.symm, b1]
      · simp [a1, a2]
  rw [key]
  simp only [split, Finset.sum_add_distrib]
  simp only [Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.sum_ite_eq', Finset.mem_univ,
    if_true]
  rw [← add_smul]
  congr 1
  ring

end KZHolonomy
