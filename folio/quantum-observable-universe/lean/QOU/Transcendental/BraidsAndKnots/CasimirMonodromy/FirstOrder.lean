import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.DysonLog
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.LogDiffSwap

/-!
# The monodromy of a full turn to first order

`coeff_one_sq`: the coefficient of `h` in the formal monodromy of `σ_j²` is `4πi Ω_{j,j+1} S_j²`.

*Proof.* By `dyson_one` it is a sum of differences of logarithms. By `logDiff_basePt_swap` they cancel, except for the pair `{j, j+1}`, whose logarithm grows by `2πi`. ∎

Archimedean step: T3 `BraidedResidues.coeff_one_sq` (from `logDiff_basePt_swap`)
-/

set_option autoImplicit false

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid PowerSeries

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem coeff_one_sq (D : BraidedResidues m A) (j : Fin m) : coeff 1 ((D.formalRep (σ j) : A⟦X⟧) * (D.formalRep (σ j) : A⟦X⟧)) =
    (4 * (Real.pi * Complex.I)) • (D.Ω j.castSucc j.succ * (D.S j * D.S j)) := by
  let e := (adjSwap j).prodCongr (adjSwap j)
  let L0 : Fin (m + 1) × Fin (m + 1) → ℂ := fun p => logDiff (basePt 1) p.1 p.2
  let L1 : Fin (m + 1) × Fin (m + 1) → ℂ := fun p => logDiff (basePt (adjSwap j)) p.1 p.2
  let δ : Fin (m + 1) × Fin (m + 1) → ℂ := fun p => if (p.1 = j.castSucc ∧ p.2 = j.succ) ∨ (p.1 = j.succ ∧ p.2 = j.castSucc) then Real.pi * Complex.I else 0
  let Ω : Fin (m + 1) × Fin (m + 1) → A := fun p => D.Ω p.1 p.2
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  have hee : ∀ p, e (e p) = p := fun p => Prod.ext (Equiv.swap_apply_self _ _ p.1) (Equiv.swap_apply_self _ _ p.2)
  have hL : ∀ p, L1 (e p) = L0 p + δ p := fun p => logDiff_basePt_swap j p.1 p.2
  have hS : ∀ c : Fin (m + 1) × Fin (m + 1) → ℂ, (D.S j : A) * ∑ p, c p • Ω p = (∑ p, c (e p) • Ω p) * D.S j := fun c => by
    rw [Finset.mul_sum, Finset.sum_mul, ← e.sum_comp fun p => c (e p) • Ω p * (D.S j : A)]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [hee, mul_smul_comm, smul_mul_assoc]
    exact congrArg _ (D.carries j p.1 p.2)
  have hD : logForm D.Ω (basePt (adjSwap j)) - logForm D.Ω (basePt 1) = ∑ p, (L1 p - L0 p) • Ω p := by
    rw [logForm, logForm, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun p _ => (sub_smul _ _ _).symm
  have h0 : coeff 0 (D.formalRep (σ j) : A⟦X⟧) = D.S j := by rw [coeff_formalRep]; exact mul_one _
  have h1 : coeff 1 (D.formalRep (σ j) : A⟦X⟧) = D.S j * ∑ p, (L1 p - L0 p) • Ω p := by rw [coeff_formalRep, dyson_one, hD]
  have h2 : ∑ p, (L1 p - L0 p) • Ω p + ∑ p, (L1 (e p) - L0 (e p)) • Ω p = (4 * (Real.pi * Complex.I)) • D.Ω j.castSucc j.succ := by
    rw [← Finset.sum_add_distrib, Finset.sum_eq_add (j.castSucc, j.succ) (j.succ, j.castSucc) (fun h => hne (congrArg Prod.fst h))]
    · rw [← add_smul, ← add_smul, show Ω (j.succ, j.castSucc) = Ω (j.castSucc, j.succ) from D.fourT.symm _ _, ← add_smul]
      refine congrArg (· • Ω (j.castSucc, j.succ)) ?_
      have e1 : e (j.castSucc, j.succ) = (j.succ, j.castSucc) := by simp [e, adjSwap]
      have e2 : e (j.succ, j.castSucc) = (j.castSucc, j.succ) := by simp [e, adjSwap]
      have a1 := hL (j.castSucc, j.succ)
      have a2 := hL (j.succ, j.castSucc)
      rw [e1, show δ (j.castSucc, j.succ) = Real.pi * Complex.I from if_pos (Or.inl ⟨rfl, rfl⟩)] at a1
      rw [e2, show δ (j.succ, j.castSucc) = Real.pi * Complex.I from if_pos (Or.inr ⟨rfl, rfl⟩)] at a2
      rw [e1, e2, a1, a2]; ring
    · rintro p - ⟨h1, h2⟩
      have a0 : δ p = 0 := if_neg fun h => h.elim (fun h => h1 (Prod.ext h.1 h.2)) fun h => h2 (Prod.ext h.1 h.2)
      have a1 : δ (e p) = 0 := if_neg fun h => by
        have hp := hee p
        rcases h with h | h
        · exact h2 (by rw [← hp, show e p = (j.castSucc, j.succ) from Prod.ext h.1 h.2]; simp [e, adjSwap])
        · exact h1 (by rw [← hp, show e p = (j.succ, j.castSucc) from Prod.ext h.1 h.2]; simp [e, adjSwap])
      have a2 := hL p
      have a3 := hL (e p)
      rw [hee, a1] at a3
      rw [a0] at a2
      rw [a2, a3, ← add_smul, show L0 (e p) + 0 - L0 p + (L0 p + 0 - L0 (e p)) = 0 by ring, zero_smul]
    · exact fun h => absurd (Finset.mem_univ _) h
    · exact fun h => absurd (Finset.mem_univ _) h
  rw [coeff_mul, Finset.Nat.antidiagonal_succ, Finset.sum_cons, Finset.Nat.antidiagonal_zero]
  simp only [Finset.map_singleton, Finset.sum_singleton, Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.map]
  change coeff 0 (D.formalRep (σ j) : A⟦X⟧) * coeff 1 (D.formalRep (σ j) : A⟦X⟧) + coeff 1 (D.formalRep (σ j) : A⟦X⟧) * coeff 0 (D.formalRep (σ j) : A⟦X⟧) = _
  rw [h0, h1, hS, ← mul_assoc, hS, ← smul_mul_assoc, ← h2, add_mul, mul_assoc, mul_assoc]
  simp only [hee]

end KZHolonomy.BraidedResidues
