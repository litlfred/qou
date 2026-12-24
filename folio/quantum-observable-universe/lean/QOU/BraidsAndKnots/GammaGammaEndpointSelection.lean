import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import QOU.Core.QStep
import QOU.StandardModel.Photon
import QOU.Confinement.PhotonPairPolygon
import QOU.MassTheory.ElectronTwoPhotonTL

/-!
# Endpoint Confinement, Photon-Pair Selection, and the Hopf Meson

Formalises the endpoint-confinement discipline tying two-photon (`γγ`) pair production to
the block-character positivity layer of `def:confined-particle`, updated for the Hopf-class
meson `𝔐_± = σ₀^{±2} ∈ B₂` (`def:categorical-meson`) and the four-term affine photon
`γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` (`QOU.Photon.photon`).

All step operators route through `QStep` (`h = stepTwo q q⁻¹ = q - q⁻¹`), and every
declaration is proved over generic rings or ordered fields (`[CommRing R]`, `[Field K]`,
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`) with zero transcendental or real-analysis
imports.

## Main Definitions and Results

1. **Abstract block-character confinement & endpoint paths (`Section 1`):**
   * `Reading3Confined`, `OnZeroBoundary`, `StrictlyInterior` over `BlockCharData`.
   * `EndpointConfined`, `StepwiseConfined`, `ConfinedIsland`, normal-form rewrite invariance
     `reading3Confined_congr`, and conjugation invariance `reading3Confined_conj_iff`.
2. **Two-strand photon subalgebra & Hopf meson algebra over `[CommRing R]` (`Section 2`):**
   * `hopfMesonPos` (`1 + hσ₀ = σ₀²`), `hopfMesonNeg` (`(1 + h²)·1 - hσ₀ = σ₀⁻²`),
     their inverse pairing `hopfMesonPos_mul_neg`, and the neutral superposition
     `hopfMeson_neutral_sum` (`𝔐_+ + 𝔐_- = (2 + h²)·1 = (q² + q⁻²)·1`).
   * Exact two-photon factorisations `hopfMesonPos_eq_photon`, `hopfMesonNeg_eq_scaled_photon`,
     and `hopfMeson_neutral_eq_two_photon` via `QOU.Photon.photon`.
3. **Two-row Markov weights & `H₂(q)` Hopf meson endpoint tunnelling (`Section 3`):**
   * Rational two-row (`z = q³/(q² + 1)`) Schur weights `h2MarkovWeight` with both `(2)` and
     `(1,1)` strictly active (`h2MarkovWeight_pos`).
   * Both chiral Hopf mesons `σ₀^{±2}` are `StrictlyInterior` on `H₂(q)` for all `q ≠ 0`,
     reached from the vacuum across the unconfined single crossing `σ₀` (`h2_hopf_endpoint_tunnel`).
4. **`H₃(q)` vertex-chain tunnelling, lepton boundary, & stabilised Hopf meson (`Section 4`):**
   * Rational two-row Markov weights `h3MarkovWeight` with `y_{(3)} > 0`, `y_{(2,1)} > 0`, and
     `y_{(1,1,1)} = 0` (`h3MarkovWeight_decomp`, `h3MarkovWeight_active`).
   * Exact Borromean deconfinement threshold `borromean_reading3Confined_iff_sq_le_three`
     (`(1 + h²)² ≤ 3`) and full sign table `vertexChain_table` (`k = 0 … 7`) for `1 < q ≤ 23/20`,
     giving `vertexChain_tunnel_vacuum_borromean`, `vertexChain_tunnel_borromean_six`,
     `vertexChain_not_stepwise`, `confinedIsland_three`, and `confinedIsland_six`.
   * Central full-twist invariance `reading3Confined_fullTwist_append_iff` and proof that the
     superseded one-component `T(2,5)` word `(σ₀σ₁)²σ₁σ₀ = Δ₃²·V` is unconfined at every `q > 0`
     (`oldT25MesonWord_not_reading3Confined`, `oldT25MesonWord_not_endpoint`).
   * Electron/positron zero-character boundary `electron_onZeroBoundary_markov` and
     `positron_onZeroBoundary_markov` (`χ_{(2,1)}(Δ₃^{±1}) = 0` for all `q ≠ 0`), neutral-pair
     two-photon identity `electron_positron_eq_two_photon_all_blocks`, and Markov-stabilised
     Hopf meson confinement `hopfStabilisedPos_onZeroBoundary_markov` and
     `hopfStabilisedNeg_strictlyInterior_markov`.

LaTeX label: `prop:gamma-gamma-endpoint-selection`
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.GammaGammaEndpointSelection

open Matrix
open _root_.QStep
open QOU.Photon
open QOU.Confinement.PhotonPairPolygon

/-! ## 1. Abstract Block-Character Positivity and Endpoint Confinement -/

/-- Character evaluation data for candidates `W` across Wedderburn block labels `ι`. -/
structure BlockCharData (R : Type*) (W ι : Type*) where
  /-- Block character `χ_l(w)` of candidate `w` on block `l`. -/
  char : W → ι → R

/-- Construct `BlockCharData` from matrix block projections via matrix trace. -/
def BlockCharData.ofMatrices {R : Type*} [AddCommMonoid R] {W ι : Type*} {d : ι → ℕ}
    (proj : W → (l : ι) → Matrix (Fin (d l)) (Fin (d l)) R) : BlockCharData R W ι where
  char w l := (proj w l).trace

section Abstract

variable {R W ι : Type*}

/-- **Block-character confinement (Reading 3)**: `χ_l(w) ≥ 0` on every block with `y_l > 0`. -/
def Reading3Confined [Zero R] [LT R] [LE R]
    (B : BlockCharData R W ι) (y : ι → R) (w : W) : Prop :=
  ∀ l, 0 < y l → 0 ≤ B.char w l

/-- **Zero-character boundary**: `w` is confined and vanishes on at least one active block. -/
def OnZeroBoundary [Zero R] [LT R] [LE R]
    (B : BlockCharData R W ι) (y : ι → R) (w : W) : Prop :=
  Reading3Confined B y w ∧ ∃ l, 0 < y l ∧ B.char w l = 0

/-- **Strictly interior confined state**: `χ_l(w) > 0` on every active block `y_l > 0`. -/
def StrictlyInterior [Zero R] [LT R]
    (B : BlockCharData R W ι) (y : ι → R) (w : W) : Prop :=
  ∀ l, 0 < y l → 0 < B.char w l

theorem strictlyInterior_imp_reading3Confined [Zero R] [PartialOrder R]
    {B : BlockCharData R W ι} {y : ι → R} {w : W}
    (h : StrictlyInterior B y w) : Reading3Confined B y w :=
  fun l hl => le_of_lt (h l hl)

/-- **Endpoint confinement**: the initial state `x 0` and final state `x m` are confined;
interior steps `x 1, …, x (m - 1)` are unconstrained. -/
def EndpointConfined [Zero R] [LT R] [LE R]
    (B : BlockCharData R W ι) (y : ι → R) (x : ℕ → W) (m : ℕ) : Prop :=
  Reading3Confined B y (x 0) ∧ Reading3Confined B y (x m)

/-- **Stepwise confinement**: every intermediate state `x j` (`j ≤ m`) is confined. -/
def StepwiseConfined [Zero R] [LT R] [LE R]
    (B : BlockCharData R W ι) (y : ι → R) (x : ℕ → W) (m : ℕ) : Prop :=
  ∀ j ≤ m, Reading3Confined B y (x j)

/-- **Confined island**: `x k` is confined while both immediate neighbours on the chain are not. -/
def ConfinedIsland [Zero R] [LT R] [LE R]
    (B : BlockCharData R W ι) (y : ι → R) (x : ℕ → W) (k : ℕ) : Prop :=
  Reading3Confined B y (x k) ∧ ¬ Reading3Confined B y (x (k - 1)) ∧
    ¬ Reading3Confined B y (x (k + 1))

theorem step_imp_endpointConfined [Zero R] [LT R] [LE R]
    {B : BlockCharData R W ι} {y : ι → R} {x : ℕ → W} {m : ℕ}
    (h : StepwiseConfined B y x m) : EndpointConfined B y x m :=
  ⟨h 0 (Nat.zero_le m), h m le_rfl⟩

/-- Normal-form rewrites preserve all block characters and therefore preserve confinement. -/
theorem reading3Confined_congr [Zero R] [LT R] [LE R]
    {B : BlockCharData R W ι} (y : ι → R) {w w' : W}
    (h : ∀ l, B.char w l = B.char w' l) :
    Reading3Confined B y w ↔ Reading3Confined B y w' := by
  unfold Reading3Confined
  simp only [h]

/-- Trace of a matrix conjugated by a left-right inverse pair equals the original trace. -/
theorem trace_conj_inv {S n : Type*} [CommRing S] [Fintype n] [DecidableEq n]
    (U U_inv M : Matrix n n S) (hinv : U_inv * U = 1) :
    (U * M * U_inv).trace = M.trace := by
  rw [Matrix.trace_mul_comm (U * M) U_inv, ← Matrix.mul_assoc, hinv, Matrix.one_mul]

/-- Elastic conjugation in every Wedderburn block preserves `Reading3Confined`. -/
theorem reading3Confined_conj_iff {S : Type*} [CommRing S] [PartialOrder S]
    {d : ι → ℕ} (proj : W → (l : ι) → Matrix (Fin (d l)) (Fin (d l)) S)
    (y : ι → S) {w w' : W}
    (U U_inv : (l : ι) → Matrix (Fin (d l)) (Fin (d l)) S)
    (hinv : ∀ l, U_inv l * U l = 1)
    (hconj : ∀ l, proj w' l = U l * proj w l * U_inv l) :
    Reading3Confined (BlockCharData.ofMatrices proj) y w' ↔
      Reading3Confined (BlockCharData.ofMatrices proj) y w := by
  apply reading3Confined_congr
  intro l
  dsimp only [BlockCharData.ofMatrices]
  rw [hconj l, trace_conj_inv (U l) (U_inv l) (proj w l) (hinv l)]

end Abstract

/-! ## 2. Two-Strand Photon Subalgebra and Hopf Meson Normal Forms Over `[CommRing R]` -/

section HopfMesonAlgebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Positive Hopf meson normal form `𝔐_+ = 1 + h·σ₀` (`h = stepTwo q qinv`). -/
def hopfMesonPos (q qinv : R) (σ₀ : A) : A :=
  1 + stepTwo q qinv • σ₀

/-- Negative Hopf meson normal form `𝔐_- = (1 + h²)·1 - h·σ₀` (`h = stepTwo q qinv`). -/
def hopfMesonNeg (q qinv : R) (σ₀ : A) : A :=
  (1 + stepTwo q qinv ^ 2) • (1 : A) - stepTwo q qinv • σ₀

/-- Hecke inverse `σ₀⁻¹ = σ₀ - h·1` of a generator obeying `σ₀² = h·σ₀ + 1`. -/
def sigma0Inv (q qinv : R) (σ₀ : A) : A :=
  σ₀ - stepTwo q qinv • (1 : A)

/-- Two-strand specialisation `γ(a, 0, 0) = 1 + a·σ₀` of `QOU.Photon.photon`. -/
def twoStrandPhoton (σ₀ : A) (σ₁ : Aˣ) (a : R) : A :=
  photon σ₀ σ₁ ⟨a, 0, 0⟩

theorem twoStrandPhoton_eq (σ₀ : A) (σ₁ : Aˣ) (a : R) :
    twoStrandPhoton σ₀ σ₁ a = 1 + a • σ₀ := by
  simp [twoStrandPhoton, photon]

/-- `𝔐_+` is directly the affine two-strand photon `γ(h, 0, 0)` at weight `h = q - q⁻¹`. -/
theorem hopfMesonPos_eq_photon (q qinv : R) (σ₀ : A) (σ₁ : Aˣ) :
    hopfMesonPos q qinv σ₀ = twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) := by
  rw [twoStrandPhoton_eq, hopfMesonPos]

theorem sigma0_sq_eq_hopfMesonPos (q qinv : R) (σ₀ : A)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1) :
    σ₀ ^ 2 = hopfMesonPos q qinv σ₀ := by
  rw [sq, hσ₀, hopfMesonPos, add_comm]

theorem sigma0_mul_sigma0Inv (q qinv : R) (σ₀ : A)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1) :
    σ₀ * sigma0Inv q qinv σ₀ = 1 := by
  rw [sigma0Inv, mul_sub, hσ₀, mul_smul_comm, mul_one]
  abel

theorem sigma0Inv_mul_sigma0 (q qinv : R) (σ₀ : A)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1) :
    sigma0Inv q qinv σ₀ * σ₀ = 1 := by
  rw [sigma0Inv, sub_mul, hσ₀, smul_mul_assoc, one_mul]
  abel

theorem sigma0Inv_sq_eq_hopfMesonNeg (q qinv : R) (σ₀ : A)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1) :
    sigma0Inv q qinv σ₀ ^ 2 = hopfMesonNeg q qinv σ₀ := by
  rw [sq, sigma0Inv, sub_mul, mul_sub, mul_sub, hσ₀, hopfMesonNeg]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
  module

/-- Inverse pairing `𝔐_+ · 𝔐_- = 1` in any Hecke algebra over `[CommRing R]`. -/
theorem hopfMesonPos_mul_neg (q qinv : R) (σ₀ : A)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1) :
    hopfMesonPos q qinv σ₀ * hopfMesonNeg q qinv σ₀ = 1 := by
  rw [hopfMesonPos, hopfMesonNeg, add_mul, mul_sub, mul_sub, one_mul, one_mul,
    smul_mul_assoc, mul_smul_comm, smul_mul_assoc, mul_smul_comm, hσ₀, mul_one]
  simp only [smul_add, smul_smul]
  module

/-- Neutral `C`-even superposition `𝔐_+ + 𝔐_- = (2 + h²)·1`, cancelling the odd `σ₀` term. -/
theorem hopfMeson_neutral_sum (q qinv : R) (σ₀ : A) :
    hopfMesonPos q qinv σ₀ + hopfMesonNeg q qinv σ₀ =
      (2 + stepTwo q qinv ^ 2) • (1 : A) := by
  rw [hopfMesonPos, hopfMesonNeg]
  module

theorem two_add_stepTwo_sq_eq {q qinv : R} (hq_inv : q * qinv = 1) :
    2 + stepTwo q qinv ^ 2 = q ^ 2 + qinv ^ 2 := by
  unfold stepTwo
  linear_combination -2 * hq_inv

/-- Product law in the two-strand photon subalgebra:
`γ(a, 0, 0) · γ(b, 0, 0) = (1 + ab)·1 + (a + b + h·ab)·σ₀`. -/
theorem twoStrandPhoton_mul (q qinv : R) (σ₀ : A) (σ₁ : Aˣ)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1) (a b : R) :
    twoStrandPhoton σ₀ σ₁ a * twoStrandPhoton σ₀ σ₁ b =
      (1 + a * b) • (1 : A) + (a + b + stepTwo q qinv * a * b) • σ₀ := by
  rw [twoStrandPhoton_eq, twoStrandPhoton_eq, add_mul, mul_add, mul_add,
    one_mul, mul_one, one_mul, smul_mul_assoc, mul_smul_comm, smul_smul, hσ₀]
  module

end HopfMesonAlgebra

section HopfMesonField

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- With `1 + h²` a unit (`h = stepTwo q qinv`), `𝔐_-` is `(1 + h²)` times the conjugate
two-strand photon `γ(-h/(1 + h²), 0, 0)`, where `/` is `Ring.inverse`. -/
theorem hopfMesonNeg_eq_scaled_photon (q qinv : K) (σ₀ : A) (σ₁ : Aˣ)
    (h1 : IsUnit (1 + stepTwo q qinv ^ 2)) :
    hopfMesonNeg q qinv σ₀ =
      (1 + stepTwo q qinv ^ 2) •
        twoStrandPhoton σ₀ σ₁ (-stepTwo q qinv * Ring.inverse (1 + stepTwo q qinv ^ 2)) := by
  rw [twoStrandPhoton_eq, hopfMesonNeg, smul_add, smul_smul]
  have hI := Ring.mul_inverse_cancel _ h1
  have hcancel : (1 + stepTwo q qinv ^ 2) *
      (-stepTwo q qinv * Ring.inverse (1 + stepTwo q qinv ^ 2)) = -stepTwo q qinv := by
    linear_combination (-stepTwo q qinv) * hI
  rw [hcancel, neg_smul, sub_eq_add_neg]

/-- Exact two-photon neutral-channel identity: the non-bare conjugate pair
`γ(h, 0, 0)` and `γ(-h/(1 + h²), 0, 0)` multiplies to `(1 + h²)⁻¹·1` and hence scales to
the neutral Hopf meson superposition `𝔐_+ + 𝔐_- = (2 + h²)·1`. -/
theorem twoStrandPhoton_conjugate_pair_mul (q qinv : K) (σ₀ : A) (σ₁ : Aˣ)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1)
    (h1 : IsUnit (1 + stepTwo q qinv ^ 2)) :
    twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) *
        twoStrandPhoton σ₀ σ₁ (-stepTwo q qinv * Ring.inverse (1 + stepTwo q qinv ^ 2)) =
      Ring.inverse (1 + stepTwo q qinv ^ 2) • (1 : A) := by
  rw [twoStrandPhoton_mul q qinv σ₀ σ₁ hσ₀]
  generalize stepTwo q qinv = h at h1 ⊢
  have hI := Ring.mul_inverse_cancel _ h1
  have hc1 : 1 + h * (-h * Ring.inverse (1 + h ^ 2)) = Ring.inverse (1 + h ^ 2) := by
    linear_combination (-1 : K) * hI
  have hc0 : h + -h * Ring.inverse (1 + h ^ 2) + h * h * (-h * Ring.inverse (1 + h ^ 2)) = 0 := by
    linear_combination (-h) * hI
  rw [hc1, hc0, zero_smul, add_zero]

theorem hopfMeson_neutral_eq_two_photon (q qinv : K) (σ₀ : A) (σ₁ : Aˣ)
    (hσ₀ : σ₀ * σ₀ = stepTwo q qinv • σ₀ + 1)
    (h1 : IsUnit (1 + stepTwo q qinv ^ 2)) :
    ((2 + stepTwo q qinv ^ 2) * (1 + stepTwo q qinv ^ 2)) •
        (twoStrandPhoton σ₀ σ₁ (stepTwo q qinv) *
          twoStrandPhoton σ₀ σ₁ (-stepTwo q qinv * Ring.inverse (1 + stepTwo q qinv ^ 2))) =
      hopfMesonPos q qinv σ₀ + hopfMesonNeg q qinv σ₀ := by
  rw [twoStrandPhoton_conjugate_pair_mul q qinv σ₀ σ₁ hσ₀ h1, hopfMeson_neutral_sum, smul_smul]
  have hI := Ring.mul_inverse_cancel _ h1
  have hmul : (2 + stepTwo q qinv ^ 2) * (1 + stepTwo q qinv ^ 2) *
      Ring.inverse (1 + stepTwo q qinv ^ 2) = 2 + stepTwo q qinv ^ 2 := by
    linear_combination (2 + stepTwo q qinv ^ 2) * hI
  rw [hmul]

end HopfMesonField

/-! ## 3. Two-Row Markov Weights and `H₂(q)` Hopf Meson Endpoint Confinement -/

/-- Irreducible blocks of `H₂(q)`: symmetric `(2)` and alternating `(1,1)`. -/
inductive H2Block
  | sym
  | alt
  deriving DecidableEq, Repr

section H2Confinement

/-- Block characters of `σ₀^n ∈ B₂` (`n : ℤ`) on `H₂(q)`, for a unit `q` (powers in `Kˣ`). -/
def h2Chars {K : Type*} [CommRing K] (q : Kˣ) : BlockCharData K ℤ H2Block where
  char n b :=
    match b with
    | .sym => ((q ^ n : Kˣ) : K)
    | .alt => (((-q⁻¹) ^ n : Kˣ) : K)

/-- Rational two-row (`z = q³/(q² + 1)`) Schur weights on `H₂(q)`; `/` is `Ring.inverse`. -/
noncomputable def h2MarkovWeight {K : Type*} [CommRing K] (q : Kˣ) : H2Block → K
  | .sym => ((q : K) ^ 4 + (q : K) ^ 2 + 1) * Ring.inverse (((q : K) ^ 2 + 1) ^ 2)
  | .alt => (q : K) ^ 2 * Ring.inverse (((q : K) ^ 2 + 1) ^ 2)

theorem h2MarkovWeight_decomp {K : Type*} [CommRing K] (q : Kˣ)
    (hq2 : IsUnit ((q : K) ^ 2 + 1)) :
    h2MarkovWeight q .sym + h2MarkovWeight q .alt = 1 ∧
      (q : K) * h2MarkovWeight q .sym - ((q⁻¹ : Kˣ) : K) * h2MarkovWeight q .alt =
        (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) := by
  have hI := Ring.mul_inverse_cancel _ hq2
  have hqq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  simp only [h2MarkovWeight, ← Ring.inverse_pow]
  refine ⟨?_, ?_⟩
  · linear_combination (((q : K) ^ 2 + 1) * Ring.inverse ((q : K) ^ 2 + 1) + 1) * hI
  · linear_combination (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) * hI -
      (q : K) * Ring.inverse ((q : K) ^ 2 + 1) ^ 2 * hqq

/-- The value of a unit of a nontrivial strictly ordered ring has positive square. -/
private theorem val_sq_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (u : Kˣ) : 0 < (u : K) ^ 2 :=
  sq_pos_of_ne_zero (Units.ne_zero u)

/-- `Ring.inverse` of a positive unit is positive. -/
private theorem inverse_pos_of_isUnit' {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x : K} (hx : IsUnit x) (h : 0 < x) : 0 < Ring.inverse x := by
  have hm : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel x hx
  by_contra h'
  push_neg at h'
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h.le h'
  linarith

theorem h2MarkovWeight_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (hq2 : IsUnit ((q : K) ^ 2 + 1)) (b : H2Block) :
    0 < h2MarkovWeight q b := by
  have hq2_pos : 0 < (q : K) ^ 2 := val_sq_pos q
  have hI : 0 < Ring.inverse ((q : K) ^ 2 + 1) := inverse_pos_of_isUnit' hq2 (by linarith)
  have hden_pos : 0 < Ring.inverse (((q : K) ^ 2 + 1) ^ 2) := by
    rw [← Ring.inverse_pow]; exact pow_pos hI 2
  cases b with
  | sym =>
    simp only [h2MarkovWeight]
    have hnum : 0 < (q : K) ^ 4 + (q : K) ^ 2 + 1 := by nlinarith [sq_nonneg ((q : K) ^ 2)]
    exact mul_pos hnum hden_pos
  | alt =>
    simp only [h2MarkovWeight]
    exact mul_pos hq2_pos hden_pos

/-- Both chiral Hopf mesons `𝔐_+ = σ₀²` (`n = 2`) and `𝔐_- = σ₀⁻²` (`n = -2`) are strictly
interior on `H₂(q)` for every unit `q` and every weight `y`. -/
theorem h2_hopfMesonPos_strictlyInterior
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (y : H2Block → K) :
    StrictlyInterior (h2Chars q) y 2 := by
  intro b _
  cases b with
  | sym =>
    simp only [h2Chars, show (2 : ℤ) = ((2 : ℕ) : ℤ) by rfl, zpow_natCast,
      Units.val_pow_eq_pow_val]
    exact val_sq_pos q
  | alt =>
    simp only [h2Chars, show (2 : ℤ) = ((2 : ℕ) : ℤ) by rfl, zpow_natCast,
      Units.val_pow_eq_pow_val]
    exact val_sq_pos _

theorem h2_hopfMesonNeg_strictlyInterior
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (y : H2Block → K) :
    StrictlyInterior (h2Chars q) y (-2) := by
  intro b _
  cases b with
  | sym =>
    simp only [h2Chars, show (-2 : ℤ) = -((2 : ℕ) : ℤ) by rfl, zpow_neg, zpow_natCast,
      ← inv_pow, Units.val_pow_eq_pow_val]
    exact val_sq_pos _
  | alt =>
    simp only [h2Chars, show (-2 : ℤ) = -((2 : ℕ) : ℤ) by rfl, zpow_neg, zpow_natCast,
      ← inv_pow, Units.val_pow_eq_pow_val]
    exact val_sq_pos _

/-- A single crossing `σ₀` (`n = 1`) fails `Reading3Confined` on `H₂(q)` whenever `y_{(1,1)} > 0`
and `q > 0`. -/
theorem h2_single_crossing_not_confined
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : Kˣ} (hq_pos : 0 < (q : K)) {y : H2Block → K} (hy : 0 < y .alt) :
    ¬ Reading3Confined (h2Chars q) y 1 := by
  intro hc
  have hge := hc .alt hy
  have hm : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  have hqi : 0 < ((q⁻¹ : Kˣ) : K) := by
    by_contra h
    push_neg at h
    have : (q : K) * ((q⁻¹ : Kˣ) : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq_pos.le h
    linarith
  have hlt : (h2Chars q).char 1 .alt < 0 := by
    simp only [h2Chars, zpow_one, Units.val_neg]
    exact neg_neg_of_pos hqi
  linarith

/-- **Two-strand Hopf meson tunnelling**: the winding path `1 → σ₀ → σ₀²` (`j ↦ (j : ℤ)`) is
endpoint-confined at `h2MarkovWeight q`, while its interior single-crossing step `j = 1` is
unconfined. -/
theorem h2_hopf_endpoint_tunnel
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : Kˣ} (hq_pos : 0 < (q : K)) (hq2 : IsUnit ((q : K) ^ 2 + 1)) :
    EndpointConfined (h2Chars q) (h2MarkovWeight q) (fun j : ℕ => (j : ℤ)) 2 ∧
      ¬ Reading3Confined (h2Chars q) (h2MarkovWeight q) 1 := by
  have h0 : Reading3Confined (h2Chars q) (h2MarkovWeight q) 0 := by
    intro b _; cases b <;> simp [h2Chars]
  have h2 : Reading3Confined (h2Chars q) (h2MarkovWeight q) 2 :=
    strictlyInterior_imp_reading3Confined
      (h2_hopfMesonPos_strictlyInterior q (h2MarkovWeight q))
  exact ⟨⟨h0, h2⟩, h2_single_crossing_not_confined hq_pos (h2MarkovWeight_pos q hq2 .alt)⟩

end H2Confinement

/-! ## 4. `H₃(q)` Block Characters, Vertex-Chain Tunnelling, Lepton Boundary, and Hopf Lift -/

/-- Crossing on three strands: `gen = false` is `σ₀`, `gen = true` is `σ₁`; `pos` is orientation. -/
structure Crossing3 where
  gen : Bool
  pos : Bool
  deriving DecidableEq, Repr

/-- Three-strand braid word. -/
abbrev BraidWord3 := List Crossing3

/-- Irreducible Wedderburn blocks of `H₃(q)`: `(3)` (`triv`), `(2,1)` (`std`), `(1,1,1)` (`sgn`). -/
inductive H3Block
  | triv
  | std
  | sgn
  deriving DecidableEq, Repr

section H3Definitions

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- Inverse `σ₀⁻¹ = σ₀ - h·1` on the `(2,1)` block of `PhotonPairPolygon`. -/
noncomputable def s0inv (q : K) : Matrix (Fin 2) (Fin 2) K :=
  s0 q - hq q • 1

theorem s0inv_eq (q : K) : s0inv q = !![inv q, 1; 0, -q] := by
  ext i j; fin_cases i <;> fin_cases j <;> (simp [s0inv, s0, hq, stepTwo]; try ring)

theorem s0_mul_s0inv {q : K} (hq0 : IsUnit q) : s0 q * s0inv q = 1 := by
  rw [s0, s0inv_eq, Matrix.mul_fin_two, Matrix.one_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  have e' : Ring.inverse q * q = 1 := by rw [mul_comm]; exact e
  ext i j; fin_cases i <;> fin_cases j <;> simp [e, e']

theorem s0inv_mul_s0 {q : K} (hq0 : IsUnit q) : s0inv q * s0 q = 1 := by
  rw [s0, s0inv_eq, Matrix.mul_fin_two, Matrix.one_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  have e' : Ring.inverse q * q = 1 := by rw [mul_comm]; exact e
  ext i j; fin_cases i <;> fin_cases j <;> simp [e, e']

theorem s1inv_mul_s1 {q : K} (hq0 : IsUnit q) : s1inv q * s1 q = 1 := by
  rw [s1, s1inv_eq, Matrix.mul_fin_two, Matrix.one_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  have e' : Ring.inverse q * q = 1 := by rw [mul_comm]; exact e
  ext i j; fin_cases i <;> fin_cases j <;> simp [e, e']

/-- Matrix image of one three-strand crossing on `(2,1)`. -/
noncomputable def crossingMat (q : K) (c : Crossing3) : Matrix (Fin 2) (Fin 2) K :=
  match c.gen, c.pos with
  | false, true => s0 q
  | false, false => s0inv q
  | true, true => s1 q
  | true, false => s1inv q

/-- Matrix image of a three-strand braid word on `(2,1)`. -/
noncomputable def stdMat (q : K) (w : BraidWord3) : Matrix (Fin 2) (Fin 2) K :=
  (w.map (crossingMat q)).prod

theorem stdMat_append (q : K) (u v : BraidWord3) :
    stdMat q (u ++ v) = stdMat q u * stdMat q v := by
  simp [stdMat, List.map_append, List.prod_append]

/-- Trivial character `(3)` (`σᵢ ↦ q`, `σᵢ⁻¹ ↦ q⁻¹`, with `q⁻¹ = Ring.inverse q`). -/
noncomputable def trivVal (q : K) (w : BraidWord3) : K :=
  (w.map fun c => if c.pos then q else inv q).prod

/-- Alternating character `(1,1,1)` (`σᵢ ↦ -q⁻¹`, `σᵢ⁻¹ ↦ -q`). -/
noncomputable def sgnVal (q : K) (w : BraidWord3) : K :=
  (w.map fun c => if c.pos then -inv q else -q).prod

theorem trivVal_append (q : K) (u v : BraidWord3) :
    trivVal q (u ++ v) = trivVal q u * trivVal q v := by
  simp [trivVal, List.map_append, List.prod_append]

theorem sgnVal_append (q : K) (u v : BraidWord3) :
    sgnVal q (u ++ v) = sgnVal q u * sgnVal q v := by
  simp [sgnVal, List.map_append, List.prod_append]

/-- Block-character data for `BraidWord3` across the three blocks of `H₃(q)`. -/
noncomputable def h3Chars (q : K) : BlockCharData K BraidWord3 H3Block where
  char w b :=
    match b with
    | .triv => trivVal q w
    | .std => (stdMat q w).trace
    | .sgn => sgnVal q w

/-- Rational two-row (`z = q³/(q² + 1)`) Schur weights on `H₃(q)`:
`y_{(3)} = (q⁴ + 1)/(q² + 1)²`, `y_{(2,1)} = q²/(q² + 1)²`, and `y_{(1,1,1)} = 0`
(division is `Ring.inverse`, a genuine inverse under `IsUnit (q² + 1)`). -/
noncomputable def h3MarkovWeight (q : K) : H3Block → K
  | .triv => (q ^ 4 + 1) * inv ((q ^ 2 + 1) ^ 2)
  | .std => q ^ 2 * inv ((q ^ 2 + 1) ^ 2)
  | .sgn => 0

/-- Exact character expansion of the two-row Markov trace on `1`, `σ₀`, and `σ₀σ₁` with
`y_{(1,1,1)} = 0`. -/
theorem h3MarkovWeight_decomp (q : K) (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    let y := h3MarkovWeight q
    let z := q ^ 3 * inv (q ^ 2 + 1)
    y .triv * (h3Chars q).char [] .triv + y .std * (h3Chars q).char [] .std +
        y .sgn * (h3Chars q).char [] .sgn = 1 ∧
      y .triv * (h3Chars q).char [⟨false, true⟩] .triv +
          y .std * (h3Chars q).char [⟨false, true⟩] .std +
          y .sgn * (h3Chars q).char [⟨false, true⟩] .sgn = z ∧
      y .triv * (h3Chars q).char [⟨false, true⟩, ⟨true, true⟩] .triv +
          y .std * (h3Chars q).char [⟨false, true⟩, ⟨true, true⟩] .std +
          y .sgn * (h3Chars q).char [⟨false, true⟩, ⟨true, true⟩] .sgn = z ^ 2 := by
  dsimp only
  have e := Ring.mul_inverse_cancel _ hq0
  have eI := Ring.mul_inverse_cancel _ hq2
  have hI2 : Ring.inverse ((q ^ 2 + 1) ^ 2) = Ring.inverse (q ^ 2 + 1) ^ 2 :=
    (Ring.inverse_pow _ 2).symm
  have hs00 : (stdMat q []).trace = 2 := by
    simp [stdMat, Matrix.trace_one, Fintype.card_fin]
  have hs0 : (stdMat q [⟨false, true⟩]).trace = q - inv q := by
    simp [stdMat, crossingMat, s0, Matrix.trace_fin_two_of]
    ring
  have hs01 : (stdMat q [⟨false, true⟩, ⟨true, true⟩]).trace = -1 := by
    simp [stdMat, crossingMat, s0, s1, Matrix.trace_fin_two_of]
    linear_combination (-2 : K) * e
  have ht0 : trivVal q [] = 1 := rfl
  have ht1 : trivVal q [⟨false, true⟩] = q := by simp [trivVal]
  have ht2 : trivVal q [⟨false, true⟩, ⟨true, true⟩] = q * q := by simp [trivVal]
  simp only [h3Chars, h3MarkovWeight, hs00, hs0, hs01, ht0, ht1, ht2, hI2,
    zero_mul, add_zero, mul_one]
  set I := Ring.inverse (q ^ 2 + 1)
  set r := Ring.inverse q
  refine ⟨?_, ?_, ?_⟩
  · linear_combination ((q ^ 2 + 1) * I + 1) * eI
  · linear_combination q ^ 3 * I * eI - I ^ 2 * q * e
  · ring

theorem h3MarkovWeight_active {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]
    {q : L} (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    0 < h3MarkovWeight q .triv ∧ 0 < h3MarkovWeight q .std ∧ h3MarkovWeight q .sgn = 0 := by
  have hq2_pos : 0 < q ^ 2 := sq_pos_of_ne_zero hq0.ne_zero
  have hI : 0 < Ring.inverse (q ^ 2 + 1) := inverse_pos_of_isUnit' hq2 (by linarith)
  have hden_pos : 0 < Ring.inverse ((q ^ 2 + 1) ^ 2) := by
    rw [← Ring.inverse_pow]; exact pow_pos hI 2
  have hnum_pos : 0 < q ^ 4 + 1 := by nlinarith [sq_nonneg (q ^ 2)]
  exact ⟨mul_pos hnum_pos hden_pos, mul_pos hq2_pos hden_pos, rfl⟩

end H3Definitions

/-! ### 4a. Vertex-Chain Tunnelling `1 → V → V² → V³` and Confined Islands -/

section VertexChain

/-- Neutral pair-production vertex `V = σ₀σ₁⁻¹`. -/
def vtxWord : BraidWord3 := [⟨false, true⟩, ⟨true, false⟩]

/-- Vertex-power chain `k ↦ V^k = (σ₀σ₁⁻¹)^k`. -/
def vertexChain : ℕ → BraidWord3
  | 0 => []
  | k + 1 => vtxWord ++ vertexChain k

theorem stdMat_vtxWord {K : Type*} [CommRing K] (q : K) :
    stdMat q vtxWord = V q := by
  simp [stdMat, vtxWord, crossingMat, V]

theorem stdMat_vertexChain {K : Type*} [CommRing K] (q : K) (k : ℕ) :
    stdMat q (vertexChain k) = V q ^ k := by
  induction k with
  | zero => simp [vertexChain, stdMat]
  | succ k ih => rw [vertexChain, stdMat_append, stdMat_vtxWord, ih, pow_succ']

theorem trivVal_vertexChain {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) (k : ℕ) :
    trivVal q (vertexChain k) = 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [vertexChain, trivVal_append, ih, mul_one]
    simp only [vtxWord, trivVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
      mul_one, if_true, Bool.false_eq_true, if_false]
    exact Ring.mul_inverse_cancel _ hq0

theorem sgnVal_vertexChain {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) (k : ℕ) :
    sgnVal q (vertexChain k) = 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [vertexChain, sgnVal_append, ih, mul_one]
    simp only [vtxWord, sgnVal, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
      mul_one, if_true, Bool.false_eq_true, if_false, neg_mul_neg]
    rw [mul_comm]; exact Ring.mul_inverse_cancel _ hq0

/-- Closed-form polynomials for `χ_{(2,1)}(V^k)` (`k = 0 … 7`) in `x = h² = (q - q⁻¹)²`. -/
theorem vtx_traces_zero_to_seven {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    let x := hq q ^ 2
    (V q ^ 0).trace = 2 ∧
      (V q ^ 1).trace = -(1 + x) ∧
      (V q ^ 2).trace = x ^ 2 + 2 * x - 1 ∧
      (V q ^ 3).trace = -x ^ 3 - 3 * x ^ 2 + 2 ∧
      (V q ^ 4).trace = x ^ 4 + 4 * x ^ 3 + 2 * x ^ 2 - 4 * x - 1 ∧
      (V q ^ 5).trace = -x ^ 5 - 5 * x ^ 4 - 5 * x ^ 3 + 5 * x ^ 2 + 5 * x - 1 ∧
      (V q ^ 6).trace = x ^ 6 + 6 * x ^ 5 + 9 * x ^ 4 - 4 * x ^ 3 - 12 * x ^ 2 + 2 ∧
      (V q ^ 7).trace = -x ^ 7 - 7 * x ^ 6 - 14 * x ^ 5 + 21 * x ^ 3 + 7 * x ^ 2 - 7 * x - 1 := by
  dsimp only
  have t0 : (V q ^ 0).trace = 2 := by
    simp [Matrix.trace_one, Fintype.card_fin]
  have t1 : (V q ^ 1).trace = -(1 + hq q ^ 2) := by
    rw [pow_one, V_trace hq0]
  have r2 := V_trace_rec hq0 0
  have r3 := V_trace_rec hq0 1
  have r4 := V_trace_rec hq0 2
  have r5 := V_trace_rec hq0 3
  have r6 := V_trace_rec hq0 4
  have r7 := V_trace_rec hq0 5
  simp only [Nat.reduceAdd] at r2 r3 r4 r5 r6 r7
  have t2 : (V q ^ 2).trace = (hq q ^ 2) ^ 2 + 2 * hq q ^ 2 - 1 := by
    rw [r2, t1, t0]; ring
  have t3 : (V q ^ 3).trace = -(hq q ^ 2) ^ 3 - 3 * (hq q ^ 2) ^ 2 + 2 := by
    rw [r3, t2, t1]; ring
  have t4 : (V q ^ 4).trace =
      (hq q ^ 2) ^ 4 + 4 * (hq q ^ 2) ^ 3 + 2 * (hq q ^ 2) ^ 2 - 4 * hq q ^ 2 - 1 := by
    rw [r4, t3, t2]; ring
  have t5 : (V q ^ 5).trace =
      -(hq q ^ 2) ^ 5 - 5 * (hq q ^ 2) ^ 4 - 5 * (hq q ^ 2) ^ 3 +
        5 * (hq q ^ 2) ^ 2 + 5 * hq q ^ 2 - 1 := by
    rw [r5, t4, t3]; ring
  have t6 : (V q ^ 6).trace =
      (hq q ^ 2) ^ 6 + 6 * (hq q ^ 2) ^ 5 + 9 * (hq q ^ 2) ^ 4 -
        4 * (hq q ^ 2) ^ 3 - 12 * (hq q ^ 2) ^ 2 + 2 := by
    rw [r6, t5, t4]; ring
  have t7 : (V q ^ 7).trace =
      -(hq q ^ 2) ^ 7 - 7 * (hq q ^ 2) ^ 6 - 14 * (hq q ^ 2) ^ 5 +
        21 * (hq q ^ 2) ^ 3 + 7 * (hq q ^ 2) ^ 2 - 7 * hq q ^ 2 - 1 := by
    rw [r7, t6, t5]; ring
  exact ⟨t0, t1, t2, t3, t4, t5, t6, t7⟩

theorem vertexChain_reading3Confined_iff
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq0 : IsUnit q) (y : H3Block → K) (k : ℕ) :
    Reading3Confined (h3Chars q) y (vertexChain k) ↔
      (0 < y .std → 0 ≤ (V q ^ k).trace) := by
  constructor
  · intro hc hy
    have hstd := hc .std hy
    simpa [h3Chars, stdMat_vertexChain] using hstd
  · intro hstd b hb
    cases b with
    | triv => simp [h3Chars, trivVal_vertexChain hq0]
    | std => simpa [h3Chars, stdMat_vertexChain] using hstd hb
    | sgn => simp [h3Chars, sgnVal_vertexChain hq0]

/-- **Exact Borromean deconfinement criterion**: for any `q ≠ 0` and any weight `y` with
`y_{(2,1)} > 0`, `β_Bor = V³` is confined if and only if `(1 + h²)² ≤ 3`. -/
theorem borromean_reading3Confined_iff_sq_le_three
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq0 : IsUnit q) {y : H3Block → K} (hy : 0 < y .std) :
    Reading3Confined (h3Chars q) y (vertexChain 3) ↔ (1 + hq q ^ 2) ^ 2 ≤ 3 := by
  rw [vertexChain_reading3Confined_iff hq0 y 3]
  obtain ⟨_, _, _, t3, _, _, _, _⟩ := vtx_traces_zero_to_seven hq0
  have hfac : -(hq q ^ 2) ^ 3 - 3 * (hq q ^ 2) ^ 2 + 2 =
      (1 + hq q ^ 2) * (3 - (1 + hq q ^ 2) ^ 2) := by ring
  have hpos : 0 < 1 + hq q ^ 2 := by nlinarith [sq_nonneg (hq q)]
  constructor
  · intro h
    have htr := h hy
    rw [t3, hfac] at htr
    nlinarith
  · intro hle _
    rw [t3, hfac]
    nlinarith

theorem hq_sq_bounds {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) :
    0 < hq q ^ 2 ∧ hq q ^ 2 ≤ 1 / 10 := by
  have hq0 : 0 < q := by linarith
  have hqinv_lt : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
  have hqinv_ge : 20 / 23 ≤ q⁻¹ := by
    have hinv := inv_anti₀ hq0 hq2
    have hnum : ((23 : K) / 20)⁻¹ = 20 / 23 := by norm_num
    rwa [hnum] at hinv
  have hh_pos : 0 < hq q := by
    simp only [hq, stepTwo, Ring.inverse_eq_inv']
    linarith
  have hh_ub : hq q ≤ 3 / 10 := by
    simp only [hq, stepTwo, Ring.inverse_eq_inv']
    linarith
  exact ⟨sq_pos_of_pos hh_pos, by nlinarith⟩

/-- Pure polynomial sign bounds for the `(2,1)` vertex-power characters on `0 < x ≤ 1/10`. -/
theorem vtx_poly_signs {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx0 : 0 < x) (hx1 : x ≤ 1 / 10) :
    -(1 + x) < 0 ∧
      x ^ 2 + 2 * x - 1 < 0 ∧
      0 < -x ^ 3 - 3 * x ^ 2 + 2 ∧
      x ^ 4 + 4 * x ^ 3 + 2 * x ^ 2 - 4 * x - 1 < 0 ∧
      -x ^ 5 - 5 * x ^ 4 - 5 * x ^ 3 + 5 * x ^ 2 + 5 * x - 1 < 0 ∧
      0 < x ^ 6 + 6 * x ^ 5 + 9 * x ^ 4 - 4 * x ^ 3 - 12 * x ^ 2 + 2 ∧
      -x ^ 7 - 7 * x ^ 6 - 14 * x ^ 5 + 21 * x ^ 3 + 7 * x ^ 2 - 7 * x - 1 < 0 := by
  have p3 : 0 ≤ x ^ 3 := pow_nonneg hx0.le 3
  have p4 : 0 ≤ x ^ 4 := pow_nonneg hx0.le 4
  have p5 : 0 ≤ x ^ 5 := pow_nonneg hx0.le 5
  have p6 : 0 ≤ x ^ 6 := pow_nonneg hx0.le 6
  have p7 : 0 ≤ x ^ 7 := pow_nonneg hx0.le 7
  have h10 : (0 : K) ≤ 1 / 10 := by norm_num
  have h100 : (0 : K) ≤ 1 / 100 := by norm_num
  have hx2 : x ^ 2 ≤ x * (1 / 10) := by
    calc x ^ 2 = x * x := sq x
      _ ≤ x * (1 / 10) := mul_le_mul_of_nonneg_left hx1 hx0.le
  have hx3 : x ^ 3 ≤ x * (1 / 100) := by
    calc x ^ 3 = x * x ^ 2 := by ring
      _ ≤ x * (x * (1 / 10)) := mul_le_mul_of_nonneg_left hx2 hx0.le
      _ = x ^ 2 * (1 / 10) := by ring
      _ ≤ (x * (1 / 10)) * (1 / 10) := mul_le_mul_of_nonneg_right hx2 h10
      _ = x * (1 / 100) := by ring
  have hx4 : x ^ 4 ≤ x * (1 / 1000) := by
    calc x ^ 4 = x * x ^ 3 := by ring
      _ ≤ x * (x * (1 / 100)) := mul_le_mul_of_nonneg_left hx3 hx0.le
      _ = x ^ 2 * (1 / 100) := by ring
      _ ≤ (x * (1 / 10)) * (1 / 100) := mul_le_mul_of_nonneg_right hx2 h100
      _ = x * (1 / 1000) := by ring
  exact ⟨by linarith, by linarith, by linarith, by linarith,
    by linarith, by linarith, by linarith⟩

/-- **Sign table on `k = 0 … 7`** over any ordered field (`1 < q ≤ 23/20`, `y_{(2,1)} > 0`):
confined at `k = 0, 3, 6` and unconfined at `k = 1, 2, 4, 5, 7`. -/
theorem vertexChain_table {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (y : H3Block → K) (hy : 0 < y .std) :
    Reading3Confined (h3Chars q) y (vertexChain 0) ∧
      ¬ Reading3Confined (h3Chars q) y (vertexChain 1) ∧
      ¬ Reading3Confined (h3Chars q) y (vertexChain 2) ∧
      Reading3Confined (h3Chars q) y (vertexChain 3) ∧
      ¬ Reading3Confined (h3Chars q) y (vertexChain 4) ∧
      ¬ Reading3Confined (h3Chars q) y (vertexChain 5) ∧
      Reading3Confined (h3Chars q) y (vertexChain 6) ∧
      ¬ Reading3Confined (h3Chars q) y (vertexChain 7) := by
  have hq0 : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  obtain ⟨hx0, hx1⟩ := hq_sq_bounds hq1 hq2
  obtain ⟨s1, s2, s3, s4, s5, s6, s7⟩ := vtx_poly_signs hx0 hx1
  obtain ⟨t0, t1, t2, t3, t4, t5, t6, t7⟩ := vtx_traces_zero_to_seven hq0
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [vertexChain_reading3Confined_iff hq0]; intro _; rw [t0]; norm_num
  · rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t1] at this; linarith
  · rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t2] at this; linarith
  · rw [vertexChain_reading3Confined_iff hq0]; intro _; rw [t3]; exact s3.le
  · rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t4] at this; linarith
  · rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t5] at this; linarith
  · rw [vertexChain_reading3Confined_iff hq0]; intro _; rw [t6]; exact s6.le
  · rw [vertexChain_reading3Confined_iff hq0]; intro h; have := h hy; rw [t7] at this; linarith

/-- **Tunnelling into `β_Bor = V³`**: `1 → V → V² → V³` is endpoint-confined while both
interior steps `V` and `V²` are unconfined. -/
theorem vertexChain_tunnel_vacuum_borromean
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (y : H3Block → K) (hy : 0 < y .std) :
    EndpointConfined (h3Chars q) y vertexChain 3 ∧
      ∀ j, 0 < j → j < 3 → ¬ Reading3Confined (h3Chars q) y (vertexChain j) := by
  obtain ⟨f0, n1, n2, f3, -, -, -, -⟩ := vertexChain_table hq1 hq2 y hy
  refine ⟨⟨f0, f3⟩, ?_⟩
  intro j hj0 hj3
  match j with
  | 0 => exact absurd hj0 (lt_irrefl 0)
  | 1 => exact n1
  | 2 => exact n2
  | j + 3 => omega

/-- **Tunnelling from `V³` to `V⁶`**: endpoint-confined across unconfined steps `V⁴, V⁵`. -/
theorem vertexChain_tunnel_borromean_six
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (y : H3Block → K) (hy : 0 < y .std) :
    EndpointConfined (h3Chars q) y (fun j => vertexChain (j + 3)) 3 ∧
      ∀ j, 0 < j → j < 3 → ¬ Reading3Confined (h3Chars q) y (vertexChain (j + 3)) := by
  obtain ⟨-, -, -, f3, n4, n5, f6, -⟩ := vertexChain_table hq1 hq2 y hy
  refine ⟨⟨f3, f6⟩, ?_⟩
  intro j hj0 hj3
  match j with
  | 0 => exact absurd hj0 (lt_irrefl 0)
  | 1 => exact n4
  | 2 => exact n5
  | j + 3 => omega

/-- **Stepwise confinement selects nothing nontrivial**: no stepwise-confined vertex path of
positive length leaves the vacuum `1`. -/
theorem vertexChain_not_stepwise
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (y : H3Block → K) (hy : 0 < y .std)
    {m : ℕ} (hm : 1 ≤ m) :
    ¬ StepwiseConfined (h3Chars q) y vertexChain m := by
  obtain ⟨-, n1, -⟩ := vertexChain_table hq1 hq2 y hy
  intro h
  exact n1 (h 1 hm)

theorem confinedIsland_three
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (y : H3Block → K) (hy : 0 < y .std) :
    ConfinedIsland (h3Chars q) y vertexChain 3 := by
  obtain ⟨-, -, n2, f3, n4, -⟩ := vertexChain_table hq1 hq2 y hy
  exact ⟨f3, n2, n4⟩

theorem confinedIsland_six
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) (y : H3Block → K) (hy : 0 < y .std) :
    ConfinedIsland (h3Chars q) y vertexChain 6 := by
  obtain ⟨-, -, -, -, -, n5, f6, n7⟩ := vertexChain_table hq1 hq2 y hy
  exact ⟨f6, n5, n7⟩

end VertexChain

/-! ### 4b. Full Twist Invariance, Old `T(2,5)` Obstruction, Leptons, and Hopf Lift -/

section TwistLeptonHopf

/-- Electron half-twist `Δ₃ = σ₀σ₁σ₀ ∈ B₃`. -/
def electronWord : BraidWord3 := [⟨false, true⟩, ⟨true, true⟩, ⟨false, true⟩]

/-- Positron inverse half-twist `Δ₃⁻¹ = σ₀⁻¹σ₁⁻¹σ₀⁻¹ ∈ B₃`. -/
def positronWord : BraidWord3 := [⟨false, false⟩, ⟨true, false⟩, ⟨false, false⟩]

/-- Central full twist `Δ₃² = (σ₀σ₁)³ ∈ B₃`. -/
def fullTwistWord : BraidWord3 :=
  [⟨false, true⟩, ⟨true, true⟩, ⟨false, true⟩, ⟨true, true⟩, ⟨false, true⟩, ⟨true, true⟩]

/-- Superseded one-component `T(2,5)` word `(σ₀σ₁)²σ₁σ₀ = Δ₃²·V`. -/
def oldT25MesonWord : BraidWord3 :=
  [⟨false, true⟩, ⟨true, true⟩, ⟨false, true⟩, ⟨true, true⟩, ⟨true, true⟩, ⟨false, true⟩]

/-- Markov-stabilised positive Hopf meson `σ₀²σ₁ ∈ B₃`. -/
def hopfStabilisedPos : BraidWord3 := [⟨false, true⟩, ⟨false, true⟩, ⟨true, true⟩]

/-- Markov-stabilised negative Hopf meson `σ₀⁻²σ₁ ∈ B₃`. -/
def hopfStabilisedNeg : BraidWord3 := [⟨false, false⟩, ⟨false, false⟩, ⟨true, true⟩]

theorem stdMat_electronWord {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    stdMat q electronWord = !![0, -1; -1, 0] := by
  simp only [stdMat, electronWord, crossingMat, List.map_cons, List.map_nil, List.prod_cons,
    List.prod_nil, mul_one, s0, s1, Matrix.mul_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals first | ring1 | grind

theorem stdMat_positronWord {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    stdMat q positronWord = !![0, -1; -1, 0] := by
  simp only [stdMat, positronWord, crossingMat, List.map_cons, List.map_nil, List.prod_cons,
    List.prod_nil, mul_one, s0inv_eq, s1inv_eq, Matrix.mul_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals first | ring1 | grind

theorem stdMat_fullTwistWord {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    stdMat q fullTwistWord = 1 := by
  simp only [stdMat, fullTwistWord, crossingMat, List.map_cons, List.map_nil, List.prod_cons,
    List.prod_nil, mul_one, s0, s1, Matrix.mul_fin_two, Matrix.one_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals first | ring1 | grind

/-- **Twist invariance of confinement**: prepending `Δ₃²` leaves `Reading3Confined` unchanged
for every `q > 0` and every weight `y`. -/
theorem reading3Confined_fullTwist_append_iff
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) (y : H3Block → K) (w : BraidWord3) :
    Reading3Confined (h3Chars q) y (fullTwistWord ++ w) ↔
      Reading3Confined (h3Chars q) y w := by
  have p6 : 0 < q ^ 6 := pow_pos hq_pos 6
  have pi6 : 0 < (q⁻¹) ^ 6 := pow_pos (inv_pos.mpr hq_pos) 6
  unfold Reading3Confined
  refine forall_congr' fun b => imp_congr_right fun _ => ?_
  cases b with
  | triv =>
    have htr : (h3Chars q).char (fullTwistWord ++ w) .triv = q ^ 6 * (h3Chars q).char w .triv := by
      simp only [h3Chars]
      rw [trivVal_append]
      congr 1
      simp [fullTwistWord, trivVal]
      ring
    rw [htr]
    exact mul_nonneg_iff_of_pos_left p6
  | std =>
    have hst : (h3Chars q).char (fullTwistWord ++ w) .std = (h3Chars q).char w .std := by
      simp [h3Chars, stdMat_append, stdMat_fullTwistWord (isUnit_iff_ne_zero.mpr hq_pos.ne')]
    rw [hst]
  | sgn =>
    have hsg : (h3Chars q).char (fullTwistWord ++ w) .sgn =
        (q⁻¹) ^ 6 * (h3Chars q).char w .sgn := by
      simp only [h3Chars]
      rw [sgnVal_append]
      congr 1
      simp [fullTwistWord, sgnVal]
      ring
    rw [hsg]
    exact mul_nonneg_iff_of_pos_left pi6

/-- The superseded `T(2,5)` word `(σ₀σ₁)²σ₁σ₀` has the exact block characters of `Δ₃²·V`. -/
theorem oldT25MesonWord_chars_eq {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) (b : H3Block) :
    (h3Chars q).char oldT25MesonWord b = (h3Chars q).char (fullTwistWord ++ vtxWord) b := by
  cases b with
  | triv =>
    have e := Ring.mul_inverse_cancel _ hq0
    simp [h3Chars, oldT25MesonWord, fullTwistWord, vtxWord, trivVal]
    grind
  | std =>
    have hm : stdMat q oldT25MesonWord = V q := by
      simp only [stdMat, oldT25MesonWord, crossingMat, List.map_cons, List.map_nil,
        List.prod_cons, List.prod_nil, mul_one, s0, s1, V_eq, Matrix.mul_fin_two]
      have e := Ring.mul_inverse_cancel _ hq0
      ext i j; fin_cases i <;> fin_cases j <;> simp
      all_goals first | ring1 | grind
    simp [h3Chars, stdMat_append, stdMat_fullTwistWord hq0, stdMat_vtxWord, hm]
  | sgn =>
    have e := Ring.mul_inverse_cancel _ hq0
    simp [h3Chars, oldT25MesonWord, fullTwistWord, vtxWord, sgnVal]
    grind

/-- The superseded `T(2,5)` word fails `Reading3Confined` at **every** `q > 0` with `y_{(2,1)} > 0`,
and no endpoint-confined path ends at a word sharing its block characters. -/
theorem oldT25MesonWord_not_reading3Confined
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) {y : H3Block → K} (hy : 0 < y .std) :
    ¬ Reading3Confined (h3Chars q) y oldT25MesonWord := by
  rw [reading3Confined_congr y (oldT25MesonWord_chars_eq (isUnit_iff_ne_zero.mpr hq_pos.ne')),
    reading3Confined_fullTwist_append_iff hq_pos]
  intro hc
  have hge := hc .std hy
  simp only [h3Chars, stdMat_vtxWord, V_trace (isUnit_iff_ne_zero.mpr hq_pos.ne')] at hge
  nlinarith [sq_nonneg (hq q)]

theorem oldT25MesonWord_not_endpoint
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) {y : H3Block → K} (hy : 0 < y .std)
    (x : ℕ → BraidWord3) (m : ℕ) (hx : EndpointConfined (h3Chars q) y x m) :
    ¬ ∀ b, (h3Chars q).char (x m) b = (h3Chars q).char oldT25MesonWord b := by
  intro hb
  exact oldT25MesonWord_not_reading3Confined hq_pos hy ((reading3Confined_congr y hb).mp hx.2)

/-- **Universal `q`-invariant zero-character boundary for electron and positron**:
`χ_{(2,1)}(Δ₃) = 0 = χ_{(2,1)}(Δ₃⁻¹)` over every field `K` (`q ≠ 0`). -/
theorem electron_hook_char_zero {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    (h3Chars q).char electronWord .std = 0 := by
  simp [h3Chars, stdMat_electronWord hq0, Matrix.trace_fin_two_of]

theorem positron_hook_char_zero {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    (h3Chars q).char positronWord .std = 0 := by
  simp [h3Chars, stdMat_positronWord hq0, Matrix.trace_fin_two_of]

/-- At the two-row Markov weight (`y_{(1,1,1)} = 0`), both `Δ₃` (`e⁻`) and `Δ₃⁻¹` (`e⁺`) sit
on the zero-character boundary for **every** `q > 0` — they never deconfine at high `q`. -/
theorem electron_onZeroBoundary_markov
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) :
    OnZeroBoundary (h3Chars q) (h3MarkovWeight q) electronWord := by
  obtain ⟨_, hstd, hsgn⟩ := h3MarkovWeight_active (isUnit_iff_ne_zero.mpr hq_pos.ne')
    (isUnit_iff_ne_zero.mpr (by positivity))
  refine ⟨?_, ⟨.std, hstd, electron_hook_char_zero (isUnit_iff_ne_zero.mpr hq_pos.ne')⟩⟩
  intro b hb
  cases b with
  | triv =>
    have hp : 0 < q ^ 3 := pow_pos hq_pos 3
    have heq : (h3Chars q).char electronWord .triv = q ^ 3 := by
      simp [h3Chars, electronWord, trivVal]; ring
    rw [heq]; exact hp.le
  | std => rw [electron_hook_char_zero (isUnit_iff_ne_zero.mpr hq_pos.ne')]
  | sgn => rw [hsgn] at hb; exact absurd hb (lt_irrefl 0)

theorem positron_onZeroBoundary_markov
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) :
    OnZeroBoundary (h3Chars q) (h3MarkovWeight q) positronWord := by
  obtain ⟨_, hstd, hsgn⟩ := h3MarkovWeight_active (isUnit_iff_ne_zero.mpr hq_pos.ne')
    (isUnit_iff_ne_zero.mpr (by positivity))
  refine ⟨?_, ⟨.std, hstd, positron_hook_char_zero (isUnit_iff_ne_zero.mpr hq_pos.ne')⟩⟩
  intro b hb
  cases b with
  | triv =>
    have hp : 0 < (q⁻¹) ^ 3 := pow_pos (inv_pos.mpr hq_pos) 3
    have heq : (h3Chars q).char positronWord .triv = (q⁻¹) ^ 3 := by
      simp [h3Chars, positronWord, trivVal]; ring
    rw [heq]; exact hp.le
  | std => rw [positron_hook_char_zero (isUnit_iff_ne_zero.mpr hq_pos.ne')]
  | sgn => rw [hsgn] at hb; exact absurd hb (lt_irrefl 0)

/-- Neutral electron–positron pair `Δ₃ · Δ₃⁻¹ = 1` maps to `1` on all three blocks and equals
the scaled two-photon product `(1 + h²)·γ(h,0,0)·γ(-h/(1+h²),0,0)` across all three blocks of
`H₃(q)` (contrasting single-electron non-factorisation in `ElectronNotTwoPhoton` and TL-quotient
factorisation in `ElectronTwoPhotonTL`). -/
theorem electron_positron_eq_two_photon_all_blocks
    {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q)
    (h1 : IsUnit (1 + stepTwo q (Ring.inverse q) ^ 2)) :
    let h := stepTwo q (Ring.inverse q)
    let b := -h * Ring.inverse (1 + h ^ 2)
    stdMat q (electronWord ++ positronWord) = 1 ∧
      (1 + h ^ 2) • (QOU.MassTheory.ElectronNotTwoPhoton.photonMat q h 0 0 *
          QOU.MassTheory.ElectronNotTwoPhoton.photonMat q b 0 0) = 1 ∧
      (1 + h ^ 2) * (QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q h 0 0 *
          QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q b 0 0) =
        trivVal q (electronWord ++ positronWord) ∧
      (1 + h ^ 2) * (QOU.MassTheory.ElectronNotTwoPhoton.signPhoton q h 0 0 *
          QOU.MassTheory.ElectronNotTwoPhoton.signPhoton q b 0 0) =
        sgnVal q (electronWord ++ positronWord) := by
  dsimp only
  have e := Ring.mul_inverse_cancel _ hq0
  have e' := Ring.inverse_mul_cancel _ hq0
  have hstd_ep : stdMat q (electronWord ++ positronWord) = 1 := by
    rw [stdMat_append, stdMat_electronWord hq0, stdMat_positronWord hq0,
      Matrix.mul_fin_two, Matrix.one_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> simp
  have htriv_ep : trivVal q (electronWord ++ positronWord) = 1 := by
    simp [electronWord, positronWord, trivVal, ← mul_assoc, e, e']
  have hsgn_ep : sgnVal q (electronWord ++ positronWord) = 1 := by
    simp [electronWord, positronWord, sgnVal, ← mul_assoc, e, e']
  let uS1 : (Matrix (Fin 2) (Fin 2) K)ˣ :=
    ⟨QOU.MassTheory.ElectronNotTwoPhoton.S1 q,
      QOU.MassTheory.ElectronNotTwoPhoton.S1inv q,
      QOU.MassTheory.ElectronNotTwoPhoton.S1_mul_S1inv q hq0,
      by
        ext i j; fin_cases i <;> fin_cases j <;>
          (simp [QOU.MassTheory.ElectronNotTwoPhoton.S1,
            QOU.MassTheory.ElectronNotTwoPhoton.S1inv,
            Matrix.mul_apply, Fin.sum_univ_two]) <;>
          linear_combination e⟩
  have hp_mat : ∀ a : K, QOU.MassTheory.ElectronNotTwoPhoton.photonMat q a 0 0 =
      twoStrandPhoton (QOU.MassTheory.ElectronNotTwoPhoton.S0 q) uS1 a := by
    intro a; simp [QOU.MassTheory.ElectronNotTwoPhoton.photonMat, twoStrandPhoton_eq]
  have hp_triv : ∀ a : K, QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton q a 0 0 =
      twoStrandPhoton q (1 : Kˣ) a := by
    intro a
    simp only [QOU.MassTheory.ElectronNotTwoPhoton.trivPhoton, twoStrandPhoton_eq, smul_eq_mul]
    ring
  have hp_sgn : ∀ a : K, QOU.MassTheory.ElectronNotTwoPhoton.signPhoton q a 0 0 =
      twoStrandPhoton (-Ring.inverse q) (1 : Kˣ) a := by
    intro a
    simp only [QOU.MassTheory.ElectronNotTwoPhoton.signPhoton, twoStrandPhoton_eq, smul_eq_mul]
    ring
  have hq_quad : q * q = stepTwo q (Ring.inverse q) • q + 1 := by
    simp only [stepTwo, smul_eq_mul]; linear_combination e
  have hqi_quad : (-Ring.inverse q) * (-Ring.inverse q) = stepTwo q (Ring.inverse q) • (-Ring.inverse q) + 1 := by
    simp only [stepTwo, smul_eq_mul]; linear_combination e
  have kmat := twoStrandPhoton_conjugate_pair_mul q (Ring.inverse q) _ uS1
    (QOU.MassTheory.ElectronNotTwoPhoton.hecke_S0 q hq0) h1
  have ktriv := twoStrandPhoton_conjugate_pair_mul q (Ring.inverse q) q (1 : Kˣ) hq_quad h1
  have ksgn := twoStrandPhoton_conjugate_pair_mul q (Ring.inverse q) (-Ring.inverse q) (1 : Kˣ) hqi_quad h1
  refine ⟨hstd_ep, ?_, ?_, ?_⟩
  · rw [hp_mat, hp_mat, kmat, smul_smul, Ring.mul_inverse_cancel _ h1, one_smul]
  · rw [htriv_ep, hp_triv, hp_triv, ktriv, smul_eq_mul, mul_one, Ring.mul_inverse_cancel _ h1]
  · rw [hsgn_ep, hp_sgn, hp_sgn, ksgn, smul_eq_mul, mul_one, Ring.mul_inverse_cancel _ h1]

/-- Markov-stabilised positive Hopf meson `σ₀²σ₁ = σ₀·Δ₃·σ₀⁻¹` is conjugate to `Δ₃` on `(2,1)`
and sits on the zero-character boundary at `h3MarkovWeight q` for every `q > 0`. -/
theorem hopfStabilisedPos_conj_electron {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    stdMat q hopfStabilisedPos = s0 q * stdMat q electronWord * s0inv q ∧
      (h3Chars q).char hopfStabilisedPos .std = 0 := by
  have hm : stdMat q hopfStabilisedPos = s0 q * stdMat q electronWord * s0inv q := by
    rw [stdMat_electronWord hq0]
    simp only [stdMat, hopfStabilisedPos, crossingMat, List.map_cons, List.map_nil,
      List.prod_cons, List.prod_nil, mul_one, s0, s1, s0inv_eq, Matrix.mul_fin_two]
    have e := Ring.mul_inverse_cancel _ hq0
    ext i j; fin_cases i <;> fin_cases j <;> simp
    all_goals first | ring1 | grind
  have htr : (h3Chars q).char hopfStabilisedPos .std = 0 := by
    simp only [h3Chars]
    rw [hm, trace_conj_inv (s0 q) (s0inv q) (stdMat q electronWord) (s0inv_mul_s0 hq0)]
    exact electron_hook_char_zero hq0
  exact ⟨hm, htr⟩

theorem hopfStabilisedPos_onZeroBoundary_markov
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) :
    OnZeroBoundary (h3Chars q) (h3MarkovWeight q) hopfStabilisedPos := by
  obtain ⟨_, hstd, hsgn⟩ := h3MarkovWeight_active (isUnit_iff_ne_zero.mpr hq_pos.ne')
    (isUnit_iff_ne_zero.mpr (by positivity))
  have htr := (hopfStabilisedPos_conj_electron (isUnit_iff_ne_zero.mpr hq_pos.ne')).2
  refine ⟨?_, ⟨.std, hstd, htr⟩⟩
  intro b hb
  cases b with
  | triv =>
    have hp : 0 < q ^ 3 := pow_pos hq_pos 3
    have heq : (h3Chars q).char hopfStabilisedPos .triv = q ^ 3 := by
      simp [h3Chars, hopfStabilisedPos, trivVal]; ring
    rw [heq]; exact hp.le
  | std => rw [htr]
  | sgn => rw [hsgn] at hb; exact absurd hb (lt_irrefl 0)

/-- Markov-stabilised negative Hopf meson `σ₀⁻²σ₁` has `(2,1)` character `h·(2 + h²)`, so for
every `q > 1` it is strictly interior at `h3MarkovWeight q`. -/
theorem hopfStabilisedNeg_hook_char {K : Type*} [CommRing K] {q : K} (hq0 : IsUnit q) :
    (h3Chars q).char hopfStabilisedNeg .std = hq q * (2 + hq q ^ 2) := by
  simp only [h3Chars, stdMat, hopfStabilisedNeg, crossingMat, List.map_cons, List.map_nil,
    List.prod_cons, List.prod_nil, mul_one, s0inv_eq, s1, hq, stepTwo,
    Matrix.mul_fin_two, Matrix.trace_fin_two_of]
  have e := Ring.mul_inverse_cancel _ hq0
  grind

theorem hopfStabilisedNeg_strictlyInterior_markov
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) :
    StrictlyInterior (h3Chars q) (h3MarkovWeight q) hopfStabilisedNeg := by
  have hq_pos : 0 < q := by linarith
  obtain ⟨_, _, hsgn⟩ := h3MarkovWeight_active (isUnit_iff_ne_zero.mpr hq_pos.ne')
    (isUnit_iff_ne_zero.mpr (by positivity))
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
  have hh_pos : 0 < hq q := by simp only [hq, stepTwo, Ring.inverse_eq_inv']; linarith
  intro b hb
  cases b with
  | triv =>
    have heq : (h3Chars q).char hopfStabilisedNeg .triv = q⁻¹ := by
      simp [h3Chars, hopfStabilisedNeg, trivVal, hq_pos.ne']
    rw [heq]; exact inv_pos.mpr hq_pos
  | std =>
    rw [hopfStabilisedNeg_hook_char (isUnit_iff_ne_zero.mpr hq_pos.ne')]
    have h2 : 0 < 2 + hq q ^ 2 := by nlinarith [sq_nonneg (hq q)]
    exact mul_pos hh_pos h2
  | sgn => rw [hsgn] at hb; exact absurd hb (lt_irrefl 0)

/-- **Master summary (`prop:gamma-gamma-endpoint-selection`)**: packages
(1) Borromean vertex-chain endpoint tunnelling vs empty stepwise selection (`1 < q ≤ 23/20`),
(2) `H₂(q)` strict interior confinement and endpoint tunnelling of the Hopf mesons `σ₀^{±2}`,
(3) `H₃(q)` two-row Markov zero-character boundary of `Δ₃^{±1}` and `σ₀²σ₁` alongside strict
interior confinement of `σ₀⁻²σ₁`, and
(4) exact two-photon conjugate-pair factorisation of the neutral Hopf meson sum `𝔐_+ + 𝔐_-`
and the neutral lepton pair `Δ₃·Δ₃⁻¹ = 1` vs single-electron non-factorisation in `H₃(q)`. -/
theorem gamma_gamma_endpoint_selection
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : 1 < q) (hq2 : q ≤ 23 / 20) :
    (EndpointConfined (h3Chars q) (h3MarkovWeight q) vertexChain 3 ∧
      ¬ StepwiseConfined (h3Chars q) (h3MarkovWeight q) vertexChain 3) ∧
    (StrictlyInterior (h2Chars (Units.mk0 q (by linarith))) (h2MarkovWeight (Units.mk0 q (by linarith))) 2 ∧
      StrictlyInterior (h2Chars (Units.mk0 q (by linarith)))
        (h2MarkovWeight (Units.mk0 q (by linarith))) (-2) ∧
      EndpointConfined (h2Chars (Units.mk0 q (by linarith)))
        (h2MarkovWeight (Units.mk0 q (by linarith))) (fun j : ℕ => (j : ℤ)) 2) ∧
    (OnZeroBoundary (h3Chars q) (h3MarkovWeight q) electronWord ∧
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) positronWord ∧
      OnZeroBoundary (h3Chars q) (h3MarkovWeight q) hopfStabilisedPos ∧
      StrictlyInterior (h3Chars q) (h3MarkovWeight q) hopfStabilisedNeg) ∧
    (((2 + stepTwo q q⁻¹ ^ 2) * (1 + stepTwo q q⁻¹ ^ 2)) •
        (twoStrandPhoton (s0 q) ⟨s1 q, s1inv q, s1_mul_s1inv (isUnit_iff_ne_zero.mpr (by linarith)),
            s1inv_mul_s1 (isUnit_iff_ne_zero.mpr (by linarith))⟩ (stepTwo q q⁻¹) *
          twoStrandPhoton (s0 q) ⟨s1 q, s1inv q, s1_mul_s1inv (isUnit_iff_ne_zero.mpr (by linarith)),
            s1inv_mul_s1 (isUnit_iff_ne_zero.mpr (by linarith))⟩ (-stepTwo q q⁻¹ / (1 + stepTwo q q⁻¹ ^ 2))) =
      hopfMesonPos q q⁻¹ (s0 q) + hopfMesonNeg q q⁻¹ (s0 q)) := by
  have hq_pos : 0 < q := by linarith
  obtain ⟨_, hstd, _⟩ := h3MarkovWeight_active (isUnit_iff_ne_zero.mpr hq_pos.ne')
    (isUnit_iff_ne_zero.mpr (by positivity))
  have h1_ne : 1 + stepTwo q q⁻¹ ^ 2 ≠ 0 := by
    have : 0 < 1 + stepTwo q q⁻¹ ^ 2 := by nlinarith [sq_nonneg (stepTwo q q⁻¹)]
    exact this.ne'
  refine ⟨⟨(vertexChain_tunnel_vacuum_borromean hq1 hq2 (h3MarkovWeight q) hstd).1,
      vertexChain_not_stepwise hq1 hq2 (h3MarkovWeight q) hstd (by decide)⟩,
    ⟨h2_hopfMesonPos_strictlyInterior _ _,
      h2_hopfMesonNeg_strictlyInterior _ _,
      (h2_hopf_endpoint_tunnel (q := Units.mk0 q hq_pos.ne') hq_pos
        (isUnit_iff_ne_zero.mpr (by positivity))).1⟩,
    ⟨electron_onZeroBoundary_markov hq_pos,
      positron_onZeroBoundary_markov hq_pos,
      hopfStabilisedPos_onZeroBoundary_markov hq_pos,
      hopfStabilisedNeg_strictlyInterior_markov hq1⟩,
    by
      have k := hopfMeson_neutral_eq_two_photon q q⁻¹ (s0 q)
        ⟨s1 q, s1inv q, s1_mul_s1inv (isUnit_iff_ne_zero.mpr hq_pos.ne'), s1inv_mul_s1 (isUnit_iff_ne_zero.mpr hq_pos.ne')⟩
        (by simpa only [hq, Ring.inverse_eq_inv'] using s0_quad (isUnit_iff_ne_zero.mpr hq_pos.ne'))
        (isUnit_iff_ne_zero.mpr h1_ne)
      simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using k⟩

end TwistLeptonHopf

end QOU.BraidsAndKnots.GammaGammaEndpointSelection
