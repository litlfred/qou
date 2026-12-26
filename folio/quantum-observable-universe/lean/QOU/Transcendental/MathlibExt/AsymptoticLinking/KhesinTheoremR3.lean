import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking
import QOU.Transcendental.MathlibExt.AsymptoticLinking.VolumePreservation

/-!
# Arnold's theorem on `ℝ³`, for the flow of a divergence-free field

`asymptotic_linking` is Khesin 2003, Theorem 2.5, on `ℝ³`: `ξ` is a divergence-free field of class
`C¹` with compact support and `g` is its flow. That the flow exists for all time (`exists_flow`) and
preserves volume (`volume_preserving_flow`) is proved and not assumed.

What it does not say. The ambient manifold is `ℝ³`, not a general closed simply connected
3-manifold. The linking number of two loops is defined as Gauss's integral; that it is an
integer for disjoint loops is `MathlibExt.GaussLinking.exists_int_closedOrbit`.

Archimedean step: T2 the flow of a compactly supported field
-/

open MeasureTheory Filter Topology Set
open scoped NNReal
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.AsymptoticLinking

variable {ξ : E3 → E3} {D : Set E3}

/-- The solutions of `ẋ = ξ(x)` form a volume-preserving flow of `D`. -/
def FlowOn.ofDivFree (hsD : ∀ x, ξ x ≠ 0 → x ∈ D) (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) (g : ℝ → E3 → E3) (h0 : ∀ x, g 0 x = x)
    (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t) : FlowOn ξ D where
  g := g
  cont := by
    obtain ⟨K, hK⟩ := hξ.lipschitzWith_of_hasCompactSupport hs one_ne_zero
    obtain ⟨Ξ, hΞ⟩ := hs.exists_bound_of_continuous hξ.continuous
    exact continuous_flow h0 hd hK hΞ
  zero := h0
  add s t x := by
    obtain ⟨K, hK⟩ := hξ.lipschitzWith_of_hasCompactSupport hs one_ne_zero
    exact flow_add h0 hd hK s t x
  deriv := hd
  mem t x hx := by
    obtain ⟨K, hK⟩ := hξ.lipschitzWith_of_hasCompactSupport hs one_ne_zero
    exact flow_mem h0 hd hK hsD t hx
  pres t := by
    obtain ⟨K, hK⟩ := hξ.lipschitzWith_of_hasCompactSupport hs one_ne_zero
    obtain ⟨Ξ, hΞ⟩ := hs.exists_bound_of_continuous hξ.continuous
    exact volume_preserving_flow hξ hs hdiv hK hΞ h0 hd t

/-- The orbit `s ↦ g_s x` for `0 ≤ s ≤ S`, closed by the straight chord in unit time. -/
noncomputable def closedOrbit (g : ℝ → E3 → E3) (S : ℝ) (x : E3) (s : ℝ) : E3 :=
  if s ≤ S then g s x else g S x + (s - S) • (x - g S x)

/-- **Helicity is the mean asymptotic linking number** (Arnold; Khesin 2003, Theorem 2.5), on `ℝ³`.

`ξ` is a divergence-free field of class `C¹` with compact support, and `D` a bounded measurable set
that contains every point where `ξ ≠ 0`. Then `ξ` has a flow and a potential, and for every flow
`g` of `ξ` the normalised linking integrals of closed orbits converge in `L¹(D × D)`, as `S, T → ∞` independently,
to a function whose integral is the helicity `∫ ξ · A`, for every `C¹` potential `A` of `ξ`. -/
theorem asymptotic_linking (hD : MeasurableSet D) (hDb : Bornology.IsBounded D)
    (hsD : ∀ x, ξ x ≠ 0 → x ∈ D) (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) :
    (∃ g : ℝ → E3 → E3, (∀ x, g 0 x = x) ∧
      ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t) ∧
    (∃ A : E3 → E3, ContDiff ℝ 1 A ∧ ∀ y, curl A y = ξ y) ∧
    ∀ g : ℝ → E3 → E3, (∀ x, g 0 x = x) →
      (∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t) →
      let lk : ℝ × ℝ → E3 × E3 → ℝ := fun T p =>
        gaussInt (T.1 + 1) (T.2 + 1) (closedOrbit g T.1 p.1) (closedOrbit g T.2 p.2)
      let ν := (volume.restrict D).prod (volume.restrict D)
      ∃ lam : E3 × E3 → ℝ, Integrable lam ν ∧
        (∀ᶠ T in atTop ×ˢ atTop, Integrable (fun p => lk T p / (T.1 * T.2)) ν) ∧
        Tendsto (fun T : ℝ × ℝ => ∫ p, |lk T p / (T.1 * T.2) - lam p| ∂ν)
          (atTop ×ˢ atTop) (𝓝 0) ∧
        ∀ A : E3 → E3, ContDiff ℝ 1 A → (∀ y, curl A y = ξ y) →
          helicity ξ A = ∫ p, lam p ∂ν := by
  refine ⟨?_, ⟨bs ξ, contDiff_bs hξ hs, curl_bs hξ hs hdiv⟩, fun g h0 hd => ?_⟩
  · obtain ⟨K, hK⟩ := hξ.lipschitzWith_of_hasCompactSupport hs one_ne_zero
    obtain ⟨Ξ, hΞ⟩ := hs.exists_bound_of_continuous hξ.continuous
    exact exists_flow hK hΞ
  · exact asymptotic_linking_of_flowOn hD hDb hsD hξ hs hdiv
      (FlowOn.ofDivFree hsD hξ hs hdiv g h0 hd)

end MathlibExt.AsymptoticLinking
