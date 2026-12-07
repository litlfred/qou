/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BraidsAndKnots.GammaGammaEndpointSelection

/-!
# Content-Block Formalisation: `prop:gamma-gamma-endpoint-selection` (wider statement)

The library capstone `gamma_gamma_endpoint_selection` is stated only for `1 < q ≤ 23/20` and at
the Markov weights. The proposition says more, and most of it is already proved in the library
module, for the ranges the proposition states. This declaration collects it:

* invariance: blockwise conjugation (`reading3Confined_conj_iff`) and the central full twist
  (`reading3Confined_fullTwist_append_iff`, every `q > 0`) preserve confinement;
* `V³` is confined at any weight with `y_{(2,1)} > 0` iff `(1+h²)² ≤ 3`, every unit `q`
  (`borromean_reading3Confined_iff_sq_le_three`);
* for `1 < q ≤ 23/20` and any weight with `y_{(2,1)} > 0`: the table of `V^k`, `0 ≤ k ≤ 7`
  (`vertexChain_table`), the islands at `3` and `6`, the two endpoint-confined runs, and no
  stepwise-confined path of positive length from `1`;
* `χ_{(2,1)}(Δ₃) = 0` over every commutative ring (`electron_hook_char_zero`); `Δ₃^{±1}` and
  `σ₀²σ₁` on the zero-character locus at `y^{(3)}` for every `q > 0`;
* the Hopf mesons strictly interior on `H₂(q)` at every weight, the Markov weight `y^{(2)}`
  positive, the endpoint-confined path `1 → σ₀ → σ₀²` with unconfined middle, for every `q > 0`;
* `χ_{(2,1)}(σ₀⁻²σ₁) = h(2+h²)` and strict interiority for every `q > 1`; the superseded
  `T(2,5)` word unconfined at every `q > 0` with `y_{(2,1)} > 0`.

Not collected here: the non-existence of a scalar two-photon factorisation of a single `Δ₃` on
all three blocks. The neutral two-photon identities are the library capstone, included as the
last conjunct for `1 < q ≤ 23/20`.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.BraidsAndKnots.GammaGammaEndpointSelection QOU.Confinement.PhotonPairPolygon

/-- **`prop:gamma-gamma-endpoint-selection`, collected at the stated ranges.** -/
theorem gamma_gamma_endpoint_selection_full
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] :
    -- full twist invariance, every `q > 0`
    (∀ {q : K}, 0 < q → ∀ (y : H3Block → K) (w : BraidWord3),
      Reading3Confined (h3Chars q) y (fullTwistWord ++ w) ↔ Reading3Confined (h3Chars q) y w) ∧
    -- Borromean core, every unit `q`
    (∀ {q : K}, IsUnit q → ∀ {y : H3Block → K}, 0 < y .std →
      (Reading3Confined (h3Chars q) y (vertexChain 3) ↔ (1 + hq q ^ 2) ^ 2 ≤ 3)) ∧
    -- the vertex chain for `1 < q ≤ 23/20`, any weight with `y_{(2,1)} > 0`
    (∀ {q : K}, 1 < q → q ≤ 23 / 20 → ∀ (y : H3Block → K), 0 < y .std →
      (Reading3Confined (h3Chars q) y (vertexChain 0) ∧
        ¬ Reading3Confined (h3Chars q) y (vertexChain 1) ∧
        ¬ Reading3Confined (h3Chars q) y (vertexChain 2) ∧
        Reading3Confined (h3Chars q) y (vertexChain 3) ∧
        ¬ Reading3Confined (h3Chars q) y (vertexChain 4) ∧
        ¬ Reading3Confined (h3Chars q) y (vertexChain 5) ∧
        Reading3Confined (h3Chars q) y (vertexChain 6) ∧
        ¬ Reading3Confined (h3Chars q) y (vertexChain 7)) ∧
      ConfinedIsland (h3Chars q) y vertexChain 3 ∧ ConfinedIsland (h3Chars q) y vertexChain 6 ∧
      EndpointConfined (h3Chars q) y vertexChain 3 ∧
      EndpointConfined (h3Chars q) y (fun j => vertexChain (j + 3)) 3 ∧
      (∀ m, 1 ≤ m → ¬ StepwiseConfined (h3Chars q) y vertexChain m)) ∧
    -- the lepton on the zero-character locus
    (∀ {q : K}, IsUnit q → (h3Chars q).char electronWord .std = 0) ∧
    (∀ {q : K}, 0 < q →
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) electronWord ∧
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) positronWord ∧
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) hopfStabilisedPos) ∧
    -- the Hopf mesons, every `q > 0`
    (∀ (q : Kˣ), 0 < (q : K) →
      (∀ y : H2Block → K, StrictlyInterior (h2Chars q) y 2 ∧ StrictlyInterior (h2Chars q) y (-2)) ∧
      (∀ b, 0 < h2MarkovWeight q b) ∧
      EndpointConfined (h2Chars q) (h2MarkovWeight q) (fun j : ℕ => (j : ℤ)) 2 ∧
      ¬ Reading3Confined (h2Chars q) (h2MarkovWeight q) 1) ∧
    -- `σ₀⁻²σ₁` and the superseded `T(2,5)` word
    (∀ {q : K}, IsUnit q → (h3Chars q).char hopfStabilisedNeg .std = hq q * (2 + hq q ^ 2)) ∧
    (∀ {q : K}, 1 < q → StrictlyInterior (h3Chars q) (h3MarkovWeight q) hopfStabilisedNeg) ∧
    (∀ {q : K}, 0 < q → ∀ {y : H3Block → K}, 0 < y .std →
      ¬ Reading3Confined (h3Chars q) y oldT25MesonWord) ∧
    -- the library capstone (neutral two-photon identities), `1 < q ≤ 23/20`
    (∀ {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20),
      type_of% (gamma_gamma_endpoint_selection hq1 hq2)) := by
  have hsq : ∀ q : K, 0 < q → IsUnit (q ^ 2 + 1) := fun q _ =>
    isUnit_iff_ne_zero.mpr (by positivity)
  refine ⟨fun hq y w => reading3Confined_fullTwist_append_iff hq y w,
    fun hq0 _ hy => borromean_reading3Confined_iff_sq_le_three hq0 hy, ?_,
    fun hq0 => electron_hook_char_zero hq0,
    fun hq => ⟨electron_onZeroBoundary_markov hq, positron_onZeroBoundary_markov hq,
      hopfStabilisedPos_onZeroBoundary_markov hq⟩, ?_,
    fun hq0 => hopfStabilisedNeg_hook_char hq0,
    fun hq1 => hopfStabilisedNeg_strictlyInterior_markov hq1,
    fun hq _ hy => oldT25MesonWord_not_reading3Confined hq hy,
    fun hq1 hq2 => gamma_gamma_endpoint_selection hq1 hq2⟩
  · intro q hq1 hq2 y hy
    exact ⟨vertexChain_table hq1 hq2 y hy, confinedIsland_three hq1 hq2 y hy,
      confinedIsland_six hq1 hq2 y hy, (vertexChain_tunnel_vacuum_borromean hq1 hq2 y hy).1,
      (vertexChain_tunnel_borromean_six hq1 hq2 y hy).1,
      fun m hm => vertexChain_not_stepwise hq1 hq2 y hy hm⟩
  · intro q hq
    have hu : IsUnit ((q : K) ^ 2 + 1) := hsq _ hq
    exact ⟨fun y => ⟨h2_hopfMesonPos_strictlyInterior q y, h2_hopfMesonNeg_strictlyInterior q y⟩,
      fun b => h2MarkovWeight_pos q hu b, (h2_hopf_endpoint_tunnel hq hu).1,
      (h2_hopf_endpoint_tunnel hq hu).2⟩

end QOU.Confinement
