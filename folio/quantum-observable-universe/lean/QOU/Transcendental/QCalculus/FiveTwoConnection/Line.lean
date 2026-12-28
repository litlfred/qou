import QOU.Transcendental.QCalculus.FiveTwoConnection

/-!
# The connection formula with integrals over one line

For `Re b⁻¹ < Re b` all three values of the state integral are integrals over the same vertical line.

Archimedean step: T3 fiveTwo_connection_line
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev ArrayThree
open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QCalculus.FiveTwoStokesQSeries (stokesPlus)

/-- The connection formula for the first column of `S⁺`, with integrals over one line on both sides. The line exists
for all three values of `ζ` when `Re b⁻¹ < Re b`. -/
theorem fiveTwo_connection_line {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) {h h' : ℝ} (h0 : 0 < h) (h1 : h < b⁻¹.re)
    (h2 : 2 * h < b.re - b⁻¹.re) (h0' : 0 < h') (h1' : h' < b.im) (h2' : h' < (I / b).re) : ∃ s : Mat3 ℂ,
    HasValue (e (-1 / b ^ 2)) (stokesPlus ℤ) s ∧
    powLine 1 2 h' (I / b) 0 = e (-((b - b⁻¹) ^ 2 / 4)) * (-s.a20 * powLine 2 1 h b (-b⁻¹) +
      (s.a10 - 3 * s.a00) * powLine 2 1 h b 0 + s.a00 * powLine 2 1 h b b⁻¹) := by
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  have bb : 0 < normSq b := normSq_pos.2 b0
  have ci : 0 < (I / b).im := by
    rw [div_im]; simp only [I_re, I_im, zero_mul, zero_div, one_mul, sub_zero]; positivity
  have iv : (I / b)⁻¹.re = b.im := by rw [inv_div, div_re]; simp
  have Q' : (I / b + (I / b)⁻¹).re = (I / b).re + b.im := by rw [add_re, iv]
  have Q : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
  obtain ⟨J, J', -, hJ, H, -⟩ := fiveTwo_connection
  obtain ⟨s, H1, E, -, -⟩ := H b hb hi
  have R := fun ζ => (hJ b ζ h hb hi h0 (by linarith) h1).1
  refine ⟨s, H1, ?_⟩
  rw [(hJ (I / b) 0 h' (h0'.trans h2') ci h0' h2' (by rwa [iv])).2
      ⟨by rw [Q', zero_re]; push_cast; linarith, by rw [Q', zero_re]; push_cast; linarith⟩, E,
    R (-b⁻¹) ⟨by rw [Q, neg_re]; push_cast; linarith, by rw [Q, neg_re]; push_cast; linarith⟩,
    R 0 ⟨by rw [Q, zero_re]; push_cast; linarith, by rw [Q, zero_re]; push_cast; linarith⟩,
    R b⁻¹ ⟨by rw [Q]; push_cast; linarith, by rw [Q]; push_cast; linarith⟩]

end QOU.QCalculus.FiveTwoConnection
