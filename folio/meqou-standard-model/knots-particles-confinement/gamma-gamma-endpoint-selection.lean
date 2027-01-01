/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BraidsAndKnots.GammaGammaEndpointSelection

/-!
# Content-Block Formalisation: `prop:gamma-gamma-endpoint-selection`

`gamma_gamma_endpoint_selection_full` states the proposition at the ranges it gives:

* invariance: equal block characters (`reading3Confined_congr`), blockwise invertible
  conjugation (`reading3Confined_conj_iff`) and the central full twist
  (`reading3Confined_fullTwist_append_iff`, every `q > 0`) preserve confinement;
* `V³` is confined at any weight with `y_{(2,1)} > 0` iff `(1+h²)² ≤ 3`, every unit `q`;
* over any ordered commutative ring, for every unit `q` with `0 < h²` and `10·h² ≤ 1`, and any
  weight with `y_{(2,1)} > 0`: the table of `V^k`, `0 ≤ k ≤ 7`, the islands at `3` and `6`, the
  two endpoint-confined runs, and no stepwise-confined path of positive length from `1`
  (`vertexChain_package_ring`, new here); `1 < q ≤ 23/20` is one instance;
* `χ_{(2,1)}(Δ₃^{±1}) = 0` over every commutative ring; `Δ₃^{±1}` and `σ₀²σ₁` on the
  zero-character locus at `y^{(3)}` for every `q > 0`;
* no scalar two-photon factorisation `γγ' = λΔ₃` holds on the three blocks unless `λ = 0`
  (`electron_not_two_photon`), and one with `λ ≠ 0` holds on `(3) ⊕ (2,1)` for `q ≠ 1`
  (`ElectronTwoPhotonTL`), every `q > 0`; the three block identities are hypotheses, the
  Wedderburn bridge to `H₃(q)` itself is not formalised;
* `Δ₃Δ₃⁻¹` strictly interior at every weight and equal to `(1+h²)·γ(h)γ(b)` on each block;
* in every algebra over a commutative ring with `σ₀² = h·σ₀ + 1`, for every `b` with
  `(1 + h²)·b = -h`: `𝔐_± = σ₀^{±2}` as photons, `(1 + h²)·γ(h)γ(b) = 1 = u·u⁻¹` for every unit
  `u`, and `(2 + h²)(1 + h²)·γ(h)γ(b) = 𝔐_+ + 𝔐_- = (2 + h²)·1` (`two_photon_neutral_ring`,
  new here); over an ordered field `b = -h/(1+h²)`;
* the Hopf mesons strictly interior on `H₂(q)`, the endpoint-confined path `1 → σ₀ → σ₀²`,
  every `q > 0`; `σ₀²σ₁ = σ₀Δ₃σ₀⁻¹` on `(2,1)`; `χ_{(2,1)}(σ₀⁻²σ₁) = h(2+h²)` and strict
  interiority for `q > 1`; the superseded `T(2,5)` word unconfined at every `q > 0`;
* the library capstone at `1 < q ≤ 23/20`.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.BraidsAndKnots.GammaGammaEndpointSelection QOU.Confinement.PhotonPairPolygon _root_.QStep


/-! ## Ring-first additions

* `vtx_poly_signs_ring`, `vertexChain_package_ring`: the `V^k` sign table, islands, endpoint
  runs and the empty stepwise selection over any ordered commutative ring, for every unit `q`
  with `0 < h²` and `10·h² ≤ 1` (no fractions). The library's `1 < q ≤ 23/20` is one instance.
* `two_photon_neutral_ring`: for any `σ₀` with `σ₀² = h·σ₀ + 1` in any algebra over a
  commutative ring and any `b` with `(1 + h²)·b = -h`, `𝔐_+ = γ(h,0,0)`,
  `𝔐_- = (1 + h²)·γ(b,0,0)`, `(1 + h²)·γ(h,0,0)·γ(b,0,0) = 1`, and
  `(2 + h²)(1 + h²)·γ(h,0,0)·γ(b,0,0) = 𝔐_+ + 𝔐_-`. -/

section RingFirst

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Sign bounds for the `(2,1)` vertex-power characters on `0 < x`, `10·x ≤ 1`. -/
theorem vtx_poly_signs_ring {x : R} (hx0 : 0 < x) (hx1 : 10 * x ≤ 1) :
    -(1 + x) < 0 ∧
      x ^ 2 + 2 * x - 1 < 0 ∧
      0 < -x ^ 3 - 3 * x ^ 2 + 2 ∧
      x ^ 4 + 4 * x ^ 3 + 2 * x ^ 2 - 4 * x - 1 < 0 ∧
      -x ^ 5 - 5 * x ^ 4 - 5 * x ^ 3 + 5 * x ^ 2 + 5 * x - 1 < 0 ∧
      0 < x ^ 6 + 6 * x ^ 5 + 9 * x ^ 4 - 4 * x ^ 3 - 12 * x ^ 2 + 2 ∧
      -x ^ 7 - 7 * x ^ 6 - 14 * x ^ 5 + 21 * x ^ 3 + 7 * x ^ 2 - 7 * x - 1 < 0 := by
  have step : ∀ n : ℕ, 10 * x ^ (n + 2) ≤ x ^ (n + 1) := fun n => by
    have := mul_le_mul_of_nonneg_left hx1 (pow_nonneg hx0.le (n + 1))
    calc 10 * x ^ (n + 2) = x ^ (n + 1) * (10 * x) := by ring
      _ ≤ x ^ (n + 1) * 1 := this
      _ = x ^ (n + 1) := mul_one _
  have h2 := step 0
  have h3 := step 1
  have h4 := step 2
  simp only [zero_add, pow_one] at h2
  simp only [Nat.reduceAdd] at h3 h4
  have p5 : 0 ≤ x ^ 5 := pow_nonneg hx0.le 5
  have p6 : 0 ≤ x ^ 6 := pow_nonneg hx0.le 6
  have p7 : 0 ≤ x ^ 7 := pow_nonneg hx0.le 7
  have p4 : 0 ≤ x ^ 4 := pow_nonneg hx0.le 4
  have p3 : 0 ≤ x ^ 3 := pow_nonneg hx0.le 3
  have p2 : 0 ≤ x ^ 2 := pow_nonneg hx0.le 2
  exact ⟨by linarith, by linarith, by linarith, by linarith,
    by linarith, by linarith, by linarith⟩

/-- **The vertex chain over an ordered commutative ring.** For a unit `q` with `0 < h²` and
`10·h² ≤ 1`, and any weight with `y_{(2,1)} > 0`: `V^k` is confined at `k = 0, 3, 6` and not at
`k = 1, 2, 4, 5, 7`; `V³`, `V⁶` are islands; `1 → V³` and `V³ → V⁶` are endpoint-confined; no
stepwise-confined vertex path of positive length leaves `1`. -/
theorem vertexChain_package_ring {q : R} (hq0 : IsUnit q) (hx0 : 0 < hq q ^ 2)
    (hx1 : 10 * hq q ^ 2 ≤ 1) (y : H3Block → R) (hy : 0 < y .std) :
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
    (∀ m, 1 ≤ m → ¬ StepwiseConfined (h3Chars q) y vertexChain m) := by
  obtain ⟨s1, s2, s3, s4, s5, s6, s7⟩ := vtx_poly_signs_ring hx0 hx1
  obtain ⟨t0, t1, t2, t3, t4, t5, t6, t7⟩ := vtx_traces_zero_to_seven hq0
  have f0 : Reading3Confined (h3Chars q) y (vertexChain 0) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro _; rw [t0]; exact zero_le_two
  have n1 : ¬ Reading3Confined (h3Chars q) y (vertexChain 1) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t1] at this; linarith
  have n2 : ¬ Reading3Confined (h3Chars q) y (vertexChain 2) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t2] at this; linarith
  have f3 : Reading3Confined (h3Chars q) y (vertexChain 3) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro _; rw [t3]; exact s3.le
  have n4 : ¬ Reading3Confined (h3Chars q) y (vertexChain 4) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t4] at this; linarith
  have n5 : ¬ Reading3Confined (h3Chars q) y (vertexChain 5) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t5] at this; linarith
  have f6 : Reading3Confined (h3Chars q) y (vertexChain 6) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro _; rw [t6]; exact s6.le
  have n7 : ¬ Reading3Confined (h3Chars q) y (vertexChain 7) := by
    rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t7] at this; linarith
  exact ⟨⟨f0, n1, n2, f3, n4, n5, f6, n7⟩, ⟨f3, n2, n4⟩, ⟨f6, n5, n7⟩, ⟨f0, f3⟩, ⟨f3, f6⟩,
    fun m hm h => n1 (h 1 hm)⟩

end RingFirst

/-- **Neutral two-photon identities in any Hecke algebra, ring-first.** -/
theorem two_photon_neutral_ring {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (q qinv : R) (σ₀ : A) (σ₁ : Aˣ) (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1)
    (b : R) (hb : (1 + stepTwo q qinv ^ 2) * b = -stepTwo q qinv) :
    σ₀ ^ 2 = hopfMesonPos q qinv σ₀ ∧
    sigma0Inv q qinv σ₀ ^ 2 = hopfMesonNeg q qinv σ₀ ∧
    hopfMesonPos q qinv σ₀ = twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) ∧
    hopfMesonNeg q qinv σ₀ = (1 + stepTwo q qinv ^ 2) • twoStrandPhoton σ₀ σ₁ b ∧
    (1 + stepTwo q qinv ^ 2) •
        (twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) * twoStrandPhoton σ₀ σ₁ b) = 1 ∧
    ((2 + stepTwo q qinv ^ 2) * (1 + stepTwo q qinv ^ 2)) •
        (twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) * twoStrandPhoton σ₀ σ₁ b) =
      hopfMesonPos q qinv σ₀ + hopfMesonNeg q qinv σ₀ := by
  have hprod : twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) * twoStrandPhoton σ₀ σ₁ b =
      (1 + stepTwo q qinv * b) • (1 : A) := by
    rw [twoStrandPhoton_mul q qinv σ₀ σ₁ hσ₀]
    have hc : stepTwo q qinv + b + stepTwo q qinv * stepTwo q qinv * b = 0 := by
      linear_combination hb
    rw [hc, zero_smul, add_zero]
  have hunit : (1 + stepTwo q qinv ^ 2) * (1 + stepTwo q qinv * b) = 1 := by
    linear_combination stepTwo q qinv * hb
  have hone : (1 + stepTwo q qinv ^ 2) •
      (twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) * twoStrandPhoton σ₀ σ₁ b) = 1 := by
    rw [hprod, smul_smul, hunit, one_smul]
  refine ⟨sigma0_sq_eq_hopfMesonPos q qinv σ₀ hσ₀, sigma0Inv_sq_eq_hopfMesonNeg q qinv σ₀ hσ₀,
    hopfMesonPos_eq_photon q qinv σ₀ σ₁, ?_, hone, ?_⟩
  · rw [twoStrandPhoton_eq, hopfMesonNeg, smul_add, smul_smul, hb, neg_smul, sub_eq_add_neg]
  · rw [← smul_smul, hone, hopfMeson_neutral_sum]

/-- The neutral lepton pair `Δ₃·Δ₃⁻¹` is strictly interior at every weight: its characters are
`2` on `(2,1)` and `1` on `(3)` and `(1,1,1)`. -/
theorem neutral_lepton_pair_strictlyInterior {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {q : K} (hq : 0 < q) (y : H3Block → K) :
    StrictlyInterior (h3Chars q) y (electronWord ++ positronWord) := by
  have h1 : 1 + stepTwo q q⁻¹ ^ 2 ≠ 0 := by positivity
  have hstd := (electron_positron_eq_two_photon_all_blocks (isUnit_iff_ne_zero.mpr hq.ne')
      (by rw [Ring.inverse_eq_inv']; exact isUnit_iff_ne_zero.mpr h1)).1
  intro l _
  cases l with
  | triv =>
    have : trivVal q (electronWord ++ positronWord) = 1 := by
      simp [electronWord, positronWord, trivVal, hq.ne']
    simp only [h3Chars]; rw [this]; exact one_pos
  | std =>
    simp only [h3Chars]; rw [hstd, Matrix.trace_one, Fintype.card_fin]; exact two_pos
  | sgn =>
    have : sgnVal q (electronWord ++ positronWord) = 1 := by
      simp [electronWord, positronWord, sgnVal, hq.ne']
    simp only [h3Chars]; rw [this]; exact one_pos

section Units

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

/-- A positive element of an ordered field is a unit. -/
private theorem isUnit_of_pos (hq : 0 < q) : IsUnit q := isUnit_iff_ne_zero.mpr hq.ne'

private theorem isUnit_sq_add_one (q : K) : IsUnit (q ^ 2 + 1) :=
  isUnit_iff_ne_zero.mpr (by positivity)

private theorem isUnit_one_add_stepTwo_sq (q : K) :
    IsUnit (1 + stepTwo q (Ring.inverse q) ^ 2) :=
  isUnit_iff_ne_zero.mpr (by positivity)

private theorem twenty_mul_le (hq2 : q ≤ 23 / 20) : 20 * q ≤ 23 := by linarith

end Units

/-- **`prop:gamma-gamma-endpoint-selection`, collected at the stated ranges.** -/
theorem gamma_gamma_endpoint_selection_full
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] :
    -- (1) normal-form rewrites (equal block characters) preserve confinement
    (∀ {W ι : Type*} (B : BlockCharData K W ι) (y : ι → K) {w w' : W},
      (∀ l, B.char w l = B.char w' l) → (Reading3Confined B y w ↔ Reading3Confined B y w')) ∧
    -- (1) blockwise invertible conjugation preserves confinement
    (∀ {W ι : Type*} {d : ι → ℕ} (proj : W → (l : ι) → Matrix (Fin (d l)) (Fin (d l)) K)
       (y : ι → K) {w w' : W} (U U_inv : (l : ι) → Matrix (Fin (d l)) (Fin (d l)) K),
      (∀ l, U_inv l * U l = 1) → (∀ l, proj w' l = U l * proj w l * U_inv l) →
      (Reading3Confined (BlockCharData.ofMatrices proj) y w' ↔
        Reading3Confined (BlockCharData.ofMatrices proj) y w)) ∧
    -- (1) full twist invariance, every `q > 0`
    (∀ {q : K}, 0 < q → ∀ (y : H3Block → K) (w : BraidWord3),
      Reading3Confined (h3Chars q) y (fullTwistWord ++ w) ↔ Reading3Confined (h3Chars q) y w) ∧
    -- (1) Borromean core, every unit `q`
    (∀ {q : K}, IsUnit q → ∀ {y : H3Block → K}, 0 < y .std →
      (Reading3Confined (h3Chars q) y (vertexChain 3) ↔ (1 + hq q ^ 2) ^ 2 ≤ 3)) ∧
    -- (1) the vertex chain over any ordered commutative ring, every unit `q` with
    -- `0 < h²` and `10·h² ≤ 1`, any weight with `y_{(2,1)} > 0`
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q : R}, IsUnit q →
      0 < hq q ^ 2 → 10 * hq q ^ 2 ≤ 1 → ∀ (y : H3Block → R), 0 < y .std →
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
    -- (1) for instance `1 < q ≤ 23/20` gives `0 < h²` and `10·h² ≤ 1`
    (∀ {q : K}, 1 < q → q ≤ 23 / 20 → IsUnit q ∧ 0 < hq q ^ 2 ∧ 10 * hq q ^ 2 ≤ 1) ∧
    -- (2) the lepton half-twists have zero `(2,1)` character over every commutative ring
    (∀ {R : Type*} [CommRing R] {q : R}, IsUnit q →
      (h3Chars q).char electronWord .std = 0 ∧ (h3Chars q).char positronWord .std = 0) ∧
    (∀ {q : K}, 0 < q →
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) electronWord ∧
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) positronWord ∧
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) hopfStabilisedPos) ∧
    -- (2) no scalar two-photon factorisation of `Δ₃` on the three blocks, every `q > 0`
    (∀ {q : K}, 0 < q → ∀ a b c a' b' c' l : K,
      QOU.MassTheory.ElectronNotTwoPhoton.photonMat q a b c *
          QOU.MassTheory.ElectronNotTwoPhoton.photonMat q a' b' c' =
        l • QOU.MassTheory.ElectronNotTwoPhoton.electronMat q →
      QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q a b c *
          QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q a' b' c' = l * q ^ 3 →
      QOU.MassTheory.ElectronNotTwoPhoton.signPhoton q a b c *
          QOU.MassTheory.ElectronNotTwoPhoton.signPhoton q a' b' c' = -l / q ^ 3 →
      l = 0) ∧
    -- (2) a two-photon factorisation with `λ ≠ 0` on `(3) ⊕ (2,1)`, every `q > 0`, `q ≠ 1`
    (∀ {q : K}, 0 < q → q ≠ 1 → ∃ a b c a' b' c' l : K, l ≠ 0 ∧
      QOU.MassTheory.ElectronNotTwoPhoton.photonMat q a b c *
          QOU.MassTheory.ElectronNotTwoPhoton.photonMat q a' b' c' =
        l • QOU.MassTheory.ElectronNotTwoPhoton.electronMat q ∧
      QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q a b c *
          QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q a' b' c' = l * q ^ 3) ∧
    -- (2) the neutral lepton pair: strictly interior, and `(1 + h²)·γ(h)·γ(b) = Δ₃Δ₃⁻¹` on
    -- each block, every `q > 0`
    (∀ {q : K}, 0 < q → (∀ y, StrictlyInterior (h3Chars q) y (electronWord ++ positronWord)) ∧
      (stdMat q (electronWord ++ positronWord) = 1 ∧
        (1 + stepTwo q q⁻¹ ^ 2) • (QOU.MassTheory.ElectronNotTwoPhoton.photonMat q
            (stepTwo q q⁻¹) 0 0 * QOU.MassTheory.ElectronNotTwoPhoton.photonMat q
            (-stepTwo q q⁻¹ / (1 + stepTwo q q⁻¹ ^ 2)) 0 0) = 1 ∧
        (1 + stepTwo q q⁻¹ ^ 2) * (QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q
            (stepTwo q q⁻¹) 0 0 * QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q
            (-stepTwo q q⁻¹ / (1 + stepTwo q q⁻¹ ^ 2)) 0 0) =
          trivVal q (electronWord ++ positronWord) ∧
        (1 + stepTwo q q⁻¹ ^ 2) * (QOU.MassTheory.ElectronNotTwoPhoton.signPhoton q
            (stepTwo q q⁻¹) 0 0 * QOU.MassTheory.ElectronNotTwoPhoton.signPhoton q
            (-stepTwo q q⁻¹ / (1 + stepTwo q q⁻¹ ^ 2)) 0 0) =
          sgnVal q (electronWord ++ positronWord))) ∧
    -- (2), (3) in every algebra over a commutative ring with `σ₀² = h·σ₀ + 1`, for every `b`
    -- with `(1 + h²)·b = -h`: Hopf mesons as photons, `(1 + h²)·γ(h)γ(b) = 1 = u·u⁻¹` for every
    -- unit `u` (in particular `Δ₃Δ₃⁻¹`), and the neutral two-photon identity
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (q qinv : R) (σ₀ : A) (σ₁ : Aˣ),
      σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1 → ∀ b : R, (1 + stepTwo q qinv ^ 2) * b = -stepTwo q qinv →
      σ₀ ^ 2 = hopfMesonPos q qinv σ₀ ∧
      sigma0Inv q qinv σ₀ ^ 2 = hopfMesonNeg q qinv σ₀ ∧
      hopfMesonPos q qinv σ₀ = twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) ∧
      hopfMesonNeg q qinv σ₀ = (1 + stepTwo q qinv ^ 2) • twoStrandPhoton σ₀ σ₁ b ∧
      (∀ u : Aˣ, (u : A) * ↑u⁻¹ = (1 + stepTwo q qinv ^ 2) •
        (twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) * twoStrandPhoton σ₀ σ₁ b)) ∧
      ((2 + stepTwo q qinv ^ 2) * (1 + stepTwo q qinv ^ 2)) •
          (twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) * twoStrandPhoton σ₀ σ₁ b) =
        hopfMesonPos q qinv σ₀ + hopfMesonNeg q qinv σ₀ ∧
      hopfMesonPos q qinv σ₀ + hopfMesonNeg q qinv σ₀ = (2 + stepTwo q qinv ^ 2) • (1 : A)) ∧
    -- (3) over an ordered field with `q > 0`, `b = -h/(1 + h²)` solves `(1 + h²)·b = -h`
    (∀ {q : K}, 0 < q → (1 + stepTwo q q⁻¹ ^ 2) * (-stepTwo q q⁻¹ / (1 + stepTwo q q⁻¹ ^ 2)) =
      -stepTwo q q⁻¹) ∧
    -- (3) the Hopf mesons, every `q > 0`
    (∀ (q : Kˣ), 0 < (q : K) →
      (∀ y : H2Block → K, StrictlyInterior (h2Chars q) y 2 ∧ StrictlyInterior (h2Chars q) y (-2)) ∧
      (∀ b, 0 < h2MarkovWeight q b) ∧
      EndpointConfined (h2Chars q) (h2MarkovWeight q) (fun j : ℕ => (j : ℤ)) 2 ∧
      ¬ Reading3Confined (h2Chars q) (h2MarkovWeight q) 1) ∧
    -- (3) the Hopf meson characters lie in `{q², q⁻²}`; `χ_{(1,1)}(σ₀) = -q⁻¹`
    (∀ (q : Kˣ),
      (h2Chars q).char 2 .sym = ((q ^ 2 : Kˣ) : K) ∧ (h2Chars q).char 2 .alt = ((q⁻¹ ^ 2 : Kˣ) : K) ∧
      (h2Chars q).char (-2) .sym = ((q⁻¹ ^ 2 : Kˣ) : K) ∧
      (h2Chars q).char (-2) .alt = ((q ^ 2 : Kˣ) : K) ∧
      (h2Chars q).char 1 .alt = ((-q⁻¹ : Kˣ) : K)) ∧
    -- (3) `σ₀²σ₁ = σ₀·Δ₃·σ₀⁻¹` on `(2,1)`, every unit `q` in a commutative ring
    (∀ {R : Type*} [CommRing R] {q : R}, IsUnit q →
      stdMat q hopfStabilisedPos = s0 q * stdMat q electronWord * s0inv q) ∧
    -- (3) `σ₀⁻²σ₁` and the superseded `T(2,5)` word
    (∀ {q : K}, IsUnit q → (h3Chars q).char hopfStabilisedNeg .std = hq q * (2 + hq q ^ 2)) ∧
    (∀ {q : K}, 1 < q → StrictlyInterior (h3Chars q) (h3MarkovWeight q) hopfStabilisedNeg) ∧
    (∀ {R : Type*} [CommRing R] {q : R}, IsUnit q →
      (∀ b, (h3Chars q).char oldT25MesonWord b = (h3Chars q).char (fullTwistWord ++ vtxWord) b) ∧
      (h3Chars q).char oldT25MesonWord .std = -(1 + hq q ^ 2)) ∧
    (∀ {q : K}, 0 < q → ∀ {y : H3Block → K}, 0 < y .std →
      ¬ Reading3Confined (h3Chars q) y oldT25MesonWord) ∧
    -- the library capstone, at `1 < q ≤ 23/20`
    (∀ {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20),
      type_of% (gamma_gamma_endpoint_selection (isUnit_of_pos (one_pos.trans hq1))
        (isUnit_sq_add_one q) (isUnit_one_add_stepTwo_sq q) hq1 (twenty_mul_le hq2))) := by
  have hsq : ∀ q : K, 0 < q → IsUnit (q ^ 2 + 1) := fun q _ =>
    isUnit_iff_ne_zero.mpr (by positivity)
  refine ⟨fun {W ι} B y {w w'} h => reading3Confined_congr (B := B) y h,
    fun {W ι d} proj y {w w'} U U_inv hinv hconj =>
      reading3Confined_conj_iff proj y U U_inv hinv hconj,
    fun hq y w => reading3Confined_fullTwist_append_iff (isUnit_of_pos hq) hq y w,
    fun hq0 _ hy => borromean_reading3Confined_iff_sq_le_three hq0 hy,
    fun hq0 hx0 hx1 y hy => vertexChain_package_ring hq0 hx0 hx1 y hy, ?_,
    fun hq0 => ⟨electron_hook_char_zero hq0, positron_hook_char_zero hq0⟩,
    fun hq => ⟨electron_onZeroBoundary_markov (isUnit_of_pos hq) (isUnit_sq_add_one _) hq,
      positron_onZeroBoundary_markov (isUnit_of_pos hq) (isUnit_sq_add_one _) hq,
      hopfStabilisedPos_onZeroBoundary_markov (isUnit_of_pos hq) (isUnit_sq_add_one _) hq⟩,
    ?_, ?_, ?_, ?_, ?_, ?_,
    fun q => by
      have e2 : (2 : ℤ) = ((2 : ℕ) : ℤ) := rfl
      simp only [h2Chars, e2, zpow_neg, zpow_natCast, zpow_one, Units.val_pow_eq_pow_val,
        Units.val_inv_eq_inv_val, Units.val_neg, neg_sq, inv_pow, inv_inv]
      exact ⟨trivial, trivial, trivial, trivial, trivial⟩,
    fun hq0 => (hopfStabilisedPos_conj_electron hq0).1,
    fun hq0 => hopfStabilisedNeg_hook_char hq0,
    fun hq1 => hopfStabilisedNeg_strictlyInterior_markov (isUnit_of_pos (one_pos.trans hq1))
      (isUnit_sq_add_one _) hq1,
    fun hq0 => ⟨oldT25MesonWord_chars_eq hq0, by
      rw [oldT25MesonWord_chars_eq hq0 .std]
      simp only [h3Chars, stdMat_append, stdMat_fullTwistWord hq0, stdMat_vtxWord, one_mul,
        V_trace hq0]⟩,
    fun hq _ hy => oldT25MesonWord_not_reading3Confined (isUnit_of_pos hq) hq hy,
    fun {q} hq1 hq2 => gamma_gamma_endpoint_selection (isUnit_of_pos (one_pos.trans hq1))
      (isUnit_sq_add_one q) (isUnit_one_add_stepTwo_sq q) hq1 (twenty_mul_le hq2)⟩
  · intro q hq1 hq2
    obtain ⟨hx0, hx1⟩ := hq_sq_bounds (isUnit_of_pos (one_pos.trans hq1)) hq1 (twenty_mul_le hq2)
    exact ⟨isUnit_iff_ne_zero.mpr (by linarith), hx0, by linarith⟩
  · intro q hq a b c a' b' c' l h ht hs
    have h2 : q ^ 2 - q + 1 ≠ 0 := by nlinarith [sq_nonneg (q - 1)]
    have h1 : q ^ 2 + 1 ≠ 0 := by positivity
    have h3 : q ^ 2 + q + 1 ≠ 0 := by positivity
    exact QOU.MassTheory.ElectronNotTwoPhoton.electron_not_two_photon q a b c a' b' c' l
      (isUnit_iff_ne_zero.mpr hq.ne') (mem_nonZeroDivisors_of_ne_zero h1)
      (mem_nonZeroDivisors_of_ne_zero h2) (mem_nonZeroDivisors_of_ne_zero h3) h ht
      (by rw [hs, Ring.inverse_eq_inv', inv_pow, div_eq_mul_inv])
  · intro q hq hq1
    have hm : IsUnit (q - 1) := isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hq1)
    have hp : IsUnit (q + 1) := isUnit_iff_ne_zero.mpr (by positivity)
    have h4 : IsUnit (q ^ 4 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
    have h6 : IsUnit (q ^ 4 - q ^ 2 + 1) :=
      isUnit_iff_ne_zero.mpr (by nlinarith [sq_nonneg (q ^ 2 - 1), sq_nonneg q])
    have hu : IsUnit q := isUnit_iff_ne_zero.mpr hq.ne'
    open QOU.MassTheory.ElectronTwoPhotonTL in
    exact ⟨a₁ q, b₁ q, c₁ q, a₂ q, b₂ q, c₂ q, lam q, (isUnit_lam q hu hm hp h6).ne_zero,
      electron_two_photon_block q hu hm hp h4 h6, electron_two_photon_triv q hm hp h4 h6⟩
  · intro q hq
    have h1 : 1 + stepTwo q q⁻¹ ^ 2 ≠ 0 := by positivity
    exact ⟨neutral_lepton_pair_strictlyInterior hq,
      by simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using
        electron_positron_eq_two_photon_all_blocks (isUnit_iff_ne_zero.mpr hq.ne')
          (by rw [Ring.inverse_eq_inv']; exact isUnit_iff_ne_zero.mpr h1)⟩
  · intro R A _ _ _ q qinv σ₀ σ₁ hσ₀ b hb
    obtain ⟨e1, e2, e3, e4, e5, e6⟩ := two_photon_neutral_ring q qinv σ₀ σ₁ hσ₀ b hb
    exact ⟨e1, e2, e3, e4, fun u => by rw [Units.mul_inv, e5], e6,
      hopfMeson_neutral_sum q qinv σ₀⟩
  · intro q hq
    have h1 : 1 + stepTwo q q⁻¹ ^ 2 ≠ 0 := by positivity
    field_simp
  · intro q hq
    have hu : IsUnit ((q : K) ^ 2 + 1) := hsq _ hq
    exact ⟨fun y => ⟨h2_hopfMesonPos_strictlyInterior q y, h2_hopfMesonNeg_strictlyInterior q y⟩,
      fun b => h2MarkovWeight_pos q hu b, (h2_hopf_endpoint_tunnel hq hu).1,
      (h2_hopf_endpoint_tunnel hq hu).2⟩

end QOU.Confinement
