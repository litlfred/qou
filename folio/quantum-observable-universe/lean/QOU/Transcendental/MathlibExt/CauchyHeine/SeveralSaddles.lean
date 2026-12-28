import QOU.Transcendental.MathlibExt.CauchyHeine.ExistsBorelData
import QOU.Transcendental.MathlibExt.CauchyHeine.BorelStrip
import QOU.Transcendental.MathlibExt.CauchyHeine.ShiftedPieces
import QOU.Transcendental.MathlibExt.CauchyHeine.TemperedRay
import QOU.Transcendental.MathlibExt.CauchyHeine.SlitContinuation

/-!
# The singularities of a Borel transform when several functions are involved

This continues `FurtherSingularities.lean`. There every jump of `L` is expressed by `L` itself. Now the jumps may
involve other functions: on `ℝ₊`

`U(t) − D(t) = κ e^{−a/t} G(−t)`,

and on `iℝ₊` the difference `L − U` is, up to `O(e^{(ε − W)/t})`, a finite sum of terms

`p e^{ic/t} F(± it)`.

`G` and every `F` are holomorphic on the left half disc, with at most a power growth at `0`. The Laplace integral of
such a function over `−ℝ₊` extends to a function on the plane without `(−∞, 0]` (`laplace_slit`), called a slit
continuation here. The theorem says that the Borel transform of `L` is a sum of translates of these continuations,
up to a function that is holomorphic for `−A < Im ζ < W`:

`2πi B(ζ) = κ Φ_G(a − ζ) − ∑ ± p Φ_F(±(ζ − c)) + (holomorphic)`.

So the singular points of `B` in the strip are `a` and the shifts `c`. This is the form in which the perturbative
series of a state integral with several saddle points resurge in one another.

Archimedean step: T3 borel_eq_sum_slit
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The Borel transform of `L` is a sum of translates of slit continuations**, of `G` and of the functions `F j` that
occur in the jumps, up to a function holomorphic on the strip `−A < Im ζ < W`. The first singularity on the real axis is at
`a₁ ≥ a`. -/
theorem borel_eq_sum_slit {r A a a₁ : ℝ} {κ : ℂ} {L U D G Φ₀ : ℂ → ℂ} (S : Sectors r A a L U D) (haA : a ≤ A) (ha₁ : a ≤ a₁)
    (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a₁ / t)) * G (-(t : ℂ))) (h₀ : IsSlitContinuation (r / 2) G Φ₀)
    {ι : Type*} {F Φ : ι → ℂ → ℂ} {σ : ι → ℤˣ} {p c : ι → ℂ} (hΦ : ∀ j, IsSlitContinuation (r / 2) (F j) (Φ j))
    (dF : ∀ j, ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → DifferentiableAt ℂ (F j) τ)
    (hF : ∀ j, ∃ (K : ℕ) (C : ℝ), ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → ‖τ ^ K * F j τ‖ ≤ C) :
    ∃ (b : ℕ → ℂ) (B : ℂ → ℂ),
      (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, b n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
      DifferentiableOn ℂ B (Metric.ball 0 a) ∧
      (∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => b (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
      ∀ (J : Finset ι) (W : ℝ),
        (∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
          ‖L (t * I) - U (t * I) - ∑ j ∈ J, p j * (exp (I * c j * (t : ℂ)⁻¹) * F j (t * (((σ j : ℤ) : ℂ) * I)))‖ ≤
            C * Real.exp ((ε - W) / t)) →
        ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | -A < ζ.im ∧ ζ.im < W} ∧
          ∀ ζ ∈ Metric.ball (0 : ℂ) a, ζ.im < W → (∀ j ∈ J, ζ.im < (c j).im) →
            B ζ = H ζ + (2 * Real.pi * I)⁻¹ * (κ * Φ₀ (a₁ - ζ) -
              ∑ j ∈ J, ((σ j : ℤ) : ℂ) * p j * Φ j (((σ j : ℤ) : ℂ) * (ζ - c j))) := by
  have hr := S.r_pos
  have hr2 : 0 < r / 2 := by linarith
  obtain ⟨b, B, asy, dB, sB, pB, -⟩ := exists_borel_data S haA
  refine ⟨b, B, asy, dB, sB, fun J W jump => ?_⟩
  obtain ⟨H, dH, eH⟩ := borel_strip S haA (κ := κ) (G := fun τ => exp ((a₁ - a) / τ) * G τ) fun t ht => by
    have : exp (-(a₁ / t) : ℂ) = exp (-(a / t)) * exp ((a₁ - a) / (-(t : ℂ))) := by
      rw [← exp_add]; congr 1; rw [div_neg]; ring
    rw [hκ t ht, this]; ring
  have mV : AEStronglyMeasurable (fun t : ℝ => L (t * I) - U (t * I)) (volume.restrict (Ioc 0 (r / 2))) := by
    refine ContinuousOn.aestronglyMeasurable (fun t ht => ?_) measurableSet_Ioc
    have t0 : (t : ℂ) * I ≠ 0 := mul_ne_zero (by exact_mod_cast ht.1.ne') I_ne_zero
    have tr : ‖(t : ℂ) * I‖ ≤ r := by
      rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.1.le]; linarith [ht.2]
    have d1 := (S.diffL _ t0 tr (by simp)).continuousAt.comp (f := fun t : ℝ => (t : ℂ) * I) (by fun_prop)
    have d2 := (S.diffU _ t0 tr (by simp) (by simpa using ht.1.le)).continuousAt.comp
      (f := fun t : ℝ => (t : ℂ) * I) (by fun_prop)
    exact (d1.sub d2).continuousWithinAt
  have ray : ∀ j, AEStronglyMeasurable (fun t : ℝ => F j (t * (((σ j : ℤ) : ℂ) * I))) (volume.restrict (Ioc 0 (r / 2))) ∧
      ∀ ε : ℝ, 0 < ε → ∃ C' : ℝ, ∀ t ∈ Ioc 0 (r / 2), ‖F j (t * (((σ j : ℤ) : ℂ) * I))‖ ≤ C' * Real.exp (ε / t) := fun j => by
    obtain ⟨K, C, hC⟩ := hF j
    exact tempered_ray (u := ((σ j : ℤ) : ℂ) * I)
      (by rcases Int.units_eq_one_or (σ j) with h | h <;> simp [h])
      (by rcases Int.units_eq_one_or (σ j) with h | h <;> simp [h]) (dF j) hC
  obtain ⟨H', dH', eH'⟩ := shifted_pieces J (p := p) (c := c) mV (fun j => (ray j).1) (fun j => (ray j).2) jump
  choose k dk ek using fun j => (hΦ j).2.2
  obtain ⟨R, dR, hR⟩ : ∃ R : ℂ → ℂ, Differentiable ℂ R ∧ ∀ ζ, R ζ =
      ∑ j ∈ J, p j * k j (σ j) (((σ j : ℤ) : ℂ) * (ζ - c j)) :=
    ⟨_, Differentiable.fun_sum fun j _ => ((dk j (σ j)).comp
      (f := fun ζ : ℂ => ((σ j : ℤ) : ℂ) * (ζ - c j)) (by fun_prop)).const_mul _, fun _ => rfl⟩
  refine ⟨fun ζ => (2 * Real.pi * I : ℂ)⁻¹ * (-I * (H' ζ + R ζ) + H ζ),
    (((((dH'.mono fun ζ hζ => hζ.2).add dR.differentiableOn).const_mul _).add
      (dH.mono fun ζ hζ => hζ.1)).const_mul _), fun ζ hζ hW hc => ?_⟩
  have za : 0 < ((a₁ : ℂ) - ζ).re := by
    have := (abs_re_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ)
    rw [sub_re, ofReal_re]; linarith [le_abs_self ζ.re]
  have eq : ∀ j ∈ J, p j * (∫ t in Ioc 0 (r / 2), F j (t * (((σ j : ℤ) : ℂ) * I)) *
        (exp (-(I * (ζ - c j) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) =
      -I * (((σ j : ℤ) : ℂ) * p j * Φ j (((σ j : ℤ) : ℂ) * (ζ - c j))) +
        p j * k j (σ j) (((σ j : ℤ) : ℂ) * (ζ - c j)) := fun j hj => by
    rw [ek j (σ j) (ζ - c j) (by rw [sub_im]; linarith [hc j hj])]; ring
  have e₁ : ∫ t in Ioc 0 (r / 2), (exp ((a₁ - a) / (-(t : ℂ))) * G (-(t : ℂ))) * (exp (-((a - ζ) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
      ∫ t in Ioc 0 (r / 2), G (-(t : ℂ)) * (exp (-((a₁ - ζ) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    have : exp (-((a₁ - ζ) * (t : ℂ)⁻¹)) = exp ((a₁ - a) / (-(t : ℂ))) * exp (-((a - ζ) * (t : ℂ)⁻¹)) := by
      rw [← exp_add]; congr 1; rw [div_neg]; ring
    simp only
    rw [this]; ring
  simp only
  rw [pB, eH ζ hζ, e₁, eH' ζ hW hc, Finset.sum_congr rfl eq, Finset.sum_add_distrib, ← hR, h₀.2.1 _ za, ← Finset.mul_sum]
  linear_combination -(2 * Real.pi * I : ℂ)⁻¹ * (∑ j ∈ J,
    ((σ j : ℤ) : ℂ) * p j * Φ j (((σ j : ℤ) : ℂ) * (ζ - c j))) * -I_sq

end Complex.CauchyHeine
