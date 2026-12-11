/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.RothAlgebraicInteger

/-!
# Step 2 Over `𝓞 K`, Assembled (`RothAssembly`)

Combines the per-embedding Taylor bound at `φ₀` and the house budget at the remaining `d - 1`
conjugate embeddings from `MathlibExt.RothAlgebraicInteger` with `le_index_of_norm_lt` to establish
the lower bound `le_index_of_taylor_house` on the index at the rational point modulo the explicit
numeric inequality `hfinal`.
-/

set_option autoImplicit false

open NumberField Finset

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

/-- **The bound each of the `d−1` other conjugates contributes**, already scaled by the
denominator `∏ q_h^{r_h}`. Named because `eq_zero_of_norm_mul_pow_lt_one` raises it to the
`d−1`, so slack here is `d−1` times as expensive as slack at `φ₀`. -/
noncomputable def conjBound (r qd : Fin m → ℕ) (H B' : ℝ) : ℝ :=
  ((∏ h, (qd h) ^ (r h) : ℕ) : ℝ)
    * (((∏ h, (r h + 1) : ℕ) : ℝ) * (H * (2 * B') ^ (∑ h, r h)))

/-- **Step 2 over `𝓞 K`, assembled.** Step 1's index at `α` (`hidx`) plus the approximation
quality (`hγ`, `hS`) give a lower bound on the index at the rational point, with only the numeric
comparison `hfinal` left over. -/
theorem le_index_of_taylor_house (r : Fin m → ℕ)
    (pn : Fin m → ℤ) (qd : Fin m → ℕ) (hq : ∀ h, qd h ≠ 0)
    (P : MvPolynomial (Fin m) (𝓞 K)) (hdeg : ∀ h, degreeOf h P ≤ r h)
    (α : Fin m → 𝓞 K) (φ₀ : K →+* ℂ)
    {H B B' : ℝ} (hB1 : 1 ≤ B) (hB1' : 1 ≤ B')
    (hH : ∀ k, house ((algebraMap (𝓞 K) K) (coeff k P)) ≤ H)
    (hα : ∀ h, house ((algebraMap (𝓞 K) K) (α h)) ≤ B)
    (hβ : ∀ h, ‖((((pn h : ℚ) / (qd h : ℚ)) : ℚ) : ℂ)‖ ≤ B')
    {G : Fin m → ℝ} (hG0 : ∀ h, 0 ≤ G h) (hG1 : ∀ h, G h ≤ 1)
    (hγ : ∀ h, ‖((((pn h : ℚ) / (qd h : ℚ)) : ℚ) : ℂ)
        - φ₀ ((algebraMap (𝓞 K) K) (α h))‖ ≤ G h)
    {μ ν : ℚ} (hidx : ((μ : ℚ) : WithTop ℚ)
      ≤ index r (fun h => (algebraMap (𝓞 K) K) (α h)) (map (algebraMap (𝓞 K) K) P))
    {S : ℝ} (hS0 : 0 ≤ S)
    (hS : ∀ i n : Fin m →₀ ℕ, idxWeight r i < ν → (∀ h, n h ≤ r h) → μ ≤ idxWeight r n →
      (∏ h, (G h) ^ (n h - i h)) ≤ S)
    (hfinal : ((∏ h, (qd h) ^ (r h) : ℕ) : ℝ)
        * (((∏ h, (r h + 1) : ℕ) : ℝ)
            * ((((∏ h, (r h + 1) : ℕ) : ℝ) * (H * (2 * B) ^ (∑ h, r h)))
                * ((2 : ℝ) ^ (∑ h, r h) * S)))
        * (conjBound r qd H B') ^ (Fintype.card (K →+* ℂ) - 1) < 1) :
    ((ν : ℚ) : WithTop ℚ)
      ≤ index r (fun h => algebraMap ℚ K ((pn h : ℚ) / (qd h : ℚ)))
          (map (algebraMap (𝓞 K) K) P) := by
  classical
  have hD0 : (0 : ℝ) ≤ ((∏ h, (qd h) ^ (r h) : ℕ) : ℝ) := Nat.cast_nonneg _
  have hH0 : (0 : ℝ) ≤ H := le_trans (house_nonneg _) (hH 0)
  have hB'0 : (0 : ℝ) ≤ 2 * B' := by linarith
  have hM0 : (0 : ℝ) ≤ conjBound r qd H B' := by
    rw [conjBound]
    positivity
  refine le_index_of_norm_lt pn qd hq r P hdeg φ₀ (M := conjBound r qd H B') (ν := ν)
    (fun i hi => ⟨fun φ _ => ?_, ?_⟩)
  · rw [conjBound]
    exact mul_le_mul_of_nonneg_left
      (norm_embedding_coeff_translate_le φ pn qd r hdeg hB1' hH hβ i) hD0
  · have hφ₀ := norm_embedding_coeff_translate_le_index φ₀ pn qd r hdeg α hB1 hH hα
      hG0 hG1 hγ hidx i hS0 (fun n hnr hμn => hS i n hi hnr hμn)
    have hstep : ((∏ h, (qd h) ^ (r h) : ℕ) : ℝ)
        * ‖φ₀ (coeff i (translate (fun h => algebraMap ℚ K ((pn h : ℚ) / (qd h : ℚ)))
            (map (algebraMap (𝓞 K) K) P)))‖
        ≤ ((∏ h, (qd h) ^ (r h) : ℕ) : ℝ)
          * (((∏ h, (r h + 1) : ℕ) : ℝ)
              * ((((∏ h, (r h + 1) : ℕ) : ℝ) * (H * (2 * B) ^ (∑ h, r h)))
                  * ((2 : ℝ) ^ (∑ h, r h) * S))) :=
      mul_le_mul_of_nonneg_left hφ₀ hD0
    refine lt_of_le_of_lt ?_ hfinal
    exact mul_le_mul_of_nonneg_right hstep (pow_nonneg hM0 _)

end MvPolynomial
