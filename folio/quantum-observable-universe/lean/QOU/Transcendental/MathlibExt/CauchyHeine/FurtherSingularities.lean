import QOU.Transcendental.MathlibExt.CauchyHeine.ExistsBorelData
import QOU.Transcendental.MathlibExt.CauchyHeine.FirstSingularity
import QOU.Transcendental.MathlibExt.CauchyHeine.BorelRegular
import QOU.Transcendental.MathlibExt.CauchyHeine.FurtherPieces
import QOU.Transcendental.MathlibExt.CauchyHeine.LaplaceUp
import QOU.Transcendental.MathlibExt.CauchyHeine.LaplaceDown

/-!
# All singularities of a Borel transform in the upper half plane

This continues `CauchyHeine.lean`. There the Borel transform `B` of the asymptotic series of `L` has its first
singularity at `a`, from the jump `U − D` on `ℝ₊`. Now the jump on `iℝ₊` is known as well, as a series

`(L − U)(it) = ∑ e^{−(n+1)ω/t} (pₙ L(it) + sₙ e^{ia/t} L(−it))`.

Then `B` continues holomorphically to the half strip `Re ζ < a`, `−A < Im ζ < ω`. Above it, `B` is a sum of
translates of two functions `E` and `F`, up to a function that is holomorphic below any given height:

`B(ζ) = ∑ (pₙ E(ζ − (n+1)ωi) + sₙ F(ζ − a − (n+1)ωi)) + (holomorphic)`.

`E` and `F` are holomorphic on the lower half plane, and at `0` they have the same kind of singularity as `B` has at
`a`: a pole and a logarithm times `B`. So `B` has singularities at `(n+1)ωi` and `a + (n+1)ωi`, with Stokes constants
`pₙ` and `sₙ`.

*Why.* The term `e^{−(n+1)ω/t}` moves the parameter of a Laplace integral over `iℝ₊` by `(n+1)ωi`, and `e^{ia/t}` moves
it by `a` (`further_pieces`). To find the singularity of the Laplace integral of `L` over `iℝ₊`, rotate the ray to
`−ℝ₊`, inside the left half plane where `L` is holomorphic (`laplace_rotate`). On `−ℝ₊` the singularity is known from
the first theorem (`laplace_up`, `laplace_down`).

Archimedean step: T3 exists_further_singularities
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The singularities of the Borel transform at `(n+1)ωi` and `a + (n+1)ωi`.** The first four statements are
those of `exists_borel_singularity`, for the same `c` and `B`. -/
theorem exists_further_singularities {r A a ω : ℝ} {κ : ℂ} {L U D : ℂ → ℂ} {p s : ℕ → ℂ}
    (S : Sectors r A a L U D) (haA : a ≤ A) (hω : 0 < ω)
    (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a / t)) * L (-(t : ℂ)))
    (jump : ∀ (N : ℕ) (ε : ℝ), 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
      ‖L (t * I) - U (t * I) - ∑ n ∈ Finset.range N, exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) *
        (p n * L (t * I) + s n * exp (I * a * (t : ℂ)⁻¹) * L (t * -I))‖ ≤ C * Real.exp ((ε - (N + 1) * ω) / t)) :
    ∃ (c : ℕ → ℂ) (B E F : ℂ → ℂ),
      (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
      DifferentiableOn ℂ B (Metric.ball 0 a) ∧
      (∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
      (∀ s₀ : ℝ, 0 < s₀ → s₀ < a → s₀ ≤ A - a →
        ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball (a : ℂ) s₀) ∧
          ∀ ζ ∈ Metric.ball (0 : ℂ) a ∩ Metric.ball (a : ℂ) s₀,
            B ζ = κ / (2 * Real.pi * I) * (c 0 / (a - ζ) + B (a - ζ) * log (a - ζ)) + h ζ) ∧
      DifferentiableOn ℂ E {η | η.im < 0} ∧ DifferentiableOn ℂ F {η | η.im < 0} ∧
      (∀ s₀ : ℝ, 0 < s₀ → s₀ < a → ∃ k l : ℂ → ℂ, DifferentiableOn ℂ k (Metric.ball 0 s₀) ∧
        DifferentiableOn ℂ l (Metric.ball 0 s₀) ∧ ∀ η ∈ Metric.ball (0 : ℂ) s₀, η.im < 0 →
          E η = I / (2 * Real.pi) * (c 0 / η + B η * log η) + k η ∧
          F η = -I / (2 * Real.pi) * (c 0 / -η + B (-η) * log (-η)) + l η) ∧
      ∀ N : ℕ, ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | ζ.re < a ∧ -A < ζ.im ∧ ζ.im < (N + 1) * ω} ∧
        ∀ ζ ∈ Metric.ball (0 : ℂ) a, ζ.im < ω → B ζ = H ζ + ∑ n ∈ Finset.range N,
          (p n * E (ζ - ((n + 1) * ω : ℝ) * I) + s n * F (ζ - a - ((n + 1) * ω : ℝ) * I)) := by
  have hr := S.r_pos
  have hr2 : 0 < r / 2 := by linarith
  have hπ : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hq : (2 * Real.pi * I : ℂ)⁻¹ * -I = -(1 / (2 * Real.pi)) := by field_simp
  obtain ⟨c, B, asy, dB, sB, pB, loc⟩ := exists_borel_data S haA
  obtain ⟨K, C, tem⟩ := S.tempered
  have dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → DifferentiableAt ℂ L τ := fun τ h0 h1 h2 =>
    S.diffL τ h0 (h1.trans (by linarith)) h2
  have hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C := fun τ h0 h1 h2 =>
    (tem τ h0 (h1.trans (by linarith))).1 h2
  obtain ⟨X, hX⟩ : ∃ X : ℂ → ℂ, ∀ η, X η =
    ∫ t in Ioc 0 (r / 2), L (t * I) * (exp (-(I * η * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := ⟨_, fun _ => rfl⟩
  obtain ⟨Y, hY⟩ : ∃ Y : ℂ → ℂ, ∀ η, Y η =
    ∫ t in Ioc 0 (r / 2), L (t * -I) * (exp (-(I * η * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := ⟨_, fun _ => rfl⟩
  have dX : DifferentiableOn ℂ X {η | η.im < 0} := by
    obtain ⟨m, g⟩ := tempered_ray (u := I) (by simp) (by simp) dL hC
    refine DifferentiableOn.congr ((differentiableOn_halfPlane m g).comp (s := {η : ℂ | η.im < 0})
      (f := fun η : ℂ => I * η) (by fun_prop) fun η hη => ?_) fun η _ => hX η
    simpa using hη
  have dY : DifferentiableOn ℂ Y {η | η.im < 0} := by
    obtain ⟨m, g⟩ := tempered_ray (u := -I) (by simp) (by simp) dL hC
    refine DifferentiableOn.congr ((differentiableOn_halfPlane m g).comp (s := {η : ℂ | η.im < 0})
      (f := fun η : ℂ => I * η) (by fun_prop) fun η hη => ?_) fun η _ => hY η
    simpa using hη
  refine ⟨c, B, fun η => -(1 / (2 * Real.pi)) * X η, fun η => -(1 / (2 * Real.pi)) * Y η, asy, dB, sB,
    fun s₀ h0 h1 h2 => ?_, dX.const_mul _, dY.const_mul _, fun s₀ h0 h1 => ?_, fun N => ?_⟩
  · obtain ⟨h, hh, hh'⟩ := loc s₀ h0 h1
    exact first_singularity S haA hκ pB h1 h2 hh hh'
  · obtain ⟨h, hh, hh'⟩ := loc s₀ h0 h1
    have dB' := dB.mono (Metric.ball_subset_ball h1.le)
    obtain ⟨k, dk, ek⟩ := laplace_up hr2 h0 dL hC dB' hh hh'
    obtain ⟨l, dl, el⟩ := laplace_down hr2 h0 dL hC dB' hh hh'
    refine ⟨fun η => -(1 / (2 * Real.pi)) * k η, fun η => -(1 / (2 * Real.pi)) * l η, dk.const_mul _, dl.const_mul _,
      fun η h2 h3 => ⟨?_, ?_⟩⟩
    · simp only
      rw [hX, ek η h2 h3]; ring
    · simp only
      rw [hY, el η h2 h3]; ring
  · obtain ⟨H, dH, eH⟩ := borel_regular S haA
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
    refine ⟨fun ζ => -(1 / (2 * Real.pi)) * H' ζ + (2 * Real.pi * I : ℂ)⁻¹ * H ζ,
      ((dH'.mono fun ζ hζ => hζ.2.2).const_mul _).add ((dH.mono fun ζ hζ => ⟨hζ.1, hζ.2.1⟩).const_mul _),
      fun ζ hζ hi => ?_⟩
    simp only [hX, hY]
    rw [pB, eH ζ hζ, eH' ζ hi, mul_add, ← mul_assoc, hq, mul_add, Finset.mul_sum]
    rw [add_right_comm]
    congr 1
    exact Finset.sum_congr rfl fun n _ => by ring

end Complex.CauchyHeine
