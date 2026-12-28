import QOU.Transcendental.QCalculus.FiveTwoConnection

/-!
# The connection formula with integrals over one line

For `Re b⁻¹ < Re b` all three values of the state integral are integrals over the same vertical line.

Archimedean step: T3 fiveTwo_connection_line
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev
open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QCalculus.FiveTwoStokesQSeries (stokesPlus)

/-- The connection formula with integrals over one line on both sides. The line exists for all three values of `ζ`
when `Re b⁻¹ < Re b`. -/
theorem fiveTwo_connection_line {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) {h h' : ℝ} (h0 : 0 < h) (h1 : h < b⁻¹.re)
    (h2 : 2 * h < b.re - b⁻¹.re) (h0' : 0 < h') (h1' : h' < b.im) (h2' : h' < (I / b).re) : ∃ s₁ s₂ s₃ : ℂ,
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a00 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₁ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a10 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₂ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a20 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₃ ∧
    powLine 1 2 h' (I / b) 0 = e (-((b - b⁻¹) ^ 2 / 4)) *
      (-s₃ * powLine 2 1 h b (-b⁻¹) + (s₂ - 3 * s₁) * powLine 2 1 h b 0 + s₁ * powLine 2 1 h b b⁻¹) := by
  obtain ⟨J, -, hJ, H⟩ := fiveTwo_connection
  obtain ⟨s₁, s₂, s₃, H1, H2, H3, E⟩ := H b h' hb hi h0' h1' h2'
  have Q : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
  have R := fun ζ hζ => hJ b ζ h hb hi h0 (by linarith) h1 hζ
  refine ⟨s₁, s₂, s₃, H1, H2, H3, ?_⟩
  rw [E, R (-b⁻¹) ⟨by rw [Q, neg_re]; push_cast; linarith, by rw [Q, neg_re]; push_cast; linarith⟩,
    R 0 ⟨by rw [Q, zero_re]; push_cast; linarith, by rw [Q, zero_re]; push_cast; linarith⟩,
    R b⁻¹ ⟨by rw [Q]; push_cast; linarith, by rw [Q]; push_cast; linarith⟩]

end QOU.QCalculus.FiveTwoConnection
