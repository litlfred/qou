/-
  Kummer's identity for general `z`, by radial reduction.

  Bean `qou-kmmr`, fourth increment — the assembly.

  ═══ THE ARGUMENT ═══

  Fix `φ = arg z ∈ (0, π)` and move along the ray `r ↦ r·e^{iφ}`.  Then:

  * `θ₁ = arg z = φ` is **constant**, so `Λ(θ₁)` contributes nothing;
  * `θ₁+θ₂+θ₃ = π` (`tetAngles_sum_eq_pi`) gives `θ₃ = π − φ − θ₂`, so `θ₃` moves
    exactly opposite to `θ₂`;
  * hence `d/dr (Λ(θ₂)+Λ(θ₃)) = (log(2 sin θ₃) − log(2 sin θ₂))·θ₂′`, which the
    **law of sines** (`IdealTetLawOfSines.log_sin_sub_log_sin`) turns into
    `−log r · θ₂′`;
  * on the dilogarithm side `d/dr Im cLiTwoExt = θ₂/r` and
    `d/dr (log r · arg(1−z)) = −θ₂/r − log r · θ₂′`, so that side also moves at
    `−log r · θ₂′`.

  The difference is therefore constant on `(0, ∞)`, and `r = 1` kills it by
  `KummerDilogHalf.kummer_unit_circle`.  Two variables collapsed to one, with the
  unit-circle case as the basepoint.

  ═══ WHAT THIS GIVES ═══

  `kummer` — for every `z` with `Im z > 0`,

      `BlochWigner_lob z = Im cLiTwoExt z + log‖z‖ · arg(1−z)`

  i.e. the corpus's angle-built Bloch–Wigner function **is** the dilogarithm one.
  This lifts, in full, the prohibition `BlochWignerLobachevsky.lean` records
  against transporting dilogarithm facts onto `BlochWigner_lob`.

  ⚠ It is still **not** `Vol(5₂)`.  That needs the *geometric* factor — that a
  particular triangulation's Λ-sum is the hyperbolic volume of a particular knot
  complement — which is `qou-m015`/`qou-krvm` territory and untouched here.

  -- Ref: [zagier1986], [milnor1982], [neumann-zagier1985]
-/
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-! Archimedean step: T3 `ray_norm`. The remaining 13 statement(s) of this file are one per module in the `KummerRadial/` chain; import `QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer` for all of them. -/

namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet

/-- The ray through `e^{iφ}`. -/
noncomputable def ray (φ r : ℝ) : ℂ := (r : ℂ) * Complex.exp ((φ : ℂ) * Complex.I)

variable {φ r : ℝ}

/-- `1 − z` is off the slit whenever `Im z ≠ 0`. -/
theorem one_sub_mem_slit {z : ℂ} (hz : 0 < z.im) :
    (1 : ℂ) - z ∈ Complex.slitPlane := by
  refine Or.inr ?_
  simp only [Complex.sub_im, Complex.one_im, zero_sub, ne_eq, neg_eq_zero]
  exact ne_of_gt hz

theorem ray_norm (hr : 0 < r) : ‖ray φ r‖ = r := by
  unfold ray
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr]
  simp [Complex.norm_exp]


end QOU.Knot.KummerRadial
