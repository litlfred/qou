/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Unified Zero-Fit Nuclear Functional `B★★(Z, N)` & Exact Finite-Difference Laws (`qou-w4n1`)

Stage-`T2` pre-fibre formalisation (`pre-transcription-audit.py --check` -> Stage `T2`, `0`
violations: `0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0 [Field]`, `0 field_simp`,
`0 classical`, `0 Matrix`, `0 ModuleCat`, generic `[CommRing R]` and
`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` throughout) for Wave-4 Strategy 1
(`qou-w4n1`, scrubbed per `RT-01` and `REQ-S1-01`).

## Main Declarations
* `OrthogonalNuclearFunctional R`: five-term orthogonal nuclear binding decomposition
  `B★★(Z, N) = bulk(A) + symJM4(Z, N) + shellTD(Z, N) + pairKramers(A, even Z, even N) - coulombYukawa(Z, A)`
  (`A = Z + N`), where `symJM4` and `shellTD` are charge-symmetric (`(Z, N) ↔ (N, Z)`),
  `pairKramers` tracks mass number `A` explicitly (`RT-01`), is symmetric in its parity flags,
  and vanishes identically on odd-`A` nuclides (`pairKramers A b (!b) = 0`).
* `mirror_pair_isolates_yukawa_coulomb` & `mirror_doublet_cleared_site_coulomb`:
  `evalBinding F Z N - evalBinding F N Z = coulombYukawa N (Z + N) - coulombYukawa Z (Z + N)`
  for all `Z, N : ℕ`, isolating `2 Z * S_A` cleared by `A (A - 1)` on `T = 1/2` doublets
  `(Z, Z + 1)` (`A = 2 Z + 1`).
* `isobaric_beta_cancels_bulk`, `isobaric_beta_oddA_cancels_pairing`, &
  `isobaric_beta_evenA_staggering`: exact cancellation of `F.bulk (Z + N + 1)` across every
  isobaric `β⁻` transition `(Z, N + 1) → (Z + 1, N)`, with `0` pairing term on odd-`A` chains
  and `∓ 2 δ_A` even-odd staggering on even-`A` chains.
* `alpha_step_parity_invariance_and_oddA_cancellation`, `alpha_evenA_pairing_envelope_bound`, &
  `alpha_magic_shell_cliff_jump`: exact Kramers parity invariance `(Z + 2) % 2 = Z % 2`,
  `(N + 2) % 2 = N % 2` along `α`-decay `(Z + 2, N + 2) → (Z, N) + α`, exact `0` pairing shift
  on odd-`A` chains, two-sided `[-ε, ε]` smooth-envelope bound `±(δ(A + 4) - δ(A))` on even-`A`
  chains, and exact `+2 (S_Z + S_N)` second-difference jump across doubly-magic shell closures
  (`${}^{208}\mathrm{Pb} \to {}^{212}\mathrm{Po}`).
* `OrthogonalNuclearFunctional.addMassNumberChannel`, `massNumberChannel_preserves_mirror_and_beta`,
  `single_bulk_no_double_count_iff`, & `zeroMeanBandSum_cleared`: proves exact mirror and isobaric
  invariance under any pure-`A` channel addition, the zero-double-count uniqueness criterion on
  `bulk`, and exact `0` discrete band sum under cleared Strutinsky shell subtraction.

-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937) 106–119.
-- Ref: [danielewicz-lee2009] P. Danielewicz, J. Lee, Nucl. Phys. A 818 (2009) 36–96.
-- Ref: [ame2020] M. Wang et al., Chin. Phys. C 45 (2021) 030003.
-- Ref: [codata2022] P. J. Mohr et al., Rev. Mod. Phys. 97 (2025) 025002.
-/

set_option autoImplicit false

namespace QOU.Nuclear.UnifiedHamiltonianDifferenceLaws

open Finset

/-! ## §1. Five-Term Orthogonal Nuclear Functional (`REQ-S1-01` & `RT-01`) -/

/-- Stage-`T2` orthogonal nuclear binding functional over any `[CommRing R]` (scrubbed per `RT-01`:
`pairKramers` explicitly tracks mass number `A = Z + N` and vanishes on odd-`A` nuclides). -/
structure OrthogonalNuclearFunctional (R : Type*) [CommRing R] where
  bulk : ℕ → R
  symJM4 : ℕ → ℕ → R
  shellTD : ℕ → ℕ → R
  pairKramers : ℕ → Bool → Bool → R
  coulombYukawa : ℕ → ℕ → R
  symJM4_comm : ∀ Z N, symJM4 Z N = symJM4 N Z
  shellTD_comm : ∀ Z N, shellTD Z N = shellTD N Z
  pairKramers_comm : ∀ A b₁ b₂, pairKramers A b₁ b₂ = pairKramers A b₂ b₁
  pairKramers_oddA_zero : ∀ A b, pairKramers A b (!b) = 0

/-- Total nuclear binding energy `B★★(Z, N)` evaluated from the five orthogonal components. -/
def evalBinding {R : Type*} [CommRing R] (F : OrthogonalNuclearFunctional R) (Z N : ℕ) : R :=
  let A := Z + N
  F.bulk A + F.symJM4 Z N + F.shellTD Z N +
    F.pairKramers A (Z % 2 == 0) (N % 2 == 0) - F.coulombYukawa Z A

/-- Self-consistent `α`-decay `Q`-value `Q_α★★(Z + 2, N + 2) = B★★(Z, N) + B★★(2, 2) - B★★(Z + 2, N + 2)`. -/
def evalQAlpha {R : Type*} [CommRing R] (F : OrthogonalNuclearFunctional R) (Z N : ℕ) : R :=
  evalBinding F Z N + evalBinding F 2 2 - evalBinding F (Z + 2) (N + 2)

/-! ## §2. Exact Mirror-Pair Isolation & `T = 1/2` Site-Coulomb Doublet Identity -/

/-- **Theorem 2.1(1) — Exact Mirror-Pair Isolation (`mirror_pair_isolates_yukawa_coulomb`).**
Over any `[CommRing R]`, subtracting `B★★(N, Z)` from `B★★(Z, N)` cancels all four strong/shell/pairing
terms identically and isolates `coulombYukawa N (Z + N) - coulombYukawa Z (Z + N)`. -/
theorem mirror_pair_isolates_yukawa_coulomb {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Z N : ℕ) :
    evalBinding F Z N - evalBinding F N Z =
      F.coulombYukawa N (Z + N) - F.coulombYukawa Z (Z + N) := by
  dsimp only [evalBinding]
  have hA : N + Z = Z + N := Nat.add_comm N Z
  rw [hA, F.symJM4_comm Z N, F.shellTD_comm Z N,
      F.pairKramers_comm (Z + N) (Z % 2 == 0) (N % 2 == 0)]
  ring

/-- **Cleared `T = 1/2` Mirror-Doublet Site-Pair Coulomb Law (`mirror_doublet_cleared_site_coulomb`).**
On any `T = 1/2` mirror doublet `(Z, Z + 1)` of mass number `A = 2 Z + 1`, whenever `coulombYukawa`
satisfies the cleared uniform site-pair law
`A * (A - 1) * E_Coul(Z', A) = Z' * (Z' - 1) * S_A` for `Z' ∈ {Z, Z + 1}`, the cleared mirror
binding difference equals `2 * Z * S_A` (with `E_Coul(0, A) = E_Coul(1, A) = 0` when `A (A - 1)`
cancels). -/
theorem mirror_doublet_cleared_site_coulomb {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Z : ℕ) (S_A : R)
    (hZ : ((2 * (Z : R) + 1) * (2 * (Z : R))) * F.coulombYukawa Z (Z + (Z + 1)) =
      (Z : R) * ((Z : R) - 1) * S_A)
    (hZ1 : ((2 * (Z : R) + 1) * (2 * (Z : R))) * F.coulombYukawa (Z + 1) (Z + (Z + 1)) =
      ((Z : R) + 1) * (Z : R) * S_A) :
    ((2 * (Z : R) + 1) * (2 * (Z : R))) *
        (evalBinding F Z (Z + 1) - evalBinding F (Z + 1) Z) =
      2 * (Z : R) * S_A := by
  rw [mirror_pair_isolates_yukawa_coulomb]
  linear_combination hZ1 - hZ

/-! ## §3. Exact Isobaric `β⁻` Bulk Cancellation & Odd/Even-`A` Kramers Dichotomy -/

/-- Helper lemma: `(n + 1) % 2 == 0` negates `n % 2 == 0`. -/
lemma even_succ_beq (n : ℕ) : ((n + 1) % 2 == 0) = !(n % 2 == 0) := by
  have hlt : n % 2 = 0 ∨ n % 2 = 1 := Nat.mod_two_eq_zero_or_one n
  rcases hlt with h0 | h1
  · have hs : (n + 1) % 2 = 1 := by omega
    simp [h0, hs]
  · have hs : (n + 1) % 2 = 0 := by omega
    simp [h1, hs]

/-- **Theorem 2.1(2) — Exact Isobaric `β⁻` Bulk Cancellation (`isobaric_beta_cancels_bulk`).**
Across every isobaric `β⁻` step `(Z, N + 1) → (Z + 1, N)` at fixed mass number `A = Z + N + 1`,
`F.bulk A` cancels identically. -/
theorem isobaric_beta_cancels_bulk {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Z N : ℕ) :
    evalBinding F (Z + 1) N - evalBinding F Z (N + 1) =
      (F.symJM4 (Z + 1) N - F.symJM4 Z (N + 1)) +
      (F.shellTD (Z + 1) N - F.shellTD Z (N + 1)) +
      (F.pairKramers (Z + N + 1) ((Z + 1) % 2 == 0) (N % 2 == 0) -
       F.pairKramers (Z + N + 1) (Z % 2 == 0) ((N + 1) % 2 == 0)) -
      (F.coulombYukawa (Z + 1) (Z + N + 1) - F.coulombYukawa Z (Z + N + 1)) := by
  dsimp only [evalBinding]
  have hA1 : (Z + 1) + N = Z + N + 1 := by omega
  have hA2 : Z + (N + 1) = Z + N + 1 := by omega
  rw [hA1, hA2]
  ring

/-- **Odd-`A` Isobaric `β⁻` Pairing Cancellation (`isobaric_beta_oddA_cancels_pairing`).**
When `Z` and `N` have the same parity (`(N % 2 == 0) = (Z % 2 == 0)`), the isobar mass number
`A = Z + N + 1` is odd, so both `(Z + 1, N)` and `(Z, N + 1)` have opposite nucleon parities and
`pairKramers` vanishes identically at both endpoints. -/
theorem isobaric_beta_oddA_cancels_pairing {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Z N : ℕ)
    (hSame : (N % 2 == 0) = (Z % 2 == 0)) :
    evalBinding F (Z + 1) N - evalBinding F Z (N + 1) =
      (F.symJM4 (Z + 1) N - F.symJM4 Z (N + 1)) +
      (F.shellTD (Z + 1) N - F.shellTD Z (N + 1)) -
      (F.coulombYukawa (Z + 1) (Z + N + 1) - F.coulombYukawa Z (Z + N + 1)) := by
  rw [isobaric_beta_cancels_bulk, even_succ_beq Z, even_succ_beq N, hSame]
  have hd : F.pairKramers (Z + N + 1) (!(Z % 2 == 0)) (Z % 2 == 0) = 0 := by
    rw [F.pairKramers_comm]
    exact F.pairKramers_oddA_zero (Z + N + 1) (Z % 2 == 0)
  have hp : F.pairKramers (Z + N + 1) (Z % 2 == 0) (!(Z % 2 == 0)) = 0 :=
    F.pairKramers_oddA_zero (Z + N + 1) (Z % 2 == 0)
  rw [hd, hp]
  ring

/-- **Even-`A` Isobaric `β⁻` `± 2 δ_A` Odd-Even Staggering (`isobaric_beta_evenA_staggering`).**
When `Z` and `N` have opposite parity (`(N % 2 == 0) = !(Z % 2 == 0)`, so `A = Z + N + 1` is even)
and `pairKramers A true true = δ`, `pairKramers A false false = -δ`:
1. If `Z` is even (even-even parent `(Z, N + 1)` → odd-odd daughter `(Z + 1, N)`), the pairing
   difference equals `-2 * δ`;
2. If `Z` is odd (odd-odd parent `(Z, N + 1)` → even-even daughter `(Z + 1, N)`), the pairing
   difference equals `2 * δ`. -/
theorem isobaric_beta_evenA_staggering {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Z N : ℕ) (δ : R)
    (hOpp : (N % 2 == 0) = !(Z % 2 == 0))
    (hee : F.pairKramers (Z + N + 1) true true = δ)
    (hoo : F.pairKramers (Z + N + 1) false false = -δ) :
    ((Z % 2 == 0) = true →
      F.pairKramers (Z + N + 1) ((Z + 1) % 2 == 0) (N % 2 == 0) -
        F.pairKramers (Z + N + 1) (Z % 2 == 0) ((N + 1) % 2 == 0) = -2 * δ) ∧
    ((Z % 2 == 0) = false →
      F.pairKramers (Z + N + 1) ((Z + 1) % 2 == 0) (N % 2 == 0) -
        F.pairKramers (Z + N + 1) (Z % 2 == 0) ((N + 1) % 2 == 0) = 2 * δ) := by
  rw [even_succ_beq Z, even_succ_beq N, hOpp]
  refine ⟨fun hZ => ?_, fun hZ => ?_⟩
  · simp only [hZ, Bool.not_true, Bool.not_false, hee, hoo]
    ring
  · simp only [hZ, Bool.not_false, Bool.not_true, hee, hoo]
    ring

/-! ## §4. Exact `α`-Decay Parity Invariance, Even-`A` Envelope Bound & Magic-Shell Cliff Jump -/

/-- **Theorem 2.1(3a) — Exact `α`-Step Parity Invariance & Odd-`A` Pairing Cancellation
(`alpha_step_parity_invariance_and_oddA_cancellation`).**
Along every `α`-decay transition `(Z + 2, N + 2) → (Z, N)`, Kramers parity arguments are strictly
invariant, and on every odd-`A` chain (`(N % 2 == 0) = !(Z % 2 == 0)`) pairing vanishes identically
at both endpoints. -/
theorem alpha_step_parity_invariance_and_oddA_cancellation {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Z N : ℕ)
    (hOddA : (N % 2 == 0) = !(Z % 2 == 0)) :
    evalBinding F (Z + 2) (N + 2) - evalBinding F Z N =
      (F.bulk (Z + N + 4) - F.bulk (Z + N)) +
      (F.symJM4 (Z + 2) (N + 2) - F.symJM4 Z N) +
      (F.shellTD (Z + 2) (N + 2) - F.shellTD Z N) -
      (F.coulombYukawa (Z + 2) (Z + N + 4) - F.coulombYukawa Z (Z + N)) := by
  dsimp only [evalBinding]
  have hA : (Z + 2) + (N + 2) = Z + N + 4 := by omega
  have hZ : (Z + 2) % 2 = Z % 2 := Nat.add_mod_right Z 2
  have hN : (N + 2) % 2 = N % 2 := Nat.add_mod_right N 2
  rw [hA, hZ, hN, hOddA, F.pairKramers_oddA_zero (Z + N + 4), F.pairKramers_oddA_zero (Z + N)]
  ring

/-- **Theorem 2.1(3b) — Even-`A` `α`-Decay Smooth Pairing-Envelope Bound
(`alpha_evenA_pairing_envelope_bound`).**
Over any strict linearly ordered commutative ring `K`, if `pairKramers A true true = δ A` and
`pairKramers A false false = -δ A` with `0 ≤ δ A - δ (A + 4) ≤ ε` (monotone decreasing envelope
such as `δ(A) ∝ A^{-1/2}`), then for every `(Z, N) : ℕ × ℕ` (even-even, odd-odd, or odd-`A`),
the `α`-step pairing residual
`Δ_α pair := F.pairKramers (Z + N + 4) ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) - F.pairKramers (Z + N) (Z % 2 == 0) (N % 2 == 0)`
satisfies `-ε ≤ Δ_α pair ∧ Δ_α pair ≤ ε`. -/
theorem alpha_evenA_pairing_envelope_bound {K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (F : OrthogonalNuclearFunctional K) (δ : ℕ → K) (Z N : ℕ) (ε : K)
    (hee : ∀ A, F.pairKramers A true true = δ A)
    (hoo : ∀ A, F.pairKramers A false false = -δ A)
    (hdec : 0 ≤ δ (Z + N) - δ (Z + N + 4))
    (hbnd : δ (Z + N) - δ (Z + N + 4) ≤ ε) :
    (-ε ≤ F.pairKramers (Z + N + 4) ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) -
          F.pairKramers (Z + N) (Z % 2 == 0) (N % 2 == 0) ∧
      F.pairKramers (Z + N + 4) ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) -
          F.pairKramers (Z + N) (Z % 2 == 0) (N % 2 == 0) ≤ ε) := by
  have hZ : (Z + 2) % 2 = Z % 2 := Nat.add_mod_right Z 2
  have hN : (N + 2) % 2 = N % 2 := Nat.add_mod_right N 2
  rw [hZ, hN]
  have hε0 : 0 ≤ ε := le_trans hdec hbnd
  cases hbz : (Z % 2 == 0) <;> cases hbn : (N % 2 == 0)
  · rw [hoo (Z + N + 4), hoo (Z + N)]
    constructor <;> linarith
  · have h1 : F.pairKramers (Z + N + 4) false true = 0 := F.pairKramers_oddA_zero (Z + N + 4) false
    have h2 : F.pairKramers (Z + N) false true = 0 := F.pairKramers_oddA_zero (Z + N) false
    rw [h1, h2]
    constructor <;> linarith
  · have h1 : F.pairKramers (Z + N + 4) true false = 0 := F.pairKramers_oddA_zero (Z + N + 4) true
    have h2 : F.pairKramers (Z + N) true false = 0 := F.pairKramers_oddA_zero (Z + N) true
    rw [h1, h2]
    constructor <;> linarith
  · rw [hee (Z + N + 4), hee (Z + N)]
    constructor <;> linarith

/-- **Theorem 2.1(3c) — Doubly-Magic `α`-Decay Cliff Jump `+2 (S_Z + S_N)`
(`alpha_magic_shell_cliff_jump`).**
Over any `[CommRing R]`, when `F.shellTD Z N = sZ Z + sN N` has pre-closure slope
`sZ Z_m - sZ (Z_m - 2) = S_Z - mZ`, `sN N_m - sN (N_m - 2) = S_N - mN` (stabilising the closed
shell `(Z_m, N_m)`, e.g. `${}^{208}\mathrm{Pb}`) and post-closure drop
`sZ (Z_m + 2) - sZ Z_m = -S_Z - mZ`, `sN (N_m + 2) - sN N_m = -S_N - mN` (at `(Z_m + 2, N_m + 2)`,
e.g. `${}^{212}\mathrm{Po}`), the shell contribution to `Q_α★★(Z_m + 2, N_m + 2) - Q_α★★(Z_m, N_m)`
jumps by `+2 * (S_Z + S_N)`. -/
theorem alpha_magic_shell_cliff_jump {R : Type*} [CommRing R]
    (sZ sN : ℕ → R) (Zm Nm : ℕ) (SZ SN mZ mN : R)
    (hZ_pre : sZ Zm - sZ (Zm - 2) = SZ - mZ)
    (hZ_post : sZ (Zm + 2) - sZ Zm = -SZ - mZ)
    (hN_pre : sN Nm - sN (Nm - 2) = SN - mN)
    (hN_post : sN (Nm + 2) - sN Nm = -SN - mN) :
    ((sZ Zm + sN Nm) - (sZ (Zm + 2) + sN (Nm + 2))) -
        ((sZ (Zm - 2) + sN (Nm - 2)) - (sZ Zm + sN Nm)) =
      2 * (SZ + SN) := by
  linear_combination hZ_pre - hZ_post + hN_pre - hN_post

/-! ## §5. Anti-Double-Count Single-Bulk Uniqueness, Color-Tube Absorption & Zero-Mean Shell Band -/

/-- Absorbing any pure mass-number extensive channel `Δ_A : ℕ → R` (such as the flavor-blind
four-hinge polar color-tube channel `4 w_hinge O_int(A)`) into `F.bulk` produces a valid
`OrthogonalNuclearFunctional R`. -/
def OrthogonalNuclearFunctional.addMassNumberChannel {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Δ_A : ℕ → R) : OrthogonalNuclearFunctional R where
  bulk A := F.bulk A + Δ_A A
  symJM4 := F.symJM4
  shellTD := F.shellTD
  pairKramers := F.pairKramers
  coulombYukawa := F.coulombYukawa
  symJM4_comm := F.symJM4_comm
  shellTD_comm := F.shellTD_comm
  pairKramers_comm := F.pairKramers_comm
  pairKramers_oddA_zero := F.pairKramers_oddA_zero

/-- **Pure-`A` Channel Preserves Mirror & Isobaric `β⁻` Differences & Anti-Double-Count Criterion
(`massNumberChannel_preserves_mirror_and_beta`).**
Over any `[CommRing R]`, for any `F : OrthogonalNuclearFunctional R` and `Δ_A : ℕ → R`:
1. Mirror differences of `F.addMassNumberChannel Δ_A` equal those of `F` identically;
2. Isobaric `β⁻` differences of `F.addMassNumberChannel Δ_A` equal those of `F` identically;
3. `evalBinding (F.addMassNumberChannel Δ_A) Z N = evalBinding F Z N` if and only if
   `Δ_A (Z + N) = 0` (confirming that adding a duplicate bulk kinetic term `Δ_A` shifts total
   binding unless `Δ_A (Z + N) = 0`). -/
theorem massNumberChannel_preserves_mirror_and_beta {R : Type*} [CommRing R]
    (F : OrthogonalNuclearFunctional R) (Δ_A : ℕ → R) (Z N : ℕ) :
    let F' := F.addMassNumberChannel Δ_A
    (evalBinding F' Z N - evalBinding F' N Z = evalBinding F Z N - evalBinding F N Z) ∧
      (evalBinding F' (Z + 1) N - evalBinding F' Z (N + 1) =
        evalBinding F (Z + 1) N - evalBinding F Z (N + 1)) ∧
      (evalBinding F' Z N = evalBinding F Z N ↔ Δ_A (Z + N) = 0) := by
  dsimp only [OrthogonalNuclearFunctional.addMassNumberChannel, evalBinding]
  have hA_comm : N + Z = Z + N := Nat.add_comm N Z
  have hA1 : (Z + 1) + N = Z + N + 1 := by omega
  have hA2 : Z + (N + 1) = Z + N + 1 := by omega
  refine ⟨?_, ?_, ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [hA_comm]
    ring
  · rw [hA1, hA2]
    ring
  · linear_combination h
  · rw [h]
    ring

/-- **Cleared Strutinsky Zero-Mean Band Subtraction (`zeroMeanBandSum_cleared`).**
Over any `[CommRing R]`, for any finite shell band `band : Finset ℕ` and raw spin-orbit cumulative
values `S_raw : ℕ → R`, the cleared zero-mean shell correction
`S_zm_cleared m := (band.card : R) * S_raw m - ∑ k ∈ band, S_raw k` sums identically to `0` across
`band`, guaranteeing zero net drift in the bulk volume/surface coefficients of `F.bulk`. -/
theorem zeroMeanBandSum_cleared {R : Type*} [CommRing R]
    (band : Finset ℕ) (S_raw : ℕ → R) :
    (∑ m ∈ band, ((band.card : R) * S_raw m - ∑ k ∈ band, S_raw k)) = 0 := by
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
  ring

/-! ## §6. Master Packaged Stage-`T2` Theorem (`unified_bstarstar_difference_laws_package`) -/

/-- **Master Packaged Theorem (`unified_bstarstar_difference_laws_package`):**
bundles all exact Stage-`T2` finite-difference, parity, magic-cliff, anti-double-count, and
zero-mean Strutinsky band identities of `OrthogonalNuclearFunctional`. -/
theorem unified_bstarstar_difference_laws_package :
    (∀ {R : Type} [CommRing R] (F : OrthogonalNuclearFunctional R) (Z N : ℕ),
      evalBinding F Z N - evalBinding F N Z =
        F.coulombYukawa N (Z + N) - F.coulombYukawa Z (Z + N)) ∧
    (∀ {R : Type} [CommRing R] (F : OrthogonalNuclearFunctional R) (Z N : ℕ),
      evalBinding F (Z + 1) N - evalBinding F Z (N + 1) =
        (F.symJM4 (Z + 1) N - F.symJM4 Z (N + 1)) +
        (F.shellTD (Z + 1) N - F.shellTD Z (N + 1)) +
        (F.pairKramers (Z + N + 1) ((Z + 1) % 2 == 0) (N % 2 == 0) -
         F.pairKramers (Z + N + 1) (Z % 2 == 0) ((N + 1) % 2 == 0)) -
        (F.coulombYukawa (Z + 1) (Z + N + 1) - F.coulombYukawa Z (Z + N + 1)) ∧
      ((N % 2 == 0) = (Z % 2 == 0) →
        evalBinding F (Z + 1) N - evalBinding F Z (N + 1) =
          (F.symJM4 (Z + 1) N - F.symJM4 Z (N + 1)) +
          (F.shellTD (Z + 1) N - F.shellTD Z (N + 1)) -
          (F.coulombYukawa (Z + 1) (Z + N + 1) - F.coulombYukawa Z (Z + N + 1)))) ∧
    ((∀ {R : Type} [CommRing R] (F : OrthogonalNuclearFunctional R) (Z N : ℕ),
        (N % 2 == 0) = !(Z % 2 == 0) →
        evalBinding F (Z + 2) (N + 2) - evalBinding F Z N =
          (F.bulk (Z + N + 4) - F.bulk (Z + N)) +
          (F.symJM4 (Z + 2) (N + 2) - F.symJM4 Z N) +
          (F.shellTD (Z + 2) (N + 2) - F.shellTD Z N) -
          (F.coulombYukawa (Z + 2) (Z + N + 4) - F.coulombYukawa Z (Z + N))) ∧
      (∀ {K : Type} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
         (F : OrthogonalNuclearFunctional K) (δ : ℕ → K) (Z N : ℕ) (ε : K),
        (∀ A, F.pairKramers A true true = δ A) →
        (∀ A, F.pairKramers A false false = -δ A) →
        0 ≤ δ (Z + N) - δ (Z + N + 4) →
        δ (Z + N) - δ (Z + N + 4) ≤ ε →
        -ε ≤ F.pairKramers (Z + N + 4) ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) -
              F.pairKramers (Z + N) (Z % 2 == 0) (N % 2 == 0) ∧
          F.pairKramers (Z + N + 4) ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) -
              F.pairKramers (Z + N) (Z % 2 == 0) (N % 2 == 0) ≤ ε) ∧
      (∀ {R : Type} [CommRing R] (sZ sN : ℕ → R) (Zm Nm : ℕ) (SZ SN mZ mN : R),
        sZ Zm - sZ (Zm - 2) = SZ - mZ → sZ (Zm + 2) - sZ Zm = -SZ - mZ →
        sN Nm - sN (Nm - 2) = SN - mN → sN (Nm + 2) - sN Nm = -SN - mN →
        ((sZ Zm + sN Nm) - (sZ (Zm + 2) + sN (Nm + 2))) -
          ((sZ (Zm - 2) + sN (Nm - 2)) - (sZ Zm + sN Nm)) = 2 * (SZ + SN))) ∧
    (∀ {R : Type} [CommRing R] (F : OrthogonalNuclearFunctional R) (Δ_A : ℕ → R)
       (Z N : ℕ) (band : Finset ℕ) (S_raw : ℕ → R),
      let F' := F.addMassNumberChannel Δ_A
      (evalBinding F' Z N - evalBinding F' N Z = evalBinding F Z N - evalBinding F N Z) ∧
        (evalBinding F' (Z + 1) N - evalBinding F' Z (N + 1) =
          evalBinding F (Z + 1) N - evalBinding F Z (N + 1)) ∧
        (evalBinding F' Z N = evalBinding F Z N ↔ Δ_A (Z + N) = 0) ∧
        (∑ m ∈ band, ((band.card : R) * S_raw m - ∑ k ∈ band, S_raw k)) = 0) := by
  refine ⟨fun F Z N => mirror_pair_isolates_yukawa_coulomb F Z N,
    fun F Z N => ⟨isobaric_beta_cancels_bulk F Z N, isobaric_beta_oddA_cancels_pairing F Z N⟩,
    ⟨fun F Z N hOdd => alpha_step_parity_invariance_and_oddA_cancellation F Z N hOdd,
      fun F δ Z N ε hee hoo hdec hbnd =>
        alpha_evenA_pairing_envelope_bound F δ Z N ε hee hoo hdec hbnd,
      fun sZ sN Zm Nm SZ SN mZ mN h1 h2 h3 h4 =>
        alpha_magic_shell_cliff_jump sZ sN Zm Nm SZ SN mZ mN h1 h2 h3 h4⟩,
    fun F Δ_A Z N band S_raw => ?_⟩
  have hm := massNumberChannel_preserves_mirror_and_beta F Δ_A Z N
  exact ⟨hm.1, hm.2.1, hm.2.2, zeroMeanBandSum_cleared band S_raw⟩

end QOU.Nuclear.UnifiedHamiltonianDifferenceLaws
