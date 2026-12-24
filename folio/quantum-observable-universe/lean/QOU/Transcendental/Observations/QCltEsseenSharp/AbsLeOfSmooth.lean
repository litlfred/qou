import QOU.Transcendental.Observations.QCltEsseenSharp.LeIntegralMulKern

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `abs_le_of_smooth`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Unsmooth

/-- **Un-smoothing (Esseen's lemma, abstract form).** Let `|Δ| ≤ 1` be measurable with
`Δ(x + s) ≥ Δ(x) − m s` for `s ≥ 0` (a nondecreasing function minus an `m`-Lipschitz one). If
`|∫ Δ(x − y) kern T y dy| ≤ B` for every `x`, then `|Δ(a)| ≤ 2B + 24m/(πT)` for every `a`. -/
theorem abs_le_of_smooth (hT : 0 < T) {Δ : ℝ → ℝ} (hΔm : Measurable Δ)
    (hΔb : ∀ z, |Δ z| ≤ 1) {m : ℝ} (hm : 0 < m) (hup : ∀ x s, 0 ≤ s → Δ x - m * s ≤ Δ (x + s))
    {B : ℝ} (hB : ∀ x, |∫ y, Δ (x - y) * kern T y| ≤ B) (a : ℝ) :
    |Δ a| ≤ 2 * B + 24 * m / (π * T) := by
  have hπ := Real.pi_pos
  have hbdd : BddAbove (range fun z => |Δ z|) := ⟨1, by rintro _ ⟨z, rfl⟩; exact hΔb z⟩
  set M := ⨆ z, |Δ z| with hMdef
  have hle : ∀ z, |Δ z| ≤ M := fun z => le_ciSup hbdd z
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB 0)
  have hc0 : 0 ≤ 24 * m / (π * T) := by positivity
  rcases (abs_nonneg (Δ 0)).trans (hle 0) |>.eq_or_lt with hM0 | hM0
  · linarith [hle a, hM0]
  have key : ∀ x₀, |Δ x₀| ≤ B + M / 2 + 12 * m / (π * T) := by
    intro x₀
    rcases le_or_gt 0 (Δ x₀) with h0 | h0
    · have := le_integral_mul_kern hT hΔm hM0 hm hle h0 (fun s hs => hup x₀ s hs)
      have hb := (le_abs_self _).trans (hB (x₀ + M / (2 * m)))
      rw [abs_of_nonneg h0]; linarith
    · set G : ℝ → ℝ := fun z => -Δ (-z)
      have hGm : Measurable G := (hΔm.comp measurable_neg).neg
      have hGb : ∀ z, |G z| ≤ M := fun z => by simp only [G, abs_neg]; exact hle _
      have hG0 : 0 ≤ G (-x₀) := by simp only [G, neg_neg]; linarith
      have hinc : ∀ s, 0 ≤ s → G (-x₀) - m * s ≤ G (-x₀ + s) := fun s hs => by
        have := hup (x₀ - s) s hs
        simp only [G, neg_neg, neg_add, sub_add_cancel] at this ⊢
        rw [← sub_eq_add_neg]; linarith
      have := le_integral_mul_kern hT hGm hM0 hm hGb hG0 hinc
      have e : ∫ y, G (-x₀ + M / (2 * m) - y) * kern T y
          = -∫ y, Δ (x₀ - M / (2 * m) - y) * kern T y := by
        rw [integral_sub_eq_add Δ, ← integral_neg]
        congr 1; funext y; simp only [G]; ring_nf
      have hb := (neg_le_abs _).trans (hB (x₀ - M / (2 * m)))
      rw [abs_of_neg h0]
      simp only [G, neg_neg] at this
      linarith
  have hM : M ≤ B + M / 2 + 12 * m / (π * T) := ciSup_le key
  have h6 : 24 * m / (π * T) = 2 * (12 * m / (π * T)) := by ring
  linarith [hle a]

end Unsmooth
end QOU.Observations.QCltEsseenSharp
