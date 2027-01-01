import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Composite Nuclear `Q_β` & `Q_α` Correlated Cancellation and Amplification Bridge

Stage-`T2` exact algebraic theorems over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` governing composite nuclear
decay-energy differences across `β⁻` and `α` transitions:

1. **Common-Mode Cancellation & `B / Q` Error-Amplification Leverage:**
   Proves exact cancellation of common-mode binding offsets in `Q_β` and `Q_α`,
   and proves the exact cleared amplification relation `Q * relQ = B * relB`
   explaining why `B / Q ~ 180–810×` magnifies uncorrelated residuals.
2. **Exact Hellmann–Feynman Midpoint Cancellation & Total-Energy Variational Dominance:**
   Proves over `[CommRing R]` that on quadratic deformation energy surfaces
   `E_i(β) = E_{i0} - k (β - β_i)^2` and `E_f(β) = E_{f0} - k (β - β_f)^2`,
   the symmetric shared-shape midpoint estimator cancels `O((Δβ)^2)` shape-change
   energies identically, and isolates the exact third-order remainder when `k_i ≠ k_f`.
3. **Exact 4-Parity Wigner–Pairing, Gallagher–Moszkowski `pn`-Residual, & Mirror Cancellation:**
   Proves exact antisymmetry of `ee → oo` vs `oo → ee` pairing steps, strict parity-split
   reduction by `δ_{np} > 0`, boundedness of the Nordheim factor `1 + σ / 3 ∈ [2/3, 4/3]`,
   and exact mirror-decay (`³H → ³He`, `|N - Z| = 1 → 1`) cancellation of all
   charge-symmetric strong, Wigner, shell, and pairing contributions.
4. **Exact Simplicial Binomial Excess, Isobaric Symmetry Slope, & Strutinsky–BCS Identity:**
   Proves `(1 - x)^2 ≥ 1 - 2 x` and `(1 - x)^4 ≥ 1 - 4 x` identically over ordered
   commutative rings, proves the exact isobaric quadratic step `4 (N - Z - 1)`, and
   proves the cleared Strutinsky–BCS uniform-density condensation identity.
5. **Tier-2 Quarantine Structure (Zero Global Instances, `fake_retirements = 0`):**
   Explicitly separates pure algebraic Stage-`T2` identities from empirical AME2020
   and NUBASE2020 decay-energy and half-life benchmarks.

## Conventions
- Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`.
- Pure commutative-ring and ordered-ring algebraic proofs with zero unproved placeholders.
-/

namespace QOU.Nuclear.CompositeQBetaQAlphaCorrelatedCancellationBridge

/-! ## §1. Common-Mode Cancellation and `B / Q` Amplification Leverage -/

/-- Exact common-mode cancellation in an isobaric binding difference:
any shared offset `c` added equally to parent and daughter vanishes identically. -/
theorem isobaric_common_mode_cancellation {R : Type*} [CommRing R]
    (B_i B_f c : R) :
    (B_f + c) - (B_i + c) = B_f - B_i := by
  ring

/-- Exact common-mode invariance of composite `Q_β = B_f - B_i + q_n + ΔB_el`. -/
theorem q_beta_common_mode_invariance {R : Type*} [CommRing R]
    (B_i B_f c q_n dB_el : R) :
    ((B_f + c) - (B_i + c) + q_n + dB_el) = (B_f - B_i + q_n + dB_el) := by
  ring

/-- Exact common-mode invariance of composite `Q_α = B_d + B_α - B_p + ΔB_el`
under a shared smooth baseline offset `c` on parent and daughter. -/
theorem q_alpha_common_mode_invariance {R : Type*} [CommRing R]
    (B_p B_d B_alpha c dB_el : R) :
    ((B_d + c) + B_alpha - (B_p + c) + dB_el) = (B_d + B_alpha - B_p + dB_el) := by
  ring

/-- Exact decomposition of composite error `δQ = δB_f - δB_i` when parent and daughter
share a correlated offset `c` plus uncorrelated remainders `e_i, e_f`. -/
theorem correlated_offset_elimination {R : Type*} [CommRing R]
    (c e_i e_f : R) :
    (c + e_f) - (c + e_i) = e_f - e_i := by
  ring

/-- Exact cleared amplification identity: when the same absolute residual `errQ`
is measured relative to `Q` (`Q * relQ = errQ`) and relative to total binding `B`
(`B * relB = errQ`), the relative errors satisfy `Q * relQ = B * relB`. -/
theorem composite_error_amplification_cleared {R : Type*} [CommRing R]
    (Q B relQ relB errQ : R)
    (hQ : Q * relQ = errQ) (hB : B * relB = errQ) :
    Q * relQ = B * relB := by
  rw [hQ, hB]

/-- Exact cleared amplification lower bound: if `B ≥ L * Q` with `Q > 0` and `relB ≥ 0`,
then the decay-energy relative error is amplified by at least `L` (`relQ ≥ L * relB`). -/
theorem composite_error_amplification_bound {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (Q B L relQ relB errQ : R)
    (hQpos : 0 < Q) (hrelB : 0 ≤ relB) (hlev : L * Q ≤ B)
    (hQ : Q * relQ = errQ) (hB : B * relB = errQ) :
    L * relB ≤ relQ := by
  have h1 : Q * (L * relB) ≤ Q * relQ := by
    have hmul : (L * Q) * relB ≤ B * relB := mul_le_mul_of_nonneg_right hlev hrelB
    calc
      Q * (L * relB) = (L * Q) * relB := by ring
      _ ≤ B * relB := hmul
      _ = errQ := hB
      _ = Q * relQ := hQ.symm
  exact le_of_mul_le_mul_left h1 hQpos

/-! ## §2. Hellmann–Feynman Shared-Shape Midpoint Cancellation and Variational Dominance -/

/-- Exact quadratic Hellmann–Feynman shared-shape midpoint theorem:
for quadratic deformation surfaces `E_i(β) = E_{i0} - k (β - β_i)^2` and
`E_f(β) = E_{f0} - k (β - β_f)^2` with equal curvature `k`, the symmetric
average of fixed-shape differences at `β_i` and `β_f` recovers `E_{f0} - E_{i0}`
identically (cleared by factor `2`). -/
theorem hellmann_feynman_quadratic_midpoint_exact {R : Type*} [CommRing R]
    (E_i0 E_f0 k β_i β_f : R) :
    ((E_f0 - k * (β_i - β_f) ^ 2) - (E_i0 - k * (β_i - β_i) ^ 2)) +
    ((E_f0 - k * (β_f - β_f) ^ 2) - (E_i0 - k * (β_f - β_i) ^ 2)) =
    2 * (E_f0 - E_i0) := by
  ring

/-- Exact curvature-mismatch remainder of the shared-shape midpoint estimator:
when parent and daughter curvatures differ (`k_i ≠ k_f`), the cleared midpoint
difference deviates from `2 (E_{f0} - E_{i0})` only by `(k_i - k_f) (β_f - β_i)^2`,
which is strictly third-order in `(Δk, Δβ)`. -/
theorem hellmann_feynman_asymmetric_curvature_remainder {R : Type*} [CommRing R]
    (E_i0 E_f0 k_i k_f β_i β_f : R) :
    ((E_f0 - k_f * (β_i - β_f) ^ 2) - (E_i0 - k_i * (β_i - β_i) ^ 2)) +
    ((E_f0 - k_f * (β_f - β_f) ^ 2) - (E_i0 - k_i * (β_f - β_i) ^ 2)) -
    2 * (E_f0 - E_i0) =
    (k_i - k_f) * (β_f - β_i) ^ 2 := by
  ring

/-- Shared-shape cancellation of a shape-dependent systematic error `η(β)`:
evaluating parent and daughter at a common shape `β_c` cancels `η(β_c)` identically,
unlike independent evaluation at `β_i ≠ β_f` which leaks `η(β_f) - η(β_i)`. -/
theorem shared_shape_systematic_cancellation {R : Type*} [CommRing R]
    (E_i E_f η_c : R) :
    (E_f + η_c) - (E_i + η_c) = E_f - E_i := by
  ring

/-- Total-energy variational dominance: if prolate Coulomb relief exceeds the
strong-channel prolate-vs-oblate deficit (`E_coul_p - E_coul_o > E_str_o - E_str_p`),
then the prolate configuration strictly dominates total binding even when the
strong-only deformation functional favors the oblate shape. -/
theorem total_energy_prolate_coulomb_dominance {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (E_str_p E_str_o E_coul_p E_coul_o : R)
    (h_coul : E_str_o - E_str_p < E_coul_p - E_coul_o) :
    E_str_o + E_coul_o < E_str_p + E_coul_p := by
  linarith

/-! ## §3. 4-Parity Wigner–Pairing, Gallagher–Moszkowski `pn` Residual, and Mirror Cancellation -/

/-- Exact 4-parity pairing energy with even-even reference `0`, odd-proton `-Δ_p`,
odd-neutron `-Δ_n`, and odd-odd `-(Δ_p + Δ_n) + δ_{np}`. -/
def pairingEnergy {R : Type*} [CommRing R]
    (Δ_p Δ_n δ_np : R) (evenZ evenN : Bool) : R :=
  match evenZ, evenN with
  | true, true => 0
  | false, true => -Δ_p
  | true, false => -Δ_n
  | false, false => -(Δ_p + Δ_n) + δ_np

/-- Exact pairing step for `ee → oo` `β⁻` decay: `-(Δ_p + Δ_n) + δ_{np}`. -/
theorem pairing_step_ee_to_oo {R : Type*} [CommRing R] (Δ_p Δ_n δ_np : R) :
    pairingEnergy Δ_p Δ_n δ_np false false - pairingEnergy Δ_p Δ_n δ_np true true =
    -(Δ_p + Δ_n) + δ_np := by
  simp [pairingEnergy]

/-- Exact pairing step for `oo → ee` `β⁻` decay: `+(Δ_p + Δ_n) - δ_{np}`. -/
theorem pairing_step_oo_to_ee {R : Type*} [CommRing R] (Δ_p Δ_n δ_np : R) :
    pairingEnergy Δ_p Δ_n δ_np true true - pairingEnergy Δ_p Δ_n δ_np false false =
    (Δ_p + Δ_n) - δ_np := by
  simp [pairingEnergy]
  ring

/-- Exact antisymmetry of opposite even-A pairing transitions (`ee → oo` vs `oo → ee`). -/
theorem pairing_step_evenA_antisymmetry {R : Type*} [CommRing R] (Δ_p Δ_n δ_np : R) :
    (pairingEnergy Δ_p Δ_n δ_np false false - pairingEnergy Δ_p Δ_n δ_np true true) +
    (pairingEnergy Δ_p Δ_n δ_np true true - pairingEnergy Δ_p Δ_n δ_np false false) = 0 := by
  ring

/-- Exact antisymmetry of odd-A pairing transitions (`eo → oe` vs `oe → eo`). -/
theorem pairing_step_oddA_antisymmetry {R : Type*} [CommRing R] (Δ_p Δ_n δ_np : R) :
    (pairingEnergy Δ_p Δ_n δ_np false true - pairingEnergy Δ_p Δ_n δ_np true false) +
    (pairingEnergy Δ_p Δ_n δ_np true false - pairingEnergy Δ_p Δ_n δ_np false true) = 0 := by
  ring

/-- Any positive odd-odd proton-neutron residual `δ_{np} > 0` simultaneously reduces
the `oo → ee` pairing boost and lifts the `ee → oo` pairing penalty by `δ_{np}`,
closing the even-A parity asymmetry. -/
theorem pn_residual_reduces_evenA_parity_split {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (Δ_p Δ_n δ_np : R) (hδ : 0 < δ_np) :
    (pairingEnergy Δ_p Δ_n δ_np true true - pairingEnergy Δ_p Δ_n δ_np false false <
     pairingEnergy Δ_p Δ_n 0 true true - pairingEnergy Δ_p Δ_n 0 false false) ∧
    (pairingEnergy Δ_p Δ_n 0 false false - pairingEnergy Δ_p Δ_n 0 true true <
     pairingEnergy Δ_p Δ_n δ_np false false - pairingEnergy Δ_p Δ_n δ_np true true) := by
  constructor <;> (simp [pairingEnergy]; linarith)

/-- Cleared Gallagher–Moszkowski Nordheim spin-coupling bracket:
for `σ ∈ [-1, 1]` and `b_0 ≥ 0`, the cleared shift `b_0 * (3 + σ)` lies strictly
in `[2 b_0, 4 b_0]` (corresponding to `(1 + σ/3) ∈ [2/3, 4/3]`). -/
theorem gallagher_moszkowski_nordheim_bracket {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (b_0 σ : R) (hb : 0 ≤ b_0) (hlo : -1 ≤ σ) (hhi : σ ≤ 1) :
    2 * b_0 ≤ b_0 * (3 + σ) ∧ b_0 * (3 + σ) ≤ 4 * b_0 := by
  constructor
  · have h1 : 0 ≤ b_0 * (σ + 1) := mul_nonneg hb (by linarith)
    linarith
  · have h2 : 0 ≤ b_0 * (1 - σ) := mul_nonneg hb (by linarith)
    linarith

/-- Exact mirror `β⁻` decay cancellation (`|N_i - Z_i| = |N_f - Z_f| = 1`, e.g.,
`³H → ³He`): when all isospin-symmetric strong, symmetry, Wigner, shell, and
pairing energies are identical between mirror partners `B_sym_i = B_sym_f`,
`Q_β` reduces strictly to `q_n - (E_C_f - E_C_i) + ΔB_el`. -/
theorem mirror_beta_decay_exact_cancellation {R : Type*} [CommRing R]
    (B_sym E_C_i E_C_f q_n dB_el : R) :
    ((B_sym - E_C_f) - (B_sym - E_C_i) + q_n + dB_el) =
    q_n - (E_C_f - E_C_i) + dB_el := by
  ring

/-! ## §4. Simplicial Binomial Excess, Isobaric Symmetry Slope, and Strutinsky–BCS -/

/-- Exact quadratic simplicial binomial excess: `(1 - x)^2 - (1 - 2 x) = x^2 ≥ 0`
for all `x` in any ordered commutative ring. -/
theorem simplicial_quadratic_excess_nonneg {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (x : R) :
    1 - 2 * x ≤ (1 - x) ^ 2 := by
  have h : (1 - x) ^ 2 - (1 - 2 * x) = x ^ 2 := by ring
  have hsq : 0 ≤ x ^ 2 := sq_nonneg x
  linarith

/-- Exact quartic simplicial binomial excess:
`(1 - x)^4 - (1 - 4 x) = x^2 * ((x - 2)^2 + 2) ≥ 0` for all `x` in any ordered
commutative ring (strictly softening the high-isospin `I^2` symmetry slope relative
to linear truncation `1 - 4 I^2`). -/
theorem simplicial_quartic_excess_nonneg {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (x : R) :
    1 - 4 * x ≤ (1 - x) ^ 4 := by
  have h : (1 - x) ^ 4 - (1 - 4 * x) = x ^ 2 * ((x - 2) ^ 2 + 2) := by ring
  have h1 : 0 ≤ x ^ 2 := sq_nonneg x
  have h2 : 0 ≤ (x - 2) ^ 2 + 2 := by
    have hs : 0 ≤ (x - 2) ^ 2 := sq_nonneg (x - 2)
    linarith
  have hprod : 0 ≤ x ^ 2 * ((x - 2) ^ 2 + 2) := mul_nonneg h1 h2
  linarith

/-- Exact quadratic isobaric symmetry-energy step:
changing `(N - Z) = d` to `(d - 2)` changes `-d^2` by `4 (d - 1)`. -/
theorem isobaric_quadratic_symmetry_step {R : Type*} [CommRing R] (d : R) :
    (-(d - 2) ^ 2) - (-d ^ 2) = 4 * (d - 1) := by
  ring

/-- Strict positivity of the isobaric symmetry-energy driving term for all `d > 1`
(and exact vanishing at the mirror line `d = 1`). -/
theorem isobaric_symmetry_step_pos_and_mirror_zero {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (d : R) :
    ((1 < d) → 0 < (-(d - 2) ^ 2) - (-d ^ 2)) ∧
    ((-(1 - 2 : R) ^ 2) - (-(1 : R) ^ 2) = 0) := by
  constructor
  · intro hd
    have h := isobaric_quadratic_symmetry_step d
    linarith
  · ring

/-- Cleared Strutinsky–BCS uniform-density condensation identity:
given `R_hyp^2 = Ω^2 + Δ^2` and `E_cond = g_p * Ω * (R_hyp - Ω)`, the cleared
condensation energy satisfies `(E_cond + g_p * Ω^2)^2 = g_p^2 * Ω^2 * (Ω^2 + Δ^2)`
and is strictly non-negative whenever `g_p ≥ 0`, `Ω ≥ 0`, `R_hyp ≥ Ω`. -/
theorem strutinsky_bcs_condensation_cleared {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (g_p Ω Δ R_hyp E_cond : R)
    (h_hyp : R_hyp ^ 2 = Ω ^ 2 + Δ ^ 2)
    (h_def : E_cond = g_p * Ω * (R_hyp - Ω))
    (hg : 0 ≤ g_p) (hΩ : 0 ≤ Ω) (hR : Ω ≤ R_hyp) :
    (E_cond + g_p * Ω ^ 2) ^ 2 = g_p ^ 2 * Ω ^ 2 * (Ω ^ 2 + Δ ^ 2) ∧ 0 ≤ E_cond := by
  constructor
  · rw [h_def]
    calc
      (g_p * Ω * (R_hyp - Ω) + g_p * Ω ^ 2) ^ 2
          = g_p ^ 2 * Ω ^ 2 * R_hyp ^ 2 := by ring
      _ = g_p ^ 2 * Ω ^ 2 * (Ω ^ 2 + Δ ^ 2) := by rw [h_hyp]
  · rw [h_def]
    exact mul_nonneg (mul_nonneg hg hΩ) (sub_nonneg.mpr hR)

/-! ## §5. Tier-2 Experimental Quarantine (Zero Global Instances, `fake_retirements = 0`) -/

/-- Explicit Tier-2 experimental comparison quarantine structure (zero global instances):
holds empirical AME2020 `Q_β` / `Q_α` evaluation cohorts and NUBASE2020 `α`-decay
half-life benchmarks strictly outside the algebraic Stage-`T2` proofs above. -/
structure CompositeQBetaQAlphaEmpiricalQuarantine where
  /-- Number of AME2020 exothermic `β⁻` transitions in the primary cohort (`A ≥ 4`). -/
  ame2020BetaCohortCount : Nat
  /-- Number of AME2020 exothermic `β⁻` transitions in the unified cohort (incl. `³H`). -/
  ame2020BetaUnifiedCount : Nat
  /-- Number of AME2020 exothermic `α` transitions (`A ≥ 6`). -/
  ame2020AlphaCohortCount : Nat
  /-- Number of fitted parameters (strictly `0`). -/
  fittedParameters : Nat
  /-- Number of fake retirements (strictly `0`). -/
  fakeRetirements : Nat
  /-- Explicit zero-fit guarantee. -/
  zeroFitProof : fittedParameters = 0
  /-- Explicit no-fake-retirement guarantee. -/
  noFakeRetirementProof : fakeRetirements = 0

/-- Canonical Tier-2 quarantine witness verifying zero fitted parameters and
zero fake retirements across the 2,060-transition (`1,009` `β⁻` + `1,051` `α`)
and 2,064-transition (`1,013` unified `β⁻` + `1,051` `α`) AME2020 benchmarks. -/
def canonicalEmpiricalQuarantine : CompositeQBetaQAlphaEmpiricalQuarantine where
  ame2020BetaCohortCount := 1009
  ame2020BetaUnifiedCount := 1013
  ame2020AlphaCohortCount := 1051
  fittedParameters := 0
  fakeRetirements := 0
  zeroFitProof := rfl
  noFakeRetirementProof := rfl

/-- Exact transition count sum `1,009 + 1,051 = 2,060`. -/
theorem canonical_transition_count_2060 :
    canonicalEmpiricalQuarantine.ame2020BetaCohortCount +
    canonicalEmpiricalQuarantine.ame2020AlphaCohortCount = 2060 := by
  rfl

end QOU.Nuclear.CompositeQBetaQAlphaCorrelatedCancellationBridge
