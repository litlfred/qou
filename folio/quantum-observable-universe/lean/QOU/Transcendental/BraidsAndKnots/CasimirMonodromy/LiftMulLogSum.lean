import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnAddWeights
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.LogDiffSwap

/-!
# How the lifts carry the logarithms

Archimedean step: T3 `BraidedResidues.lift_mul_logSum` (from `logDiff_basePt_swap`).
-/

set_option autoImplicit false

open Set Complex

namespace KZHolonomy.BraidedResidues

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable (D : BraidedResidues m A) (κ : ℂ) {w : Fin (m + 1) → A}

/-- `S_j` carries the logarithms at the end of the half-turn to those at the start, plus the turn
of the pair `{j, j+1}`. -/
theorem lift_mul_logSum (h : D.Weights w) (j : Fin m) :
    (D.S j : A) * logSum κ w (basePt (adjSwap j)) =
      (logSum κ w (basePt 1) + (2 * Real.pi * I * κ) • (w j.castSucc + w j.succ)) * D.S j := by
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  have hS : ∀ p : Fin (m + 1) × Fin (m + 1),
      (D.S j : A) * (w p.1 + w p.2) = (w (adjSwap j p.1) + w (adjSwap j p.2)) * D.S j := fun p => by
    rw [mul_add, add_mul, h.carries, h.carries]
  have hinv : ∀ a, adjSwap j (adjSwap j a) = a := fun a => by simp [adjSwap]
  have hturn : ∑ p : Fin (m + 1) × Fin (m + 1),
      (κ * if (p.1 = j.castSucc ∧ p.2 = j.succ) ∨ (p.1 = j.succ ∧ p.2 = j.castSucc)
        then Real.pi * I else 0) • (w p.1 + w p.2) =
      (2 * Real.pi * I * κ) • (w j.castSucc + w j.succ) := by
    rw [Finset.sum_eq_add (j.castSucc, j.succ) (j.succ, j.castSucc)
      (fun e => hne (congrArg Prod.fst e))]
    · simp only [and_self, true_or, or_true, if_true]
      rw [add_comm (w j.succ), ← add_smul]; congr 1; ring
    · rintro ⟨a, b⟩ - ⟨h1, h2⟩
      rw [if_neg (by rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> simp at h1 h2), mul_zero, zero_smul]
    · simp
    · simp
  rw [← hturn, logSum, logSum, ← Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_mul,
    ← ((adjSwap j).prodCongr (adjSwap j)).sum_comp]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [mul_smul_comm, hS, ← add_smul, ← mul_add, ← logDiff_basePt_swap, smul_mul_assoc]
  simp only [Equiv.prodCongr_apply, Prod.map_fst, Prod.map_snd, hinv]

end KZHolonomy.BraidedResidues
