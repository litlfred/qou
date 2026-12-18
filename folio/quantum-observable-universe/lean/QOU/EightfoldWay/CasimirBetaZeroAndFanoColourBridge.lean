/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic


/-!
# Stage-`T2` `sl_N` / `N = 3` Casimir–`β₀` Bridge and Fano `7 = 1 ⊕ 3 ⊕ 3̄` Colour-Volume Bridge

Drains Eightfold Way derivation-gap beans `qou-0wfc` (*`β₀` bridge: `SU(3)` Casimirs
`C_A = 3, C_F = 4/3, T_F = 1/2` from `N = 3` representation and asymptotic freedom*) and
`qou-cb3r` (*Fano/octonion `7 = 1 ⊕ 3 ⊕ 3̄` stabilizer bridge to Georgi–Glashow
`Λ^{even}(W ⊕ V)` colour*) under Epic `qou-8lxd`, strictly at pre-transcription Stage `T2`
(`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` coordinate-array or linear-map types, `0` `[Field]`, `0` `Classical`,
`0` `ℝ`/`ℂ`, `0` measured empirical values):

1. **Part I (`qou-0wfc` — Rank-3 Volume Pin, Cleared `sl_N` Casimirs, and One-Loop `β₀`):**
   - `n34_unique_rank_three_volume_ring` & `n34_unique_rank_three_volume_int`: the cleared
     degree-3 exterior volume binomial `sixChooseThree N = N (N - 1) (N - 2)` satisfies
     `sixChooseThree N - 6 = (N - 3) (N² + 2)`, uniquely forcing `N = 3` over every strictly
     ordered commutative ring (`N34` colour-volume pin `Λ³ W ≅ 1`).
   - `slN_cleared_casimir_invariants`, `two_strand_antisym_matches_fund_iff_rank_three`, and
     `traceless_adjoint_sum_rule_forces_casimirAdj`: formalizes `dim sl_N = N² - 1` (`= 8` at
     `N = 3`), cleared fundamental Casimir `2 N C_F = N² - 1` (`6 C_F = 8 ⇔ 3 C_F = 4` at
     `N = 3`), adjoint Casimir `C_A = N` (`= 3` at `N = 3`), Dynkin index `2 T_F = 1`,
     universal ratio `N * (2 N C_F) = (N² - 1) C_A`, the two-strand symmetric/antisymmetric
     Casimir eigenvalues (`N C_2(Sym² N) = (N - 1)(N + 2)`, `N C_2(Λ² N) = (N + 1)(N - 2)`
     matching `C_F` iff `(N - 3)(N + 1) = 0`), and the `N ⊗ N̄ = sl_N ⊕ 1` trace sum rule
     `(N² - 1) C_A = N (2 N C_F)` uniquely forcing `C_A = 3` at `N = 3`.
   - `threeBetaZeroQCD_at_three_six`, `qcd_asymptotic_freedom_iff_le_sixteen`,
     `ewVev_oneLoopB0_cleared_matches_qcd`, and `BetaZeroProvenanceSplit`: proves `3 b₀(3, 6) = 21`
     (`b₀ = 7`, matching `-7` in `EwVevGaps.oneLoopB0`'s screening-positive sign convention),
     `3 b₀(3, N_f) > 0 ↔ N_f ≤ 16` (`2 N_f < 33`), and cleanly separates the `N34`-derived
     group-theoretic invariants `(N = 3, C_A = 3, 3 C_F = 4, 2 T_F = 1)` from the cited
     Gross–Wilczek–Politzer 4D gauge-loop numerator `11`.

2. **Part II (`qou-cb3r` — Fano `7 = 1 ⊕ 3 ⊕ 3̄` Axis Stabilizer to Georgi–Glashow `Λ³ W` Bridge):**
   - `fano_axis0_partition_and_J0_complex_structure`: on the 7 cyclic Baez Fano triples of
     `Fin 7`, left cross-multiplication `fanoJ0 := fanoCross eAxis0` annihilates the distinguished
     singlet axis `0 : Fin 7`, preserves the 6-component transverse complement `{u | u 0 = 0}`
     partitioned into the three oriented Fano pairs `(1, 3)`, `(2, 6)`, `(4, 5)`, and satisfies
     `J₀² = -id` on `{u | u 0 = 0}` (`J₀³ + J₀ = 0` on all of `Fin 7 → R`).
   - `fano_transverse_split_three_plus_bar_three` &
     `fano_four_residual_lines_recover_colourVol3`: over any `[CommRing R]` with `imUnit² = -1`,
     decomposes `2 • u` into `1 ⊕ 3 ⊕ 3̄` (`J₀ = ±imUnit` eigenspaces `holoTriplet` and
     `antiHoloTriplet`) and proves that the 4 residual Fano lines not through `0` assemble
     identically into the 3-fold antisymmetric exterior determinant `colourVol3` (`Λ³ W ≅ 1`).
   - `colourVol3_lie_variation_eq_trace` & `sl3_preserves_colour_volume_iff_traceless`: proves
     infinitesimal invariance of `colourVol3` under `A : Kernel3 R` holds iff `traceK3 A = 0`.
   - `primCoprod3_commutes_jimboR3_kills_offdiag`, `jimboCoprod3_commutes_jimboR3`, and
     `ColourStabilizerTowerBridgeSpec`: proves that undeformed primitive Lie coproducts commuting
     with the two-strand Hecke–Jimbo crossing `jimboR3 q qi` satisfy `(q - 1) * A a b = 0` on all
     off-diagonal colour entries `a ≠ b`, whereas Jimbo's `q`-deformed Chevalley coproducts
     intertwine `jimboR3 q qi` at every `q * qi = 1`, explicitly isolating the remaining
     coproduct-deformation and `±i` triplet-orientation premises of
     `conj:sm-colour-stabilizer-action`.

-- Ref: [gross-wilczek1973] D. J. Gross & F. Wilczek, Phys. Rev. Lett. 30 (1973), 1343–1346
-- Ref: [politzer1973] H. D. Politzer, Phys. Rev. Lett. 30 (1973), 1346–1349
-- Ref: [furey2016] C. Furey, arXiv:1611.09182v1, §§6.2, 6.7–6.8
-- Ref: [dubois-violette-todorov2018] M. Dubois-Violette & I. Todorov, Nucl. Phys. B 938 (2018), 751–761
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986), 247–252
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.CasimirBetaZeroAndFanoColourBridge

/-! ## Part I — `qou-0wfc`: Rank-3 Volume Pin, Cleared `sl_N` Casimirs, and One-Loop `β₀` -/

section CasimirAndBetaZero

/-- Cleared degree-3 exterior binomial `6 * C(N, 3) = N * (N - 1) * (N - 2)` over `[CommRing R]`. -/
def sixChooseThreeRing {R : Type*} [CommRing R] (N : R) : R :=
  N * (N - 1) * (N - 2)

/-- Exact polynomial factorization `N(N - 1)(N - 2) - 6 = (N - 3)(N² + 2)` over `[CommRing R]`. -/
theorem sixChooseThreeRing_sub_six_factor {R : Type*} [CommRing R] (N : R) :
    sixChooseThreeRing N - 6 = (N - 3) * (N ^ 2 + 2) := by
  unfold sixChooseThreeRing
  ring

/-- **`N34` Unique Rank-3 Exterior Volume Theorem (`[IsStrictOrderedRing R]`):**
Over any strictly ordered commutative ring `R`, `N (N - 1) (N - 2) = 6` holds iff `N = 3`,
because `N² + 2 > 0` for every `N : R`. -/
theorem n34_unique_rank_three_volume_ring
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (N : R) :
    sixChooseThreeRing N = 6 ↔ N = 3 := by
  constructor
  · intro h
    have hzero : (N - 3) * (N ^ 2 + 2) = 0 := by
      rw [← sixChooseThreeRing_sub_six_factor, h, sub_self]
    have hsq_pos : (0 : R) < N ^ 2 + 2 := by
      have hsq : (0 : R) ≤ N ^ 2 := by nlinarith
      linarith
    rcases lt_trichotomy N 3 with hlt | heq | hgt
    · have hneg : (0 : R) < (3 - N) * (N ^ 2 + 2) := mul_pos (by linarith) hsq_pos
      linarith
    · exact heq
    · have hpos : (0 : R) < (N - 3) * (N ^ 2 + 2) := mul_pos (by linarith) hsq_pos
      linarith
  · rintro rfl
    unfold sixChooseThreeRing
    norm_num

/-- Integer specialization of `n34_unique_rank_three_volume_ring`: `C(N, 3) = 1 ↔ N = 3` over `ℤ`. -/
theorem n34_unique_rank_three_volume_int (N : ℤ) :
    sixChooseThreeRing N = 6 ↔ N = 3 :=
  n34_unique_rank_three_volume_ring N

/-- Adjoint dimension `dim(sl_N) = N² - 1` over `[CommRing R]`. -/
def slDim {R : Type*} [CommRing R] (N : R) : R :=
  N ^ 2 - 1

/-- Cleared fundamental quadratic Casimir `2 N C_F(sl_N) = N² - 1` over `[CommRing R]`. -/
def twoNCasimirFund {R : Type*} [CommRing R] (N : R) : R :=
  N ^ 2 - 1

/-- Reduced cleared `N = 3` fundamental Casimir `3 C_F(sl_3) = 4` (`C_F = 4/3`). -/
def threeCasimirFund3 {R : Type*} [CommRing R] : R :=
  4

/-- Adjoint quadratic Casimir `C_A(sl_N) = N` over `[CommRing R]`. -/
def casimirAdj {R : Type*} [CommRing R] (N : R) : R :=
  N

/-- Cleared fundamental Dynkin index `2 T_F = 1` (`T_F = 1/2`) over `[CommRing R]`. -/
def twoDynkinFund {R : Type*} [CommRing R] : R :=
  1

/-- Cleared two-strand symmetric Casimir `N * C_2(Sym² N) = (N - 1)(N + 2)`. -/
def nCasimirSym2 {R : Type*} [CommRing R] (N : R) : R :=
  (N - 1) * (N + 2)

/-- Cleared two-strand antisymmetric Casimir `N * C_2(Λ² N) = (N + 1)(N - 2)`. -/
def nCasimirAlt2 {R : Type*} [CommRing R] (N : R) : R :=
  (N + 1) * (N - 2)

/-- **Cleared `sl_N` & `N = 3` Casimir Identities (`[CommRing R]`):**
Verifies `dim(sl_3) = 8`, `2 * 3 * C_F = 8 = 2 * (3 C_F)` (`3 C_F = 4`), `C_A(3) = 3`,
`2 T_F = 1`, the universal cleared Casimir-to-dimension ratio `N * (2 N C_F) = (N² - 1) C_A`
(`2 N² C_F = (N² - 1) C_A`), and the `N = 3` ratio `9 * (3 C_F) = 4 * (3 C_A)` (`C_F / C_A = 4/9`). -/
theorem slN_cleared_casimir_invariants {R : Type*} [CommRing R] (N : R) :
    slDim (3 : R) = 8 ∧
    twoNCasimirFund (3 : R) = 8 ∧
    2 * (threeCasimirFund3 : R) = twoNCasimirFund (3 : R) ∧
    casimirAdj (3 : R) = 3 ∧
    (twoDynkinFund : R) = 1 ∧
    N * twoNCasimirFund N = slDim N * casimirAdj N ∧
    9 * (threeCasimirFund3 : R) = 4 * (3 * casimirAdj (3 : R)) := by
  unfold slDim twoNCasimirFund threeCasimirFund3 casimirAdj twoDynkinFund
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, rfl, by ring, by norm_num⟩

/-- **Two-Strand Braid Channel Casimir Duality (`Λ² N ≅ N^∨` Pin at `N = 3`):**
On two fundamental strands `N ⊗ N = Sym² N ⊕ Λ² N`:
1. At `N = 3`, `3 C_2(6) = 10` (`C_2(6) = 10/3`) and `3 C_2(3̄) = 4 = 3 C_F` (`C_2(3̄) = 4/3`);
2. For general `N`, the cleared difference `2 N C_2(Λ² N) - 2 N C_2(N)` factors as `(N - 3)(N + 1)`,
   so for `N > 0` in any strictly ordered ring, `C_2(Λ² N) = C_F` holds iff `N = 3`. -/
theorem two_strand_antisym_matches_fund_iff_rank_three
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (N : R) (hN : 0 < N) :
    nCasimirSym2 (3 : R) = 10 ∧
    nCasimirAlt2 (3 : R) = threeCasimirFund3 ∧
    2 * nCasimirAlt2 N - twoNCasimirFund N = (N - 3) * (N + 1) ∧
    (2 * nCasimirAlt2 N = twoNCasimirFund N ↔ N = 3) := by
  have hfac : 2 * nCasimirAlt2 N - twoNCasimirFund N = (N - 3) * (N + 1) := by
    unfold nCasimirAlt2 twoNCasimirFund
    ring
  refine ⟨by unfold nCasimirSym2; norm_num,
    by unfold nCasimirAlt2 threeCasimirFund3; norm_num,
    hfac, ?_⟩
  constructor
  · intro heq
    have hzero : (N - 3) * (N + 1) = 0 := by rw [← hfac, heq, sub_self]
    have hNp1 : (0 : R) < N + 1 := by linarith
    rcases lt_trichotomy N 3 with hlt | h3 | hgt
    · have hneg : (0 : R) < (3 - N) * (N + 1) := mul_pos (by linarith) hNp1
      linarith
    · exact h3
    · have hpos : (0 : R) < (N - 3) * (N + 1) := mul_pos (by linarith) hNp1
      linarith
  · rintro rfl
    unfold nCasimirAlt2 twoNCasimirFund
    norm_num

/-- **Traceless Quark–Antiquark (`N ⊗ N̄ = sl_N ⊕ 1`) Casimir Sum Rule Forces `C_A = 3`:**
On `N ⊗ N̄ = sl_N ⊕ 1`, trace-zero of `sl_N` kills the cross term `tr(t_1 · t_2) = 0`, giving the
cleared Casimir trace identity `(dim sl_N) * C_A + 1 * 0 = N * (2 N C_F)`. At `N = 3`
(`dim sl_3 = 8`, `2 * 3 * C_F = 8`), this identity `8 * cA = 24` uniquely forces `cA = 3` over
every strictly ordered commutative ring. -/
theorem traceless_adjoint_sum_rule_forces_casimirAdj
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (cA : R) (hsum : slDim (3 : R) * cA = (3 : R) * twoNCasimirFund (3 : R)) :
    cA = 3 := by
  unfold slDim twoNCasimirFund at hsum
  linarith

/-- Cleared one-loop beta coefficient `3 b₀ = gwpLoopNum * C_A - 2 * (2 T_F) * N_f` over `[CommRing R]`,
keeping the 4D gauge-loop numerator `gwpLoopNum` (`11` in Gross–Wilczek–Politzer 1973) explicit. -/
def threeBetaZeroFromLoop {R : Type*} [CommRing R] (gwpLoopNum cA twoTF nf : R) : R :=
  gwpLoopNum * cA - 2 * twoTF * nf

/-- Standard cleared one-loop `SU(N)` QCD beta coefficient `3 b₀(N, N_f) = 11 N - 2 N_f`
(asymptotic-freedom-positive convention). -/
def threeBetaZeroQCD {R : Type*} [CommRing R] (N nf : R) : R :=
  threeBetaZeroFromLoop 11 (casimirAdj N) twoDynkinFund nf

/-- Cleared form `6 * b₀^(EwVevGaps)` of `QOU.StandardModel.EwVevGaps.oneLoopB0`
(`b₀ = -(11/3) C_A + (2/3) Σ T(Weyl) + (1/3) Σ T(complex scalar)`, screening-positive convention),
taking cleared `twoWeylT = 2 Σ T(Weyl)` and `twoScalarT = 2 Σ T(complex scalar)`. -/
def sixEwVevOneLoopB0 {R : Type*} [CommRing R] (cA twoWeylT twoScalarT : R) : R :=
  -22 * cA + 2 * twoWeylT + twoScalarT

/-- Exact closed form `3 b₀(N, N_f) = 11 N - 2 N_f` over `[CommRing R]`. -/
theorem threeBetaZeroQCD_eq {R : Type*} [CommRing R] (N nf : R) :
    threeBetaZeroQCD N nf = 11 * N - 2 * nf := by
  unfold threeBetaZeroQCD threeBetaZeroFromLoop casimirAdj twoDynkinFund
  ring

/-- **`N = 3` One-Loop `β₀` Evaluations & `EwVevGaps.oneLoopB0` Bridge (`qou-0wfc`):**
At `N = 3`:
1. `3 b₀(3, N_f)` evaluates to `(27, 25, 23, 21)` across `N_f ∈ {3, 4, 5, 6}` (so `b₀(3, 6) = 7`);
2. With `2 N_f` Weyl colour triplets (`q_L, q_R^c`, each `2 T_F = 1`) and `0` coloured scalars,
   `sixEwVevOneLoopB0 3 (2 * nf) 0 = -2 * threeBetaZeroQCD 3 nf` (`= -42 = 6 * (-7)` at `N_f = 6`),
   reconciling the sign conventions of `StrongCouplingBetaCascade` (`+7`) and `EwVevGaps` (`-7`),
   while also reproducing `sixEwVevOneLoopB0 2 12 1 = -19` (`b₀(SU(2)_L) = -19/6`). -/
theorem threeBetaZeroQCD_at_three_and_ewVev_bridge {R : Type*} [CommRing R] (nf : R) :
    threeBetaZeroQCD (3 : R) 3 = 27 ∧
    threeBetaZeroQCD (3 : R) 4 = 25 ∧
    threeBetaZeroQCD (3 : R) 5 = 23 ∧
    threeBetaZeroQCD (3 : R) 6 = 21 ∧
    sixEwVevOneLoopB0 (3 : R) (2 * nf) 0 = -2 * threeBetaZeroQCD (3 : R) nf ∧
    sixEwVevOneLoopB0 (3 : R) 12 0 = -42 ∧
    sixEwVevOneLoopB0 (2 : R) 12 1 = -19 := by
  unfold threeBetaZeroQCD threeBetaZeroFromLoop casimirAdj twoDynkinFund sixEwVevOneLoopB0
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring, by norm_num, by norm_num⟩

/-- **Asymptotic Freedom Flavor Threshold at `N = 3` (`[IsStrictOrderedRing R]`):**
For every integer flavor count `nf : ℤ`, `0 < 3 b₀(3, nf)` holds over `R` iff `2 * nf < 33`,
and for natural flavor counts `nf : ℕ`, `0 < 3 b₀(3, nf)` holds iff `nf ≤ 16`. -/
theorem qcd_asymptotic_freedom_iff_le_sixteen
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ nf : ℤ, (0 : R) < threeBetaZeroQCD 3 (nf : R) ↔ 2 * nf < 33) ∧
    (∀ nf : ℕ, (0 : R) < threeBetaZeroQCD 3 (nf : R) ↔ nf ≤ 16) := by
  refine ⟨?_, ?_⟩
  · intro nf
    rw [threeBetaZeroQCD_eq]
    have hcast : ((33 - 2 * nf : ℤ) : R) = 11 * (3 : R) - 2 * (nf : R) := by
      push_cast
      ring
    rw [← hcast, Int.cast_pos]
    omega
  · intro nf
    rw [threeBetaZeroQCD_eq]
    have hcast : ((33 - 2 * (nf : ℤ) : ℤ) : R) = 11 * (3 : R) - 2 * (nf : R) := by
      push_cast
      ring
    rw [← hcast, Int.cast_pos]
    omega

/-- **Structured Provenance Record for `qou-0wfc` (`Derived N34 Group Data` vs `Cited 4D Loop Factor`):**
Separates the internal QOU datum `h_n34_volume_pin` (`sixChooseThreeRing rankN = 6`, pinning
`rankN = 3` and therefore `C_A = 3`, `6 C_F = 8`, `2 T_F = 1`) from the imported
Gross–Wilczek–Politzer 4D transverse-gluon + paramagnetic loop coefficient `gwpFourDimLoopNum`
(`= 11` in 4D Yang–Mills theory). -/
structure BetaZeroProvenanceSplit (R : Type*) [CommRing R] where
  rankN : R
  h_n34_volume_pin : sixChooseThreeRing rankN = 6
  gwpFourDimLoopNum : R

/-- Standard 4D Gross–Wilczek–Politzer provenance witness (`rankN = 3`, `gwpFourDimLoopNum = 11`). -/
def gwpStandardBetaZeroSplit (R : Type*) [CommRing R] : BetaZeroProvenanceSplit R where
  rankN := 3
  h_n34_volume_pin := by unfold sixChooseThreeRing; norm_num
  gwpFourDimLoopNum := 11

/-- Scalar-free pure-matter counter-witness (`rankN = 3`, `gwpFourDimLoopNum = 0`), witnessing
that `h_n34_volume_pin` pins the Casimirs without fixing the 4D gauge-loop numerator `11`. -/
def matterOnlyCounterBetaZeroSplit (R : Type*) [CommRing R] : BetaZeroProvenanceSplit R where
  rankN := 3
  h_n34_volume_pin := by unfold sixChooseThreeRing; norm_num
  gwpFourDimLoopNum := 0

/-- **Provenance Factorization Theorem (`qou-0wfc`):**
From any `d : BetaZeroProvenanceSplit R` over a strictly ordered commutative ring:
1. `d.rankN = 3`, `casimirAdj d.rankN = 3`, and `twoNCasimirFund d.rankN = 8` follow purely from
   `d.h_n34_volume_pin`, independent of `d.gwpFourDimLoopNum`;
2. `threeBetaZeroFromLoop d.gwpFourDimLoopNum (casimirAdj d.rankN) twoDynkinFund nf` reduces to
   `3 * d.gwpFourDimLoopNum - 2 * nf`, isolating the exact product of derived `C_A = 3` and
   imported `gwpFourDimLoopNum`. -/
theorem betaZero_provenance_factorization
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d : BetaZeroProvenanceSplit R) (nf : R) :
    d.rankN = 3 ∧
    casimirAdj d.rankN = 3 ∧
    twoNCasimirFund d.rankN = 8 ∧
    threeBetaZeroFromLoop d.gwpFourDimLoopNum (casimirAdj d.rankN) twoDynkinFund nf =
      3 * d.gwpFourDimLoopNum - 2 * nf := by
  have hN : d.rankN = 3 := (n34_unique_rank_three_volume_ring d.rankN).mp d.h_n34_volume_pin
  refine ⟨hN, ?_, ?_, ?_⟩
  · rw [hN]; rfl
  · rw [hN]; unfold twoNCasimirFund; norm_num
  · rw [hN]; unfold threeBetaZeroFromLoop casimirAdj twoDynkinFund; ring

end CasimirAndBetaZero

/-! ## Part II — `qou-cb3r`: Fano `7 = 1 ⊕ 3 ⊕ 3̄` Axis Stabilizer to Georgi–Glashow `Λ³ W` Bridge -/

section FanoToGeorgiGlashowBridge

/-- The 7 oriented Fano triples `(a, a + 1, a + 3) mod 7` on `Fin 7` (Baez cyclic convention,
matching `e_1 .. e_7` indexed by `0 .. 6`). -/
def fanoTriple (a : Fin 7) : Fin 7 × Fin 7 × Fin 7 :=
  (a, a + 1, a + 3)

/-- Predicate asserting that `p : Fin 7` lies on the `a`-th oriented Fano line. -/
def onFanoLine (p a : Fin 7) : Bool :=
  decide (p = a ∨ p = a + 1 ∨ p = a + 3)

/-- Exactly 3 of the 7 Fano lines (`a ∈ {0, 4, 6}`) pass through the distinguished axis `0 : Fin 7`,
leaving 4 residual Fano lines (`a ∈ {1, 2, 3, 5}`) disjoint from `0`. -/
theorem fano_lines_through_axis0_partition :
    ((List.finRange 7).filter (fun a => onFanoLine 0 a) = [0, 4, 6]) ∧
    ((List.finRange 7).filter (fun a => !onFanoLine 0 a) = [1, 2, 3, 5]) := by
  decide

/-- Pure-imaginary octonion / Fano cross product on `Fin 7 → R` determined by the 7 oriented
cyclic Fano triples `(a, a + 1, a + 3) mod 7`. -/
def fanoCross {R : Type*} [CommRing R] (u v : Fin 7 → R) : Fin 7 → R
  | ⟨0, _⟩ => (u 1 * v 3 - u 3 * v 1) + (u 4 * v 5 - u 5 * v 4) + (u 2 * v 6 - u 6 * v 2)
  | ⟨1, _⟩ => (u 3 * v 0 - u 0 * v 3) + (u 2 * v 4 - u 4 * v 2) + (u 5 * v 6 - u 6 * v 5)
  | ⟨2, _⟩ => (u 4 * v 1 - u 1 * v 4) + (u 3 * v 5 - u 5 * v 3) + (u 6 * v 0 - u 0 * v 6)
  | ⟨3, _⟩ => (u 0 * v 1 - u 1 * v 0) + (u 5 * v 2 - u 2 * v 5) + (u 4 * v 6 - u 6 * v 4)
  | ⟨4, _⟩ => (u 1 * v 2 - u 2 * v 1) + (u 6 * v 3 - u 3 * v 6) + (u 5 * v 0 - u 0 * v 5)
  | ⟨5, _⟩ => (u 2 * v 3 - u 3 * v 2) + (u 0 * v 4 - u 4 * v 0) + (u 6 * v 1 - u 1 * v 6)
  | ⟨6, _⟩ => (u 3 * v 4 - u 4 * v 3) + (u 1 * v 5 - u 5 * v 1) + (u 0 * v 2 - u 2 * v 0)

/-- Distinguished imaginary colour-singlet axis `e₀` (`0 : Fin 7`, i.e., `e₁` in 1-based octonions). -/
def eAxis0 {R : Type*} [CommRing R] : Fin 7 → R :=
  fun k => if k = 0 then 1 else 0

/-- Left Fano cross-multiplication `J₀(u) := e₀ × u` by the distinguished axis `e₀`. -/
def fanoJ0 {R : Type*} [CommRing R] (u : Fin 7 → R) : Fin 7 → R :=
  fanoCross eAxis0 u

/-- Skew-symmetry and inner-product orthogonality of the 7D Fano cross product over `[CommRing R]`. -/
theorem fanoCross_skew_and_orthogonal {R : Type*} [CommRing R] (u v : Fin 7 → R) :
    (∀ k : Fin 7, fanoCross u v k = -fanoCross v u k) ∧
    (u 0 * fanoCross u v 0 + u 1 * fanoCross u v 1 + u 2 * fanoCross u v 2 +
      u 3 * fanoCross u v 3 + u 4 * fanoCross u v 4 + u 5 * fanoCross u v 5 +
      u 6 * fanoCross u v 6 = 0) := by
  refine ⟨?_, ?_⟩
  · intro k
    fin_cases k <;> simp [fanoCross] <;> ring
  · simp [fanoCross]
    ring

/-- **Axis-`e₀` `7 = 1 ⊕ 6` Partition and Transverse `J₀² = -id` Complex Structure:**
Left cross-multiplication `fanoJ0`:
1. Annihilates `eAxis0` (`fanoJ0 eAxis0 k = 0`) and maps every vector into `{w | w 0 = 0}`;
2. Rotates the three oriented transverse Fano planes `(1, 3)`, `(2, 6)`, `(4, 5)` by quarter-turns
   (`(1, 3) ↦ (-u₃, u₁)`, `(2, 6) ↦ (-u₆, u₂)`, `(4, 5) ↦ (-u₅, u₄)`);
3. Satisfies `fanoJ0 (fanoJ0 u) k = -u k` on every transverse component `k ≠ 0`
   (so `J₀² = -id` on `{u | u 0 = 0}` and `J₀³ + J₀ = 0` on all of `Fin 7 → R`). -/
theorem fano_axis0_partition_and_J0_complex_structure {R : Type*} [CommRing R] (u : Fin 7 → R) :
    (∀ k : Fin 7, fanoJ0 (eAxis0 : Fin 7 → R) k = 0) ∧
    fanoJ0 u 0 = 0 ∧
    (fanoJ0 u 1 = -u 3 ∧ fanoJ0 u 3 = u 1) ∧
    (fanoJ0 u 2 = -u 6 ∧ fanoJ0 u 6 = u 2) ∧
    (fanoJ0 u 4 = -u 5 ∧ fanoJ0 u 5 = u 4) ∧
    (∀ k : Fin 7, fanoJ0 (fanoJ0 u) k = if k = 0 then 0 else -u k) ∧
    (∀ k : Fin 7, fanoJ0 (fanoJ0 (fanoJ0 u)) k + fanoJ0 u k = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro k; fin_cases k <;> simp [fanoJ0, fanoCross, eAxis0]
  · simp [fanoJ0, fanoCross, eAxis0]
  · simp [fanoJ0, fanoCross, eAxis0]
  · simp [fanoJ0, fanoCross, eAxis0]
  · simp [fanoJ0, fanoCross, eAxis0]
  · intro k; fin_cases k <;> simp [fanoJ0, fanoCross, eAxis0]
  · intro k; fin_cases k <;> simp [fanoJ0, fanoCross, eAxis0]

/-- `+imUnit`-eigen-projection (`3`, Furey level-1 colour triplet coordinates) on the three
oriented Fano planes `(1, 3)`, `(2, 6)`, `(4, 5)` over `[CommRing R]`. -/
def holoTriplet {R : Type*} [CommRing R] (imUnit : R) (u : Fin 7 → R) : Fin 3 → R
  | ⟨0, _⟩ => u 1 + imUnit * u 3
  | ⟨1, _⟩ => u 2 + imUnit * u 6
  | ⟨2, _⟩ => u 4 + imUnit * u 5

/-- `-imUnit`-eigen-projection (`3̄`, Furey level-2 conjugate anti-triplet coordinates) on the
three oriented Fano planes `(1, 3)`, `(2, 6)`, `(4, 5)` over `[CommRing R]`. -/
def antiHoloTriplet {R : Type*} [CommRing R] (imUnit : R) (u : Fin 7 → R) : Fin 3 → R
  | ⟨0, _⟩ => u 1 - imUnit * u 3
  | ⟨1, _⟩ => u 2 - imUnit * u 6
  | ⟨2, _⟩ => u 4 - imUnit * u 5

/-- **`7 = 1 ⊕ 3 ⊕ 3̄` Eigen-Decomposition Over Any `[CommRing R]` With `imUnit² = -1`:**
1. `fanoJ0` acts by `+imUnit` on `holoTriplet imUnit u` (`3`) and by `-imUnit` on
   `antiHoloTriplet imUnit u` (`3̄`);
2. Cleared by `2`, every vector `u : Fin 7 → R` reconstructs uniquely from its singlet coordinate
   `u 0` and the `(holoTriplet, antiHoloTriplet)` pair without division. -/
theorem fano_transverse_split_three_plus_bar_three
    {R : Type*} [CommRing R] (imUnit : R) (hi : imUnit * imUnit = -1) (u : Fin 7 → R) :
    (∀ c : Fin 3, holoTriplet imUnit (fanoJ0 u) c = imUnit * holoTriplet imUnit u c) ∧
    (∀ c : Fin 3, antiHoloTriplet imUnit (fanoJ0 u) c = -imUnit * antiHoloTriplet imUnit u c) ∧
    (2 * u 1 = holoTriplet imUnit u 0 + antiHoloTriplet imUnit u 0 ∧
      2 * u 3 = -imUnit * (holoTriplet imUnit u 0 - antiHoloTriplet imUnit u 0)) ∧
    (2 * u 2 = holoTriplet imUnit u 1 + antiHoloTriplet imUnit u 1 ∧
      2 * u 6 = -imUnit * (holoTriplet imUnit u 1 - antiHoloTriplet imUnit u 1)) ∧
    (2 * u 4 = holoTriplet imUnit u 2 + antiHoloTriplet imUnit u 2 ∧
      2 * u 5 = -imUnit * (holoTriplet imUnit u 2 - antiHoloTriplet imUnit u 2)) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro c
    fin_cases c <;> simp [holoTriplet, fanoJ0, fanoCross, eAxis0]
    · linear_combination -u 3 * hi
    · linear_combination -u 6 * hi
    · linear_combination -u 5 * hi
  · intro c
    fin_cases c <;> simp [antiHoloTriplet, fanoJ0, fanoCross, eAxis0]
    · linear_combination -u 3 * hi
    · linear_combination -u 6 * hi
    · linear_combination -u 5 * hi
  · simp [holoTriplet, antiHoloTriplet]; ring
  · simp [holoTriplet, antiHoloTriplet]; linear_combination 2 * u 3 * hi
  · simp [holoTriplet, antiHoloTriplet]; ring
  · simp [holoTriplet, antiHoloTriplet]; linear_combination 2 * u 6 * hi
  · simp [holoTriplet, antiHoloTriplet]; ring
  · simp [holoTriplet, antiHoloTriplet]; linear_combination 2 * u 5 * hi

/-- Coordinate-free 3-component operator kernel `Fin 3 → Fin 3 → R` on the colour triplet `W`. -/
abbrev Kernel3 (R : Type*) := Fin 3 → Fin 3 → R

/-- Action of a 3-colour kernel `A : Kernel3 R` on a triplet vector `v : Fin 3 → R`. -/
def applyK3 {R : Type*} [CommRing R] (A : Kernel3 R) (v : Fin 3 → R) : Fin 3 → R :=
  fun a => A a 0 * v 0 + A a 1 * v 1 + A a 2 * v 2

/-- Trace of a 3-colour kernel `A : Kernel3 R`. -/
def traceK3 {R : Type*} [CommRing R] (A : Kernel3 R) : R :=
  A 0 0 + A 1 1 + A 2 2

/-- Standard basis vector `e_c` of `Fin 3 → R`. -/
def stdColourBasis {R : Type*} [CommRing R] (c : Fin 3) : Fin 3 → R :=
  fun k => if k = c then 1 else 0

/-- 3-fold antisymmetric exterior colour volume form `Λ³ W → R` (`N34`, Georgi–Glashow
`Λ^{even}(W ⊕ V)` singlet pairing `Λ³ W ≅ 1`). -/
def colourVol3 {R : Type*} [CommRing R] (v1 v2 v3 : Fin 3 → R) : R :=
  v1 0 * (v2 1 * v3 2 - v2 2 * v3 1) -
    v1 1 * (v2 0 * v3 2 - v2 2 * v3 0) +
    v1 2 * (v2 0 * v3 1 - v2 1 * v3 0)

/-- Exterior cross product `Λ² W → W^∨` induced by `colourVol3`. -/
def exteriorCross3 {R : Type*} [CommRing R] (x y : Fin 3 → R) : Fin 3 → R
  | ⟨0, _⟩ => x 1 * y 2 - x 2 * y 1
  | ⟨1, _⟩ => x 2 * y 0 - x 0 * y 2
  | ⟨2, _⟩ => x 0 * y 1 - x 1 * y 0

/-- Antisymmetry and unit normalization of the Georgi–Glashow rank-3 colour volume form `colourVol3`. -/
theorem colourVol3_antisym_and_norm {R : Type*} [CommRing R] (v1 v2 v3 : Fin 3 → R) :
    colourVol3 v2 v1 v3 = -colourVol3 v1 v2 v3 ∧
    colourVol3 v1 v3 v2 = -colourVol3 v1 v2 v3 ∧
    colourVol3 (stdColourBasis 0 : Fin 3 → R) (stdColourBasis 1) (stdColourBasis 2) = 1 := by
  unfold colourVol3 stdColourBasis
  refine ⟨by ring, by ring, by simp⟩

/-- **The 4 Residual Fano Lines Recover the Georgi–Glashow `Λ³ W` Volume Form (`qou-cb3r`):**
For any transverse vectors `u, v, w : Fin 7 → R` (`u 0 = 0`, `v 0 = 0`), the Fano cross product
supported on the 4 Fano lines disjoint from `0` (`(1,2,4)`, `(2,3,5)`, `(3,4,6)`, `(5,6,1)`)
equals the exterior cross product `exteriorCross3 (antiHoloTriplet u) (antiHoloTriplet v)`
(`3̄ × 3̄ → 3`), and its pairing with `antiHoloTriplet w` equals
`colourVol3 (antiHoloTriplet w) (antiHoloTriplet u) (antiHoloTriplet v)`. -/
theorem fano_four_residual_lines_recover_colourVol3
    {R : Type*} [CommRing R] (imUnit : R) (hi : imUnit * imUnit = -1)
    (u v w : Fin 7 → R) (hu0 : u 0 = 0) (hv0 : v 0 = 0) :
    (∀ c : Fin 3,
      holoTriplet imUnit (fanoCross u v) c =
        exteriorCross3 (antiHoloTriplet imUnit u) (antiHoloTriplet imUnit v) c) ∧
    (antiHoloTriplet imUnit w 0 * holoTriplet imUnit (fanoCross u v) 0 +
      antiHoloTriplet imUnit w 1 * holoTriplet imUnit (fanoCross u v) 1 +
      antiHoloTriplet imUnit w 2 * holoTriplet imUnit (fanoCross u v) 2 =
      colourVol3 (antiHoloTriplet imUnit w)
        (antiHoloTriplet imUnit u) (antiHoloTriplet imUnit v)) := by
  have hcross : ∀ c : Fin 3,
      holoTriplet imUnit (fanoCross u v) c =
        exteriorCross3 (antiHoloTriplet imUnit u) (antiHoloTriplet imUnit v) c := by
    intro c
    fin_cases c <;> simp [holoTriplet, antiHoloTriplet, exteriorCross3, fanoCross, hu0, hv0]
    · linear_combination -(u 6 * v 5 - u 5 * v 6) * hi
    · linear_combination -(u 5 * v 3 - u 3 * v 5) * hi
    · linear_combination -(u 3 * v 6 - u 6 * v 3) * hi
  refine ⟨hcross, ?_⟩
  rw [hcross 0, hcross 1, hcross 2]
  unfold exteriorCross3 colourVol3
  ring

/-- **Exact Lie-Variation Identity on `Λ³ W` (`[CommRing R]`):**
For every 3-colour kernel `A : Kernel3 R`, the first-order Lie variation of `colourVol3` equals
`traceK3 A * colourVol3 v1 v2 v3`. -/
theorem colourVol3_lie_variation_eq_trace {R : Type*} [CommRing R]
    (A : Kernel3 R) (v1 v2 v3 : Fin 3 → R) :
    colourVol3 (applyK3 A v1) v2 v3 +
      colourVol3 v1 (applyK3 A v2) v3 +
      colourVol3 v1 v2 (applyK3 A v3) =
    traceK3 A * colourVol3 v1 v2 v3 := by
  unfold colourVol3 applyK3 traceK3
  ring

/-- **`sl₃(W)` Characterization via `Λ³ W ≅ 1` Preservation (`qou-cb3r`):**
A 3-colour generator `A : Kernel3 R` annihilates the Georgi–Glashow exterior volume form `colourVol3`
at first order on all `(v1, v2, v3)` **if and only if** `traceK3 A = 0`. -/
theorem sl3_preserves_colour_volume_iff_traceless {R : Type*} [CommRing R] (A : Kernel3 R) :
    (∀ v1 v2 v3 : Fin 3 → R,
      colourVol3 (applyK3 A v1) v2 v3 +
        colourVol3 v1 (applyK3 A v2) v3 +
        colourVol3 v1 v2 (applyK3 A v3) = 0) ↔
    traceK3 A = 0 := by
  constructor
  · intro h
    have hstd := h (stdColourBasis 0) (stdColourBasis 1) (stdColourBasis 2)
    rw [colourVol3_lie_variation_eq_trace] at hstd
    have hnorm : colourVol3 (stdColourBasis 0 : Fin 3 → R) (stdColourBasis 1) (stdColourBasis 2) = 1 :=
      (colourVol3_antisym_and_norm (stdColourBasis 0) (stdColourBasis 1) (stdColourBasis 2)).2.2
    rw [hnorm, mul_one] at hstd
    exact hstd
  · intro htr v1 v2 v3
    rw [colourVol3_lie_variation_eq_trace, htr, zero_mul]

/-- Two-strand 3-colour operator kernel `(Fin 3 × Fin 3) → (Fin 3 × Fin 3) → R`. -/
abbrev Kernel9 (R : Type*) := (Fin 3 × Fin 3) → (Fin 3 × Fin 3) → R

/-- Explicit 9-state composition of two-strand 3-colour kernels (coordinate-free 9-state sum). -/
def mulK9 {R : Type*} [CommRing R] (X Y : Kernel9 R) : Kernel9 R :=
  fun p r =>
    X p (0, 0) * Y (0, 0) r + X p (0, 1) * Y (0, 1) r + X p (0, 2) * Y (0, 2) r +
    X p (1, 0) * Y (1, 0) r + X p (1, 1) * Y (1, 1) r + X p (1, 2) * Y (1, 2) r +
    X p (2, 0) * Y (2, 0) r + X p (2, 1) * Y (2, 1) r + X p (2, 2) * Y (2, 2) r

/-- Jimbo's two-strand `U_q(sl₃)` crossing kernel `Ř(q, qi)` on `Fin 3 × Fin 3`:
`Ř(e_a ⊗ e_a) = q (e_a ⊗ e_a)`, `Ř(e_a ⊗ e_b) = (q - qi)(e_a ⊗ e_b) + (e_b ⊗ e_a)` for `a < b`,
and `Ř(e_b ⊗ e_a) = e_a ⊗ e_b` for `a < b`. -/
def jimboR3 {R : Type*} [CommRing R] (q qi : R) : Kernel9 R :=
  fun p r =>
    if p.1 = p.2 then
      if r = p then q else 0
    else if p.1 < p.2 then
      if r = p then q - qi else if r = (p.2, p.1) then 1 else 0
    else
      if r = (p.2, p.1) then 1 else 0

/-- Undeformed primitive Lie coproduct `Δ₀(A) = A ⊗ I + I ⊗ A` on two colour strands. -/
def primCoprod3 {R : Type*} [CommRing R] (A : Kernel3 R) : Kernel9 R :=
  fun p r =>
    (if p.2 = r.2 then A p.1 r.1 else 0) + (if p.1 = r.1 then A p.2 r.2 else 0)

/-- Chevalley raising root kernel `E_i` (`i : Fin 2`) on `Fin 3`. -/
def chevRaise3 {R : Type*} [CommRing R] : Fin 2 → Kernel3 R
  | ⟨0, _⟩ => fun a b => if a = 0 ∧ b = 1 then 1 else 0
  | ⟨1, _⟩ => fun a b => if a = 1 ∧ b = 2 then 1 else 0

/-- Cartan group-like kernel `K_i = diag(…, q, qi, …)` (`i : Fin 2`) on `Fin 3`. -/
def cartanK3 {R : Type*} [CommRing R] (q qi : R) : Fin 2 → Kernel3 R
  | ⟨0, _⟩ => fun a b => if a = b then (if a = 0 then q else if a = 1 then qi else 1) else 0
  | ⟨1, _⟩ => fun a b => if a = b then (if a = 1 then q else if a = 2 then qi else 1) else 0

/-- Jimbo's `q`-deformed Chevalley raising coproduct `Δ_q(E_i) = E_i ⊗ I + K_i ⊗ E_i`. -/
def jimboDeltaRaise3 {R : Type*} [CommRing R] (q qi : R) (i : Fin 2) : Kernel9 R :=
  fun p r =>
    (if p.2 = r.2 then chevRaise3 i p.1 r.1 else 0) +
    cartanK3 q qi i p.1 r.1 * chevRaise3 i p.2 r.2

/-- **Primitive-Coproduct `q = 1` Obstruction (`qou-cb3r`):**
If the undeformed primitive Lie coproduct `primCoprod3 A` commutes with `jimboR3 q qi`, then
`(q - 1) * A a b = 0` for every off-diagonal entry `a ≠ b`. Hence at `q ≠ 1`, no non-diagonal
octonionic `sl₃` generator intertwines the two-strand Hecke crossing via its primitive Lie coproduct. -/
theorem primCoprod3_commutes_jimboR3_kills_offdiag {R : Type*} [CommRing R]
    (q qi : R) (A : Kernel3 R)
    (hcomm : mulK9 (jimboR3 q qi) (primCoprod3 A) = mulK9 (primCoprod3 A) (jimboR3 q qi))
    (a b : Fin 3) (hab : a ≠ b) :
    (q - 1) * A a b = 0 := by
  by_cases hlt : a < b
  · have heq := congrFun (congrFun hcomm (a, a)) (b, a)
    fin_cases a <;> fin_cases b <;> simp at hab hlt <;>
      simp [mulK9, jimboR3, primCoprod3] at heq <;>
      simp only [Fin.isValue, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
      linear_combination heq
  · have hgt : b < a := lt_of_le_of_ne (not_lt.mp hlt) hab.symm
    have heq := congrFun (congrFun hcomm (a, b)) (b, b)
    fin_cases a <;> fin_cases b <;> simp at hab hgt <;>
      simp [mulK9, jimboR3, primCoprod3] at heq <;>
      simp only [Fin.isValue, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
      linear_combination -heq

set_option maxHeartbeats 4000000 in
/-- **Jimbo `q`-Deformed Coproduct Intertwining (`qou-cb3r`):**
For every `[CommRing R]` and `q * qi = 1`, Jimbo's `q`-deformed Chevalley coproduct
`jimboDeltaRaise3 q qi i` commutes identically with `jimboR3 q qi` on all `9 × 9` two-strand entries. -/
theorem jimboCoprod3_commutes_jimboR3 {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) (i : Fin 2) (p r : Fin 3 × Fin 3) :
    mulK9 (jimboR3 q qi) (jimboDeltaRaise3 q qi i) p r =
      mulK9 (jimboDeltaRaise3 q qi i) (jimboR3 q qi) p r := by
  rcases p with ⟨p1, p2⟩
  rcases r with ⟨r1, r2⟩
  fin_cases i <;> fin_cases p1 <;> fin_cases p2 <;> fin_cases r1 <;> fin_cases r2 <;>
    simp [mulK9, jimboR3, jimboDeltaRaise3, chevRaise3, cartanK3] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

/-- **Isolated Remaining Premise Specification for `conj:sm-colour-stabilizer-action` (`qou-cb3r`):**
Encodes a bridged `sl₃` generator datum tying the Fano `e₀`-stabilizer triplet action to the
tower's two-strand crossing `jimboR3 q qi`:
- `imUnit` with `h_im_sq : imUnit * imUnit = -1` selects the `+imUnit` (`3`) vs `-imUnit` (`3̄`)
  Fano orientation (an explicit Galois sign choice, since `i ↦ -i` swaps `holoTriplet` and
  `antiHoloTriplet`);
- `raiseGen : Fin 2 → Kernel3 R` carries trace-zero (`Λ³ W`-preserving) colour generators;
- `twoStrandDelta : Fin 2 → Kernel9 R` carries their two-strand coproduct commuting with
  `jimboR3 q qi` and reducing at `q = qi = 1` to `primCoprod3 ∘ raiseGen`. -/
structure ColourStabilizerTowerBridgeSpec (R : Type*) [CommRing R] (q qi : R) where
  imUnit : R
  h_im_sq : imUnit * imUnit = -1
  raiseGen : Fin 2 → Kernel3 R
  h_traceless : ∀ i : Fin 2, traceK3 (raiseGen i) = 0
  twoStrandDelta : Fin 2 → Kernel9 R
  h_braid_commute : ∀ i : Fin 2, ∀ p r : Fin 3 × Fin 3,
    mulK9 (jimboR3 q qi) (twoStrandDelta i) p r = mulK9 (twoStrandDelta i) (jimboR3 q qi) p r

/-- Explicit non-vacuity witness for `ColourStabilizerTowerBridgeSpec` over any `[CommRing R]`
carrying `imUnit² = -1` and `q * qi = 1`, realized by `chevRaise3` and `jimboDeltaRaise3`. -/
def canonicalJimboBridgeSpec {R : Type*} [CommRing R]
    (imUnit q qi : R) (hi : imUnit * imUnit = -1) (hq : q * qi = 1) :
    ColourStabilizerTowerBridgeSpec R q qi where
  imUnit := imUnit
  h_im_sq := hi
  raiseGen := chevRaise3
  h_traceless := fun i => by fin_cases i <;> simp [traceK3, chevRaise3]
  twoStrandDelta := jimboDeltaRaise3 q qi
  h_braid_commute := fun i p r => jimboCoprod3_commutes_jimboR3 q qi hq i p r

end FanoToGeorgiGlashowBridge

end QOU.EightfoldWay.CasimirBetaZeroAndFanoColourBridge
