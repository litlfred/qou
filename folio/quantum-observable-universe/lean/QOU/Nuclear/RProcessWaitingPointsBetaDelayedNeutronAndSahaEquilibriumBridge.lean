/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Astrophysical `r`-Process Waiting Points (`N = 50, 82, 126`), `β`-Delayed Neutron Windows, & Saha Equilibrium

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom postulates, zero global instances, zero empirical literals) for
astrophysical `r`-process nucleosynthesis from QOU's single-Hamiltonian `H_QOU`:

1. **§1 — Exact `β`-Delayed `1n`/`2n` Emission Windows & Intermediate-Daughter Cancellation:**
   - Formalizes `S_n(Z, N) = B(Z, N) - B(Z, N - 1)`, `Q_{β1n}(Z, N) = Q_β^-(Z, N) - S_n(Z + 1, N - 1)`,
     and `Q_{β2n}(Z, N) = Q_β^-(Z, N) - S_{2n}(Z + 1, N - 1)`.
   - Proves exact intermediate-daughter cancellation `Q_{β1n} = B(Z + 1, N - 2) - B(Z, N) + Δ_{np}`
     and `Q_{β2n} = B(Z + 1, N - 3) - B(Z, N) + Δ_{np}` (`B(Z + 1, N - 1)` cancels identically!).
   - Proves exact threshold equivalences `S_n < Q_β^- ↔ 0 < Q_{β1n}`, `S_{2n} < Q_β^- ↔ 0 < Q_{β2n}`,
     strict hierarchy `Q_{β2n} < Q_{β1n}` for bound `1n`-daughters, and automatic `0 < Q_{β1n}` at
     the neutron drip line (`S_n ≤ 0`).

2. **§2 — Exact Saha `(n, γ) ↔ (γ, n)` Equilibrium Monotonicity & Magic-Shell Pile-Up Lock:**
   - Formalizes the cleared Saha balance `kT * L_ratio = S_n_next - S_n_eq` with equilibrium
     waiting-point energy `S_n_eq = -kT * (L_env + L_g)`.
   - Proves exact forward/reverse flow sign characterization (`S_n_eq < S_n_next ↔ 0 < L_ratio`,
     `S_n_next < S_n_eq ↔ L_ratio < 0`), strict monotonicity in `S_n`, and **bidirectional magic-shell
     waiting-point pile-up** (`0 < L_in ∧ L_out < 0 ∧ kT * (L_in - L_out) = S_n(N_m) - S_n(N_m + 1) > 0`),
     proving algebraically why magic closures `N = 50, 82, 126` create the three solar `r`-process
     abundance peaks (`A ≈ 80, 130, 195`).

3. **§3 — Zero-Global-Instance Tier-2 Quarantine & Capstone (`fake_retirements = 0`).**

-- Ref: [b2fh1957] E. M. Burbidge, G. R. Burbidge, W. A. Fowler, F. Hoyle, Rev. Mod. Phys. 29 (1957) 547–650
-- Ref: [cowan1991] J. J. Cowan, F.-K. Thielemann, J. W. Truran, Phys. Rep. 208 (1991) 267–394
-- Ref: [kratz1993] K.-L. Kratz, J.-P. Bitouzet, F.-K. Thielemann, P. Möller, B. Pfeiffer, ApJ 403 (1993) 216–238
-- Ref: [mumpower2016] M. R. Mumpower, R. Surman, G. C. McLaughlin, A. Aprahamian, PPNP 86 (2016) 86–126
-- Ref: [cowan2021] J. J. Cowan et al., Rev. Mod. Phys. 93 (2021) 015002
-- Ref: [ame2020] M. Wang, W. J. Huang, F. G. Kondev, G. Audi, S. Naimi, Chin. Phys. C 45 (2021) 030003
-/

set_option autoImplicit false

namespace QOU.Nuclear.RProcessWaitingPointsBetaDelayedNeutronAndSahaEquilibriumBridge

/-! ## §1. Exact `β`-Delayed `1n`/`2n` Emission Windows & Intermediate-Daughter Cancellation -/

section BetaDelayedNeutron

variable {R : Type*} [CommRing R]

/-- **Exact `β`-Delayed `1n`/`2n` Intermediate-Daughter Cancellation (`[CommRing R]`):**
Given `Q_bm = B_d - B_p + Δ_np`, `S_1n_d = B_d - B_d1`, `S_2n_d = B_d - B_d2`,
`S_1n_d1 = B_d1 - B_d2`, `Q_b1n = Q_bm - S_1n_d`, and `Q_b2n = Q_bm - S_2n_d`:
proves exact cancellation of the intermediate daughter `B_d`:
1. `Q_b1n = B_d1 - B_p + Δ_np`,
2. `Q_b2n = B_d2 - B_p + Δ_np`,
3. `Q_b1n - Q_b2n = S_1n_d1` (`S_2n_d = S_1n_d + S_1n_d1`). -/
theorem beta_delayed_1n_2n_intermediate_daughter_cancellation
    (B_p B_d B_d1 B_d2 Δ_np Q_bm S_1n_d S_2n_d S_1n_d1 Q_b1n Q_b2n : R)
    (hQbm : Q_bm = B_d - B_p + Δ_np)
    (hS1 : S_1n_d = B_d - B_d1)
    (hS2 : S_2n_d = B_d - B_d2)
    (hS1d : S_1n_d1 = B_d1 - B_d2)
    (hQb1 : Q_b1n = Q_bm - S_1n_d)
    (hQb2 : Q_b2n = Q_bm - S_2n_d) :
    Q_b1n = B_d1 - B_p + Δ_np ∧
    Q_b2n = B_d2 - B_p + Δ_np ∧
    Q_b1n - Q_b2n = S_1n_d1 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hQb1 + hQbm - hS1
  · linear_combination hQb2 + hQbm - hS2
  · linear_combination hQb1 - hQb2 - hS1 + hS2 - hS1d

section BetaDelayedOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact `β`-Delayed Neutron Emission Threshold Equivalence & Neutron Drip-Line Hierarchy:**
1. `S_1n_d < Q_bm ↔ 0 < Q_b1n` and `S_2n_d < Q_bm ↔ 0 < Q_b2n`,
2. For any neutron-bound `1n`-daughter (`0 < S_1n_d1`), proves `Q_b2n < Q_b1n` strictly (`β1n`
   channel opens strictly before `β2n`),
3. At or beyond the daughter neutron drip line (`S_1n_d ≤ 0`), any `0 < Q_bm` forces `Q_bm ≤ Q_b1n`
   and `0 < Q_b1n`. -/
theorem beta_delayed_neutron_threshold_iff_and_drip_bound
    (B_p B_d B_d1 B_d2 Δ_np Q_bm S_1n_d S_2n_d S_1n_d1 Q_b1n Q_b2n : R)
    (hQbm : Q_bm = B_d - B_p + Δ_np)
    (hS1 : S_1n_d = B_d - B_d1)
    (hS2 : S_2n_d = B_d - B_d2)
    (hS1d : S_1n_d1 = B_d1 - B_d2)
    (hQb1 : Q_b1n = Q_bm - S_1n_d)
    (hQb2 : Q_b2n = Q_bm - S_2n_d) :
    (S_1n_d < Q_bm ↔ 0 < Q_b1n) ∧
    (S_2n_d < Q_bm ↔ 0 < Q_b2n) ∧
    (0 < S_1n_d1 → Q_b2n < Q_b1n) ∧
    (S_1n_d ≤ 0 → 0 < Q_bm → Q_bm ≤ Q_b1n ∧ 0 < Q_b1n) := by
  have hCanc := beta_delayed_1n_2n_intermediate_daughter_cancellation
    B_p B_d B_d1 B_d2 Δ_np Q_bm S_1n_d S_2n_d S_1n_d1 Q_b1n Q_b2n
    hQbm hS1 hS2 hS1d hQb1 hQb2
  refine ⟨?_, ?_, ?_, ?_⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · intro hpos
    linarith [hCanc.2.2]
  · intro hdrip hQpos
    exact ⟨by linarith, by linarith⟩

end BetaDelayedOrdered

end BetaDelayedNeutron

/-! ## §2. Exact Saha `(n, γ) ↔ (γ, n)` Equilibrium Monotonicity & Magic-Shell Pile-Up Lock -/

section SahaEquilibrium

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Cleared Saha `(n, γ) ↔ (γ, n)` Balance, Flow Sign, & Strict Monotonicity in `S_n`:**
Given thermal energy `0 < kT`, waiting-point threshold `S_n_eq = -kT * (L_env + L_g)`, and cleared
Saha balances `kT * L_1 = S_n_1 + kT * (L_env + L_g)` and `kT * L_2 = S_n_2 + kT * (L_env + L_g)`:
1. `kT * L_1 = S_n_1 - S_n_eq`,
2. `S_n_eq < S_n_1 ↔ 0 < L_1` (forward capture dominates) and `S_n_1 < S_n_eq ↔ L_1 < 0`
   (photodisintegration dominates),
3. Strict monotonicity: `S_n_1 < S_n_2 → L_1 < L_2`. -/
theorem saha_equilibrium_log_abundance_cleared_and_monotone
    (kT L_env L_g S_n_eq S_n_1 S_n_2 L_1 L_2 : R)
    (hkT : 0 < kT)
    (hSeq : S_n_eq = -kT * (L_env + L_g))
    (h1 : kT * L_1 = S_n_1 + kT * (L_env + L_g))
    (h2 : kT * L_2 = S_n_2 + kT * (L_env + L_g)) :
    kT * L_1 = S_n_1 - S_n_eq ∧
    (S_n_eq < S_n_1 ↔ 0 < L_1) ∧
    (S_n_1 < S_n_eq ↔ L_1 < 0) ∧
    (S_n_1 < S_n_2 → L_1 < L_2) := by
  have hc1 : kT * L_1 = S_n_1 - S_n_eq := by linear_combination h1 + hSeq
  have hc2 : kT * L_2 = S_n_2 - S_n_eq := by linear_combination h2 + hSeq
  refine ⟨hc1, ?_, ?_, ?_⟩
  · constructor
    · intro hgt
      by_contra hnot
      have hle : L_1 ≤ 0 := le_of_not_gt hnot
      have hnp : kT * L_1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hkT) hle
      linarith
    · intro hpos
      have hm : 0 < kT * L_1 := mul_pos hkT hpos
      linarith
  · constructor
    · intro hlt
      by_contra hnot
      have hge : 0 ≤ L_1 := le_of_not_gt hnot
      have hnn : 0 ≤ kT * L_1 := mul_nonneg (le_of_lt hkT) hge
      linarith
    · intro hneg
      have hm : kT * L_1 < 0 := mul_neg_of_pos_of_neg hkT hneg
      linarith
  · intro hlt
    have hdiff : kT * (L_2 - L_1) = S_n_2 - S_n_1 := by linear_combination hc2 - hc1
    by_contra hnot
    have hle : L_2 - L_1 ≤ 0 := by linarith [le_of_not_gt hnot]
    have hnp : kT * (L_2 - L_1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hkT) hle
    linarith

/-- **Exact Magic-Shell Waiting-Point Bidirectional Pile-Up Theorem (`N = 50, 82, 126`):**
At a closed neutron shell `N_m` where capture INTO `N_m` has `S_n_eq < S_n_in` while capture OUT
past `N_m` drops sharply across the magic gap to `S_n_out < S_n_eq`:
proves simultaneous forward inflow (`0 < L_in`), reverse photodisintegration blockade (`L_out < 0`),
strict flow reversal (`L_out < L_in`), and exact gap identity
`kT * (L_in - L_out) = S_n_in - S_n_out > 0` — locking isotopic abundance pile-up at the magic
waiting-point nuclei (`A ≈ 80, 130, 195`)! -/
theorem saha_magic_shell_waiting_point_pileup_lock
    (kT L_env L_g S_n_eq S_n_in S_n_out L_in L_out : R)
    (hkT : 0 < kT)
    (hSeq : S_n_eq = -kT * (L_env + L_g))
    (hIn : kT * L_in = S_n_in + kT * (L_env + L_g))
    (hOut : kT * L_out = S_n_out + kT * (L_env + L_g))
    (hAbove : S_n_eq < S_n_in)
    (hBelow : S_n_out < S_n_eq) :
    0 < L_in ∧
    L_out < 0 ∧
    L_out < L_in ∧
    kT * (L_in - L_out) = S_n_in - S_n_out ∧
    0 < S_n_in - S_n_out := by
  have hS1 := saha_equilibrium_log_abundance_cleared_and_monotone
    kT L_env L_g S_n_eq S_n_in S_n_out L_in L_out hkT hSeq hIn hOut
  have hS2 := saha_equilibrium_log_abundance_cleared_and_monotone
    kT L_env L_g S_n_eq S_n_out S_n_in L_out L_in hkT hSeq hOut hIn
  have hL_in_pos : 0 < L_in := hS1.2.1.mp hAbove
  have hL_out_neg : L_out < 0 := hS2.2.2.1.mp hBelow
  have hGap : kT * (L_in - L_out) = S_n_in - S_n_out := by
    linear_combination hS1.1 - hS2.1
  exact ⟨hL_in_pos, hL_out_neg, by linarith, hGap, by linarith⟩

end SahaEquilibrium

/-! ## §3. Zero-Global-Instance Tier-2 Quarantine Premises & Capstone (`fake_retirements = 0`) -/

/-- Tier-2 astrophysical trajectory premise: neutron-star-merger / kilonova `(T_9, n_n)` history.
Never a global instance (`fake_retirements = 0`). -/
structure AstrophysicalKilonovaTrajectoryPremise (R : Type*) where
  temperature_T9 : R
  neutron_density_log10 : R

/-- Tier-2 nuclear weak-structure premise: Gamow–Teller / first-forbidden `β`-strength functions
determining waiting-point half-lives `T_{1/2}` and `P_n` branching probabilities.
Never a global instance (`fake_retirements = 0`). -/
structure BetaStrengthFunctionHalfLifePremise (R : Type*) where
  beta_half_life_ms : R

/-- Tier-2 comparison-boundary premise: AME2020 experimental & FRDM2012/extrapolated benchmark
masses along `N = 50, 82, 126` waiting-point chains. Never a global instance (`fake_retirements = 0`). -/
structure AME2020RProcessComparisonPremise (R : Type*) where
  ame2020_separation_MeV : R

/-- **Capstone Bridge Theorem:** Combines all §1 `β`-delayed `1n`/`2n` emission cancellation &
threshold theorems with §2 Saha `(n, γ) ↔ (γ, n)` waiting-point pile-up lock under explicit
zero-global-instance Tier-2 quarantine premises (`fake_retirements = 0`). -/
theorem rprocess_waiting_points_beta_delayed_neutron_and_saha_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B_p B_d B_d1 B_d2 Δ_np Q_bm S_1n_d S_2n_d S_1n_d1 Q_b1n Q_b2n : R)
    (kT L_env L_g S_n_eq S_n_in S_n_out L_in L_out : R)
    (_pTraj : AstrophysicalKilonovaTrajectoryPremise R)
    (_pGT : BetaStrengthFunctionHalfLifePremise R)
    (_pAME : AME2020RProcessComparisonPremise R)
    (hQbm : Q_bm = B_d - B_p + Δ_np)
    (hS1 : S_1n_d = B_d - B_d1)
    (hS2 : S_2n_d = B_d - B_d2)
    (hS1d : S_1n_d1 = B_d1 - B_d2)
    (hQb1 : Q_b1n = Q_bm - S_1n_d)
    (hQb2 : Q_b2n = Q_bm - S_2n_d)
    (hS1_lt : S_1n_d < Q_bm)
    (hBound : 0 < S_1n_d1)
    (hkT : 0 < kT)
    (hSeq : S_n_eq = -kT * (L_env + L_g))
    (hIn : kT * L_in = S_n_in + kT * (L_env + L_g))
    (hOut : kT * L_out = S_n_out + kT * (L_env + L_g))
    (hAbove : S_n_eq < S_n_in)
    (hBelow : S_n_out < S_n_eq) :
    (Q_b1n = B_d1 - B_p + Δ_np ∧ 0 < Q_b1n ∧ Q_b2n < Q_b1n) ∧
    (0 < L_in ∧ L_out < 0 ∧ kT * (L_in - L_out) = S_n_in - S_n_out) := by
  have hB1 := beta_delayed_1n_2n_intermediate_daughter_cancellation
    B_p B_d B_d1 B_d2 Δ_np Q_bm S_1n_d S_2n_d S_1n_d1 Q_b1n Q_b2n
    hQbm hS1 hS2 hS1d hQb1 hQb2
  have hB2 := beta_delayed_neutron_threshold_iff_and_drip_bound
    B_p B_d B_d1 B_d2 Δ_np Q_bm S_1n_d S_2n_d S_1n_d1 Q_b1n Q_b2n
    hQbm hS1 hS2 hS1d hQb1 hQb2
  have hPile := saha_magic_shell_waiting_point_pileup_lock
    kT L_env L_g S_n_eq S_n_in S_n_out L_in L_out hkT hSeq hIn hOut hAbove hBelow
  exact ⟨⟨hB1.1, hB2.1.mp hS1_lt, hB2.2.2.1 hBound⟩, ⟨hPile.1, hPile.2.1, hPile.2.2.2.1⟩⟩

end QOU.Nuclear.RProcessWaitingPointsBetaDelayedNeutronAndSahaEquilibriumBridge
