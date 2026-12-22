import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Cauchy–Schwarz with the trace weights

Part of the proof of the Pimsner–Popa inequality; overview in
`QOU.Transcendental.MathlibExt.PimsnerPopa`.

Archimedean step: T3 `column_le`
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {K : Type*} [Fintype K]

/-- One block `l` of the large algebra: if `P_k² ≤ m_k G_k` and `λ Σ_k m_k s_k ≤ t`, then
`λ (Σ_k P_k)² ≤ Σ_k (t/s_k) G_k`. -/
theorem column_le {lam tl : ℝ} {s : K → ℝ} (m : K → ℝ) (hs : ∀ k, 0 < s k)
    (hm : ∀ k, 0 ≤ m k) (hlam : 0 ≤ lam)
    (h : lam * ∑ k, m k * s k ≤ tl) (P G : K → ℝ) (hG : ∀ k, 0 ≤ G k)
    (hP : ∀ k, P k ^ 2 ≤ m k * G k) :
    lam * (∑ k, P k) ^ 2 ≤ ∑ k, tl / s k * G k := by
  have h1 : (∑ k, P k) ^ 2 ≤ (∑ k, m k * s k) * ∑ k, G k / s k := by
    have e : ∀ k, |P k| ≤ √(m k * s k) * √(G k / s k) := fun k => by
      have := hs k; have := hm k
      rw [← Real.sqrt_mul (by positivity)]
      refine Real.abs_le_sqrt ((hP k).trans (le_of_eq ?_))
      field_simp
    calc (∑ k, P k) ^ 2 = |∑ k, P k| ^ 2 := (sq_abs _).symm
      _ ≤ (∑ k, √(m k * s k) * √(G k / s k)) ^ 2 := by
          gcongr; exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun k _ => e k)
      _ ≤ (∑ k, √(m k * s k) ^ 2) * ∑ k, √(G k / s k) ^ 2 := sum_mul_sq_le_sq_mul_sq _ _ _
      _ = _ := by
          congr 1 <;> refine sum_congr rfl fun k _ => Real.sq_sqrt ?_
          · exact mul_nonneg (hm k) (hs k).le
          · exact div_nonneg (hG k) (hs k).le
  have h2 : 0 ≤ ∑ k, G k / s k := sum_nonneg fun k _ => div_nonneg (hG k) (hs k).le
  calc lam * (∑ k, P k) ^ 2 ≤ lam * ((∑ k, m k * s k) * ∑ k, G k / s k) := by gcongr
    _ = (lam * ∑ k, m k * s k) * ∑ k, G k / s k := by ring
    _ ≤ tl * ∑ k, G k / s k := by gcongr
    _ = _ := by rw [mul_sum]; exact sum_congr rfl fun k _ => by ring

end MathlibExt.PimsnerPopa
