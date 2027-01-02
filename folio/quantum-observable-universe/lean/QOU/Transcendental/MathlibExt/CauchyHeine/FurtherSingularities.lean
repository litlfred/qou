import QOU.Transcendental.MathlibExt.CauchyHeine.ExistsBorelData
import QOU.Transcendental.MathlibExt.CauchyHeine.BorelStrip
import QOU.Transcendental.MathlibExt.CauchyHeine.FurtherPieces
import QOU.Transcendental.MathlibExt.CauchyHeine.LaplaceSlit
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# All singularities of a Borel transform in the upper half plane

This continues `CauchyHeine.lean`. There the Borel transform `B` of the asymptotic series of `L` has its first
singularity at `a`, from the jump `U − D` on `ℝ₊`. Now the jump on `iℝ₊` is known as well, as a series

`(L − U)(it) = ∑ e^{−(n+1)ω/t} (pₙ L(it) + sₙ e^{ia/t} L(−it))`.

Then `B` is a sum of translates of one function `Φ`, up to a function that is holomorphic on `−A < Im ζ < (N+1)ω`:

`2πi B(ζ) = κ Φ(a − ζ) − ∑ (pₙ Φ(ζ − (n+1)ωi) − sₙ Φ(a + (n+1)ωi − ζ)) + (holomorphic)`.

`Φ` is holomorphic on the plane without `(−∞, 0]`, and at `0` it is `c₀/δ + B(δ) log δ` up to a holomorphic function.
So `B` continues to the half plane `Im ζ > −A` without horizontal rays. The rays start at `a`, at `(n+1)ωi` and at
`a + (n+1)ωi`, and there `B` has singularities with the Stokes constants `κ`, `pₙ` and `sₙ`.

*Why.* `Φ` is the Laplace integral of `L` over `−ℝ₊`. Turning the ray to `iℝ₊` or `−iℝ₊`, inside the left half plane
where `L` is holomorphic, extends it to the slit plane (`laplace_slit`). In the integral over `iℝ₊` the factor
`e^{−(n+1)ω/t}` moves the parameter by `(n+1)ωi`, and `e^{ia/t}` moves it by `a` (`further_pieces`). The rest of `B` is
holomorphic on the strip (`borel_strip`).

Archimedean step: T3 exists_further_singularities
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The Borel transform as a sum of translates of one function on the slit plane.** -/
theorem exists_further_singularities {r A a ω : ℝ} {κ : ℂ} {L U D : ℂ → ℂ} {p s : ℕ → ℂ}
    (S : Sectors r A a L U D) (haA : a ≤ A) (hω : 0 < ω)
    (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a / t)) * L (-(t : ℂ)))
    (jump : ∀ (N : ℕ) (ε : ℝ), 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
      ‖L (t * I) - U (t * I) - ∑ n ∈ Finset.range N, exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) *
        (p n * L (t * I) + s n * exp (I * a * (t : ℂ)⁻¹) * L (t * -I))‖ ≤ C * Real.exp ((ε - (N + 1) * ω) / t)) :
    ∃ (c : ℕ → ℂ) (B Φ : ℂ → ℂ),
      (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
      DifferentiableOn ℂ B (Metric.ball 0 a) ∧
      (∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
      DifferentiableOn ℂ Φ slitPlane ∧
      (∀ s₀ : ℝ, 0 < s₀ → s₀ < a → ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 s₀) ∧
        ∀ δ ∈ Metric.ball (0 : ℂ) s₀, δ ∈ slitPlane → Φ δ = c 0 / δ + B δ * log δ + h δ) ∧
      ∀ N : ℕ, ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | -A < ζ.im ∧ ζ.im < (N + 1) * ω} ∧
        ∀ ζ ∈ Metric.ball (0 : ℂ) a, ζ.im < ω → B ζ = H ζ + (2 * Real.pi * I)⁻¹ * (κ * Φ (a - ζ) -
          ∑ n ∈ Finset.range N, (p n * Φ (ζ - ((n + 1) * ω : ℝ) * I) - s n * Φ (a + ((n + 1) * ω : ℝ) * I - ζ))) := by
  have hr := S.r_pos
  have hr2 : 0 < r / 2 := by linarith
  obtain ⟨c, B, asy, dB, sB, pB, loc⟩ := exists_borel_data S haA
  obtain ⟨K, C, tem⟩ := S.tempered
  have dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → DifferentiableAt ℂ L τ := fun τ h0 h1 h2 =>
    S.diffL τ h0 (h1.trans (by linarith)) h2
  have hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C := fun τ h0 h1 h2 =>
    (tem τ h0 (h1.trans (by linarith))).1 h2
  obtain ⟨Φ, k, l, dΦ, dk, dl, e0, e1, e2⟩ := laplace_slit hr2 dL hC
  refine ⟨c, B, Φ, asy, dB, sB, dΦ, fun s₀ h0 h1 => ?_, fun N => ?_⟩
  · obtain ⟨h, dh, hh⟩ := loc s₀ h0 h1
    refine ⟨h, dh, ?_⟩
    have o : IsOpen (Metric.ball (0 : ℂ) s₀ ∩ slitPlane) := Metric.isOpen_ball.inter isOpen_slitPlane
    have pm : ((s₀ / 2 : ℝ) : ℂ) ∈ Metric.ball (0 : ℂ) s₀ ∩ slitPlane :=
      ⟨by rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (by linarith)]; linarith,
        ofReal_mem_slitPlane.2 (by linarith)⟩
    have st : StarConvex ℝ ((s₀ / 2 : ℝ) : ℂ) (Metric.ball (0 : ℂ) s₀ ∩ slitPlane) :=
      StarConvex.inter ((convex_ball (0 : ℂ) s₀).starConvex pm.1) (starConvex_ofReal_slitPlane (by linarith))
    have pc := (st.isPathConnected pm).isConnected.isPreconnected
    have d1 : DifferentiableOn ℂ (fun δ => c 0 / δ + B δ * log δ + h δ) (Metric.ball (0 : ℂ) s₀ ∩ slitPlane) :=
      fun δ hδ => (((differentiableAt_const (c 0)).div differentiableAt_id
        (slitPlane_ne_zero hδ.2)).differentiableWithinAt.add
        (((dB.mono (Metric.ball_subset_ball h1.le)).mono inter_subset_left δ hδ).mul
          (differentiableAt_log hδ.2).differentiableWithinAt)).add (dh.mono inter_subset_left δ hδ)
    have near : Φ =ᶠ[𝓝 ((s₀ / 2 : ℝ) : ℂ)] fun δ => c 0 / δ + B δ * log δ + h δ := by
      filter_upwards [o.mem_nhds pm, (isOpen_lt continuous_const continuous_re).mem_nhds
        (show (0 : ℝ) < ((s₀ / 2 : ℝ) : ℂ).re by rw [ofReal_re]; linarith)] with δ h2 h3
      rw [← e0 δ h3, hh δ h2.1 h3]
    exact fun δ h2 h3 => ((dΦ.mono inter_subset_right).analyticOnNhd o).eqOn_of_preconnected_of_eventuallyEq
      (d1.analyticOnNhd o) pc pm near ⟨h2, h3⟩
  · obtain ⟨H, dH, eH⟩ := borel_strip S haA hκ
    have mV : AEStronglyMeasurable (fun t : ℝ => L (t * I) - U (t * I)) (volume.restrict (Ioc 0 (r / 2))) := by
      refine ContinuousOn.aestronglyMeasurable (fun t ht => ?_) measurableSet_Ioc
      have t0 : (t : ℂ) * I ≠ 0 := mul_ne_zero (by exact_mod_cast ht.1.ne') I_ne_zero
      have tr : ‖(t : ℂ) * I‖ ≤ r := by
        rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.1.le]; linarith [ht.2]
      have d1 := (S.diffL _ t0 tr (by simp)).continuousAt.comp (f := fun t : ℝ => (t : ℂ) * I) (by fun_prop)
      have d2 := (S.diffU _ t0 tr (by simp) (by simpa using ht.1.le)).continuousAt.comp
        (f := fun t : ℝ => (t : ℂ) * I) (by fun_prop)
      exact (d1.sub d2).continuousWithinAt
    obtain ⟨H', dH', eH'⟩ := further_pieces (p := p) (s := s) (a := a) hω dL hC mV N (jump N)
    -- the entire remainders of the two quarter turns
    obtain ⟨R, dR, hR⟩ : ∃ R : ℂ → ℂ, Differentiable ℂ R ∧ ∀ ζ, R ζ = ∑ n ∈ Finset.range N,
        (p n * k (ζ - ((n + 1) * ω : ℝ) * I) + s n * l (a + ((n + 1) * ω : ℝ) * I - ζ)) := by
      refine ⟨_, Differentiable.fun_sum fun n _ => ?_, fun _ => rfl⟩
      exact ((dk.comp (f := fun ζ : ℂ => ζ - ((n + 1) * ω : ℝ) * I) (by fun_prop)).const_mul _).add
        ((dl.comp (f := fun ζ : ℂ => a + ((n + 1) * ω : ℝ) * I - ζ) (by fun_prop)).const_mul _)
    refine ⟨fun ζ => (2 * Real.pi * I : ℂ)⁻¹ * (-I * (H' ζ + R ζ) + H ζ),
      (((((dH'.mono fun ζ hζ => hζ.2).add dR.differentiableOn).const_mul _).add
        (dH.mono fun ζ hζ => hζ.1)).const_mul _), fun ζ hζ hi => ?_⟩
    have za : 0 < ((a : ℂ) - ζ).re := by
      have := (abs_re_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ)
      rw [sub_re, ofReal_re]; linarith [le_abs_self ζ.re]
    have up : ∀ n : ℕ, ω ≤ ((n : ℝ) + 1) * ω := fun n => by
      have : (0 : ℝ) ≤ n * ω := by positivity
      linarith
    have eq : ∀ n ∈ Finset.range N,
        p n * (∫ t in Ioc 0 (r / 2), L (t * I) *
              (exp (-(I * (ζ - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) +
            s n * (∫ t in Ioc 0 (r / 2), L (t * -I) *
              (exp (-(I * (ζ - a - ((n + 1) * ω : ℝ) * I) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) =
          -I * (p n * Φ (ζ - ((n + 1) * ω : ℝ) * I) - s n * Φ (a + ((n + 1) * ω : ℝ) * I - ζ)) +
            (p n * k (ζ - ((n + 1) * ω : ℝ) * I) + s n * l (a + ((n + 1) * ω : ℝ) * I - ζ)) := fun n _ => by
      have f1 := e1 (ζ - ((n + 1) * ω : ℝ) * I) (by simpa using hi.trans_le (up n))
      have f2 := e2 (a + ((n + 1) * ω : ℝ) * I - ζ) (by simpa using hi.trans_le (up n))
      have g : I * (ζ - a - ((n + 1) * ω : ℝ) * I) = -I * (a + ((n + 1) * ω : ℝ) * I - ζ) := by ring
      rw [f1, g, f2]; ring
    simp only
    rw [pB, eH ζ hζ, eH' ζ hi, Finset.sum_congr rfl eq, Finset.sum_add_distrib, ← hR, e0 _ za, ← Finset.mul_sum]
    linear_combination -(2 * Real.pi * I : ℂ)⁻¹ * (∑ n ∈ Finset.range N,
      (p n * Φ (ζ - ((n + 1) * ω : ℝ) * I) - s n * Φ (a + ((n + 1) * ω : ℝ) * I - ζ))) * -I_sq

end Complex.CauchyHeine
