import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisNome
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj

/-!
# The Stokes relations on the imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 axis_stokes
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
open QCalculus.FiveTwoStokesQSeries (stokesPlus stokesMinus) in
/-- **The Stokes relations for `b² = it`**: here `−ib` is the complex conjugate of `b`, so the left sides are complex conjugates of
integrals at `b` itself. -/
theorem axis_stokes {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {t : ℝ} (ht : 0 < t) (t1 : t < 1) {b : ℂ}
    (hr : 0 < b.re) (hb : b ^ 2 = t * I) :
    (∃ s, HasValue (e (-1 / b ^ 2)) (stokesPlus ℤ) s ∧
      (starRingEnd ℂ) (st G 0 b) = s.a20 * st G (-1) b - (s.a10 - 3 * s.a00) * st G 0 b - s.a00 * st G 1 b ∧
      (starRingEnd ℂ) (st G (-1) b) = -s.a22 * st G (-1) b + (s.a12 - 3 * s.a02) * st G 0 b + s.a02 * st G 1 b) ∧
    ∃ s, HasValue (e (-1 / b ^ 2)) (stokesMinus ℤ) s ∧
      (starRingEnd ℂ) (st G' 0 b) = -s.a11 * st G' (-1) b - (s.a01 + s.a11) * st G' 0 b + s.a21 * st G' 1 b ∧
      (starRingEnd ℂ) (st G' 1 b) = s.a12 * st G' (-1) b + (s.a02 + s.a12) * st G' 0 b - s.a22 * st G' 1 b := by
  obtain ⟨cj, im, h1, -⟩ := axis_nome ht t1 hr hb
  have st0 := st_stokes hG hG' hr im h1
  have j0 := (st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 0 hr h1).2
  have j1 := (st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 1 hr h1).2
  have j2 := (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' 0 hr h1).2
  have j3 := (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' (-1) hr h1).2
  rw [neg_zero] at j0 j2
  rw [neg_neg] at j3
  rw [cj, j0, j1, j2, j3] at st0
  exact st0

end QOU.QCalculus.FiveTwoResurgence
