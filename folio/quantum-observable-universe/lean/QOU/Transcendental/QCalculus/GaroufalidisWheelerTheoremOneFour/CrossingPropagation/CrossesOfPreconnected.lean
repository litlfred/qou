/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CrossingPropagation.IsBoundedExtMono

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `crosses_of_preconnected`

On a connected set of parameters, an extension across the real axis near one point gives one near every point.

Archimedean step: T3 `crosses_of_preconnected`
-/

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {G : E → ℂ → ℂ} {τ₀ : ℂ}

/-- `G` extends across the real axis at `τ₀`, boundedly and uniformly near `x`. -/
def CrossesReal (G : E → ℂ → ℂ) (τ₀ : ℂ) (x : E) : Prop :=
  ∃ g : E → ℂ → ℂ, ∃ ρ > 0, ∃ d > 0, ∃ M, ∀ x' ∈ ball x ρ, IsBoundedExt G g τ₀ d M x'

/-- `G` is continuous and analytic along lines near `x`, off the real axis near `τ₀`. -/
def RegularOff (G : E → ℂ → ℂ) (τ₀ : ℂ) (x : E) : Prop :=
  ∃ R > 0, ∃ d > 0, ∀ x' ∈ ball x R, ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 →
    ContinuousAt (fun q : E × ℂ => G q.1 q.2) (x', τ) ∧ ∀ v : E, DifferentiableAt ℂ (fun ζ : ℂ => G (x' + ζ • v) τ) 0

/-- **Extension across the real axis propagates** over every preconnected set of regular points. -/
theorem crosses_of_preconnected [ProperSpace E] (h0 : τ₀.im = 0) {S : Set E} (hS : IsPreconnected S)
    (hreg : ∀ x ∈ S, RegularOff G τ₀ x) {y : E} (hy : y ∈ S) (hbase : CrossesReal G τ₀ y) : ∀ x ∈ S, CrossesReal G τ₀ x := by
  refine hS.subset_of_closure_inter_subset (u := {x | CrossesReal G τ₀ x}) ?_ ⟨y, hy, hbase⟩ ?_
  · refine isOpen_iff_mem_nhds.2 fun x hx => ?_
    obtain ⟨g, ρ, hρ, d, hd, M, h⟩ := hx
    refine mem_of_superset (ball_mem_nhds x (half_pos hρ)) fun x' hx' => ⟨g, ρ / 2, half_pos hρ, d, hd, M, fun x'' hx'' => h x'' ?_⟩
    have := dist_triangle x'' x' x
    simp only [mem_ball] at *; linarith
  · rintro x ⟨hxc, hxS⟩
    obtain ⟨R, hR, d, hd, hG⟩ := hreg x hxS
    obtain ⟨y', hy', hyx⟩ := Metric.mem_closure_iff.1 hxc (R / 4) (by positivity)
    obtain ⟨g, ρ, hρ, d', hd', M, h⟩ := hy'
    have hm : 0 < min d d' := lt_min hd hd'
    have hsub : ∀ x' ∈ ball y' (R / 2), x' ∈ ball x R := fun x' hx' => by
      have := dist_triangle x' y' x
      rw [dist_comm] at hyx
      simp only [mem_ball] at *; linarith
    have hsub2 := closedBall_subset_closedBall (x := τ₀) (min_le_left d d')
    obtain ⟨g', M', h'⟩ := IsBoundedExt.propagate h0 hm (y := y') (R := R / 2) (ρ := ρ) (R₁ := 3 * R / 8) (by positivity) (by linarith) hρ
      (fun x' hx' τ hτ hi => (hG x' (hsub x' hx') τ (hsub2 hτ) hi).1)
      (fun x' hx' v τ hτ hi => (hG x' (hsub x' hx') τ (hsub2 hτ) hi).2 v)
      (fun x' hx' => (h x' hx').mono hm (min_le_right _ _))
    refine ⟨g', R / 8, by positivity, min d d' / 8, by positivity, M', fun x' hx' => h' x' ?_⟩
    have := dist_triangle x' x y'
    simp only [mem_ball] at *; linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
