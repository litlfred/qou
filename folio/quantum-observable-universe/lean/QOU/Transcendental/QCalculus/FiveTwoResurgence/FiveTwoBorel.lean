import QOU.Transcendental.QCalculus.FiveTwoResurgence.VolumeExpo
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdLead
import QOU.Transcendental.QCalculus.FiveTwoResurgence.BorelPlus
import QOU.Transcendental.QCalculus.FiveTwoResurgence.BorelMinus
import QOU.Transcendental.QCalculus.FiveTwoResurgence.BorelThird
import QOU.Transcendental.QCalculus.FiveTwoResurgence.FourSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LeadCoeff
import QOU.Transcendental.MathlibExt.CauchyHeine.BorelLocal
import QOU.Transcendental.MathlibExt.CauchyHeine.BorelConj

/-!
# All Borel singularities of the state integrals of the knot 5₂

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 fiveTwo_borel
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.CauchyHeine (IsSlitContinuation IsBorelSum exists_isSlitContinuation borel_local borel_conj) in
/-- **The three asymptotic series of the knot `5₂` resurge in one another**, with the entries of the Stokes matrices as Stokes constants.

`e₀ = expo z` and `is`, `s = thirdExpo c`, are the critical values of the action. The function `F₁(−t) = e^{−e₀/t} st G' 0 √t` belongs to
one complex saddle point of the mirror image, `F₂` to the same saddle point of the knot, `F₃(−t) = e^{−is/t} st G (−1) √t` to the real saddle
point of the knot, `F₄` to that of the mirror image. Each function has an asymptotic power series in `−t`, whose Borel transform is holomorphic near `0` and has its singular points in the towers `c j + 2πin`
(and at `−2 Re e₀` for the first two). At such a point it is, up to a holomorphic function and a constant factor, one of the functions
`Φ₁, …, Φ₄`, and near `0` that function is `b₀/δ + B(δ) log δ + (holomorphic)`, where `b` is the asymptotic series and `B` the Borel transform of the
other saddle point. -/
theorem fiveTwo_borel {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (δ0 : 0 < δ) (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) (h3 : δ ≤ -(2 * (expo z).re)) :
    ∃ (r : ℝ) (Φ₁ Φ₂ Φ₃ Φ₄ B₁ B₂ B₃ B₄ : ℂ → ℂ) (b₁ b₃ : ℕ → ℂ), 0 < r ∧
      -- the four functions
      ((IsSlitContinuation (r / 2) (lf G' 0 (expo z)) Φ₁ ∧ IsSlitContinuation (r / 2) (lf G 0 ((starRingEnd ℂ) (expo z))) Φ₂) ∧
        IsSlitContinuation (r / 2) (lf G (-1) (I * thirdExpo c)) Φ₃ ∧ IsSlitContinuation (r / 2) (lf G' 1 (-(I * thirdExpo c))) Φ₄) ∧
      -- the complex saddle point, for the mirror image and for the knot
      (IsBorelSum r δ δ (-(2 * (expo z).re)) (2 * Real.pi) 4 (lf G' 0 (expo z)) Φ₂ sgn (fun j n => (facP j n : ℂ)) (cenP z c)
          ![Φ₁, Φ₃, Φ₂] b₁ B₁ ∧
        IsBorelSum r δ δ (-(2 * (expo z).re)) (2 * Real.pi) (-4) (lf G 0 ((starRingEnd ℂ) (expo z))) Φ₁ sgn
          (fun j n => (facM j n : ℂ)) (cenM z c) ![Φ₂, Φ₄, Φ₁] (fun n => (starRingEnd ℂ) (b₁ n)) B₂) ∧
      -- the real saddle point, for the knot and for the mirror image
      (IsBorelSum r δ δ δ (2 * Real.pi) 0 (lf G (-1) (I * thirdExpo c)) Φ₄ sgnR (fun j n => (facR j n : ℂ)) (cenR z c)
          ![Φ₄, Φ₂, Φ₁] b₃ B₃ ∧
        IsBorelSum r δ δ δ (2 * Real.pi) 0 (lf G' 1 (-(I * thirdExpo c))) Φ₃ sgnR (fun j n => (facR' j n : ℂ)) (cenR' z c)
          ![Φ₃, Φ₁, Φ₂] (fun n => (starRingEnd ℂ) (b₃ n)) B₄) ∧
      -- complex conjugation
      (∀ ζ ∈ Metric.ball (0 : ℂ) δ, B₂ ((starRingEnd ℂ) ζ) = (starRingEnd ℂ) (B₁ ζ) ∧
        B₄ ((starRingEnd ℂ) ζ) = (starRingEnd ℂ) (B₃ ζ)) ∧
      -- the first singular point on the real axis is the volume of the knot complement, divided by `π`
      -(2 * (expo z).re) = QOU.Knot.FiveTwoVolume.VOL_5_2 / Real.pi ∧
      -- the leading coefficient at the complex saddle point
      ((1 + exp (Real.pi * I * z)) ^ 3 = (1 + exp (Real.pi * I * z)) - 1 ∧
        b₁ 0 ^ 2 * (3 - 2 * (1 + exp (Real.pi * I * z))) = 1 + exp (Real.pi * I * z) ∧ b₁ 0 ≠ 0) ∧
      -- the leading coefficient at the real saddle point
      (b₃ 0 = -I * (√(p / (2 * p + 3)) : ℝ) ∧ b₃ 0 ^ 2 * (3 + 2 * p) = -p ∧ b₃ 0 ≠ 0) ∧
      -- the integers: the third series does not occur in its own singular points
      ((∀ n, facM 0 n = facP 0 n ∧ (facR 0 n = 0 ∧ facR' 0 n = 0) ∧ (facR 1 n = -facP 1 n ∧ facR 2 n = -facP 1 n) ∧
        facR' 1 n = -facM 1 n ∧ facR' 2 n = -facM 1 n) ∧ facP 1 0 = -3) ∧
      -- the local form at the singular points
      ∀ s₀ : ℝ, 0 < s₀ → s₀ < δ → ∃ h₁ h₂ h₃ h₄ : ℂ → ℂ,
        (DifferentiableOn ℂ h₁ (Metric.ball 0 s₀) ∧ DifferentiableOn ℂ h₂ (Metric.ball 0 s₀) ∧
          DifferentiableOn ℂ h₃ (Metric.ball 0 s₀) ∧ DifferentiableOn ℂ h₄ (Metric.ball 0 s₀)) ∧
        ∀ ζ ∈ Metric.ball (0 : ℂ) s₀, ζ ∈ slitPlane →
          Φ₁ ζ = b₁ 0 / ζ + B₁ ζ * log ζ + h₁ ζ ∧ Φ₂ ζ = (starRingEnd ℂ) (b₁ 0) / ζ + B₂ ζ * log ζ + h₂ ζ ∧
          Φ₃ ζ = b₃ 0 / ζ + B₃ ζ * log ζ + h₃ ζ ∧ Φ₄ ζ = (starRingEnd ℂ) (b₃ 0) / ζ + B₄ ζ * log ζ + h₄ ζ := by
  obtain ⟨r₀, p0, H⟩ := four_sectors h hG hG' δ0 h1 h2 h3
  obtain ⟨r₁, p1, H1⟩ := borel_plus h hG hG' δ0 h1 h2 h3
  obtain ⟨r₂, p2, H2⟩ := borel_minus h hG hG' δ0 h1 h2 h3
  obtain ⟨r₃, p3, H3⟩ := borel_third h hG hG' δ0 h1 h2
  obtain ⟨r, hr⟩ : ∃ r, r = min (min r₀ r₁) (min r₂ r₃) := ⟨_, rfl⟩
  have r0 : 0 < r := by rw [hr]; positivity
  obtain ⟨⟨a0, a1⟩, a2, a3⟩ : (r ≤ r₀ ∧ r ≤ r₁) ∧ r ≤ r₂ ∧ r ≤ r₃ := by simpa only [le_min_iff] using hr.le
  obtain ⟨⟨Φ₁, Φ₂, Φ₃, Φ₄, ⟨f1, f2⟩, f3, f4⟩, ⟨⟨_, _, S1⟩, _, _, S2⟩, ⟨⟨_, _, S3⟩, _, _, S4⟩, cj⟩ := H r r0 a0
  obtain ⟨b₁, B₁, g1⟩ := H1 r r0 a1 ![Φ₁, Φ₃, Φ₂]
    (Fin.forall_fin_succ.2 ⟨f1, Fin.forall_fin_succ.2 ⟨f3, Fin.forall_fin_succ.2 ⟨f2, fun j => j.elim0⟩⟩⟩)
  obtain ⟨b₂, B₂, g2⟩ := H2 r r0 a2 ![Φ₂, Φ₄, Φ₁]
    (Fin.forall_fin_succ.2 ⟨f2, Fin.forall_fin_succ.2 ⟨f4, Fin.forall_fin_succ.2 ⟨f1, fun j => j.elim0⟩⟩⟩)
  obtain ⟨b₃, B₃, g3⟩ := (H3 r r0 a3).1 ![Φ₄, Φ₂, Φ₁]
    (Fin.forall_fin_succ.2 ⟨f4, Fin.forall_fin_succ.2 ⟨f2, Fin.forall_fin_succ.2 ⟨f1, fun j => j.elim0⟩⟩⟩)
  obtain ⟨b₄, B₄, g4⟩ := (H3 r r0 a3).2 ![Φ₃, Φ₁, Φ₂]
    (Fin.forall_fin_succ.2 ⟨f3, Fin.forall_fin_succ.2 ⟨f1, Fin.forall_fin_succ.2 ⟨f2, fun j => j.elim0⟩⟩⟩)
  clear H H1 H2 H3
  obtain ⟨c2, d2⟩ := borel_conj r0 g1 g2 fun t ht => (cj t ht).1
  obtain ⟨c4, d4⟩ := borel_conj r0 g3 g4 fun t ht => (cj t ht).2
  obtain rfl : b₂ = _ := funext c2
  obtain rfl : b₄ = _ := funext c4
  refine ⟨r, Φ₁, Φ₂, Φ₃, Φ₄, B₁, B₂, B₃, B₄, b₁, b₃, r0, ⟨⟨f1, f2⟩, f3, f4⟩, ⟨g1, g2⟩, ⟨g3, g4⟩, fun ζ hζ => ⟨d2 ζ hζ, d4 ζ hζ⟩,
    expo_volume h, lead_coeff h hG' r0 g1.asymptotic, third_lead h hG hG' r0 g3.asymptotic,
    ⟨fun n => ?_, ?_⟩, fun s₀ s0 s1 => ?_⟩
  · obtain ⟨j1, ⟨j2, j3⟩, ⟨j4, j5⟩, j6, j7⟩ := QCalculus.FiveTwoStokesQSeries.jump_relations ℤ
    refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;>
      simp only [facM, facP, facR, facR', Matrix.cons_val, j1, j2, j3, j4, j5, j6, j7, map_neg, map_zero]
  · have := (QCalculus.FiveTwoStokesQSeries.jump_zero ℤ).2.1.2.1
    rwa [← PowerSeries.coeff_zero_eq_constantCoeff_apply] at this
  obtain ⟨h₁, k1, l1⟩ := borel_local S1 le_rfl g1 f1 s0 s1
  obtain ⟨h₂, k2, l2⟩ := borel_local S2 le_rfl g2 f2 s0 s1
  obtain ⟨h₃, k3, l3⟩ := borel_local S3 le_rfl g3 f3 s0 s1
  obtain ⟨h₄, k4, l4⟩ := borel_local S4 le_rfl g4 f4 s0 s1
  exact ⟨h₁, h₂, h₃, h₄, ⟨k1, k2, k3, k4⟩, fun ζ hζ hs => ⟨l1 ζ hζ hs, l2 ζ hζ hs, l3 ζ hζ hs, l4 ζ hζ hs⟩⟩

end QOU.QCalculus.FiveTwoResurgence
