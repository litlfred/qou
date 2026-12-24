import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRepScalar
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.LogDiffSwap
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathOne
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathZero
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.HasDerivAtGenPath
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep.GenPathMem

/-!
# The scalar is `e^{2πiκr}`

Where every residue acts by the scalar `r` and `s_j` acts trivially, the generator `σ_j` acts by
`e^{2πiκr}`. The scalar equation along the half-turn `γ_j` is solved by
`g(t) = exp(κ r Σ_{a,b} (log(z_a − z_b)(γ_j t) − log(z_a − z_b)(γ_j 0)))` (`logDiff`,
`hasDerivWithinAt_logDiff`). At `t = 1` the logarithms return to themselves after relabelling by
`s_j`, except for the two ordered pairs `{j, j+1}`, which each grow by `iπ`
(`logDiff_basePt_swap`): the exponent is `2πiκr`.

For a block of `k + 1` strands with residues `P_st − c` on its symmetric corner, `r = 1 − c`, so
`e^{2πiκc} θ_a(σ_i)` acts there by `e^{2πiκ} = q`: the eigenvalue of Jimbo's `Ř` on `q`-symmetric
tensors. Step 2b of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

Archimedean step: T3 kzBraidRepOf_mul_eq_exp
-/

open Set Complex

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}

/-- **The generator acts by `e^{2πiκr}`** where every residue acts by `r` and `s_j` trivially. -/
theorem kzBraidRepOf_mul_eq_exp (hΩ : General.FourT Ω) (κ : ℂ) (hP : General.Equivariant P Ω)
    (j : Fin m) {e : A} {r : ℂ} (hΩe : ∀ a b, Ω a b * e = r • e) (hPe : P (adjSwap j) * e = e) :
    (kzBraidRepOf hΩ κ hP (σ j) : A) * e = Complex.exp (2 * Real.pi * I * κ * r) • e := by
  set L : ℝ → ℂ := fun t => ∑ a, ∑ b, (logDiff (genPath j t) a b - logDiff (genPath j 0) a b)
    with hL
  have hg : IsFundSol (fun t => κ * (∑ a, ∑ b, dlogPair (genPath j t) (genPath' j t) a b) * r)
      (fun t => Complex.exp (κ * r * L t)) := by
    refine ⟨by simp [hL], fun t ht => ?_⟩
    have hd : HasDerivWithinAt L (∑ a, ∑ b, dlogPair (genPath j t) (genPath' j t) a b)
        (Icc 0 1) t := by
      rw [hL]
      refine HasDerivWithinAt.fun_sum (u := Finset.univ) (fun a _ => ?_)
      refine HasDerivWithinAt.fun_sum (u := Finset.univ) (fun b _ => ?_)
      exact (hasDerivWithinAt_logDiff (hasDerivAt_genPath j t).hasDerivWithinAt
        (genPath_mem j ht) a b).sub_const _
    have hd' : HasDerivWithinAt (fun t => κ * r * L t)
        (κ * r * ∑ a, ∑ b, dlogPair (genPath j t) (genPath' j t) a b) (Icc 0 1) t :=
      hd.const_mul (κ * r)
    refine hd'.cexp.congr_deriv ?_
    ring
  rw [kzBraidRepOf_mul_eq_smul hΩ κ hP j hΩe hPe hg]
  congr 1
  congr 1
  have hsw : adjSwap j = Equiv.swap j.castSucc j.succ := rfl
  have hne : j.castSucc ≠ j.succ := by simp [Fin.ext_iff]
  have hsum : ∑ a, ∑ b, logDiff (basePt (adjSwap j)) a b =
      ∑ a, ∑ b, (logDiff (basePt 1) a b +
        if (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc) then Real.pi * I
        else 0) := by
    rw [← Equiv.sum_comp (adjSwap j)]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← Equiv.sum_comp (adjSwap j)]
    exact Finset.sum_congr rfl fun b _ => logDiff_basePt_swap j a b
  have hpairs : (∑ a : Fin (m + 1), ∑ b : Fin (m + 1),
      if (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc) then (Real.pi * I : ℂ)
      else 0) = 2 * (Real.pi * I) := by
    have hsplit : ∀ a b : Fin (m + 1),
        (if (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc) then (Real.pi * I : ℂ)
          else 0) =
        (if a = j.castSucc then (if b = j.succ then (Real.pi * I : ℂ) else 0) else 0) +
        (if a = j.succ then (if b = j.castSucc then (Real.pi * I : ℂ) else 0) else 0) := by
      intro a b
      by_cases h1 : a = j.castSucc <;> by_cases h2 : a = j.succ <;> simp_all
    simp only [hsplit, Finset.sum_add_distrib]
    simp [Finset.sum_ite_irrel]
    ring
  simp only [hL, genPath_one, genPath_zero, ← hsw, Finset.sum_sub_distrib, hsum,
    Finset.sum_add_distrib, hpairs]
  ring

end KZHolonomy
