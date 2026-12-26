/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineDeformation.StateLineScale

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_locally_const`

The state integral does not change when its line is moved through admissible lines.

Archimedean step: T3 `stateLine_locally_const`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {ι : Type*} [Fintype ι]

/-- lines admissible for given parameters -/
def Admissible (z : ℂ) (A B : ι → ℂ) (τ : ℂ) (p : ℂ × ℂ) : Prop :=
  UnifDecay (P := ℂ × ℂ) Prod.fst Prod.snd (fun _ => z) (fun _ => A) (fun _ => B) (fun _ => τ) p

/-- The state integral is locally constant as a function of the line. -/
theorem stateLine_locally_const {z τ : ℂ} {A B : ι → ℂ} (h : τ ∈ slitPlane) {p : ℂ × ℂ} (hp : Admissible z A B τ p) (hd : p.2 ≠ 0) :
    ∀ᶠ q in 𝓝 p, stateLine q.1 q.2 z A B τ = stateLine p.1 p.2 z A B τ := by
  obtain ⟨c₀, d₀⟩ := p
  simp only at hd
  obtain ⟨r, hr, hU⟩ := eventually_nhds_iff_ball.1 (UnifDecay.eventually hp)
  have hdn : 0 < ‖d₀‖ := norm_pos_iff.2 hd
  have hr' : 0 < r / ‖d₀‖ := by positivity
  have mem : ∀ c d, ‖c - c₀‖ < r → ‖d - d₀‖ < r → (c, d) ∈ ball (c₀, d₀) r := fun c d h1 h2 => by
    rw [mem_ball, Prod.dist_eq]; exact max_lt (by simpa [dist_eq_norm] using h1) (by simpa [dist_eq_norm] using h2)
  have key : ∀ (φ : ℂ → ℂ × ℂ) (x₀ : ℝ), (∀ x, AnalyticAt ℂ (fun x => (φ x).1) x) → (∀ x, AnalyticAt ℂ (fun x => (φ x).2) x) →
      (∀ x ∈ ball (x₀ : ℂ) (r / ‖d₀‖), φ x ∈ ball (c₀, d₀) r) →
      (∀ᶠ t : ℝ in 𝓝 x₀, stateLine (φ t).1 (φ t).2 z A B τ = stateLine (φ x₀).1 (φ x₀).2 z A B τ) →
      ∀ x ∈ ball (x₀ : ℂ) (r / ‖d₀‖), stateLine (φ x).1 (φ x).2 z A B τ = stateLine (φ x₀).1 (φ x₀).2 z A B τ := by
    intro φ x₀ h1 h2 h3 h4
    have hφ : ∀ x, ContinuousAt φ x := fun x => (h1 x).continuousAt.prodMk (h2 x).continuousAt
    have hdiff : DifferentiableOn ℂ (fun x => stateLine (φ x).1 (φ x).2 z A B τ) (ball (x₀ : ℂ) (r / ‖d₀‖)) := fun x hx =>
      (stateLine_differentiableAt (T := fun _ => τ) (z := fun _ => z) (A := fun _ => A) (B := fun _ => B) h analyticAt_const analyticAt_const (h1 x) (h2 x)
        (fun _ => analyticAt_const) (fun _ => analyticAt_const) ((hU _ (h3 x hx)).comp (hφ x))).differentiableWithinAt
    refine (hdiff.analyticOnNhd isOpen_ball).eqOn_of_preconnected_of_frequently_eq (g := fun _ => stateLine (φ x₀).1 (φ x₀).2 z A B τ) analyticOnNhd_const
      (convex_ball _ _).isPreconnected (mem_ball_self hr') ?_
    have hne : ∃ᶠ t : ℝ in 𝓝[≠] x₀, stateLine (φ t).1 (φ t).2 z A B τ = stateLine (φ x₀).1 (φ x₀).2 z A B τ :=
      (h4.filter_mono nhdsWithin_le_nhds).frequently
    have ht : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[≠] x₀) (𝓝[≠] (x₀ : ℂ)) :=
      tendsto_nhdsWithin_iff.2 ⟨(continuous_ofReal.tendsto x₀).mono_left nhdsWithin_le_nhds,
        eventually_mem_nhdsWithin.mono fun t ht => by simpa using ht⟩
    exact ht.frequently hne
  filter_upwards [ball_mem_nhds (c₀, d₀) hr] with q hq
  obtain ⟨c, d⟩ := q
  rw [mem_ball, Prod.dist_eq, max_lt_iff] at hq
  simp only [dist_eq_norm] at hq
  -- move the base point
  have s1 := key (fun t => (c₀ + t * d₀, d₀)) 0 (fun x => by fun_prop) (fun x => analyticAt_const) (fun x hx => mem _ _ (by
      rw [add_sub_cancel_left, norm_mul]; simp only [ofReal_zero, mem_ball, dist_zero_right] at hx
      exact (lt_div_iff₀ hdn).1 hx) (by simpa using hr))
    (Eventually.of_forall fun t => by simpa using stateLine_shift c₀ d₀ z A B τ t) ((c - c₀) / d₀) (by
      simp only [ofReal_zero, mem_ball, dist_zero_right, norm_div]; exact div_lt_div_of_pos_right hq.1 hdn)
  -- then the direction
  have s2 := key (fun t => (c, t * d₀)) 1 (fun x => analyticAt_const) (fun x => by fun_prop) (fun x hx => mem _ _ hq.1 (by
      rw [show x * d₀ - d₀ = (x - 1) * d₀ by ring, norm_mul]; simp only [ofReal_one, mem_ball, dist_eq_norm] at hx
      exact (lt_div_iff₀ hdn).1 hx))
    ((lt_mem_nhds one_pos).mono fun t ht => by simpa using stateLine_scale c d₀ z A B τ ht) (d / d₀) (by
      simp only [ofReal_one, mem_ball, dist_eq_norm]
      rw [show d / d₀ - 1 = (d - d₀) / d₀ by field_simp, norm_div]; exact div_lt_div_of_pos_right hq.2 hdn)
  simp only [ofReal_zero, ofReal_one, zero_mul, add_zero, one_mul, div_mul_cancel₀ _ hd, add_sub_cancel] at s1 s2
  simp only
  rw [s2, s1]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
