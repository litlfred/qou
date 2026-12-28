import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnection
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineEq

/-!
# The connection theorem for the state integrals of `5₂`

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 fiveTwo_connection
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev
open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QCalculus.FiveTwoStokesQSeries (stokesPlus)

/-- **The first column of `S⁺` connects the state integral of `5₂` with that of its mirror image.** Here
`powLine 2 1 h b ζ = ∫ φ_b(w)³ e^{−2πi(w² − Qw)} e^{2πiζw} dw` over `Re w = h`, and `powLine 1 2 h' b' 0` is the
integral of `φ_{b'}(w)³ e^{−πi(w² − Q'w)}`, which belongs to the mirror image, at `b' = i/b`. The coefficients are the
power series `−S⁺₃₁`, `S⁺₂₁ − 3S⁺₁₁`, `S⁺₁₁` at `q̃ = e^{−2πi/b²}`. The line exists for all three values of `ζ` when
`Re b⁻¹ < Re b`. -/
theorem fiveTwo_connection {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) {h h' : ℝ} (h0 : 0 < h) (h1 : h < b⁻¹.re)
    (h2 : 2 * h < b.re - b⁻¹.re) (h0' : 0 < h') (h1' : h' < b.im) (h2' : h' < (I / b).re) : ∃ s₁ s₂ s₃ : ℂ,
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a00 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₁ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a10 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₂ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a20 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₃ ∧
    powLine 1 2 h' (I / b) 0 = e (-((b - b⁻¹) ^ 2 / 4)) *
      (-s₃ * powLine 2 1 h b (-b⁻¹) + (s₂ - 3 * s₁) * powLine 2 1 h b 0 + s₁ * powLine 2 1 h b b⁻¹) := by
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  have bb : 0 < normSq b := normSq_pos.2 b0
  have ci : 0 < (I / b).im := by
    rw [div_im]; simp only [I_re, I_im, zero_mul, zero_div, one_mul, sub_zero]; positivity
  have iv : (I / b)⁻¹.re = b.im := by rw [inv_div, div_re]; simp
  have Q : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
  have Q' : (I / b + (I / b)⁻¹).re = (I / b).re + b.im := by rw [add_re, iv]
  obtain ⟨s₁, s₂, s₃, H1, H2, H3, E⟩ := residue_connection hb hi
  refine ⟨s₁, s₂, s₃, H1, H2, H3, ?_⟩
  have R := fun ζ hζ => powLine_eq (A := 2) (D := 1) (b := b) (ζ := ζ) rfl two_ne_zero one_ne_zero hb hi h0 (by linarith)
    h1 hζ
  rw [R (-b⁻¹) ⟨by rw [Q, neg_re]; push_cast; linarith, by rw [Q, neg_re]; push_cast; linarith⟩,
    R 0 ⟨by rw [Q, zero_re]; push_cast; linarith, by rw [Q, zero_re]; push_cast; linarith⟩,
    R b⁻¹ ⟨by rw [Q]; push_cast; linarith, by rw [Q]; push_cast; linarith⟩,
    powLine_eq (A := 1) (D := 2) rfl one_ne_zero two_ne_zero (h0'.trans h2') ci h0' h2' (by rwa [iv])
      ⟨by rw [Q', zero_re]; push_cast; linarith, by rw [Q', zero_re]; push_cast; linarith⟩, E]
  ring

end QOU.QCalculus.FiveTwoConnection
