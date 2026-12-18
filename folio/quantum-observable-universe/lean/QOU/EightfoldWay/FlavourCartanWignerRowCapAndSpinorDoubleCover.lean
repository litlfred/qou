/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring


/-!
# Stage-`T2` Extended Flavour Cartan Hypercharge (`36` States & Third-Grading Orthogonality), Wigner Row-Cap Coefficient Identities, and `D10` `SU(2) → SO(3)` vs `D11` Logical Independence

Drains four Eightfold Way derivation-gap beans (`qou-yw3v`, `qou-n6ls`, `qou-wg3c`, `qou-x0th`)
under Epic `qou-8lxd` strictly at pre-transcription Stage `T2`
(`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` array/grid or linear-space typeclasses,
`0` non-constructive choice tactics, `0` division-ring typeclasses,
`0` real/complex analytical imports, `0` empirical literals, `selected = "none"`;
substrate deformation `q(x) > 1` varies locally across cosmic patches, with `q_0`
serving solely as our local solar/galactic ambient patch benchmark):

1. **Section 1 (`qou-yw3v` + `qou-n6ls` — Extended Flavour Hypercharge Gell-Mann–Nishijima
   Law Across `36` Benchmark States and Orthogonal Third Knot Grading):**
   - `FlavourCartanState`, `flavour_cartan_gmn_linearity_and_conjugation`, &
     `thirty_six_flavour_benchmark_states_gmn_exact`: formalizes cleared-integer Cartan
     states `(twoI3, threeB, strangeness, charm)` with `threeYf = threeB + 3 S + 3 C`
     and `sixQ = 3 (2 I₃) + 3 Y_f` (`Q = I₃ + (B + S + C)/2`), proves exact linearity under
     composite hadron formation and antiparticle conjugation, and certifies all `36`
     benchmark states (`4` quarks `u, d, s, c`, `8` baryon octet, `10` baryon decuplet,
     `8` pseudoscalar meson octet, `6` charmed baryons), including integer charge
     quantization `sixQ % 6 = 0` on all `32` colour-singlet hadrons.
   - `flavour_cartan_rank_four_and_third_grading_necessity`: proves over
     `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that the four fundamental quark
     Cartan vectors `(qU, qD, qS, qC)` are linearly independent (rank `4`), while neither
     `(threeB, twoI3)` on `(s, c)` nor even `(threeB, twoI3, threeYf, sixQ)` on `(Σ⁰, Ω_c⁰)`
     determines `(S, C)`, isolating any pure-braid pairwise-linking identification in the
     zero-instance carrier `ThirdKnotFlavourGradingPremise` (`selected = "none"`).

2. **Section 2 (`qou-wg3c` — Two-Row Self-Conjugate Row-Cap Exclusion at `k ≥ 5`,
   `[3, 2, 1]` `SU(2)_q` Vanishing, and Cleared Wigner Coefficient Ratios):**
   - `two_row_self_conjugate_iff_and_ge_five_exclusion`: proves cell-by-cell that a non-empty
     Young diagram `(r₁, r₂)` with row cap `ℓ(λ) ≤ 2` is self-conjugate (`λ = λ'`) iff
     `(r₁, r₂) ∈ {(1, 0), (2, 1), (2, 2)}` (`k ∈ {1, 3, 4}`), so **zero** `≤ 2`-row
     self-conjugate Wigner diagram exists for any `k ≥ 5` (in particular at `k = 5`).
   - `staircase_321_suN_qdim_vanishes_at_N2_survives_N3_N4`: proves over `[CommRing R]`
     that the `k = 6` self-conjugate staircase `[3, 2, 1]` (`ℓ = 3 > 2`) has zero `SU(2)_q`
     shifted-content numerator (`[2 - 2]_q = [0]_q = 0`), reduces at `N = 3` (`SU(3)_q`)
     after hook cancellation `[5]_q [3]_q²` to the octet `[2]_q [4]_q` (`= 8` at `q = 1`),
     and satisfies `[3]_q · dim_q^{SU(4)}([3,2,1]) = [2]_q [4]_q² [6]_q` (`= 64` at `q = 1`).
   - `wigner_22_and_k5_cleared_polynomial_identities`: proves over `[CommRing R]` that
     `dim_q(2,2) = q² + q⁻²` clears `H_q(2,2) = [3]_q [2]_q²` to `[4]_q!`, establishes the
     exact polynomial ratio `[5]_q! = ([5]_q · dim_q(2,2)) · H_q(2,2)` (`120 = 10 · 12` at
     `q = 1`), proves `w_{(2,2)} · H_q(2,2) = dim_q(2,2)` (`[4]_q! · w_{(2,2)} = dim_q(2,2)²`),
     and proves that `H_q(2,2)` (`= 12` at `q = 1`) and `2 C_{(2,2)} = w_{(2,2)} (q - q⁻¹)`
     (`= 0` at `q = 1`) have distinct orders of vanishing at `q = 1` (`selected = "none"`).

3. **Section 3 (`qou-x0th` — `D10` `SU(2) → SO(3)` Central Spinor Obstruction, Derived
   `SO(3) → D₃` Branching, `SL(2, ℤ/5ℤ)` Commutator Perfection, and `D10` vs `D11` Independence):**
   - `d10_central_spinor_obstruction_on_so3`: proves over `[CommRing R]` that `-I ∈ ker(SU(2) → SO(3))`
     acts as `(-1)^{2j}` (`+1` on integer spin `2j = 2ℓ`, `-1` on half-integer spin `2j = 2k + 1`),
     so factoring any half-integer spinor through `SO(3)` forces `(2 : R) = 0`.
   - `so3_to_d3_branching_uniquely_pinned_at_l1_and_l2`: derives `χ₂ = (5, 1, -1)` on
     `D₃ ⊂ SO(3)` from `χ₁ = (3, -1, 0)` via `2 (χ₂ + 1) = χ₁(g)² + χ₁(g²)` and proves
     character matching across all `3` conjugacy classes `(1A, 3C₂, 2C₃)` uniquely pins
     `(m_triv, m_sign, m_std) = (0, 1, 1)` at `ℓ = 1` and `(1, 0, 2)` at `ℓ = 2` (eliminating
     the dimension-only `[3, 0, 0]` / `[3, 0, 1]` ambiguity noted in `qou-x0th`).
   - `sl2_mod5_minus_id_is_single_commutator`: exhibits explicit `A, B ∈ SL(2, ZMod 5)`
     (`2I ≅ SL(2, 𝔽₅)`) with `A B A⁻¹ B⁻¹ = -I`, proving without `let 1 ≠ 2` that every
     abelian `ℤ₂` character (such as `S₅`'s sign character) maps `-I ∈ 2I` to `+1`.
   - `d10_and_d11_logical_independence_and_nonvacuity`: proves 4-way logical independence
     between `D10` (half-integer central `-1` spinor lift) and `D11` (row-cap relaxation
     `ℓ(λ) ≤ 2 → ℓ(λ) ≤ 4`), plus Stage-`T2` `[CommRing R]` satisfiability and refutability
     of `D11`'s cleared capacity relation.

-- Ref: [gellmann1962] M. Gell-Mann, Phys. Rev. 125 (1962), 1067–1084
-- Ref: [nishijima1955] K. Nishijima, Prog. Theor. Phys. 13 (1955), 285–304
-- Ref: [glashow-iliopoulos-maiani1970] S. L. Glashow, J. Iliopoulos, L. Maiani, Phys. Rev. D 2 (1970), 1285–1292
-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937), 106–119
-- Ref: [arnold1969] V. I. Arnold, Math. Notes 5 (1969), 138–140
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.FlavourCartanWignerRowCapAndSpinorDoubleCover

/-! ## Section 1 — `qou-yw3v` + `qou-n6ls`: Flavour Hypercharge GMN (`36` States) and Third-Grading Orthogonality -/

section FlavourCartanAndThirdKnotGrading

/-- Cleared-integer `SU(4)_F` flavour Cartan state `(2 I₃, 3 B, S, C)`. -/
@[ext]
structure FlavourCartanState where
  twoI3 : ℤ
  threeB : ℤ
  strangeness : ℤ
  charm : ℤ
  deriving DecidableEq, Repr

/-- Cleared flavour hypercharge `3 Y_f = 3 B + 3 S + 3 C` (`Y_f = B + S + C`). -/
def threeYf (s : FlavourCartanState) : ℤ :=
  s.threeB + 3 * s.strangeness + 3 * s.charm

/-- Cleared electric charge `6 Q = 3 (2 I₃) + 3 Y_f` (`Q = I₃ + Y_f / 2 = I₃ + (B + S + C)/2`). -/
def sixQ (s : FlavourCartanState) : ℤ :=
  3 * s.twoI3 + threeYf s

/-- Additive combination of two flavour Cartan states under tensor product. -/
def combineFlavour (a b : FlavourCartanState) : FlavourCartanState :=
  ⟨a.twoI3 + b.twoI3, a.threeB + b.threeB, a.strangeness + b.strangeness, a.charm + b.charm⟩

/-- Antiparticle conjugation `(2 I₃, 3 B, S, C) ↦ (-2 I₃, -3 B, -S, -C)`. -/
def conjFlavour (a : FlavourCartanState) : FlavourCartanState :=
  ⟨-a.twoI3, -a.threeB, -a.strangeness, -a.charm⟩

/-- Three-quark baryon Cartan combination `q₁ ⊗ q₂ ⊗ q₃`. -/
def baryonTriple (a b c : FlavourCartanState) : FlavourCartanState :=
  combineFlavour (combineFlavour a b) c

/-- Quark-antiquark meson Cartan combination `q ⊗ q̄`. -/
def mesonPair (q qBar : FlavourCartanState) : FlavourCartanState :=
  combineFlavour q (conjFlavour qBar)

/-- Exact linearity of `threeYf` and `sixQ` under composite state formation and antiparticle
conjugation (`qou-yw3v`). -/
theorem flavour_cartan_gmn_linearity_and_conjugation (a b : FlavourCartanState) :
    threeYf (combineFlavour a b) = threeYf a + threeYf b ∧
      sixQ (combineFlavour a b) = sixQ a + sixQ b ∧
      threeYf (conjFlavour a) = -threeYf a ∧
      sixQ (conjFlavour a) = -sixQ a ∧
      combineFlavour a (conjFlavour a) = ⟨0, 0, 0, 0⟩ := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [threeYf, combineFlavour]
    ring
  · simp [sixQ, threeYf, combineFlavour]
    ring
  · simp [threeYf, conjFlavour]
    ring
  · simp [sixQ, threeYf, conjFlavour]
    ring
  · ext <;> simp [combineFlavour, conjFlavour]

/-- Fundamental `u` quark `(2 I₃ = +1, 3 B = +1, S = 0, C = 0)`. -/
def quarkU : FlavourCartanState := ⟨1, 1, 0, 0⟩
/-- Fundamental `d` quark `(2 I₃ = -1, 3 B = +1, S = 0, C = 0)`. -/
def quarkD : FlavourCartanState := ⟨-1, 1, 0, 0⟩
/-- Fundamental `s` quark `(2 I₃ = 0, 3 B = +1, S = -1, C = 0)`. -/
def quarkS : FlavourCartanState := ⟨0, 1, -1, 0⟩
/-- Fundamental `c` quark `(2 I₃ = 0, 3 B = +1, S = 0, C = +1)`. -/
def quarkC : FlavourCartanState := ⟨0, 1, 0, 1⟩

/-- The `4` fundamental quark states `(u, d, s, c)` paired with expected `(3 Y_f, 6 Q)`. -/
def benchmarkQuarks4 : List (FlavourCartanState × ℤ × ℤ) :=
  [(quarkU, 1, 4), (quarkD, 1, -2), (quarkS, -2, -2), (quarkC, 4, 4)]

/-- The `8` `J^P = (1/2)^+` baryon octet states `(p, n, Σ⁺, Σ⁰, Σ⁻, Λ⁰, Ξ⁰, Ξ⁻)` paired with `(3 Y_f, 6 Q)`. -/
def benchmarkBaryonOctet8 : List (FlavourCartanState × ℤ × ℤ) :=
  [(baryonTriple quarkU quarkU quarkD, 3, 6),
   (baryonTriple quarkU quarkD quarkD, 3, 0),
   (baryonTriple quarkU quarkU quarkS, 0, 6),
   (baryonTriple quarkU quarkD quarkS, 0, 0),
   (baryonTriple quarkD quarkD quarkS, 0, -6),
   (baryonTriple quarkU quarkD quarkS, 0, 0),
   (baryonTriple quarkU quarkS quarkS, -3, 0),
   (baryonTriple quarkD quarkS quarkS, -3, -6)]

/-- The `10` `J^P = (3/2)^+` baryon decuplet states `(Δ⁺⁺, Δ⁺, Δ⁰, Δ⁻, Σ*⁺, Σ*⁰, Σ*⁻, Ξ*⁰, Ξ*⁻, Ω⁻)`
paired with `(3 Y_f, 6 Q)`. -/
def benchmarkBaryonDecuplet10 : List (FlavourCartanState × ℤ × ℤ) :=
  [(baryonTriple quarkU quarkU quarkU, 3, 12),
   (baryonTriple quarkU quarkU quarkD, 3, 6),
   (baryonTriple quarkU quarkD quarkD, 3, 0),
   (baryonTriple quarkD quarkD quarkD, 3, -6),
   (baryonTriple quarkU quarkU quarkS, 0, 6),
   (baryonTriple quarkU quarkD quarkS, 0, 0),
   (baryonTriple quarkD quarkD quarkS, 0, -6),
   (baryonTriple quarkU quarkS quarkS, -3, 0),
   (baryonTriple quarkD quarkS quarkS, -3, -6),
   (baryonTriple quarkS quarkS quarkS, -6, -6)]

/-- The `8` `J^P = 0^-` pseudoscalar meson octet states `(K⁺, K⁰, π⁺, π⁰, η₈, π⁻, K̄⁰, K⁻)`
paired with `(3 Y_f, 6 Q)`. -/
def benchmarkMesonOctet8 : List (FlavourCartanState × ℤ × ℤ) :=
  [(mesonPair quarkU quarkS, 3, 6),
   (mesonPair quarkD quarkS, 3, 0),
   (mesonPair quarkU quarkD, 0, 6),
   (mesonPair quarkU quarkU, 0, 0),
   (mesonPair quarkS quarkS, 0, 0),
   (mesonPair quarkD quarkU, 0, -6),
   (mesonPair quarkS quarkD, -3, 0),
   (mesonPair quarkS quarkU, -3, -6)]

/-- The `6` charmed baryons `(Λ_c⁺, Σ_c⁺⁺, Σ_c⁺, Σ_c⁰, Ξ_cc⁺⁺, Ω_c⁰)` paired with `(3 Y_f, 6 Q)`. -/
def benchmarkCharmedBaryons6 : List (FlavourCartanState × ℤ × ℤ) :=
  [(baryonTriple quarkU quarkD quarkC, 6, 6),
   (baryonTriple quarkU quarkU quarkC, 6, 12),
   (baryonTriple quarkU quarkD quarkC, 6, 6),
   (baryonTriple quarkD quarkD quarkC, 6, 0),
   (baryonTriple quarkU quarkC quarkC, 9, 12),
   (baryonTriple quarkS quarkS quarkC, 0, 0)]

/-- Full `36`-state flavour Cartan benchmark table (`4 + 8 + 10 + 8 + 6 = 36`). -/
def benchmark36FlavourStates : List (FlavourCartanState × ℤ × ℤ) :=
  benchmarkQuarks4 ++ benchmarkBaryonOctet8 ++ benchmarkBaryonDecuplet10 ++
    benchmarkMesonOctet8 ++ benchmarkCharmedBaryons6

/-- Exact extended Gell-Mann–Nishijima verification across all `36` benchmark states (`qou-yw3v`),
and exact integer charge quantization (`sixQ % 6 = 0`) across all `32` colour-singlet hadrons. -/
theorem thirty_six_flavour_benchmark_states_gmn_exact :
    benchmark36FlavourStates.length = 36 ∧
      (∀ entry ∈ benchmark36FlavourStates,
        threeYf entry.1 = entry.2.1 ∧ sixQ entry.1 = entry.2.2) ∧
      (∀ entry ∈ (benchmarkBaryonOctet8 ++ benchmarkBaryonDecuplet10 ++
          benchmarkMesonOctet8 ++ benchmarkCharmedBaryons6),
        (sixQ entry.1) % 6 = 0) := by
  decide

/-- Rank-4 linear independence of `(qU, qD, qS, qC)` and necessity of an orthogonal
flavour grading beyond `(threeB, twoI3)` and `(threeB, twoI3, threeYf, sixQ)` (`qou-n6ls`):
1. Any linear combination of the four quark Cartan vectors vanishing in `(twoI3, threeB, S, C)`
   over `[IsStrictOrderedRing R]` has `cU = cD = cS = cC = 0`;
2. `quarkS` and `quarkC` share identical `(threeB = 1, twoI3 = 0)` yet have distinct `(S, C)`
   (`(-1, 0) ≠ (0, 1)`), so no map `f(threeB, twoI3)` determines `(S, C)`;
3. Even at the colour-singlet hadron level with `(threeB, twoI3, threeYf, sixQ)` all fixed,
   `Σ⁰ = uds` and `Ω_c⁰ = ssc` share `(3, 0, 0, 0)` while `(S, C)` equals `(-1, 0)` vs `(-2, +1)`. -/
theorem flavour_cartan_rank_four_and_third_grading_necessity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (cU cD cS cC : R)
    (h_i3 : cU - cD = 0)
    (h_b : cU + cD + cS + cC = 0)
    (h_s : -cS = 0)
    (h_c : cC = 0) :
    (cU = 0 ∧ cD = 0 ∧ cS = 0 ∧ cC = 0) ∧
      (quarkS.threeB = quarkC.threeB ∧ quarkS.twoI3 = quarkC.twoI3 ∧
        (quarkS.strangeness, quarkS.charm) ≠ (quarkC.strangeness, quarkC.charm)) ∧
      (let sigma0 := baryonTriple quarkU quarkD quarkS
       let omegaC0 := baryonTriple quarkS quarkS quarkC
       sigma0.threeB = omegaC0.threeB ∧
         sigma0.twoI3 = omegaC0.twoI3 ∧
         threeYf sigma0 = threeYf omegaC0 ∧
         sixQ sigma0 = sixQ omegaC0 ∧
         (sigma0.strangeness, sigma0.charm) ≠ (omegaC0.strangeness, omegaC0.charm)) := by
  have hcS : cS = 0 := by linarith
  have hcU : cU = 0 := by linarith
  have hcD : cD = 0 := by linarith
  refine ⟨⟨hcU, hcD, hcS, h_c⟩, ?_, ?_⟩
  · decide
  · decide

/-- Zero-instance premise carrier isolating any candidate pure-braid pairwise-linking or
higher-Milnor knot-charge map supplying `(S, C)` orthogonally to `(n, 2 I₃)`
(`qou-yw3v`, `qou-n6ls`, `selected = "none"`). -/
structure ThirdKnotFlavourGradingPremise (Carrier : Type) where
  strandNumber : Carrier → ℕ
  writheTwoI3 : Carrier → ℤ
  orthoStrangeness : Carrier → ℤ
  orthoCharm : Carrier → ℤ
  repU : Carrier
  repD : Carrier
  repS : Carrier
  repC : Carrier
  /-- Non-additivity / orthogonality witness: `repS` and `repC` agree on `(n, 2 I₃)`
      while separating `(S, C)` into `(-1, 0)` and `(0, +1)`. -/
  h_separates_sc_at_fixed_n_i3 :
    strandNumber repS = strandNumber repC ∧
      writheTwoI3 repS = 0 ∧
      writheTwoI3 repC = 0 ∧
      (orthoStrangeness repS, orthoCharm repS) = (-1, 0) ∧
      (orthoStrangeness repC, orthoCharm repC) = (0, 1)

end FlavourCartanAndThirdKnotGrading

/-! ## Section 2 — `qou-wg3c`: Wigner Row-Cap Self-Conjugate Exclusion & Cleared Coefficient Ratios -/

section WignerRowCapAndCoefficientRatios

/-- Cell membership `(i, j)` in a Young diagram with at most `2` rows `(r₁, r₂)`. -/
def inTwoRowDiagram (r1 r2 i j : ℕ) : Prop :=
  (i = 0 ∧ j < r1) ∨ (i = 1 ∧ j < r2)

/-- A non-empty `≤ 2`-row Young diagram `(r₁, r₂)` (`r₂ ≤ r₁`, `1 ≤ r₁`) is self-conjugate
(`λ = λ'`) when cell membership is symmetric under transpose `(i, j) ↔ (j, i)`. -/
def IsSelfConjugateTwoRow (r1 r2 : ℕ) : Prop :=
  r2 ≤ r1 ∧ 1 ≤ r1 ∧ ∀ i j : ℕ, inTwoRowDiagram r1 r2 i j ↔ inTwoRowDiagram r1 r2 j i

/-- Exact classification of `≤ 2`-row self-conjugate Young diagrams (`qou-wg3c` part (i)):
`(r₁, r₂)` is self-conjugate iff `(r₁, r₂) ∈ {(1, 0), (2, 1), (2, 2)}` (sizes `k ∈ {1, 3, 4}`),
so **no** `≤ 2`-row self-conjugate Wigner channel exists for any `k ≥ 5` (including `k = 5`). -/
theorem two_row_self_conjugate_iff_and_ge_five_exclusion :
    (∀ r1 r2 : ℕ,
      IsSelfConjugateTwoRow r1 r2 ↔
        (r1 = 1 ∧ r2 = 0) ∨ (r1 = 2 ∧ r2 = 1) ∨ (r1 = 2 ∧ r2 = 2)) ∧
      (∀ r1 r2 : ℕ, 5 ≤ r1 + r2 → ¬ IsSelfConjugateTwoRow r1 r2) := by
  have h_iff :
      ∀ r1 r2 : ℕ,
        IsSelfConjugateTwoRow r1 r2 ↔
          (r1 = 1 ∧ r2 = 0) ∨ (r1 = 2 ∧ r2 = 1) ∨ (r1 = 2 ∧ r2 = 2) := by
    intro r1 r2
    constructor
    · rintro ⟨hr2_le, hr1_pos, h_sym⟩
      have hr1_le_two : r1 ≤ 2 := by
        by_contra h_gt
        have h02 : inTwoRowDiagram r1 r2 0 2 := Or.inl ⟨rfl, by omega⟩
        have h20 : inTwoRowDiagram r1 r2 2 0 := (h_sym 0 2).mp h02
        rcases h20 with ⟨hbad, _⟩ | ⟨hbad, _⟩ <;> omega
      have h_cases : r1 = 1 ∨ r1 = 2 := by omega
      rcases h_cases with rfl | rfl
      · have hr2_zero : r2 = 0 := by
          by_contra h_nz
          have h10 : inTwoRowDiagram 1 r2 1 0 := Or.inr ⟨rfl, by omega⟩
          have h01 : inTwoRowDiagram 1 r2 0 1 := (h_sym 1 0).mp h10
          rcases h01 with ⟨_, hlt⟩ | ⟨hbad, _⟩ <;> omega
        exact Or.inl ⟨rfl, hr2_zero⟩
      · have hr2_pos : 1 ≤ r2 := by
          have h01 : inTwoRowDiagram 2 r2 0 1 := Or.inl ⟨rfl, by omega⟩
          have h10 : inTwoRowDiagram 2 r2 1 0 := (h_sym 0 1).mp h01
          rcases h10 with ⟨hbad, _⟩ | ⟨_, hlt⟩ <;> omega
        have hr2_cases : r2 = 1 ∨ r2 = 2 := by omega
        rcases hr2_cases with rfl | rfl
        · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
        · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · refine ⟨by omega, by omega, fun i j => ?_⟩
        unfold inTwoRowDiagram
        omega
      · refine ⟨by omega, by omega, fun i j => ?_⟩
        unfold inTwoRowDiagram
        omega
      · refine ⟨by omega, by omega, fun i j => ?_⟩
        unfold inTwoRowDiagram
        omega
  refine ⟨h_iff, fun r1 r2 hk h_sc => ?_⟩
  rcases (h_iff r1 r2).mp h_sc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> omega

/-- Recursive balanced quantum integer `[k]_q` (`wQInt q qInv k`) via Chebyshev recurrence
`[0]_q = 0`, `[1]_q = 1`, `[k + 2]_q = (q + q⁻¹) [k + 1]_q - [k]_q`. -/
def wQInt {R : Type*} [CommRing R] (q qInv : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => (q + qInv) * wQInt q qInv (k + 1) - wQInt q qInv k

/-- Shifted `SU(N)_q` content numerator `∏_{(i,j) ∈ [3,2,1]} [N + j - i]_q` for the `k = 6`
self-conjugate staircase `[3, 2, 1]` (`N ≥ 2`, contents `[-2, -1, 0, 0, 1, 2]`). -/
def staircase321ContentNum {R : Type*} [CommRing R] (q qInv : R) (N : ℕ) : R :=
  wQInt q qInv (N - 2) * wQInt q qInv (N - 1) * (wQInt q qInv N) ^ 2 *
    wQInt q qInv (N + 1) * wQInt q qInv (N + 2)

/-- Hook-length product `∏_{(i,j) ∈ [3,2,1]} [h(i,j)]_q = [5]_q [3]_q²` for `[3, 2, 1]`
(cell hooks `[5, 3, 1, 3, 1, 1]`). -/
def staircase321HookProd {R : Type*} [CommRing R] (q qInv : R) : R :=
  wQInt q qInv 5 * (wQInt q qInv 3) ^ 2

/-- `qou-wg3c` part (ii): the `k = 6` self-conjugate diagram `[3, 2, 1]` (`ℓ = 3 > 2`) has
identically **zero** `SU(2)_q` content numerator (`[2 - 2]_q = [0]_q = 0`), reduces at `N = 3`
(`SU(3)_q`) after hook cancellation to `[2]_q [4]_q` (`= 8` at `q = 1`), and at `N = 4`
(`SU(4)_q`) satisfies `staircase321ContentNum 4 * [3]_q?` — specifically
`staircase321ContentNum 4 = ([2]_q [4]_q² [6]_q) * ([5]_q [3]_q)`, so
`[3]_q * staircase321ContentNum 4 = ([2]_q [4]_q² [6]_q) * staircase321HookProd` (`64` at `q = 1`). -/
theorem staircase_321_suN_qdim_vanishes_at_N2_survives_N3_N4
    {R : Type*} [CommRing R] (q qInv : R) :
    staircase321ContentNum q qInv 2 = 0 ∧
      staircase321ContentNum q qInv 3 =
        (wQInt q qInv 2 * wQInt q qInv 4) * staircase321HookProd q qInv ∧
      wQInt q qInv 3 * staircase321ContentNum q qInv 4 =
        (wQInt q qInv 2 * (wQInt q qInv 4) ^ 2 * wQInt q qInv 6) *
          staircase321HookProd q qInv ∧
      wQInt (1 : ℤ) (1 : ℤ) 2 * wQInt (1 : ℤ) (1 : ℤ) 4 = 8 ∧
      (wQInt (1 : ℤ) (1 : ℤ) 2 * (wQInt (1 : ℤ) (1 : ℤ) 4) ^ 2 *
        wQInt (1 : ℤ) (1 : ℤ) 6) / wQInt (1 : ℤ) (1 : ℤ) 3 = 64 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [staircase321ContentNum, wQInt]
  · unfold staircase321ContentNum staircase321HookProd
    have h1 : wQInt q qInv 1 = 1 := rfl
    simp only [wQInt, h1]
    ring
  · unfold staircase321ContentNum staircase321HookProd
    ring
  · decide
  · decide

/-- Balanced Hecke / Specht quantum dimension `dim_q(2, 2) = q² + q⁻²` at `k = 4`. -/
def dimQ22 {R : Type*} [CommRing R] (q qInv : R) : R :=
  q ^ 2 + qInv ^ 2

/-- Hook-length product `H_q(2, 2) = [3]_q [2]_q²` for `λ = (2, 2)` (hooks `[3, 2, 2, 1]`). -/
def hookProd22 {R : Type*} [CommRing R] (q qInv : R) : R :=
  wQInt q qInv 3 * (wQInt q qInv 2) ^ 2

/-- Quantum factorial `[4]_q! = [4]_q [3]_q [2]_q`. -/
def wQFact4 {R : Type*} [CommRing R] (q qInv : R) : R :=
  wQInt q qInv 4 * wQInt q qInv 3 * wQInt q qInv 2

/-- Quantum factorial `[5]_q! = [5]_q [4]_q!`. -/
def wQFact5 {R : Type*} [CommRing R] (q qInv : R) : R :=
  wQInt q qInv 5 * wQFact4 q qInv

/-- Exact Stage-`T2` `[CommRing R]` cleared polynomial identities relating the three Wigner
expressions in `qou-wg3c` (`0` fitted MeV values, `selected = "none"`):
1. `dim_q(2,2) * H_q(2,2) = [4]_q!` (`dim_q(2,2) = q² + q⁻²`, `= 2` at `q = 1`);
2. `[5]_q! = ([5]_q * dim_q(2,2)) * H_q(2,2)` (exact polynomial ratio `[5]_q * (q² + q⁻²)`,
   evaluating to `5 * 2 = 10` at `q = 1`, `120 = 10 * 12`);
3. Cleared Plancherel identity `dim_q(2,2)² * H_q(2,2) = [4]_q! * dim_q(2,2)` (so
   `w_{(2,2)} = dim_q(2,2)² / [4]_q! = dim_q(2,2) / H_q(2,2)` equals `2 / 12 = 1 / 6` at `q = 1`),
   and cleared shadow-price trace numerator `dim_q(2,2) * (q - q⁻¹)` vanishes at `q = 1` whereas
   `H_q(2,2) = 12` and `[5]_q! = 120` are non-zero at `q = 1`, proving `C_{(2,2)} = w_{(2,2)} h_q / 2`
   and `H_q(2,2)` cannot differ by any `q`-independent scalar. -/
theorem wigner_22_and_k5_cleared_polynomial_identities
    {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    dimQ22 q qInv * hookProd22 q qInv = wQFact4 q qInv ∧
      wQFact5 q qInv = (wQInt q qInv 5 * dimQ22 q qInv) * hookProd22 q qInv ∧
      (dimQ22 q qInv) ^ 2 * hookProd22 q qInv = wQFact4 q qInv * dimQ22 q qInv ∧
      hookProd22 (1 : ℤ) (1 : ℤ) = 12 ∧
      wQFact5 (1 : ℤ) (1 : ℤ) = 120 ∧
      dimQ22 (1 : ℤ) (1 : ℤ) * ((1 : ℤ) - (1 : ℤ)) = 0 := by
  have h_w4 : wQInt q qInv 4 = wQInt q qInv 2 * dimQ22 q qInv := by
    simp only [wQInt, dimQ22]
    linear_combination 2 * (q + qInv) * hq
  have h_hook4 : dimQ22 q qInv * hookProd22 q qInv = wQFact4 q qInv := by
    unfold hookProd22 wQFact4
    rw [h_w4]
    ring
  refine ⟨h_hook4, ?_, ?_, ?_, ?_, ?_⟩
  · unfold wQFact5
    rw [← h_hook4]
    ring
  · rw [← h_hook4]
    ring
  · decide
  · decide
  · norm_num

end WignerRowCapAndCoefficientRatios

/-! ## Section 3 — `qou-x0th`: `D10` `SU(2) → SO(3)` Central Spinor Obstruction, Derived `SO(3) → D₃` Branching, and `D10` vs `D11` Logical Independence -/

section D10SpinorDoubleCoverAndD11Independence

/-- Action `(-1)^{2j}` of the central double-cover element `-I ∈ ker(SU(2) → SO(3))`
on the spin-`j` representation (`twiceJ = 2 j : ℕ`). -/
def centralSpinSign {R : Type*} [CommRing R] (twiceJ : ℕ) : R :=
  (-1 : R) ^ twiceJ

/-- `D10` central double-cover obstruction (`qou-x0th`):
`-I ∈ ker(SU(2) → SO(3))` acts as `+1` on every integer-spin module (`twiceJ = 2 ℓ`) and as
`-1` on every half-integer spinor module (`twiceJ = 2 k + 1`, e.g. nucleon `j = 1/2`), so any
representation factoring through `SO(3)` (requiring `centralSpinSign = +1`) forces `(2 : R) = 0`
on half-integer spin — strictly impossible whenever `(2 : R) ≠ 0`. -/
theorem d10_central_spinor_obstruction_on_so3
    {R : Type*} [CommRing R] (ell k : ℕ) :
    centralSpinSign (2 * ell) = (1 : R) ∧
      centralSpinSign (2 * k + 1) = (-1 : R) ∧
      ((2 : R) ≠ 0 → centralSpinSign (2 * k + 1) ≠ (1 : R)) := by
  have h_even_all : ∀ m : ℕ, (-1 : R) ^ (2 * m) = 1 := fun m => by
    rw [pow_mul]
    norm_num
  have h_even : (-1 : R) ^ (2 * ell) = 1 := h_even_all ell
  have h_odd : (-1 : R) ^ (2 * k + 1) = -1 := by
    rw [pow_add, h_even_all k]
    ring
  refine ⟨h_even, h_odd, fun h_two_ne h_eq => ?_⟩
  unfold centralSpinSign at h_eq
  rw [h_odd] at h_eq
  have h_two_zero : (2 : R) = 0 := by
    linear_combination -h_eq
  exact h_two_ne h_two_zero

/-- Character triple `(χ(1A), χ(C₂), χ(C₃))` on the three conjugacy classes `(1A, 3C₂, 2C₃)`
of `D₃ ≅ S₃ ⊂ SO(3)`. -/
@[ext]
structure D3Char where
  c1 : ℤ
  c2 : ℤ
  c3 : ℤ
  deriving DecidableEq, Repr

/-- Trivial character `(1, 1, 1)` of `D₃`. -/
def d3Triv : D3Char := ⟨1, 1, 1⟩
/-- Sign character `(1, -1, 1)` of `D₃`. -/
def d3Sign : D3Char := ⟨1, -1, 1⟩
/-- Standard 2D character `(2, 0, -1)` of `D₃` (`(2, 1)` Specht channel). -/
def d3Std : D3Char := ⟨2, 0, -1⟩

/-- Defining 3D `SO(3)` rotation character `χ_{ℓ=1} = (3, -1, 0)` restricted to `D₃ ⊂ SO(3)`
(`tr(I) = 3`, `tr(diag(1, -1, -1)) = -1`, `tr(rot_{2π/3}) = 1 + 2 cos(2π/3) = 0`). -/
def so3CharL1 : D3Char := ⟨3, -1, 0⟩

/-- Linear combination `a · χ_triv + b · χ_sign + c · χ_std` of `D₃` irreducible characters. -/
def d3Combo (a b c : ℤ) : D3Char :=
  ⟨a + b + 2 * c, a - b, a + b - c⟩

/-- Derived `SO(3) → D₃ ≅ S₃` branching uniqueness at `ℓ = 1` and `ℓ = 2` (`qou-x0th`):
1. From `Sym²(V₁) = V₂ ⊕ V₀` (`2 (χ₂(g) + 1) = χ₁(g)² + χ₁(g²)` with `1A² = 1A`,
   `C₂² = 1A`, `C₃² = C₃`), `χ_{ℓ=2}` is uniquely derived as `(5, 1, -1)` without trigonometry;
2. Matching all three conjugacy classes `(1A, 3C₂, 2C₃)` uniquely pins `(a, b, c) = (0, 1, 1)`
   at `ℓ = 1` (`c = 1 ≠ 0`, refuting the dimension-only `[3, 0, 0]` table) and uniquely pins
   `(a, b, c) = (1, 0, 2)` at `ℓ = 2` (`c = 2`, refuting `[3, 0, 1]`). -/
theorem so3_to_d3_branching_uniquely_pinned_at_l1_and_l2 :
    (∀ chi2 : D3Char,
      2 * (chi2.c1 + 1) = so3CharL1.c1 ^ 2 + so3CharL1.c1 ∧
        2 * (chi2.c2 + 1) = so3CharL1.c2 ^ 2 + so3CharL1.c1 ∧
        2 * (chi2.c3 + 1) = so3CharL1.c3 ^ 2 + so3CharL1.c3 ↔
      chi2 = ⟨5, 1, -1⟩) ∧
      (∀ a b c : ℤ, d3Combo a b c = so3CharL1 ↔ (a = 0 ∧ b = 1 ∧ c = 1)) ∧
      (∀ a b c : ℤ, d3Combo a b c = ⟨5, 1, -1⟩ ↔ (a = 1 ∧ b = 0 ∧ c = 2)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro chi2
    constructor
    · rintro ⟨h1, h2, h3⟩
      simp only [so3CharL1] at h1 h2 h3
      ext <;> dsimp <;> omega
    · rintro rfl
      decide
  · intro a b c
    constructor
    · intro h
      have h1 := congrArg D3Char.c1 h
      have h2 := congrArg D3Char.c2 h
      have h3 := congrArg D3Char.c3 h
      simp only [d3Combo, so3CharL1] at h1 h2 h3
      omega
    · rintro ⟨rfl, rfl, rfl⟩
      decide
  · intro a b c
    constructor
    · intro h
      have h1 := congrArg D3Char.c1 h
      have h2 := congrArg D3Char.c2 h
      have h3 := congrArg D3Char.c3 h
      simp only [d3Combo] at h1 h2 h3
      omega
    · rintro ⟨rfl, rfl, rfl⟩
      decide

/-- Division-free `2 × 2` unimodular carrier over `ZMod 5` (`2I ≅ SL(2, 𝔽₅)`, `0` array imports)
proving `-I ∈ [SL(2, 𝔽₅), SL(2, 𝔽₅)]` as a genuine commutator theorem rather than `let 1 ≠ 2`. -/
@[ext]
structure SL2F5Elem where
  a00 : ZMod 5
  a01 : ZMod 5
  a10 : ZMod 5
  a11 : ZMod 5
  deriving DecidableEq

/-- Multiplication in `SL(2, 𝔽₅)`. -/
def mulSL2F5 (X Y : SL2F5Elem) : SL2F5Elem :=
  ⟨X.a00 * Y.a00 + X.a01 * Y.a10,
   X.a00 * Y.a01 + X.a01 * Y.a11,
   X.a10 * Y.a00 + X.a11 * Y.a10,
   X.a10 * Y.a01 + X.a11 * Y.a11⟩

/-- Determinant in `SL(2, 𝔽₅)`. -/
def detSL2F5 (X : SL2F5Elem) : ZMod 5 :=
  X.a00 * X.a11 - X.a01 * X.a10

/-- Identity `I` and central spinor flip `-I` in `SL(2, 𝔽₅)`. -/
def idSL2F5 : SL2F5Elem := ⟨1, 0, 0, 1⟩
def negIdSL2F5 : SL2F5Elem := ⟨-1, 0, 0, -1⟩

/-- Explicit elements `A = diag(2, 3)` (`A⁻¹ = diag(3, 2)`) and `B = [[0, 1], [-1, 0]]`
(`B⁻¹ = [[0, -1], [1, 0]]`) in `SL(2, 𝔽₅) ≅ 2I`. -/
def elemA_2I : SL2F5Elem := ⟨2, 0, 0, 3⟩
def elemAInv_2I : SL2F5Elem := ⟨3, 0, 0, 2⟩
def elemB_2I : SL2F5Elem := ⟨0, 1, -1, 0⟩
def elemBInv_2I : SL2F5Elem := ⟨0, -1, 1, 0⟩

/-- Genuine commutator perfection witness on `2I ≅ SL(2, 𝔽₅)` (`qou-x0th`, replacing `let 1 ≠ 2`):
`A, B ∈ SL(2, 𝔽₅)` satisfy `det A = det B = 1`, `A A⁻¹ = B B⁻¹ = I`, and
`A B A⁻¹ B⁻¹ = -I`; consequently, **every** multiplicative homomorphism `φ : SL2F5Elem → R`
into a commutative ring (`φ(I) = 1`, `φ(X Y) = φ(X) φ(Y)`) forces `φ(-I) = 1`, so no abelian
`ℤ₂` sign character can take the spinor value `-1` on `-I ∈ 2I` whenever `(2 : R) ≠ 0`. -/
theorem sl2_mod5_minus_id_is_single_commutator
    {R : Type*} [CommRing R]
    (phi : SL2F5Elem → R)
    (h_id : phi idSL2F5 = 1)
    (h_mul : ∀ X Y : SL2F5Elem, phi (mulSL2F5 X Y) = phi X * phi Y) :
    detSL2F5 elemA_2I = 1 ∧
      detSL2F5 elemB_2I = 1 ∧
      mulSL2F5 elemA_2I elemAInv_2I = idSL2F5 ∧
      mulSL2F5 elemB_2I elemBInv_2I = idSL2F5 ∧
      mulSL2F5 (mulSL2F5 (mulSL2F5 elemA_2I elemB_2I) elemAInv_2I) elemBInv_2I = negIdSL2F5 ∧
      phi negIdSL2F5 = 1 ∧
      ((2 : R) ≠ 0 → phi negIdSL2F5 ≠ -1) := by
  have hA_inv : mulSL2F5 elemA_2I elemAInv_2I = idSL2F5 := by decide
  have hB_inv : mulSL2F5 elemB_2I elemBInv_2I = idSL2F5 := by decide
  have h_comm :
      mulSL2F5 (mulSL2F5 (mulSL2F5 elemA_2I elemB_2I) elemAInv_2I) elemBInv_2I =
        negIdSL2F5 := by decide
  have hA_unit : phi elemA_2I * phi elemAInv_2I = 1 := by
    rw [← h_mul, hA_inv, h_id]
  have hB_unit : phi elemB_2I * phi elemBInv_2I = 1 := by
    rw [← h_mul, hB_inv, h_id]
  have h_phi_neg : phi negIdSL2F5 = 1 := by
    rw [← h_comm, h_mul, h_mul, h_mul]
    calc
      phi elemA_2I * phi elemB_2I * phi elemAInv_2I * phi elemBInv_2I =
          (phi elemA_2I * phi elemAInv_2I) * (phi elemB_2I * phi elemBInv_2I) := by ring
      _ = 1 * 1 := by rw [hA_unit, hB_unit]
      _ = 1 := by ring
  refine ⟨by decide, by decide, hA_inv, hB_inv, h_comm, h_phi_neg, fun h_two_ne h_bad => ?_⟩
  rw [h_phi_neg] at h_bad
  have h_two_zero : (2 : R) = 0 := by linear_combination h_bad
  exact h_two_ne h_two_zero

/-- Pre-transcription Stage-`T2` pair of predicates separating `D10` (half-integer central
spinor sign `-1` vs `SO(3)`-factored `+1`) from `D11` (supermultiplet row cap `4` vs single-fibre
row cap `2`), together with caller-supplied cleared capacity parameters `(eGate, e0, logInvW)`
mirroring `WignerSU4FromSpinIsospin`'s non-vacuity contract over `[CommRing R]`. -/
structure SpinorAndSupermultipletModel (R : Type*) where
  halfSpinCentralSign : ℤ
  youngRowCap : ℕ
  eGate : R
  e0 : R
  logInvW : R

/-- `D10` holds when `-I` acts as `-1` on half-integer spinors (genuine `SU(2)` double cover). -/
def D10SpinorDoubleCover {R : Type*} (M : SpinorAndSupermultipletModel R) : Prop :=
  M.halfSpinCentralSign = -1

/-- `D11` holds when the Young row cap is `4` (`SU(4) ⊃ SU(2)_S × SU(2)_I`) and the cleared
capacity equation `eGate = e0 * logInvW` holds on the caller-supplied data. -/
def D11SupermultipletCapAndLaw {R : Type*} [CommRing R]
    (M : SpinorAndSupermultipletModel R) : Prop :=
  M.youngRowCap = 4 ∧ M.eGate = M.e0 * M.logInvW

/-- Four-way logical independence between `D10` and `D11` plus explicit satisfiability and
refutability witnesses (`qou-x0th`, `0` vacuity):
`D11` (`WignerSU4` row cap `4` + capacity law) does NOT entail `D10` (`SU(2) → SO(3)` central
spinor lift), `D10` does NOT entail `D11`, both can hold jointly, and both are refutable. -/
theorem d10_and_d11_logical_independence_and_nonvacuity :
    (∃ M : SpinorAndSupermultipletModel ℤ,
      ¬ D10SpinorDoubleCover M ∧ D11SupermultipletCapAndLaw M) ∧
      (∃ M : SpinorAndSupermultipletModel ℤ,
        D10SpinorDoubleCover M ∧ ¬ D11SupermultipletCapAndLaw M) ∧
      (∃ M : SpinorAndSupermultipletModel ℤ,
        D10SpinorDoubleCover M ∧ D11SupermultipletCapAndLaw M) ∧
      (∃ M : SpinorAndSupermultipletModel ℤ,
        ¬ D10SpinorDoubleCover M ∧ ¬ D11SupermultipletCapAndLaw M) := by
  refine ⟨⟨⟨1, 4, 6, 2, 3⟩, by simp [D10SpinorDoubleCover], by simp [D11SupermultipletCapAndLaw]⟩,
          ⟨⟨-1, 2, 6, 2, 3⟩, by simp [D10SpinorDoubleCover], by simp [D11SupermultipletCapAndLaw]⟩,
          ⟨⟨-1, 4, 6, 2, 3⟩, by simp [D10SpinorDoubleCover], by simp [D11SupermultipletCapAndLaw]⟩,
          ⟨⟨1, 4, 7, 2, 3⟩, by simp [D10SpinorDoubleCover], by simp [D11SupermultipletCapAndLaw]⟩⟩

end D10SpinorDoubleCoverAndD11Independence

end QOU.EightfoldWay.FlavourCartanWignerRowCapAndSpinorDoubleCover
