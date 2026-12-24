import QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikSPositivityReal

/-!
# The `E₈` algebra at level 28 passes `S`-positivity; its three-label sub-objects fail

At `k = 28` (`N = 30`) the `E₈` row sum `Σ_{j ∈ {0,10,18,28}} sin(πn(j+1)/30)` factors twice by
sum-to-product into `4 sin(πn/2) cos(3πn/10) cos(πn/6)`, so its sign is the product of three
combinatorial signs (`sinSign 60`), and it is `≥ 0` for `n = 1, …, 29`. The three-label candidates
`{0,18,28}`, `{0,10,28}`, `{0,10,18}` (all summands of integer weight) fail at `n = 2, 4, 3`:
there the `E₈` sum vanishes and the dropped term is positive. With the two-label result at
`k = 28` (`pairAlgebraLabels 28 = {28}`, only `D₁₆`), the twist + `S`-positivity list at the
icosahedral level is exactly `L_0`, `D₁₆`, `E₈`.

One theorem, `e8_level28_positivity`; its only analytic input is
`KirillovOstrikSPositivityReal.kirillovOstrik_archimedean_step` plus sum-to-product.
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikE8PositivityReal

open Real QOU.BringsSurface.KirillovOstrikADE
open QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikSPositivityReal

/-- **`E₈` at level 28 under `S`-positivity.** Writing `R(n)` for the `E₈` row sum
`sin(πn/30) + sin(11πn/30) + sin(19πn/30) + sin(29πn/30)`: `R(n) ≥ 0` for `n = 1, …, 29`, and the
three sub-sums dropping `L_{10}`, `L_{18}`, `L_{28}` are negative at `n = 2, 4, 3`. -/
theorem e8_level28_positivity :
    (∀ n ∈ Finset.Icc (1 : ℕ) 29, 0 ≤ sin (π * n / 30) + sin (π * n * 11 / 30) +
        sin (π * n * 19 / 30) + sin (π * n * 29 / 30)) ∧
    sin (π * 2 / 30) + sin (π * 2 * 19 / 30) + sin (π * 2 * 29 / 30) < 0 ∧
    sin (π * 4 / 30) + sin (π * 4 * 11 / 30) + sin (π * 4 * 29 / 30) < 0 ∧
    sin (π * 3 / 30) + sin (π * 3 * 11 / 30) + sin (π * 3 * 19 / 30) < 0 := by
  have key := kirillovOstrik_archimedean_step.1
  -- the double sum-to-product factorisation
  have fac : ∀ y : ℝ, sin (π * y / 30) + sin (π * y * 11 / 30) + sin (π * y * 19 / 30) +
      sin (π * y * 29 / 30) = 4 * sin (π * y / 2) * cos (π * y * 9 / 30) * cos (π * y / 6) := by
    intro y
    set x : ℝ := π * y / 30 with hx
    have h1 : sin (π * y / 30) + sin (π * y * 29 / 30) = 2 * sin (15 * x) * cos (14 * x) := by
      rw [sin_add_sin, show (π * y / 30 + π * y * 29 / 30) / 2 = 15 * x by rw [hx]; ring,
        show (π * y / 30 - π * y * 29 / 30) / 2 = -(14 * x) by rw [hx]; ring, cos_neg]
    have h2 : sin (π * y * 11 / 30) + sin (π * y * 19 / 30) = 2 * sin (15 * x) * cos (4 * x) := by
      rw [sin_add_sin, show (π * y * 11 / 30 + π * y * 19 / 30) / 2 = 15 * x by rw [hx]; ring,
        show (π * y * 11 / 30 - π * y * 19 / 30) / 2 = -(4 * x) by rw [hx]; ring, cos_neg]
    have h3 : cos (14 * x) + cos (4 * x) = 2 * cos (9 * x) * cos (5 * x) := by
      rw [cos_add_cos, show (14 * x + 4 * x) / 2 = 9 * x by ring,
        show (14 * x - 4 * x) / 2 = 5 * x by ring]
    rw [show π * y / 2 = 15 * x by rw [hx]; ring, show π * y * 9 / 30 = 9 * x by rw [hx]; ring,
      show π * y / 6 = 5 * x by rw [hx]; ring]
    linear_combination h1 + h2 + 2 * sin (15 * x) * h3
  -- a positive combinatorial sign gives a positive sine
  have spos : ∀ m : ℕ, sinSign 60 m = 1 → 0 < sin (π * m / 60) := by
    intro m h
    obtain ⟨c, hc, hs⟩ := key 60 m (by norm_num)
    rw [show ((60 : ℕ) : ℝ) = 60 by norm_num] at hs
    rw [hs, h]; simpa using hc
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n hn
    have hsign : 0 ≤ sinSign 60 (30 * n) * sinSign 60 (18 * n + 30) *
        sinSign 60 (10 * n + 30) := by
      revert n; decide
    obtain ⟨c1, hc1, h1⟩ := key 60 (30 * n) (by norm_num)
    obtain ⟨c2, hc2, h2⟩ := key 60 (18 * n + 30) (by norm_num)
    obtain ⟨c3, hc3, h3⟩ := key 60 (10 * n + 30) (by norm_num)
    have a1 : sin (π * n / 2) = (sinSign 60 (30 * n) : ℝ) * c1 := by
      rw [← h1]; congr 1; push_cast; ring
    have a2 : cos (π * n * 9 / 30) = (sinSign 60 (18 * n + 30) : ℝ) * c2 := by
      rw [← h2, ← sin_add_pi_div_two]; congr 1; push_cast; ring
    have a3 : cos (π * n / 6) = (sinSign 60 (10 * n + 30) : ℝ) * c3 := by
      rw [← h3, ← sin_add_pi_div_two]; congr 1; push_cast; ring
    rw [fac, a1, a2, a3]
    have hs : (0 : ℝ) ≤ (sinSign 60 (30 * n) : ℝ) * (sinSign 60 (18 * n + 30) : ℝ) *
        (sinSign 60 (10 * n + 30) : ℝ) := by exact_mod_cast hsign
    have : 4 * ((sinSign 60 (30 * n) : ℝ) * c1) * ((sinSign 60 (18 * n + 30) : ℝ) * c2) *
        ((sinSign 60 (10 * n + 30) : ℝ) * c3) = ((sinSign 60 (30 * n) : ℝ) *
        (sinSign 60 (18 * n + 30) : ℝ) * (sinSign 60 (10 * n + 30) : ℝ)) * (4 * c1 * c2 * c3) := by
      ring
    rw [this]
    exact mul_nonneg hs (by positivity)
  · have h0 := fac 2
    rw [show π * (2 : ℝ) / 2 = π by ring, sin_pi] at h0
    have hp : 0 < sin (π * 2 * 11 / 30) := by
      have := spos 44 (by decide)
      convert this using 2; push_cast; ring
    linarith
  · have h0 := fac 4
    rw [show π * (4 : ℝ) / 2 = ((2 : ℕ) : ℝ) * π by push_cast; ring, sin_nat_mul_pi] at h0
    have hp : 0 < sin (π * 4 * 19 / 30) := by
      have := spos 152 (by decide)
      convert this using 2; push_cast; ring
    linarith
  · have h0 := fac 3
    rw [show π * (3 : ℝ) / 6 = π / 2 by ring, cos_pi_div_two] at h0
    have hp : 0 < sin (π * 3 * 29 / 30) := by
      have := spos 174 (by decide)
      convert this using 2; push_cast; ring
    linarith

end QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikE8PositivityReal
