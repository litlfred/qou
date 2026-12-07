import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# Archimedean `Real.log` & `classicalLogBinding` wrappers for `BondWordOptions`
-/

namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount

/-- Classical (Schur–Weyl) trace of a transposition on two strands over `ℝ`. -/
theorem classicalTrace_transposition :
    classicalTrace (swap (0 : Fin 2) 1) = 1 / 2 := by
  unfold classicalTrace
  have : orbitCount (swap (0 : Fin 2) 1) = 1 := by decide
  rw [this]; norm_num

/-- Each interface letter's classical log drop is `log 2 = log 2 · (Cayley length 1)`. -/
theorem interface_letter_classical_drop :
    classicalLogBinding 1 1 (swap (0 : Fin 2) 1) = Real.log 2 := by
  rw [classicalLogBinding_of_trivial_free, orbitDefect_swap (by decide)]
  simp

/-- **Option D exactly: `L₂(e) = log [2]_q`** for real `q > 0`. -/
theorem logDrop_cupcap {q : ℝ} (hq : 0 < q) :
    -Real.log (tr2 q q (-1)) = Real.log (q + q⁻¹) := by
  rw [tr2_cupcap (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity)),
    Ring.inverse_eq_inv', Real.log_inv, neg_neg]

/-- **Option C exactly: `L₂(T) = log [2]_q − log (1 + h²/2)`** for real `q > 0`. -/
theorem logDrop_Tz {q : ℝ} (hq : 0 < q) :
    -Real.log (tr2 q (-(q - q⁻¹) / 2) 1) =
      Real.log (q + q⁻¹) - Real.log (1 + (q - q⁻¹) ^ 2 / 2) := by
  have h2 : (0 : ℝ) < q ^ 2 + 1 := by positivity
  have hqq : 0 < q + q⁻¹ := by positivity
  have hx : 0 < 1 + (q - q⁻¹) ^ 2 / 2 := by positivity
  have key : tr2 q (-(q - q⁻¹) / 2) 1 = (1 + (q - q⁻¹) ^ 2 / 2) / (q + q⁻¹) := by
    have h := (tr2_Tz (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr h2.ne')
      (isUnit_iff_ne_zero.mpr two_ne_zero)).1
    simp only [Ring.inverse_eq_inv'] at h
    rw [show -(q - q⁻¹) / 2 = -(q - q⁻¹) * 2⁻¹ by ring, h]; field_simp; ring
  rw [key, Real.log_div hx.ne' hqq.ne']; ring

section ClassicalLogOptionA

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- **Option A, structural core (⇐ and ⇒).** -/
theorem classicalBond_eq_zero_iff {E₀ : ℝ} (hE : E₀ ≠ 0) (π : Perm α) :
    classicalLogBinding E₀ 1 π = 0 ↔ π = 1 := by
  rw [classicalLogBinding_of_trivial_free, ← orbitDefect_eq_zero_iff]
  have hl : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h (mul_ne_zero hE hl)
    · exact_mod_cast h
  · intro h; rw [h]; simp

/-- **Option A, positive form.** -/
theorem classicalBond_pos_iff {E₀ : ℝ} (hE : 0 < E₀) (π : Perm α) :
    0 < classicalLogBinding E₀ 1 π ↔ π ≠ 1 := by
  rw [classicalLogBinding_of_trivial_free]
  have hl : 0 < E₀ * Real.log 2 := mul_pos hE (Real.log_pos (by norm_num))
  constructor
  · intro h h1
    rw [h1, orbitDefect_one] at h; simp at h
  · intro h
    have h0 : orbitDefect π ≠ 0 := fun h0 => h ((orbitDefect_eq_zero_iff π).mp h0)
    have : (0 : ℝ) < orbitDefect π := by exact_mod_cast Nat.pos_of_ne_zero h0
    positivity

/-- **A non-trivial γγ bond merges at least two components.** -/
theorem classicalBond_ge_two_of_even {E₀ : ℝ} (hE : 0 < E₀) (π : Perm α)
    (hsign : sign π = 1) (hne : π ≠ 1) :
    2 * (E₀ * Real.log 2) ≤ classicalLogBinding E₀ 1 π := by
  rw [classicalLogBinding_of_trivial_free]
  obtain ⟨k, hk⟩ := merges_even_of_sign_one π hsign
  have h0 : orbitDefect π ≠ 0 := fun h => hne ((orbitDefect_eq_zero_iff π).mp h)
  have hk1 : 1 ≤ k := by omega
  have : (2 : ℝ) ≤ orbitDefect π := by rw [hk]; push_cast; exact_mod_cast (by omega : 2 ≤ k + k)
  have hl : 0 ≤ E₀ * Real.log 2 := mul_nonneg hE.le (Real.log_nonneg (by norm_num))
  nlinarith

end ClassicalLogOptionA

/-- **Under rule A, `B10` and its reverse have `L₂(1) = 2 log 2`.** -/
theorem bondB10_classical_drop (E₀ : ℝ) :
    classicalLogBinding E₀ 1 (bondB10 * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) =
        2 * (E₀ * Real.log 2) ∧
      classicalLogBinding E₀ 1 (bondB10rev * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) =
        2 * (E₀ * Real.log 2) := by
  have heq : QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron = freeDeuteron := rfl
  rw [heq]
  simp only [classicalLogBinding_of_trivial_free, bondB10_merges_two]
  constructor <;> (push_cast; ring)

/-- Classical trace over `ℝ` of the `B10` deuteron permutation is `1/4`. -/
theorem classicalTrace_bondB10 :
    classicalTrace (bondB10 * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) = 1 / 4 ∧
    classicalTrace (bondB10rev * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) = 1 / 4 := by
  have heq : QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron =
      QOU.Nuclear.BondWordOptions.freeDeuteron := rfl
  rw [heq]
  unfold classicalTrace
  have h1 : orbitCount (bondB10 * QOU.Nuclear.BondWordOptions.freeDeuteron) = 4 := by
    simp [orbitCount, bondB10_merges_two.1]
  have h2 : orbitCount (bondB10rev * QOU.Nuclear.BondWordOptions.freeDeuteron) = 4 := by
    simp [orbitCount, bondB10_merges_two.2]
  rw [h1, h2]; norm_num

end QOU.Nuclear.BondWordOptions
