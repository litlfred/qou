import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorPhiGeLeft

/-!
# `BorromeanSharpBand`, step 13 of 26: `neg_deriv_borPhi_le`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 neg_deriv_borPhi_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `−φ′ ≤ 2/(1 − (τ+h)²/2)` where `|u − π/2| ≤ τ`. -/
theorem neg_deriv_borPhi_le {h u τ : ℝ} (hh : 0 < h) (h0 : 0 < u) (h1 : u / 2 + h ≤ π / 2)
    (hτu : |u - π / 2| ≤ τ) (hτ : (τ + h) ^ 2 < 2) :
    1 / Real.sin u + Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h))
      ≤ 2 / (1 - (τ + h) ^ 2 / 2) := by
  have hpi := Real.pi_pos
  have hc : 0 < Real.cos (u / 2) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hD : 0 < 1 - (τ + h) ^ 2 / 2 := by linarith
  have hτ0 : 0 ≤ τ := le_trans (abs_nonneg _) hτu
  -- `sin v = cos(v − π/2) ≥ 1 − (v−π/2)²/2`
  have hsinlow : ∀ v : ℝ, |v - π / 2| ≤ τ + h → 1 - (τ + h) ^ 2 / 2 ≤ Real.sin v := by
    intro v hv
    have : Real.sin v = Real.cos (v - π / 2) := by
      rw [Real.cos_sub, Real.cos_pi_div_two, Real.sin_pi_div_two]; ring
    rw [this]
    have hc2 := Real.one_sub_sq_div_two_le_cos (x := v - π / 2)
    have : (v - π / 2) ^ 2 ≤ (τ + h) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hv 2
    linarith
  have hs1 := hsinlow u (by linarith)
  have hs2 := hsinlow (u + h) (by
    calc |u + h - π / 2| = |(u - π / 2) + h| := by ring_nf
      _ ≤ |u - π / 2| + |h| := abs_add_le _ _
      _ ≤ τ + h := by rw [show |h| = h from abs_of_pos hh]; linarith)
  have hratio : Real.cos (u / 2 + h) ≤ Real.cos (u / 2) :=
    Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)
  have hch : 0 ≤ Real.cos (u / 2 + h) := Real.cos_nonneg_of_mem_Icc ⟨by linarith, h1⟩
  have hsu : 0 < Real.sin u := by linarith
  have hsuh : 0 < Real.sin (u + h) := by linarith
  have e1 : 1 / Real.sin u ≤ 1 / (1 - (τ + h) ^ 2 / 2) := one_div_le_one_div_of_le hD hs1
  have e2 : Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h))
      ≤ 1 / (1 - (τ + h) ^ 2 / 2) := by
    calc Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h))
        ≤ Real.cos (u / 2) / (Real.cos (u / 2) * Real.sin (u + h)) :=
          div_le_div_of_nonneg_right hratio (by positivity)
      _ = 1 / Real.sin (u + h) := by field_simp
      _ ≤ 1 / (1 - (τ + h) ^ 2 / 2) := one_div_le_one_div_of_le hD hs2
  have : 2 / (1 - (τ + h) ^ 2 / 2) = 1 / (1 - (τ + h) ^ 2 / 2) + 1 / (1 - (τ + h) ^ 2 / 2) := by
    ring
  linarith

end QOU.Knot.FigureEightVolume
