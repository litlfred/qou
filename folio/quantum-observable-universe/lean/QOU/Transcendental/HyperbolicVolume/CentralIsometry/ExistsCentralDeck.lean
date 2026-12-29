import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsIsometryEquiv
import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.CircleCovering

/-!
# Groups with a common commuting isometry: `exists_central_deck`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `exists_central_deck`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A periodic motion of `X` gives a central deck transformation.** Let `Φ` be a motion of `X` with `Φ₀ = Φ₂π = id`, and
let `u : X → S¹` satisfy `u ∘ Φ_t = e^{i n t} u` with `n ≠ 0`. For every covering `H³ → X` by isometries, the lift of `Φ` ends
in an isometry `T ≠ 1` over `X` that commutes with all isometries over `X`. -/
theorem exists_central_deck {X : Type*} [TopologicalSpace X] {q : H3 → X} (hq : IsHyperbolicCover q) {Φ : ℝ → X → X}
    (hΦ : Continuous fun p : ℝ × X => Φ p.1 p.2) (h0 : ∀ x, Φ 0 x = x) (h1 : ∀ x, Φ (2 * Real.pi) x = x) {u : X → Circle}
    (hu : Continuous u) {n : ℝ} (hn : n ≠ 0) (hΦu : ∀ t x, u (Φ t x) = Circle.exp (n * t) * u x) :
    ∃ T : H3 ≃ᵢ H3, (∀ z, q (T z) = q z) ∧ T ≠ 1 ∧ ∀ f : H3 ≃ᵢ H3, (∀ z, q (f z) = q z) → f * T = T * f := by
  haveI : ContractibleSpace (ℝ × H3) := ⟨by
    obtain ⟨e⟩ := ContractibleSpace.hequiv_unit' (X := ℝ)
    obtain ⟨e'⟩ := ContractibleSpace.hequiv_unit' (X := H3)
    exact ⟨(e.prodCongr e').trans (Homeomorph.prodPUnit Unit).toHomotopyEquiv⟩⟩
  haveI : LocallyPathConnectedSpace (ℝ × H3) :=
    (Topology.IsOpenEmbedding.id.prodMap H3.isOpenEmbedding_coords).locPathConnectedSpace
  obtain ⟨G, ⟨hG0, hG⟩, -⟩ := hq.cov.existsUnique_continuousMap_lifts
    ⟨fun p : ℝ × H3 => Φ p.1 (q p.2), hΦ.comp (continuous_fst.prodMk (hq.cov.continuous.comp continuous_snd))⟩
    ((0 : ℝ), pO) pO (h0 _).symm
  have hG' : ∀ t y, q (G (t, y)) = Φ t (q y) := fun t y => congrFun hG (t, y)
  have hGy : ∀ y, G (0, y) = y := congrFun (hq.cov.eq_of_comp_eq (G.continuous.comp (by fun_prop)) continuous_id
    (funext fun y => by change q (G (0, y)) = q y; rw [hG', h0]) pO hG0)
  have hT : ∀ y, q (G (2 * Real.pi, y)) = q y := fun y => by rw [hG', h1]
  obtain ⟨T, hTq, hTO⟩ := hq.exists_isometryEquiv (hT pO).symm
  have hTG : ∀ y, T y = G (2 * Real.pi, y) := congrFun (hq.cov.eq_of_comp_eq T.continuous
    (G.continuous.comp (by fun_prop)) (funext fun y => by change q (T y) = q (G (_, y)); rw [hTq, hT]) pO hTO)
  refine ⟨T, hTq, ?_, fun f hf => ?_⟩
  · -- the argument of `u` grows by `2 π n` along the motion
    obtain ⟨x₀, hx₀⟩ : ∃ x, Circle.exp x = u (q pO) := ⟨_, Circle.exp_arg _⟩
    obtain ⟨θ, ⟨-, hθ⟩, -⟩ := QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.isCoveringMap_circleExp.existsUnique_continuousMap_lifts
      ⟨fun y => u (q y), hu.comp hq.cov.continuous⟩ pO x₀ hx₀
    have hθ' : ∀ y, Circle.exp (θ y) = u (q y) := congrFun hθ
    have h2 : ∀ p : ℝ × H3, θ (G p) = n * p.1 + θ p.2 := congrFun
      (QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.isCoveringMap_circleExp.eq_of_comp_eq (θ.continuous.comp G.continuous) (by fun_prop)
        (funext fun ⟨t, y⟩ => by
          change Circle.exp (θ (G (t, y))) = Circle.exp (n * t + θ y)
          rw [hθ', hG', hΦu, Circle.exp_add, hθ']) (0, pO)
        (by change θ (G (0, pO)) = n * 0 + θ pO; rw [hGy, mul_zero, zero_add]))
    intro hT1
    have h3 : θ (T pO) = n * (2 * Real.pi) + θ pO := by rw [hTG, h2]
    rw [hT1] at h3
    change θ pO = _ at h3
    have h4 : n * (2 * Real.pi) = 0 := by linarith
    exact (mul_ne_zero hn (by positivity)) h4
  · have h2 : ∀ p : ℝ × H3, f (G p) = G (p.1, f p.2) := congrFun
      (hq.cov.eq_of_comp_eq (f.continuous.comp G.continuous) (G.continuous.comp (by fun_prop))
        (funext fun ⟨t, y⟩ => by change q (f (G (t, y))) = q (G (t, f y)); rw [hf, hG', hG', hf]) (0, pO)
        (by change f (G (0, pO)) = G (0, f pO); rw [hGy, hGy]))
    refine IsometryEquiv.ext fun y => ?_
    change f (T y) = T (f y)
    rw [hTG, hTG, h2]

end QOU.HyperbolicVolume
