import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.InnerProductSpace.PiL2
import QOU.Core.FccCrossMultipole

/-!
# The pair multipole bound: two centred isotropic clouds interact as points up to `O(r⁻⁵)`

Analytic layer of step 3 of bean qou-ver3 (block `prop:fcc-site-sum-ball-limit`).

* `pair_multipole` (proved): let `μ` be a probability measure on the ball of radius `ρ₀` in `ℝ³`,
  centred, with isotropic second moment `m·I`. For `|z| ≥ 16ρ₀`, the mutual Coulomb energy
  `∫∫ dμ(x) dμ(y)/|z + x − y|` is `1/|z|` up to `276·(2ρ₀)⁴/|z|⁵`.

Route: pointwise, `1/|z + w| = t3(a, b)/(2|z|) + O(|w|⁴/|z|⁵)` by the ring-level
`QOU.Nuclear.FccBallCoulombLimit.t3_bound`; the truncation `t3` averages to exactly `2`, because its
linear and cubic terms are odd in `w = x − y` (swap `x ↔ y`) and its quadratic term `3a² − b` cancels
on the isotropic second moment. Applied to the cube cross, `ρ₀ = 2`, `m = 1/4`.

No measured value appears.

Archimedean step: T3 pair_multipole
-/

open MeasureTheory Set Real

namespace QOU.Nuclear.FccBallCoulombLimit.Multipole

open QOU.Nuclear.FccBallCoulombLimit

abbrev E3 := EuclideanSpace ℝ (Fin 3)

local notation "⟪" x ", " y "⟫" => @inner ℝ E3 _ x y

variable (μ : Measure E3) [IsProbabilityMeasure μ] (ρ0 : ℝ)

variable {μ ρ0}

/-- **Pair multipole bound.** Let `μ` be a probability measure on the ball of radius `ρ₀`, centred
(`∫⟪v, x⟫ = 0`) with isotropic second moment (`∫⟪v, x⟫² = m‖v‖²`, `∫‖x‖² = 3m`). Then for
`‖z‖ ≥ 16ρ₀` the mutual Coulomb energy of two copies of `μ` at separation `z` is `1/‖z‖` up to
`276·(2ρ₀)⁴/‖z‖⁵`: the dipole, quadrupole and octupole terms vanish. -/
theorem pair_multipole (hsupp : ∀ᵐ x ∂μ, ‖x‖ ≤ ρ0) (m : ℝ)
    (h1 : ∀ v : E3, ∫ x, ⟪v, x⟫ ∂μ = 0) (h2 : ∀ v : E3, ∫ x, ⟪v, x⟫ ^ 2 ∂μ = m * ‖v‖ ^ 2)
    (h3 : ∫ x, ‖x‖ ^ 2 ∂μ = 3 * m) (z : E3) (hz0 : 0 < ‖z‖) (hz : 16 * ρ0 ≤ ‖z‖) :
    |∫ p, 1 / ‖z + (p.1 - p.2)‖ ∂(μ.prod μ) - 1 / ‖z‖| ≤ 276 * (2 * ρ0) ^ 4 / ‖z‖ ^ 5 := by
  have integrable_of_continuous : ∀ (hsupp : ∀ᵐ x ∂μ, ‖x‖ ≤ ρ0) (f : E3 × E3 → ℝ) (hf : Continuous f), Integrable f (μ.prod μ) := by
    intro hsupp f hf
    have hK : IsCompact (Metric.closedBall (0 : E3) ρ0 ×ˢ Metric.closedBall (0 : E3) ρ0) :=
      (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)
    obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hf.continuousOn
    refine Integrable.of_bound hf.aestronglyMeasurable C ?_
    have h1 := (Measure.quasiMeasurePreserving_fst (μ := μ) (ν := μ)).ae hsupp
    have h2 := (Measure.quasiMeasurePreserving_snd (μ := μ) (ν := μ)).ae hsupp
    filter_upwards [h1, h2] with p hp1 hp2
    exact hC p ⟨by simpa using hp1, by simpa using hp2⟩
  have integral_odd : ∀ (f : E3 → ℝ) (hodd : ∀ w, f (-w) = -f w), ∫ p, f (p.1 - p.2) ∂(μ.prod μ) = 0 := by
    intro f hodd
    have h := integral_prod_swap (μ := μ) (ν := μ) (fun p : E3 × E3 => f (p.1 - p.2))
    simp only [Prod.fst_swap, Prod.snd_swap] at h
    have e : (fun p : E3 × E3 => f (p.2 - p.1)) = fun p => -f (p.1 - p.2) := by
      funext p; rw [← hodd, neg_sub]
    rw [e, integral_neg] at h
    linarith
  have integral_inner_sq : ∀ (hsupp : ∀ᵐ x ∂μ, ‖x‖ ≤ ρ0) (m : ℝ) (h1 : ∀ v : E3, ∫ x, ⟪v, x⟫ ∂μ = 0) (h2 : ∀ v : E3, ∫ x, ⟪v, x⟫ ^ 2 ∂μ = m * ‖v‖ ^ 2) (z : E3), ∫ p, ⟪z, p.1 - p.2⟫ ^ 2 ∂(μ.prod μ) = 2 * m * ‖z‖ ^ 2 := by
    intro hsupp m h1 h2 z
    have hI := integrable_of_continuous hsupp
    have e : (fun p : E3 × E3 => ⟪z, p.1 - p.2⟫ ^ 2) = fun p =>
        (⟪z, p.1⟫ ^ 2 + ⟪z, p.2⟫ ^ 2) - 2 * (⟪z, p.1⟫ * ⟪z, p.2⟫) := by
      funext p; rw [inner_sub_right]; ring
    rw [e, integral_sub (hI _ (by fun_prop)) ((hI _ (by fun_prop)).const_mul 2),
      integral_add (hI _ (by fun_prop)) (hI _ (by fun_prop)), integral_const_mul,
      integral_fun_fst (fun x => ⟪z, x⟫ ^ 2), integral_fun_snd (fun x => ⟪z, x⟫ ^ 2),
      integral_prod_mul (fun x => ⟪z, x⟫) (fun x => ⟪z, x⟫), h1, h2]
    simp; ring
  have integral_norm_sub_sq : ∀ (hsupp : ∀ᵐ x ∂μ, ‖x‖ ≤ ρ0) (m : ℝ) (h1 : ∀ v : E3, ∫ x, ⟪v, x⟫ ∂μ = 0) (h3 : ∫ x, ‖x‖ ^ 2 ∂μ = 3 * m), ∫ p, ‖p.1 - p.2‖ ^ 2 ∂(μ.prod μ) = 6 * m := by
    intro hsupp m h1 h3
    have hI := integrable_of_continuous hsupp
    have e : (fun p : E3 × E3 => ‖p.1 - p.2‖ ^ 2) = fun p =>
        (‖p.1‖ ^ 2 + ‖p.2‖ ^ 2) - 2 * ⟪p.1, p.2⟫ := by
      funext p; rw [norm_sub_sq_real]; ring
    have hxy : ∫ p, ⟪p.1, p.2⟫ ∂(μ.prod μ) = 0 := by
      rw [integral_prod _ (hI _ (by fun_prop))]
      simp [h1]
    rw [e, integral_sub (hI _ (by fun_prop)) ((hI _ (by fun_prop)).const_mul 2),
      integral_add (hI _ (by fun_prop)) (hI _ (by fun_prop)), integral_const_mul, hxy,
      integral_fun_fst (fun x => ‖x‖ ^ 2), integral_fun_snd (fun x => ‖x‖ ^ 2), h3]
    simp; ring
  set r := ‖z‖ with hr
  have hI := integrable_of_continuous hsupp
  have hsupp2 : ∀ᵐ p ∂(μ.prod μ), ‖p.1 - p.2‖ ≤ 2 * ρ0 := by
    have h1' := (Measure.quasiMeasurePreserving_fst (μ := μ) (ν := μ)).ae hsupp
    have h2' := (Measure.quasiMeasurePreserving_snd (μ := μ) (ν := μ)).ae hsupp
    filter_upwards [h1', h2'] with p hp1 hp2
    calc ‖p.1 - p.2‖ ≤ ‖p.1‖ + ‖p.2‖ := norm_sub_le _ _
      _ ≤ 2 * ρ0 := by linarith
  -- the truncated tower and its average
  let A : E3 → ℝ := fun w => ⟪z, w⟫ / r ^ 2
  let B : E3 → ℝ := fun w => ‖w‖ ^ 2 / r ^ 2
  let T : E3 → ℝ := fun w => t3 (A w) (B w) / (2 * r)
  have hT_avg : ∫ p, T (p.1 - p.2) ∂(μ.prod μ) = 1 / r := by
    let g : E3 → ℝ := fun w => -2 * A w + 3 * A w * B w - 5 * A w ^ 3
    let h : E3 → ℝ := fun w => 3 * A w ^ 2 - B w
    have eT : ∀ w, T w = 1 / r + (g w + h w) / (2 * r) := by
      intro w; simp only [T, g, h, t3]; field_simp; ring
    have hg : ∫ p, g (p.1 - p.2) ∂(μ.prod μ) = 0 := by
      apply integral_odd
      intro w; simp only [g, A, B, inner_neg_right, norm_neg]; ring
    have hh : ∫ p, h (p.1 - p.2) ∂(μ.prod μ) = 0 := by
      have e : (fun p : E3 × E3 => h (p.1 - p.2)) = fun p =>
          (3 / r ^ 4) * ⟪z, p.1 - p.2⟫ ^ 2 - (1 / r ^ 2) * ‖p.1 - p.2‖ ^ 2 := by
        funext p; simp only [h, A, B]; field_simp
      rw [e, integral_sub ((hI _ (by fun_prop)).const_mul _) ((hI _ (by fun_prop)).const_mul _),
        integral_const_mul, integral_const_mul, integral_inner_sq hsupp m h1 h2,
        integral_norm_sub_sq hsupp m h1 h3]
      field_simp; ring
    simp_rw [eT]
    rw [integral_add (integrable_const _) ((hI _ (by fun_prop)).div_const _), integral_const,
      integral_div, integral_add (hI _ (by fun_prop)) (hI _ (by fun_prop)), hg, hh]
    simp
  -- the pointwise bound
  have hpt : ∀ᵐ p ∂(μ.prod μ), ‖1 / ‖z + (p.1 - p.2)‖ - T (p.1 - p.2)‖ ≤
      276 * (2 * ρ0) ^ 4 / r ^ 5 := by
    filter_upwards [hsupp2] with p hp
    set w := p.1 - p.2
    set e := ‖w‖ / r
    set s := ‖z + w‖ / r
    have he0 : 0 ≤ e := by positivity
    have he8 : 8 * e ≤ 1 := by
      simp only [e]; rw [mul_div_assoc', div_le_one hz0]; linarith
    have hae : |A w| ≤ e := by
      simp only [A, e, abs_div, abs_of_pos (by positivity : (0:ℝ) < r ^ 2)]
      rw [div_le_div_iff₀ (by positivity) hz0]
      calc |⟪z, w⟫| * r ≤ (r * ‖w‖) * r := by gcongr; exact abs_real_inner_le_norm z w
        _ = ‖w‖ * r ^ 2 := by ring
    have hbe : B w = e ^ 2 := by simp only [B, e]; field_simp
    have hss : s ^ 2 = 1 + (2 * A w + B w) := by
      simp only [s, A, B]; rw [div_pow, norm_add_sq_real]; field_simp; ring
    have hs0 : 0 ≤ s := by positivity
    have hb := t3_bound (A w) (B w) s e hs0 hss he0 hae (by rw [hbe]; positivity) hbe.le he8
    have hs_half : 1 / 2 ≤ s := by
      have hA := abs_le.mp hae
      nlinarith [sq_nonneg e, sq_nonneg (s - 1 / 2)]
    have hzw : ‖z + w‖ = r * s := by simp only [s]; field_simp
    have hdiff : 1 / ‖z + w‖ - T w = (2 - s * t3 (A w) (B w)) / (2 * r * s) := by
      rw [hzw]; simp only [T]; field_simp
    rw [Real.norm_eq_abs, hdiff, abs_div, abs_of_pos (by positivity : 0 < 2 * r * s)]
    have hw : ‖w‖ ≤ 2 * ρ0 := hp
    have he4 : e ^ 4 ≤ (2 * ρ0) ^ 4 / r ^ 4 := by
      simp only [e]; rw [div_pow]; gcongr
    rw [div_le_iff₀ (by positivity)]
    calc |2 - s * t3 (A w) (B w)| ≤ 276 * e ^ 4 := hb
      _ ≤ 276 * ((2 * ρ0) ^ 4 / r ^ 4) := by gcongr
      _ ≤ 276 * (2 * ρ0) ^ 4 / r ^ 5 * (2 * r * s) := by
          rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
          have : (0:ℝ) ≤ 276 * (2 * ρ0) ^ 4 := by positivity
          field_simp
          nlinarith [mul_le_mul_of_nonneg_left hs_half this]
  -- integrability of the Coulomb kernel on the support
  have hfint : Integrable (fun p : E3 × E3 => 1 / ‖z + (p.1 - p.2)‖) (μ.prod μ) := by
    refine Integrable.of_bound
      (measurable_const.div (by fun_prop : Measurable fun p : E3 × E3 => ‖z + (p.1 - p.2)‖)).aestronglyMeasurable
      (2 / r) ?_
    filter_upwards [hsupp2] with p hp
    have hlow : r / 2 ≤ ‖z + (p.1 - p.2)‖ := by
      have := norm_sub_norm_le z (-(p.1 - p.2))
      rw [norm_neg, sub_neg_eq_add] at this
      linarith
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), div_le_div_iff₀ (by linarith) hz0]
    linarith
  have hTint : Integrable (fun p : E3 × E3 => T (p.1 - p.2)) (μ.prod μ) :=
    hI _ (by simp only [T, A, B, t3]; fun_prop)
  rw [← hT_avg, ← integral_sub hfint hTint, ← Real.norm_eq_abs]
  calc ‖∫ p, (1 / ‖z + (p.1 - p.2)‖ - T (p.1 - p.2)) ∂(μ.prod μ)‖
      ≤ 276 * (2 * ρ0) ^ 4 / r ^ 5 * (μ.prod μ).real univ := norm_integral_le_of_norm_le_const hpt
    _ = 276 * (2 * ρ0) ^ 4 / r ^ 5 := by simp

end QOU.Nuclear.FccBallCoulombLimit.Multipole
