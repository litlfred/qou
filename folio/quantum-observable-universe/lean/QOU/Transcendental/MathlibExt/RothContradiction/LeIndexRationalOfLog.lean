import QOU.Transcendental.MathlibExt.RothContradiction.LogProdPow
import QOU.Transcendental.MathlibExt.RothContradiction

/-!
# `RothContradiction`, step 3 of 6: `le_index_rational_of_log`

Split from `QOU.Transcendental.MathlibExt.RothContradiction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 le_index_rational_of_log
-/

namespace MvPolynomial

open Finset

variable {m : ℕ}

/-- **Step 2, with its numeric hypothesis in additive form.**  The left side is the auxiliary
polynomial's size plus the denominators' size; the right side is the index gap times the
approximation exponent.  That is Roth's inequality as it is stated in prose. -/
theorem le_index_rational_of_log (r : Fin m → ℕ) (hr : ∀ h, r h ≠ 0)
    (pn : Fin m → ℤ) (qd : Fin m → ℕ) (hq : ∀ h, qd h ≠ 0)
    (α : Fin m → ℝ) {G T : Fin m → ℝ} (hG0 : ∀ h, 0 ≤ G h)
    (hGT : ∀ h, G h ≤ Real.exp (-(T h)))
    (hclose : ∀ h, |(((pn h : ℚ) / (qd h : ℚ) : ℚ) : ℝ) - α h| ≤ G h)
    {K : ℝ} (hK0 : 0 ≤ K) (hT : ∀ h, K ≤ T h * (r h : ℝ))
    {B : ℝ} (hB1 : 1 ≤ B) (hα : ∀ h, |α h| ≤ B)
    (P : MvPolynomial (Fin m) ℤ) (hdeg : ∀ h, degreeOf h P ≤ r h)
    {H : ℝ} (hH : ∀ k, |((coeff k P : ℤ) : ℝ)| ≤ H)
    {μ ν : ℚ} (hidx : ((μ : ℚ) : WithTop ℚ) ≤ index r α (map (Int.castRingHom ℝ) P))
    (hCpos : 0 < taylorConst r H B)
    (hlog : Real.log (taylorConst r H B) + ∑ h, (r h : ℝ) * Real.log (qd h)
      < K * ((μ : ℝ) - (ν : ℝ))) :
    ((ν : ℚ) : WithTop ℚ)
      ≤ index r (fun h => (pn h : ℚ) / (qd h : ℚ)) (map (Int.castRingHom ℚ) P) := by
  have hD : (0 : ℝ) < ∏ h, (qd h : ℝ) ^ (r h) :=
    Finset.prod_pos (fun h _ => pow_pos (by exact_mod_cast Nat.pos_of_ne_zero (hq h)) _)
  have hlog' : Real.log (taylorConst r H B) + Real.log (∏ h, (qd h : ℝ) ^ (r h))
      < K * ((μ : ℝ) - (ν : ℝ)) := by
    rw [log_prod_pow qd hq r]
    exact hlog
  have hmul := mul_exp_neg_lt_one_div hCpos hD hlog'
  refine le_index_rational_of_taylor r hr pn qd hq α hG0 hGT hclose hK0 hT hB1 hα
    P hdeg hH hidx ?_
  calc ((∏ h, (r h + 1) : ℕ) : ℝ)
        * ((((∏ h, (r h + 1) : ℕ) : ℝ) * (H * (2 * B) ^ (∑ h, r h)))
            * ((2 : ℝ) ^ (∑ h, r h) * Real.exp (-(K * ((μ : ℝ) - (ν : ℝ))))))
      = taylorConst r H B * Real.exp (-(K * ((μ : ℝ) - (ν : ℝ)))) := by
        rw [taylorConst]; ring
    _ < 1 / (∏ h, (qd h : ℝ) ^ (r h)) := hmul

end MvPolynomial
