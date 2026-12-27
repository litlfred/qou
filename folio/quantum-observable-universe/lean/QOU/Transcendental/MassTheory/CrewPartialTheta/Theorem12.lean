import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem12.TendstoDivSector

/-!
# Resurgence of partial theta series: Theorem 1.2

-- Ref: [crew-fantini-goswami-osburn-wheeler2023] S. Crew, A. Fantini, A. Goswami, R. Osburn,
-- C. Wheeler, *Resurgence and partial theta series*, arXiv:2304.07001v3, Theorem 1.2.

The source computes the median sum by a contour deformation from the explicit Borel transform. The
proof here goes the other way. The theta series of `f` and its transformation formula give each
lateral Borel sum as an integral along a ray, and the mean of the two rays is the partial theta
series
`Σ n f(n) exp(-n²/(bx))` itself. The limits, the natural boundary and formula (3) are then
statements
on this one series.

Departures from the printed text:

* (a) The limits in (2) and (3) need the strange identity which the source assumes before the
theorem.
  They fail without it: for `M = 5`, `k₁ = 1`, `k₂ = 2`, `b = 5` the mean value of `f(n) e(n²/5)`
  is not
  zero, and the series has no limit at `1`. The theorem states what is used, the existence of the
  vertical limits.
* (b) The set of singular points is printed with "or" between two conditions of non-divisibility.
  The product `f̃(ℓ)` of two sines is not zero when both hold. The theorem uses `f̃(ℓ) ≠ 0`.

Archimedean step: T2 resurgence_partial_theta
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- **Theorem 1.2** of S. Crew, A. Fantini, A. Goswami, R. Osburn, C. Wheeler, *Resurgence and
partial theta series*. Here `f = ggen M k₁ k₂ c`, `f̃ = ftilde M k₁ k₂`, `pts ν a b g` is the
    partial
theta series `θ^{(ν)}_{a,b,g}`, and `formalSeries M b f` is the series `𝓕_f`, in powers of `1/x`.

The source assumes a strange identity `Φ_f(q) "=" θ^{(1)}_{a,b,f}(q)`. The proof uses only one
consequence of it, the hypothesis `hlim`: at every rational number `α ≠ 0` the series
`θ^{(1)}_{a,b,f}` has a vertical limit. This hypothesis is necessary for the limits in (2) and (3).

1. The Borel transform of `𝓕_f` is resurgent: its germ continues along every path which avoids the
   closed discrete set of the points `b π² ℓ² / M²` with `f̃(ℓ) ≠ 0`. It has the explicit
   formula of the source.
2. The median resummation `S` exists and is analytic for `Re x > 0`; it is the normalised partial
   theta series; it has radial limits at the points of `(1/2πi) ℚ`; and it does not continue
   analytically to a neighbourhood of any point of the imaginary axis.
3. For a rational number `α ≠ 0` the value of `S` at `-1/(2πiα)` is given by formula (1.13) of the
   source. The integral converges, and the value `Θ` of `θ^{(1)}_{0,4M²,f̃}` at `-b/α` is a limit.

Cited result: arxiv-2304.07001v3#theorem:1.2 -/
theorem resurgence_partial_theta (h0 : 0 < k₁) (h1 : k₁ < k₂) (h2 : 2 * k₂ < M) (hc : c ≠ 0)
    (a : ℕ) {b : ℕ} (hb : 0 < b)
    (hlim : ∀ α : ℚ, α ≠ 0 → ∃ L, Tendsto
      (fun t : ℝ => pts 1 a b (ggen M k₁ k₂ c) (α + I * t)) (𝓝[>] 0) (𝓝 L)) :
    (∃ G : ℂ → ℂ, HasGerm (borelSeries (formalSeries M b (ggen M k₁ k₂ c))) G ∧
      IsResurgentGerm G {p | ∃ l : ℕ, 0 < l ∧ ftilde M k₁ k₂ l ≠ 0 ∧
        p = b * (l ^ 2 * π ^ 2 / M ^ 2)} ∧
      ∀ p : ℂ, p.re < b * π ^ 2 / M ^ 2 → HasSum (fun l : ℕ => 3 * π * c / (M ^ 2 * b) *
        (l * ftilde M k₁ k₂ l / (l ^ 2 * π ^ 2 / M ^ 2 - p / b) ^ (5 / 2 : ℂ))) (G p)) ∧
    ∃ S : ℂ → ℂ,
      ((∀ x : ℂ, 0 < x.re → IsMedianResummation (formalSeries M b (ggen M k₁ k₂ c)) x (S x) ∧
          S x = exp (-(a / (b * x))) * pts 1 a b (ggen M k₁ k₂ c) (I / (2 * π * x))) ∧
        AnalyticOnNhd ℂ S {x | 0 < x.re} ∧
        (∀ r : ℚ, ∃ L, HasRadialLimit S (r / (2 * π * I)) L) ∧
        ∀ x₀ : ℂ, x₀.re = 0 → ∀ E : ℂ → ℂ, AnalyticAt ℂ E x₀ →
          ¬ ∀ᶠ x in 𝓝 x₀, 0 < x.re → E x = S x) ∧
      ∀ α : ℚ, α ≠ 0 →
        IntegrableOn (fun y : ℝ => pts 0 0 (4 * M ^ 2) (ftilde M k₁ k₂) (b * (I * y)) /
          (1 / α + I * y) ^ (3 / 2 : ℂ) * I) (Ioi 0) ∧
        ∃ Θ : ℂ, (∀ δ : ℝ, 0 < δ → Tendsto
            (fun u => pts 1 0 (4 * M ^ 2) (ftilde M k₁ k₂) (-b / α + u)) (𝓝[sector δ] 0) (𝓝 Θ)) ∧
          HasRadialLimit S (-1 / (2 * π * I * α))
            (c * b * exp (π * I / 4) / (M * π * (I * α) ^ (3 / 2 : ℂ)) *
              (∫ y in Ioi (0 : ℝ), pts 0 0 (4 * M ^ 2) (ftilde M k₁ k₂) (b * (I * y)) /
                (1 / α + I * y) ^ (3 / 2 : ℂ) * I) +
              (b / (I * α)) ^ (3 / 2 : ℂ) * (Real.sqrt 2 * c / M ^ 2) * Θ) := by
  set f : ℤ → ℂ := ggen M k₁ k₂ (c : ℂ) with hf
  have h : EvenPeriodic M f := evenPeriodic_ggen h0 h1 h2
  have hM : 0 < M := h.pos
  have hMc : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'
  have hMr : (0 : ℝ) < M := by exact_mod_cast hM
  have hbc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  have hbq : (b : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
  have hcc : (c : ℂ) ≠ 0 := by exact_mod_cast hc
  have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hfour : ∀ l, four M f l = -4 * c * ftilde M k₁ k₂ l := four_ggen h0 h1 h2
  have hg : ∃ n : ℕ, f n ≠ 0 := ⟨k₁, ggen_ne_zero hcc⟩
  -- the limits at the rational points
  have hrat : ∀ α : ℚ, α ≠ 0 → ∃ L, Tendsto (fun t : ℝ => partialTheta f ((α / b : ℚ) + I * t))
      (𝓝[>] 0) (𝓝 L) := fun α hα => (hlim α hα).elim fun L hL => vertical_limit a hb α hL
  refine ⟨⟨borelFn M b f, hasGerm_borelFn hM hb f, ?_, fun p hp => hasSum_borel h0 h1 h2 hb hp⟩,
    fun x => partialTheta f (toUpper b x), ⟨fun x hx => ⟨h.isMedianResummation hb hx, ?_⟩,
      h.analytic_right hb, fun r => ?_, fun x₀ hx₀ E hE => h.natural_boundary hg hb hx₀ hE⟩,
    fun α hα => ?_⟩
  · convert isResurgentGerm_borelFn hM hb f using 1
    ext p
    simp only [singularSet, mem_setOf_eq, hfour, pole]
    refine exists_congr fun l => and_congr_right fun _ => and_congr ?_ ?_
    · simp [hcc]
    · push_cast; rw [show (b * (l ^ 2 * π ^ 2 / M ^ 2) : ℂ) = b * π ^ 2 * l ^ 2 / M ^ 2 by ring]
  · have hx0 : x ≠ 0 := fun h => by simp [h] at hx
    beta_reduce
    rw [pts, ← mul_assoc, ← exp_add, show -(a / (b * x)) + -(2 * π * I * a * (I / (2 * π * x)) / b)
        =
      (0 : ℂ) by field_simp; rw [I_sq]; ring, exp_zero, one_mul, partialTheta, toUpper,
      Nat.cast_one, show (-(1 / 2) : ℝ) = -1 / 2 by ring, div_div,
      show (2 * π * x * b : ℂ) = 2 * π * b * x by ring]
  · rcases eq_or_ne r 0 with rfl | hr
    · exact ⟨0, by simpa using h.radialLimit_zero hb⟩
    · have hrc : (r : ℂ) ≠ 0 := by exact_mod_cast hr
      obtain ⟨L, hL⟩ := hrat (-1 / r) (div_ne_zero (by norm_num) hr)
      refine ⟨L, ?_⟩
      convert radial_of_vertical h hb (div_ne_zero (by norm_num) hr : -1 / r ≠ 0) hL using 1
      push_cast; field_simp
  · have hαc : (α : ℂ) ≠ 0 := by exact_mod_cast hα
    have hαr : (α : ℝ) ≠ 0 := by exact_mod_cast hα
    have hr0 : α / b ≠ 0 := div_ne_zero hα hbq
    -- the integrand in the two forms
    have hint : ∀ y ∈ Ioi (0 : ℝ), pts 0 0 (4 * M ^ 2) (ftilde M k₁ k₂) (b * (I * y)) /
        (1 / α + I * y) ^ (3 / 2 : ℂ) * I = -(I * α) ^ (3 / 2 : ℂ) * exp (-(π / 4 * I)) / (4 * c) *
          (theta (four M f) (I * (b * y) / (4 * M ^ 2)) *
            (1 + I * (α : ℝ) * y) ^ ((-3 / 2 : ℝ) : ℂ)) := fun y hy => by
      have hP : (I * α : ℂ) ^ (3 / 2 : ℂ) ≠ 0 := by
        rw [cpow_def_of_ne_zero (mul_ne_zero I_ne_zero hαc)]; exact exp_ne_zero _
      have e1 : theta (four M f) (I * (b * y) / (4 * M ^ 2)) = -4 * c *
          theta (ftilde M k₁ k₂) (I * (b * y) / (4 * M ^ 2)) := qser_smul _ hfour _ _
      rw [← pow_split hαr hy, e1, pts_zero, exp_neg,
        show (b * (I * y) / (4 * M ^ 2 : ℕ) : ℂ) = I * (b * y) / (4 * M ^ 2) by push_cast; ring]
      have := exp_ne_zero (π / 4 * I)
      rw [show ((α : ℝ) : ℂ) = (α : ℂ) by push_cast; rfl]
      field_simp
    refine ⟨IntegrableOn.congr_fun ((integrable_theta h hb α).const_mul _)
      (fun y hy => (hint y hy).symm) measurableSet_Ioi, ?_⟩
    obtain ⟨L, hL⟩ := hrat α hα
    obtain ⟨T, hT, hS⟩ := h.limit_formula hr0 hL
    refine ⟨T / (-4 * c), fun δ hδ => ?_, ?_⟩
    · -- the dual limit
      have h5 := tendsto_div_sector (k := 4 * M ^ 2) (by positivity) δ
      refine (((hT δ hδ).comp h5).div_const (-4 * c)).congr fun u => ?_
      have e1 : ∀ w, partialTheta (four M f) w = -4 * c * partialTheta (ftilde M k₁ k₂) w :=
        fun w => qser_smul _ hfour _ _
      rw [Function.comp, e1, pts_one, mul_div_cancel_left₀ _ (by simp [hcc]), flipRat]
      congr 1; push_cast; field_simp
    · have hS' := radial_of_vertical h hb hα hL
      convert hS' using 1
      rw [hS, setIntegral_congr_fun measurableSet_Ioi hint, integral_const_mul]
      have e3 := h.ray_vertical hb ((α / b : ℚ) : ℝ)
      rw [show ((((α / b : ℚ) : ℝ) : ℂ) * b) = ((α : ℝ) : ℂ) by push_cast; field_simp] at e3
      rw [show (((α / b : ℚ) : ℂ)) = (((α / b : ℚ) : ℝ) : ℂ) by push_cast; rfl, e3, medConst_eq]
      generalize (∫ y in Ioi (0 : ℝ), _ : ℂ) = J
      have hP : (I * α : ℂ) ^ (3 / 2 : ℂ) ≠ 0 := by
        rw [cpow_def_of_ne_zero (mul_ne_zero I_ne_zero hαc)]; exact exp_ne_zero _
      have h2' : (Real.sqrt 2 : ℂ) ^ 2 = 2 := by
        rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
      have h20 : (Real.sqrt 2 : ℂ) ≠ 0 := fun h => by rw [h] at h2'; norm_num at h2'
      have h6 : (1 / (I * (((α / b : ℚ) : ℝ) : ℂ)) : ℂ) = b / (I * α) := by push_cast; field_simp
      rw [h6, exp_neg, show (π * I / 4 : ℂ) = π / 4 * I by ring]
      have := exp_ne_zero (π / 4 * I)
      have hE : exp (π / 4 * I) ^ 2 = I := by
        rw [← exp_nat_mul, show ((2 : ℕ) : ℂ) * (π / 4 * I) = π / 2 * I by push_cast; ring,
          exp_pi_div_two_mul_I]
      generalize (b / (I * α) : ℂ) ^ (3 / 2 : ℂ) = W
      generalize hEE : exp (π / 4 * I) = X at *
      field_simp
      linear_combination (-4 * b * M * J * I) * hE -
        (2 * Real.sqrt 2 * π * W * T + 2 * b * M * J) * h2' - 4 * b * M * J * I_sq

end QOU.MassTheory.CrewPartialTheta
