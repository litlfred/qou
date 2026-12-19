import QOU.Transcendental.Zeta.PadicZetaKummer
import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `PadicZetaKummer`, step 2 of 7: `uniformContinuous_onNat`

Split from `QOU.Transcendental.Zeta.PadicZetaKummer` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PadicZetaKummer.lean`, which holds step 1.

Archimedean step: T3 uniformContinuous_onNat
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}

/-- **Kummer = uniform continuity.** -/
theorem uniformContinuous_onNat (hi : Admissible p i) : UniformContinuous (onNat p i) := by
  rw [Metric.uniformContinuous_iff]
  intro ε hε
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.out.one_lt
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (inv_lt_one_of_one_lt₀ hp1)
  refine ⟨(p : ℝ) ^ (-(m : ℤ)), zpow_pos (by linarith) _, ?_⟩
  intro n n' hab
  change dist ((show ℕ from n : ℕ) : ℤ_[p]) ((show ℕ from n' : ℕ) : ℤ_[p]) < _ at hab
  change dist (zetaReg p (weight p i (show ℕ from n)) : ℚ_[p])
    (zetaReg p (weight p i (show ℕ from n')) : ℚ_[p]) < ε
  generalize (show ℕ from n) = n at hab ⊢
  generalize (show ℕ from n') = n' at hab ⊢
  rw [dist_eq_norm, ← Rat.cast_sub, Padic.eq_padicNorm]
  rw [dist_eq_norm] at hab
  have hdiv : ((p : ℤ) ^ m) ∣ ((n : ℤ) - n') := by
    rw [← PadicInt.norm_int_le_pow_iff_dvd]
    push_cast; exact hab.le
  have key := padicNorm_zetaReg_weight_sub_le hi (e := m + 1) (by omega)
    (by simpa using hdiv)
  calc ((padicNorm p (zetaReg p (weight p i n) - zetaReg p (weight p i n')) : ℚ) : ℝ)
      ≤ (((p : ℚ)⁻¹ ^ (m + 1) : ℚ) : ℝ) := by exact_mod_cast key
    _ ≤ ((p : ℝ)⁻¹) ^ m := by
        push_cast
        exact pow_le_pow_of_le_one (inv_nonneg.2 (Nat.cast_nonneg _))
          (inv_le_one_of_one_le₀ hp1.le) (Nat.le_succ m)
    _ < ε := hm

end QOU.Transcendental.Zeta.PadicZetaKummer
