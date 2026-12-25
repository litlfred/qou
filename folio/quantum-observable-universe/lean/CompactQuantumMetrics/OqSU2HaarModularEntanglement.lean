import Mathlib.Algebra.Order.Ring.Unbundled.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Regular.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import CompactQuantumMetrics.OqSU2ModularNakayama

/-!
# `O_q(SU(2))` Woronowicz Haar Modular Entanglement First Law Across `N_Σ` Boundary Strands

Purely algebraic (`§7c`, any commutative ring, ordered where positivity is used; reciprocals enter as units or as an
explicit inverse `p` with `(1 + q²) p = 1`; zero `: ℝ`,
zero empirical literals, `0 sorry`, `0` custom `axiom`s) formalization of Option 4B (`qou-tx4q`):

1. **Single-Strand Woronowicz Haar Modular State & `U_q(𝔰𝔩₂)` Cup Purification (`§1`):**
   - Bridges Woronowicz's rank-1 Haar evaluation (`OqSU2.haar_cleared_alpha_delta` in
     `OqSU2ModularNakayama`) directly to the normalized spin-`1/2` reduced modular spectrum
     `p_+(q) = haarProbPlus q p = q² / (1 + q²)` and `p_-(q) = p = 1 / (1 + q²)`.
   - Proves exact unit normalization `p_+(q) + p_-(q) = 1`, modular boost step ratio
     `p_+(q) / p_-(q) = q²` (matching `ν_q(α) = q² α`, i.e. `e^{β_mod} = q²` with
     `β_mod = 2 ln q`), pivotal quantum-trace identity `p_+(q) = q / [2]_q` and
     `p_-(q) = q⁻¹ / [2]_q`, polarization bias `p_+(q) - p_-(q) = (q - q⁻¹) / [2]_q`,
     ordered-ring strict hierarchy `0 < p_-(q) < 1/2 < p_+(q) < 1` (`1 < q`), and exact
     partial-trace purification by the `U_q(𝔰𝔩₂)` spin-`0` cup vector `q |+, -⟩ - |-, +⟩`.
2. **Exact Relative-Entropy / Modular-Hamiltonian Entanglement First Law (`§2`):**
   - Proves the exact finite-difference Blanco–Casini–Hung–Myers entanglement first law
     `S(σ) - S(ρ) + D(σ ‖ ρ) = Tr((σ - ρ) K_ρ)` over any `[CommRing R]` and `[Fintype I]`.
   - Proves exact partition-function (`ln Z`) cancellation for normalized Gibbs / Woronowicz
     Haar modular states (`S(σ) - S(ρ) + D(σ ‖ ρ) = β (⟨H⟩_σ - ⟨H⟩_ρ)`), instantiated on
     Woronowicz's single-strand Haar state.
   - Proves the necessary-and-sufficient linear variation theorem
     `δS(δρ) = δ⟨K_ρ⟩(δρ) ↔ Tr(δρ) = 0`, ordered-ring relative-entropy non-negativity
     `D(σ ‖ ρ) ≥ 0` under tangent concavity, and strict positive-definiteness of the
     second-order Fisher–Rao / `χ²` remainder `(1/2) ∑_i (δp_i)² / p_i`.
3. **`N_Σ`-Strand Unprojected vs Singlet-Projected vs Bipartite Global-Singlet Spectrum (`§3`):**
   - Proves exact tensor-product additivity and `N_Σ`-strand extensivity `S(ρ_1^{⊗ N_Σ}) = N_Σ S(ρ_1)`
     and `⟨J_z^{tot}⟩ = N_Σ (p_+ - p_-) / 2` for unprojected / rainbow-cup horizon states.
   - Proves that on any `J = 0` singlet subspace (`J_z^{tot} = 0`), the Haar modular weight
     `q^{2 J_z^{tot}}` collapses to `1`, forcing the direct singlet-projected state to be
     strictly uniform `(card S_sing)⁻¹` and `q`-independent with zero boost expectation.
   - Constructs the explicit 2-strand (`2 N_Σ = 4`, `C_2 = 2`) half-system global-singlet
     reduced spectrum `![1/2, q² / (2 [3]_q), 1 / (2 [3]_q), q⁻² / (2 [3]_q)]`, proving exact
     normalization and strict ordered-ring `q`-splitting `λ₁(q) > 1/6 > λ₂(q) > λ₃(q) > 0`
     for `1 < q`.
4. **`U_q(𝔰𝔩₂)` Quadratic Casimir Area Comparison & Quarter-Area Lock (`§4`):**
   - Formalizes the spin-`1/2` `U_q(𝔰𝔩₂)` quadratic Casimir
     `uqCasimirSpinHalf q d = (q² + q + 1) / (q + 1)²`, proving `[1/2]_q [3/2]_q` Laurent
     equivalence, `q ↔ q⁻¹` symmetry, `(q - 1)² / (4 (q + 1)²)` excess above `3/4`, and
     strict bounds `3 / 4 < uqCasimirSpinHalf q d < 1` for `0 < q`, `q ≠ 1`.
   - Proves `S(ρ_Σ) / A_alg(ρ_Σ) = 1 / 4 ↔ a_alg = 4 * s_strand`, isolating the continuum
     `(2π) / (8π)` Lorentzian Raychaudhuri / Bisognano–Wichmann bridge in the zero-instance
     Rule-13a class `HaarLorentzianModularBridgeConjecture`.

References: Woronowicz (1987), Blanco–Casini–Hung–Myers (2013), Donnelly (2012),
Couvreur–Jacobsen–Saleur (2017), Kaul–Majumdar (2000), Jacobson (1995).
-- Ref: [woronowicz1987]
-- Ref: [bekenstein1973]
-- Ref: [hawking1975]
-- Ref: [jacobson1995]
-/

set_option autoImplicit false

namespace QOU.GravitySpacetime.OqSU2HaarModularEntanglement

open scoped BigOperators
open QOU.AlgebraicSubstrate

/-! ## 1. Single-Strand Woronowicz Haar Modular State & `U_q(𝔰𝔩₂)` Cup Purification -/

section SingleStrandHaarModularState

variable {R : Type*} [CommRing R]

/-- Quantum integer `[2]_q = q + q⁻¹` (spin-`1/2` quantum dimension / `TL_n(q)` loop fugacity). -/
def qTwo (q : Rˣ) : R :=
  q + ↑q⁻¹

/-- Quantum integer `[3]_q = q² + 1 + q⁻²` (spin-`1` adjoint quantum dimension). -/
def qThree (q : Rˣ) : R :=
  (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2

/-! Throughout, `p` is the inverse of `1 + q²`, that is `(1 + q²) p = 1`. -/

/-- Upper (`m = +1/2`) eigenvalue `p_+(q) = q² / (1 + q²) = q² p` of Woronowicz's single-strand
Haar modular reduced state on `V_{1/2}`. -/
def haarProbPlus (q p : R) : R :=
  q ^ 2 * p

/-- Two-level spin-`1/2` Haar modular distribution `0 ↦ p_+(q) = q² p, 1 ↦ p_-(q) = p` on `Fin 2`. -/
def haarStrandProb (q p : R) : Fin 2 → R :=
  ![haarProbPlus q p, p]

/-- `p_+(q) + p_-(q) = 1`. -/
theorem haarProb_add {q p : R} (hu : (1 + q ^ 2) * p = 1) : haarProbPlus q p + p = 1 := by
  unfold haarProbPlus; linear_combination hu

/-- **Bridge to `OqSU2ModularNakayama` (`h(δ α) = p_+(q)`, `h(α δ) = p_-(q)`):**
For any normalized `R`-linear functional `h : OqSU2 R q →ₗ[R] R` (`h 1 = 1`) satisfying
Woronowicz's rank-1 Haar identity `(1 + q²) * h(β * γ) = -q * h(1)` with `1 + q²` a unit with inverse `p`,
the diagonal corepresentation expectations `h(δ * α)` and `h(α * δ)` equal `q² p` and `p` respectively, with modular
swap ratio `q²`. -/
theorem oqsu2_haar_reduced_eigenvalues (q : Rˣ) (h : OqSU2 R q →ₗ[R] R)
    (h1 : h 1 = 1)
    (hbg : (1 + (q : R) ^ 2) * h (OqSU2.β q * OqSU2.γ q) = -(q : R) * h 1)
    {p : R} (hu : (1 + (q : R) ^ 2) * p = 1) :
    h (OqSU2.δ q * OqSU2.α q) = haarProbPlus (q : R) p ∧
      h (OqSU2.α q * OqSU2.δ q) = p ∧
      h (OqSU2.δ q * OqSU2.α q) = (q : R) ^ 2 * h (OqSU2.α q * OqSU2.δ q) := by
  obtain ⟨hAD, hDA⟩ := OqSU2.haar_cleared_alpha_delta (R := R) q h hbg
  rw [h1, mul_one] at hDA
  rw [h1] at hAD
  have hp_minus : h (OqSU2.α q * OqSU2.δ q) = p := by
    linear_combination p * hAD - h (OqSU2.α q * OqSU2.δ q) * hu
  have hp_plus : h (OqSU2.δ q * OqSU2.α q) = haarProbPlus (q : R) p := by
    unfold haarProbPlus
    linear_combination p * hDA - h (OqSU2.δ q * OqSU2.α q) * hu
  exact ⟨hp_plus, hp_minus, by rw [hp_plus, hp_minus]; rfl⟩

/-- **Single-Strand Woronowicz Haar Modular Identities:**
over any commutative ring, for a unit `q` such that `1 + q²` is a unit with inverse `p`:
1. Unit trace: `p_+(q) + p_-(q) = 1` and `∑ i : Fin 2, haarStrandProb q p i = 1`,
2. Modular boost ratio: `p_+(q) = q² p_-(q)` (`q² = e^{β_mod}`, `β_mod = 2 ln q`),
3. Pivotal quantum-trace equivalence: `p_+(q) [2]_q = q` and `p_-(q) [2]_q = q⁻¹`,
4. Modular polarization bias: `(p_+(q) - p_-(q)) [2]_q = q - q⁻¹`. -/
theorem haar_single_strand_identities {q : Rˣ} {p : R} (hu : (1 + (q : R) ^ 2) * p = 1) :
    haarProbPlus (q : R) p + p = 1 ∧
      (∑ i : Fin 2, haarStrandProb (q : R) p i) = 1 ∧
      haarProbPlus (q : R) p = (q : R) ^ 2 * p ∧
      haarProbPlus (q : R) p * qTwo q = q ∧
      p * qTwo q = ↑q⁻¹ ∧
      (haarProbPlus (q : R) p - p) * qTwo q = q - ↑q⁻¹ := by
  have h := q.mul_inv
  have hm : p * qTwo q = ↑q⁻¹ := by
    unfold qTwo; linear_combination (↑q⁻¹ : R) * hu - p * q * h
  have hp : haarProbPlus (q : R) p * qTwo q = q := by
    unfold haarProbPlus; linear_combination (q : R) ^ 2 * hm + (q : R) * h
  refine ⟨haarProb_add hu, ?_, rfl, hp, hm, by rw [sub_mul, hp, hm]⟩
  simpa [haarStrandProb, Fin.sum_univ_two] using haarProb_add hu

/-- Unnormalized `U_q(𝔰𝔩₂)` spin-`0` singlet cup amplitude on `V_{1/2} ⊗ V_{1/2}`:
`(0, 1) ↦ q`, `(1, 0) ↦ -1`, and `0` on aligned spin pairs `(0, 0), (1, 1)`. -/
def uqSingletCupAmp (q : R) (i j : Fin 2) : R :=
  match i, j with
  | 0, 1 => q
  | 1, 0 => -1
  | _, _ => 0

/-- **`U_q(𝔰𝔩₂)` Singlet Cup Purification of Woronowicz's Haar Reduced State:**
Tracing out the right spin-`1/2` factor `B` of the normalized `U_q(𝔰𝔩₂)` singlet cup state
`|s_q⟩ = (1 + q²)^{-1/2} (q |+, -⟩ - |-, +⟩)` yields the exact diagonal reduced density matrix
`diag(p_+(q), p_-(q))` on the left factor `A`. -/
theorem uq_cup_purifies_haar_state {q p : R} (hu : (1 + q ^ 2) * p = 1) :
    (∑ i : Fin 2, ∑ j : Fin 2, (uqSingletCupAmp q i j) ^ 2) = 1 + q ^ 2 ∧
      (∑ i : Fin 2, (∑ j : Fin 2, uqSingletCupAmp q i j * uqSingletCupAmp q i j) * p) = 1 ∧
      ∀ i₁ i₂ : Fin 2,
        (∑ j : Fin 2, uqSingletCupAmp q i₁ j * uqSingletCupAmp q i₂ j) * p =
          if i₁ = i₂ then haarStrandProb q p i₁ else 0 := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Fin.sum_univ_two, uqSingletCupAmp]
    ring
  · simp [Fin.sum_univ_two, uqSingletCupAmp]
    linear_combination hu
  · intro i₁ i₂
    fin_cases i₁ <;> fin_cases i₂ <;>
      simp [Fin.sum_univ_two, uqSingletCupAmp, haarStrandProb, haarProbPlus, sq]

end SingleStrandHaarModularState

section SingleStrandOrderedHierarchy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Over any ordered commutative ring with `1 < q`, Woronowicz's single-strand Haar eigenvalues satisfy
the strict population inversion / modular boost hierarchy `0 < p_-(q) < 1/2 < p_+(q) < 1`, stated without `1/2`. -/
theorem haar_prob_ordered_hierarchy {q p : R} (hq : 1 < q) (hu : (1 + q ^ 2) * p = 1) :
    0 < p ∧ 2 * p < 1 ∧ 1 < 2 * haarProbPlus q p ∧ haarProbPlus q p < 1 := by
  have hq2_gt1 : 1 < q ^ 2 := one_lt_pow₀ hq two_ne_zero
  have hp : 0 < p := (pos_iff_pos_of_mul_pos (by rw [hu]; exact one_pos)).1 (by positivity)
  have hlt := mul_lt_mul_of_pos_right hq2_gt1 hp
  have hsum := haarProb_add hu
  unfold haarProbPlus at hsum ⊢
  refine ⟨hp, ?_, ?_, ?_⟩ <;> linarith

end SingleStrandOrderedHierarchy

/-! ## 2. Exact Algebraic Relative-Entropy / Modular-Hamiltonian Entanglement First Law -/

section AlgebraicEntanglementFirstLaw

variable {I R : Type*} [Fintype I] [CommRing R]

/-- Diagonal von Neumann entropy functional `S(p) = - ∑_i p_i · logP_i` over any `[CommRing R]`. -/
def entropyFunctional (p logP : I → R) : R :=
  -∑ i : I, p i * logP i

/-- Diagonal Umegaki / Kullback–Leibler relative entropy `D(r ‖ p) = ∑_i r_i · (logR_i - logP_i)`. -/
def relativeEntropyFunctional (r logR logP : I → R) : R :=
  ∑ i : I, r i * (logR i - logP i)

/-- Diagonal modular Hamiltonian `K_p(i) = - logP_i` (`K_ρ = - ln ρ`). -/
def modularHamiltonianDiag (logP : I → R) (i : I) : R :=
  -logP i

/-- Diagonal expectation value `⟨obs⟩_s = ∑_i s_i · obs_i` (`Tr(σ O)`). -/
def diagExpectation (s obs : I → R) : R :=
  ∑ i : I, s i * obs i

/-- Linearized Fréchet / Gateaux entropy variation `δS(δp) = - ∑_i δp_i · (logP_i + 1)`
along a perturbation `dp : I → R` around `(p, logP)`. -/
def tangentEntropyVariation (logP dp : I → R) : R :=
  -∑ i : I, dp i * (logP i + 1)

/-- **Blanco–Casini–Hung–Myers Exact Finite-Difference Entanglement First Law:**
Over any commutative ring `R` and finite eigenbasis `I`,
`S(σ) - S(ρ) + D(σ ‖ ρ) = Tr((σ - ρ) K_ρ) = ⟨K_ρ⟩_σ - ⟨K_ρ⟩_ρ`. -/
theorem entanglement_first_law_exact (p r logP logR : I → R) :
    entropyFunctional r logR - entropyFunctional p logP +
        relativeEntropyFunctional r logR logP =
      diagExpectation (fun i => r i - p i) (modularHamiltonianDiag logP) ∧
    diagExpectation (fun i => r i - p i) (modularHamiltonianDiag logP) =
      diagExpectation r (modularHamiltonianDiag logP) -
        diagExpectation p (modularHamiltonianDiag logP) := by
  unfold entropyFunctional relativeEntropyFunctional diagExpectation modularHamiltonianDiag
  refine ⟨?_, ?_⟩
  · have hcombine :
        (-∑ i : I, r i * logR i) - (-∑ i : I, p i * logP i) +
            (∑ i : I, r i * (logR i - logP i)) =
          ∑ i : I, (-(r i * logR i) + p i * logP i + r i * (logR i - logP i)) := by
      simp only [Finset.sum_add_distrib, Finset.sum_neg_distrib]
      ring
    rw [hcombine]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  · simp only [sub_mul, Finset.sum_sub_distrib]

/-- **Gibbs / Modular First Law with Partition-Function Cancellation:**
When `logP i = -(beta * energy i + logZ)` (`ρ = Z⁻¹ e^{-β H}`) and both `p` and `r` have unit
trace (`∑_i p_i = 1`, `∑_i r_i = 1`), the constant `logZ` cancels identically from the modular
first law, leaving `S(σ) - S(ρ) + D(σ ‖ ρ) = β · (⟨H⟩_σ - ⟨H⟩_ρ)`. -/
theorem gibbs_modular_first_law_normalized (p r logR energy : I → R) (beta logZ : R)
    (hp : (∑ i : I, p i) = 1) (hr : (∑ i : I, r i) = 1) :
    let logP : I → R := fun i => -(beta * energy i + logZ)
    entropyFunctional r logR - entropyFunctional p logP +
        relativeEntropyFunctional r logR logP =
      beta * (diagExpectation r energy - diagExpectation p energy) := by
  dsimp only
  rw [(entanglement_first_law_exact p r (fun i => -(beta * energy i + logZ)) logR).1]
  unfold diagExpectation modularHamiltonianDiag
  have hexpand :
      (∑ i : I, (r i - p i) * - -(beta * energy i + logZ)) =
        beta * ((∑ i : I, r i * energy i) - ∑ i : I, p i * energy i) +
          ((∑ i : I, r i) - ∑ i : I, p i) * logZ := by
    have hterm :
        (∑ i : I, (r i - p i) * - -(beta * energy i + logZ)) =
          (∑ i : I, beta * (r i * energy i)) - (∑ i : I, beta * (p i * energy i)) +
            ((∑ i : I, r i * logZ) - ∑ i : I, p i * logZ) := by
      simp only [neg_neg, mul_add, sub_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib]
      have hcomm :
          (∑ x : I, r x * (beta * energy x)) - (∑ x : I, p x * (beta * energy x)) =
            (∑ x : I, beta * (r x * energy x)) - ∑ x : I, beta * (p x * energy x) := by
        congr 1 <;> refine Finset.sum_congr rfl fun x _ => by ring
      rw [hcomm]
    rw [hterm, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.sum_mul, ← Finset.sum_mul, sub_mul,
      mul_sub]
  rw [hexpand, hp, hr, sub_self, zero_mul, add_zero]

/-- **Single-Strand Woronowicz Haar Modular First Law (`β_mod = 2 ln q`):**
With logarithmic weights `logHaar = ![2 * logQ - logOnePlusQ2, -logOnePlusQ2]` representing
`ln(q² / (1 + q²))` and `ln(1 / (1 + q²))`:
1. `S(ρ_1) = logOnePlusQ2 - 2 * p_+(q) * logQ`,
2. For every normalized two-level state `r : Fin 2 → R` (`r 0 + r 1 = 1`),
   `S(r) - S(ρ_1) + D(r ‖ ρ_1) = -(2 * logQ) * (r 0 - p_+(q))`. -/
theorem haar_single_strand_modular_first_law {R : Type*} [CommRing R] {q p : R}
    (hu : (1 + q ^ 2) * p = 1) (logQ logOnePlusQ2 : R)
    (r logR : Fin 2 → R) (hr : r 0 + r 1 = 1) :
    let logHaar : Fin 2 → R := ![2 * logQ - logOnePlusQ2, -logOnePlusQ2]
    entropyFunctional (haarStrandProb q p) logHaar =
        logOnePlusQ2 - 2 * haarProbPlus q p * logQ ∧
      entropyFunctional r logR - entropyFunctional (haarStrandProb q p) logHaar +
          relativeEntropyFunctional r logR logHaar =
        -(2 * logQ) * (r 0 - haarProbPlus q p) := by
  dsimp only
  have hp_sum := haarProb_add hu
  refine ⟨?_, ?_⟩
  · unfold entropyFunctional haarStrandProb
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination logOnePlusQ2 * hp_sum
  · rw [(entanglement_first_law_exact (haarStrandProb q p) r
      ![2 * logQ - logOnePlusQ2, -logOnePlusQ2] logR).1]
    unfold diagExpectation modularHamiltonianDiag haarStrandProb
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination logOnePlusQ2 * (hr - hp_sum)

/-- **Necessary & Sufficient Tangent Entanglement First Law (`δS = δ⟨K_ρ⟩ ↔ Tr(δρ) = 0`):**
Over any commutative ring `R`, the linear variation discrepancy
`δ⟨K_ρ⟩(δp) - δS(δp)` equals the trace `∑_i δp_i`; hence `δS(δp) = δ⟨K_ρ⟩(δp)` holds
if and only if the perturbation is traceless (`∑_i δp_i = 0`). -/
theorem tangent_entanglement_first_law_iff_traceless (logP dp : I → R) :
    diagExpectation dp (modularHamiltonianDiag logP) - tangentEntropyVariation logP dp =
        (∑ i : I, dp i) ∧
      (tangentEntropyVariation logP dp = diagExpectation dp (modularHamiltonianDiag logP) ↔
        (∑ i : I, dp i) = 0) := by
  have hdiff :
      diagExpectation dp (modularHamiltonianDiag logP) - tangentEntropyVariation logP dp =
        ∑ i : I, dp i := by
    unfold diagExpectation modularHamiltonianDiag tangentEntropyVariation
    rw [sub_neg_eq_add, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  refine ⟨hdiff, ?_⟩
  constructor
  · intro heq
    rw [← hdiff, heq, sub_self]
  · intro htr
    have hsub : diagExpectation dp (modularHamiltonianDiag logP) -
        tangentEntropyVariation logP dp = 0 := by rw [hdiff, htr]
    exact (sub_eq_zero.mp hsub).symm

end AlgebraicEntanglementFirstLaw

section OrderedEntanglementPositivity

variable {I K : Type*} [Fintype I] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Relative-Entropy Non-Negativity & Clausius Bound under Tangent Concavity:**
If normalized distributions `p, r : I → K` (`∑ p = 1`, `∑ r = 1`) satisfy the pointwise
logarithmic concavity bound `r_i - p_i ≤ r_i (logR_i - logP_i)` for all `i`, then
`0 ≤ D(r ‖ p)` and `S(r) - S(p) ≤ Tr((r - p) K_p)`. -/
theorem relative_entropy_nonneg_and_clausius_bound (p r logP logR : I → K)
    (hp : (∑ i : I, p i) = 1) (hr : (∑ i : I, r i) = 1)
    (hkl : ∀ i : I, r i - p i ≤ r i * (logR i - logP i)) :
    0 ≤ relativeEntropyFunctional r logR logP ∧
      entropyFunctional r logR - entropyFunctional p logP ≤
        diagExpectation (fun i => r i - p i) (modularHamiltonianDiag logP) := by
  have hD : 0 ≤ relativeEntropyFunctional r logR logP := by
    unfold relativeEntropyFunctional
    have hsum_le : (∑ i : I, (r i - p i)) ≤ ∑ i : I, r i * (logR i - logP i) :=
      Finset.sum_le_sum fun i _ => hkl i
    rw [Finset.sum_sub_distrib, hr, hp, sub_self] at hsum_le
    exact hsum_le
  refine ⟨hD, ?_⟩
  have hfirst := (entanglement_first_law_exact p r logP logR).1
  linarith

/-- Twice the second-order Fisher–Rao / `χ²` quadratic relative-entropy form:
`2 D^{(2)}(δp ‖ p) = ∑_i (δp_i)² / p_i`, with `w i` the inverse of the weight `p i`. -/
def fisherChiSq (w dp : I → K) : K :=
  ∑ i : I, (dp i) ^ 2 * w i

/-- **Strict Positive-Definiteness of the Quadratic Relative-Entropy Remainder:**
For strictly positive invertible reference weights `p_i`, with inverses `w_i`, `0 ≤ fisherChiSq w dp`, with equality
`fisherChiSq w dp = 0` if and only if `dp = 0` pointwise. -/
theorem fisherChiSq_pos_def {p w : I → K} (hp : ∀ i : I, 0 < p i) (hw : ∀ i, p i * w i = 1) (dp : I → K) :
    0 ≤ fisherChiSq w dp ∧ (fisherChiSq w dp = 0 ↔ ∀ i : I, dp i = 0) := by
  have hwpos : ∀ i, 0 < w i := fun i =>
    (pos_iff_pos_of_mul_pos (by rw [hw]; exact one_pos)).1 (hp i)
  have hterm_nonneg : ∀ i ∈ (Finset.univ : Finset I), 0 ≤ (dp i) ^ 2 * w i :=
    fun i _ => mul_nonneg (sq_nonneg (dp i)) (hwpos i).le
  refine ⟨Finset.sum_nonneg hterm_nonneg, fun hzero i => ?_, fun hall => by simp [fisherChiSq, hall]⟩
  have hi := (Finset.sum_eq_zero_iff_of_nonneg hterm_nonneg).mp hzero i (Finset.mem_univ i)
  exact sq_eq_zero_iff.mp ((mul_eq_zero.mp hi).resolve_right (hwpos i).ne')

end OrderedEntanglementPositivity

/-! ## 3. `N_Σ`-Strand Unprojected vs Singlet-Projected vs Bipartite Global-Singlet Spectrum -/

section MultiStrandSingletVsBipartiteSpectrum

/-- **Two-Factor Tensor-Product Additivity of Entropy & Modular Expectation:**
Over any `[CommRing R]` and finite index types `I, J`, a normalized product state
`pIJ(i, j) = pI i * pJ j` with additive log-weights `logPIJ(i, j) = logPI i + logPJ j` has
unit trace and strictly additive entropy `S(pI ⊗ pJ) = S(pI) + S(pJ)`. -/
theorem tensor_product_entropy_additive {I J R : Type*} [Fintype I] [Fintype J] [CommRing R]
    (pI logPI : I → R) (pJ logPJ : J → R)
    (hpI : (∑ i : I, pI i) = 1) (hpJ : (∑ j : J, pJ j) = 1) :
    (∑ x : I × J, pI x.1 * pJ x.2) = 1 ∧
      entropyFunctional (fun x : I × J => pI x.1 * pJ x.2)
          (fun x : I × J => logPI x.1 + logPJ x.2) =
        entropyFunctional pI logPI + entropyFunctional pJ logPJ := by
  refine ⟨?_, ?_⟩
  · rw [Fintype.sum_prod_type]
    simp_rw [← Finset.mul_sum, hpJ, mul_one, hpI]
  · unfold entropyFunctional
    rw [Fintype.sum_prod_type]
    have h1 :
        (∑ i : I, ∑ j : J, pI i * pJ j * logPI i) =
          (∑ i : I, pI i * logPI i) * ∑ j : J, pJ j := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    have h2 :
        (∑ i : I, ∑ j : J, pI i * pJ j * logPJ j) =
          (∑ i : I, pI i) * ∑ j : J, pJ j * logPJ j := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    simp_rw [mul_add, Finset.sum_add_distrib]
    rw [h1, h2, hpJ, hpI, mul_one, one_mul, neg_add]

/-- Recursive `N_Σ`-strand spin-`1/2` configuration space (`StrandConfig n ≃ (Fin n → Fin 2)`). -/
def StrandConfig : ℕ → Type
  | 0 => PUnit
  | n + 1 => Fin 2 × StrandConfig n

/-- Explicit `Fintype` instance on `StrandConfig n` for all `n : ℕ`. -/
instance instFintypeStrandConfig : (n : ℕ) → Fintype (StrandConfig n)
  | 0 => inferInstanceAs (Fintype PUnit)
  | n + 1 => @instFintypeProd (Fin 2) (StrandConfig n) inferInstance (instFintypeStrandConfig n)

/-- Unprojected `N_Σ`-strand Woronowicz Haar product probability `ρ_1(q)^{⊗ n}` on `StrandConfig n`. -/
def strandHaarProb {R : Type*} [CommRing R] (q p : R) : (n : ℕ) → StrandConfig n → R
  | 0, _ => 1
  | n + 1, x => haarStrandProb q p x.1 * strandHaarProb q p n x.2

/-- Additive `N_Σ`-strand modular log-weight `ln(ρ_1(q)^{⊗ n})` on `StrandConfig n`. -/
def strandHaarLog {R : Type*} [CommRing R] (logQ logOnePlusQ2 : R) : (n : ℕ) → StrandConfig n → R
  | 0, _ => 0
  | n + 1, x => (![2 * logQ - logOnePlusQ2, -logOnePlusQ2] : Fin 2 → R) x.1 +
      strandHaarLog logQ logOnePlusQ2 n x.2

/-- **`N_Σ`-Strand Unprojected / Rainbow-Cup Haar Extensivity Theorem:**
For every `n : ℕ` and `1 + q²` a unit with inverse `p`, `strandHaarProb q p n` is normalized (`∑ p = 1`) and its
von Neumann / modular entropy scales strictly extensively:
`S(ρ_1(q)^{⊗ n}) = n · (logOnePlusQ2 - 2 * p_+(q) * logQ)`. -/
theorem n_strand_haar_extensivity {R : Type*} [CommRing R] {q p : R} (hu : (1 + q ^ 2) * p = 1)
    (logQ logOnePlusQ2 : R) (n : ℕ) :
    (∑ x : StrandConfig n, strandHaarProb q p n x) = 1 ∧
      entropyFunctional (strandHaarProb q p n) (strandHaarLog logQ logOnePlusQ2 n) =
        (n : R) * (logOnePlusQ2 - 2 * haarProbPlus q p * logQ) := by
  have hp1 : (∑ i : Fin 2, haarStrandProb q p i) = 1 := by
    simpa [haarStrandProb, Fin.sum_univ_two] using haarProb_add hu
  have hs1 :
      entropyFunctional (haarStrandProb q p) ![2 * logQ - logOnePlusQ2, -logOnePlusQ2] =
        logOnePlusQ2 - 2 * haarProbPlus q p * logQ :=
    (haar_single_strand_modular_first_law hu logQ logOnePlusQ2 (haarStrandProb q p)
      (fun _ => 0) (by simpa [haarStrandProb, Fin.sum_univ_two] using hp1)).1
  induction n with
  | zero =>
    refine ⟨?_, ?_⟩
    · have hc : (Finset.univ : Finset (StrandConfig 0)).card = 1 := rfl
      simp [strandHaarProb, hc]
    · simp [StrandConfig, entropyFunctional, strandHaarProb, strandHaarLog]
  | succ m ih =>
    have hadd := tensor_product_entropy_additive
      (haarStrandProb q p) ![2 * logQ - logOnePlusQ2, -logOnePlusQ2]
      (strandHaarProb q p m) (strandHaarLog logQ logOnePlusQ2 m) hp1 ih.1
    refine ⟨hadd.1, ?_⟩
    change entropyFunctional
        (fun x : Fin 2 × StrandConfig m => haarStrandProb q p x.1 * strandHaarProb q p m x.2)
        (fun x : Fin 2 × StrandConfig m =>
          (![2 * logQ - logOnePlusQ2, -logOnePlusQ2] : Fin 2 → R) x.1 +
            strandHaarLog logQ logOnePlusQ2 m x.2) = _
    rw [hadd.2, hs1, ih.2, Nat.cast_add, Nat.cast_one]
    ring

/-- **Direct `J = 0` Singlet Projection Collapses `q^{2 J_z^{tot}}` to Uniform `(card S)⁻¹`:**
On any finite `U_q(𝔰𝔩₂)` singlet basis `S` where every
state carries zero total Cartan weight `twoJz s = 0 : ℤ`, the unnormalized Haar modular factor
`q ^ (twoJz s)` equals `1` identically for every unit `q`; hence, when the number of states is invertible with inverse
`c`, conditioning onto `S` yields the strictly `q`-independent uniform distribution `c` with zero boost expectation. -/
theorem singlet_projected_haar_uniform_q_independent {S R : Type*} [Fintype S]
    [CommRing R] (q₁ q₂ : Rˣ) {twoJz : S → ℤ} (hSing : ∀ s : S, twoJz s = 0) {c : R}
    (hc : (Fintype.card S : R) * c = 1) :
    let w (q : Rˣ) (s : S) : R := ((q ^ twoJz s : Rˣ) : R)
    (∑ s : S, w q₁ s) = Fintype.card S ∧
      (∀ s : S, w q₁ s * c = c) ∧
      (∀ s : S, w q₁ s * c = w q₂ s * c) ∧
      (∑ s : S, w q₁ s * c) = 1 ∧
      diagExpectation (fun s => w q₁ s * c) (fun s => (twoJz s : R)) = 0 := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [diagExpectation, hSing, hc]

/-- **Bipartite 4-Strand (`N_Σ = 2`, `2 N_Σ = 4`, `C_2 = 2`) Global-Singlet Half-Trace Spectrum:**
Reduced eigenvalues on `V_{1/2}^{⊗ 2}` obtained by tracing out half of the `U_q(𝔰𝔩₂)`-invariant
global singlet state on `(V_{1/2}^{⊗ 2}) ⊗ (V_{1/2}^{⊗ 2})`:
`0 ↦ 1/2` (`j = 0` singlet channel) and `1, 2, 3 ↦ q² / (2 [3]_q), 1 / (2 [3]_q), q⁻² / (2 [3]_q)`
(`j = 1` triplet channel weighted by Clebsch–Gordan cup sublevels `q^{2μ} / [3]_q`). Here `t` is the inverse of
`2 [3]_q`, so `1/2 = [3]_q t`. -/
def bipartiteTwoStrandSingletSpec {R : Type*} [CommRing R] (q : Rˣ) (t : R) (k : Fin 4) : R :=
  match k with
  | 0 => qThree q * t
  | 1 => (q : R) ^ 2 * t
  | 2 => t
  | 3 => (↑q⁻¹ : R) ^ 2 * t

/-- **Normalization of the bipartite global-singlet spectrum**, over any commutative ring in which `2 [3]_q` is a unit
with inverse `t`: the four eigenvalues sum to `1`, the singlet one is half of the total, and `λ₁(q) = q² λ₂(q)`. -/
theorem bipartite_two_strand_singlet_spectrum_sum {R : Type*} [CommRing R] {q : Rˣ} {t : R}
    (ht : 2 * qThree q * t = 1) :
    (∑ k : Fin 4, bipartiteTwoStrandSingletSpec q t k) = 1 ∧
      2 * bipartiteTwoStrandSingletSpec q t 0 = 1 ∧
      bipartiteTwoStrandSingletSpec q t 1 = (q : R) ^ 2 * bipartiteTwoStrandSingletSpec q t 2 := by
  refine ⟨?_, ?_, rfl⟩
  · rw [Fin.sum_univ_four]
    dsimp [bipartiteTwoStrandSingletSpec]
    unfold qThree at *
    linear_combination ht
  · dsimp [bipartiteTwoStrandSingletSpec]
    linear_combination ht

/-- **Non-Trivial `q`-Splitting of the Bipartite Global-Singlet Spectrum:**
over any ordered commutative ring with `1 < q`, the triplet sector splits strictly around its classical
`q = 1` degenerate value `1 / 6`:
`1 / 2 > λ₁(q) > 1 / 6 > λ₂(q) > λ₃(q) > 0`, stated without fractions. -/
theorem bipartite_two_strand_singlet_spectrum_properties
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q : Rˣ} (hq : 1 < (q : R)) {t : R}
    (ht : 2 * qThree q * t = 1) :
    0 < bipartiteTwoStrandSingletSpec q t 3 ∧
      bipartiteTwoStrandSingletSpec q t 3 < bipartiteTwoStrandSingletSpec q t 2 ∧
      6 * bipartiteTwoStrandSingletSpec q t 2 < 1 ∧
      1 < 6 * bipartiteTwoStrandSingletSpec q t 1 ∧
      2 * bipartiteTwoStrandSingletSpec q t 1 < 1 := by
  have hq0 : 0 < (q : R) := zero_lt_one.trans hq
  have h := q.mul_inv
  have hqi : 0 < (↑q⁻¹ : R) := Units.inv_pos.mpr hq0
  have hqi1 : (↑q⁻¹ : R) < 1 := by
    have := mul_lt_mul_of_pos_right hq hqi
    linarith
  have hq2 : 1 < (q : R) ^ 2 := one_lt_pow₀ hq two_ne_zero
  have hqi2 : (↑q⁻¹ : R) ^ 2 < 1 := pow_lt_one₀ hqi.le hqi1 two_ne_zero
  have hqi2' : 0 < (↑q⁻¹ : R) ^ 2 := pow_pos hqi 2
  have h3 : 3 < qThree q := by
    have hsq : 0 < ((q : R) - ↑q⁻¹) ^ 2 := pow_pos (by linarith) 2
    unfold qThree
    linarith [show ((q : R) - ↑q⁻¹) ^ 2 = (q : R) ^ 2 + (↑q⁻¹ : R) ^ 2 - 2 by linear_combination (-2 : R) * h]
  have ht0 : 0 < t := (pos_iff_pos_of_mul_pos (by rw [ht]; exact one_pos)).1 (by linarith)
  have m : ∀ {a b : R}, a < b → a * t < b * t := fun hab => mul_lt_mul_of_pos_right hab ht0
  dsimp [bipartiteTwoStrandSingletSpec]
  refine ⟨mul_pos hqi2' ht0, ?_, ?_, ?_, ?_⟩
  · linarith [m hqi2]
  · linarith [m h3]
  · have h6 : qThree q < 3 * (q : R) ^ 2 := by unfold qThree; linarith
    linarith [m h6]
  · have h2 : (q : R) ^ 2 < qThree q := by unfold qThree; linarith
    linarith [m h2]

end MultiStrandSingletVsBipartiteSpectrum

/-! ## 4. `U_q(𝔰𝔩₂)` Quadratic Casimir Area Comparison & Quarter-Area Lock -/

section QCasimirAreaComparisonAndQuarterLock

/-- `U_q(𝔰𝔩₂)` spin-`1/2` quadratic Casimir eigenvalue
`C_2^{(q)}(1/2) = [1/2]_q [3/2]_q = (q² + q + 1) / (q + 1)²`, with `d` the inverse of `(q + 1)²`. -/
def uqCasimirSpinHalf {R : Type*} [CommRing R] (q d : R) : R :=
  (q ^ 2 + q + 1) * d

/-- Temperley–Lieb / Jones subfactor index `[2]_q² = (q + q⁻¹)² = 1 + [3]_q` at spin `1/2`. -/
def jonesIndexSpinHalf {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (qTwo q) ^ 2

/-- **Algebraic Identities for `uqCasimirSpinHalf` & `jonesIndexSpinHalf`:**
over any commutative ring, for a unit `q` such that `(q + 1)²` is a unit with inverse `d`:
1. Cleared Laurent form: `(q - q⁻¹)² * C_2(q) = q² + q⁻² - (q + q⁻¹)`
   (`= (q^{1/2} - q^{-1/2})(q^{3/2} - q^{-3/2})`),
2. `q ↔ q⁻¹` CPT symmetry: `C_2(q⁻¹) = C_2(q)`,
3. Excess above `3 / 4`: `4 C_2(q) - 3 = (q - 1)² / (q + 1)²`; at `q = 1` this is the classical value `4 C_2 = 3`,
4. Exact deficit below `1`: `1 - C_2(q) = q / (q + 1)²`,
5. Jones–Clebsch–Gordan identity: `jonesIndexSpinHalf q = 1 + qThree q`. -/
theorem uqCasimirSpinHalf_algebraic_identities {R : Type*} [CommRing R] {q : Rˣ} {d d' : R}
    (hd : ((q : R) + 1) ^ 2 * d = 1) (hd' : ((↑q⁻¹ : R) + 1) ^ 2 * d' = 1) :
    ((q : R) - ↑q⁻¹) ^ 2 * uqCasimirSpinHalf (q : R) d = (q : R) ^ 2 + (↑q⁻¹ : R) ^ 2 - (q + ↑q⁻¹) ∧
      uqCasimirSpinHalf (↑q⁻¹ : R) d' = uqCasimirSpinHalf (q : R) d ∧
      4 * uqCasimirSpinHalf (q : R) d - 3 = ((q : R) - 1) ^ 2 * d ∧
      1 - uqCasimirSpinHalf (q : R) d = q * d ∧
      jonesIndexSpinHalf q = 1 + qThree q := by
  have h := q.mul_inv
  have h2 : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by rw [← mul_pow, h, one_pow]
  unfold uqCasimirSpinHalf
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have e1 : (q : R) - ↑q⁻¹ = ↑q⁻¹ * (q - 1) * (q + 1) := by linear_combination -(q : R) * h
    have e2 : (q : R) ^ 2 + (↑q⁻¹ : R) ^ 2 - (q + ↑q⁻¹) = (↑q⁻¹ : R) ^ 2 * ((q - 1) ^ 2 * (q ^ 2 + q + 1)) := by
      linear_combination ((q : R) - q ^ 2) * h2 + (↑q⁻¹ : R) * h
    rw [e2, e1]
    linear_combination (↑q⁻¹ : R) ^ 2 * ((q - 1) ^ 2 * (q ^ 2 + q + 1)) * hd
  · have e : d' = (q : R) ^ 2 * d := by
      have e3 : (q : R) ^ 2 * ((↑q⁻¹ : R) + 1) ^ 2 = (q + 1) ^ 2 := by
        rw [← mul_pow, mul_add, h, mul_one, add_comm]
      linear_combination (q : R) ^ 2 * d * hd' - d' * hd - d * d' * e3
    rw [e]
    linear_combination d * h2 + (q : R) * d * h
  · linear_combination (3 : R) * hd
  · linear_combination -hd
  · unfold jonesIndexSpinHalf qTwo qThree
    linear_combination (2 : R) * h

/-- **Strict Substrate Window Bounds on `uqCasimirSpinHalf` (`3 / 4 < C_2^{(q)}(1/2) < 1`):**
Over any ordered commutative ring with `0 < q` and `q ≠ 1`: `3 < 4 C_2(q)` and `C_2(q) < 1`. -/
theorem uqCasimirSpinHalf_strict_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q d : R} (hq_pos : 0 < q) (hq1 : q ≠ 1) (hd : (q + 1) ^ 2 * d = 1) :
    3 < 4 * uqCasimirSpinHalf q d ∧ uqCasimirSpinHalf q d < 1 := by
  have hd0 : 0 < d := (pos_iff_pos_of_mul_pos (by rw [hd]; exact one_pos)).1 (by positivity)
  have h1 : 0 < (q - 1) ^ 2 * d := mul_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr hq1)) hd0
  have h2 : 0 < q * d := mul_pos hq_pos hd0
  unfold uqCasimirSpinHalf
  constructor <;> linarith

/-- **Necessary & Sufficient Quarter-Area Lock (`S / A_alg = 1 / 4 ↔ a_alg = 4 * s_strand`):**
Over any commutative ring in which `nStrands` is not a zero divisor, an `nStrands`-puncture
boundary with entropy `nStrands * s_strand` and algebraic area `nStrands * a_alg` satisfies
the Bekenstein–Hawking relation `4 S = A_alg` if and only if `a_alg = 4 * s_strand`; consequently
any un-tuned algebraic area quantum `a_alg ≠ 4 * s_strand` misses `1 / 4`. -/
theorem haar_quarter_area_lock_iff {R : Type*} [CommRing R]
    {nStrands : R} (hN : IsLeftRegular nStrands) (s_strand a_alg : R) :
    4 * (nStrands * s_strand) = nStrands * a_alg ↔ a_alg = 4 * s_strand := by
  rw [mul_left_comm, hN.eq_iff, eq_comm]

/-- **Primary Conjecture Class (OPEN — ZERO instances; Rule 13a & `§3b-cond`):**
Isolates the continuum 4D Lorentzian geometric bridge (Option 4A, `FeffermanLorentzianHorizonEntropy`)
absent from pure discrete `O_q(SU(2))` algebra:
1. `haar_strand_extensivity`: `N_Σ` horizon strands carry `S_hor(N) = N * s_strand`,
2. `bisognano_wichmann_modular_period`: Rindler/horizon boost identification converts the
   algebraic modular first law into `S_hor(N) = (twoPi / hbar) * K_boost(N)`,
3. `einstein_raychaudhuri_focusing`: 4D Lorentzian null-sheet focusing equates boost energy to
   horizon area via `A_hor(N) = (4 * twoPi * G_grav / c³) * K_boost(N)` (`4 * twoPi = 8π`). -/
-- @conjecture: primary
class HaarLorentzianModularBridgeConjecture {R : Type*} [CommRing R]
    (twoPi hbar c G_grav s_strand : R)
    (S_hor A_hor K_boost : R → R) : Prop where
  /-- Extensive `O_q(SU(2))` strand entropy `S_hor(N) = N * s_strand`. -/
  haar_strand_extensivity : ∀ nStrands : R, S_hor nStrands = nStrands * s_strand
  /-- Bisognano–Wichmann Euclidean modular boost period `S_hor(N) = (2π / ℏ) K_boost(N)`, with `ℏ` cleared. -/
  bisognano_wichmann_modular_period : ∀ nStrands : R,
    hbar * S_hor nStrands = twoPi * K_boost nStrands
  /-- Einstein–Raychaudhuri null-sheet focusing `A_hor(N) = (8π G / c³) K_boost(N)`, with `c³` cleared. -/
  einstein_raychaudhuri_focusing : ∀ nStrands : R,
    c ^ 3 * A_hor nStrands = 4 * twoPi * G_grav * K_boost nStrands

/-- **Conditional Theorem (`§3b-cond` — derived from `HaarLorentzianModularBridgeConjecture`):**
Eliminating `twoPi` and `K_boost(N)` between Bisognano–Wichmann modular periodicity and
Einstein–Raychaudhuri null focusing yields `S_hor(N) = A_hor(N) / (4 * (hbar * G_grav / c³))`, here
`4 hbar G_grav S_hor(N) = c³ A_hor(N)` over any commutative ring,
and locks the dimensionless puncture area quantum to `a_eff = 4 * s_strand`, where
`A_hor(N) = N * a_eff * (hbar * G_grav / c³)` and `N * (hbar * G_grav)` is not a zero divisor. -/
theorem lorentzian_bridge_locks_haar_puncture_area {R : Type*} [CommRing R]
    {twoPi hbar c G_grav s_strand : R} {S_hor A_hor K_boost : R → R}
    [hBridge : HaarLorentzianModularBridgeConjecture twoPi hbar c G_grav s_strand
      S_hor A_hor K_boost] :
    (∀ nStrands : R, 4 * (hbar * G_grav) * S_hor nStrands = c ^ 3 * A_hor nStrands) ∧
      (∀ nStrands a_eff : R, IsLeftRegular (nStrands * (hbar * G_grav)) →
        c ^ 3 * A_hor nStrands = nStrands * a_eff * (hbar * G_grav) → a_eff = 4 * s_strand) := by
  have hquarter : ∀ nStrands : R, 4 * (hbar * G_grav) * S_hor nStrands = c ^ 3 * A_hor nStrands := by
    intro nStrands
    linear_combination 4 * G_grav * hBridge.bisognano_wichmann_modular_period nStrands -
      hBridge.einstein_raychaudhuri_focusing nStrands
  refine ⟨hquarter, fun nStrands a_eff hN hA => hN ?_⟩
  have hS := hquarter nStrands
  rw [hBridge.haar_strand_extensivity nStrands, hA] at hS
  linear_combination -hS

end QCasimirAreaComparisonAndQuarterLock

end QOU.GravitySpacetime.OqSU2HaarModularEntanglement
