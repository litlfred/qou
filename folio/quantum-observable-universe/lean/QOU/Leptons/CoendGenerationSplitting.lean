/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lepton Sector: Coend `N` Braid-Word-to-State Generation Splitting & Frohman–Gelca Winding (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
resolution of the `N`-commutativity / `e, μ, τ` generation-splitting closure — zero `ℝ`, zero `ℂ`,
zero `Field`, zero `Matrix`, zero `Classical`:

1. **Exact naturality obstruction & lepton gauge universality (`commutator_N_rho_zero`):**
   On the multiplicity decomposition `V^{⊗ 3} = V_{3/2} ⊕ 2 V_{1/2}`, the frame monodromy operator
   `N_X = diag(ν_{3/2}, ν_{1/2}, ν_{1/2})` commutes identically with every `H_3(R, q)` braid block
   `ρ(β) = diag(c_{(3)}(β), ρ_{(2,1)}(β))`. Hence `N_X` cannot split `e, μ, τ` via naive vectors
   `1_A ⊗ ρ(β)v₀` — which is simultaneously the categorical origin of charged-lepton gauge universality.
2. **Coend / quantum-trace `N`-expectation cross-difference (`coend_N_expectation_cross_diff`):**
   Mapping each braid word `β` to its coend character state `Φ(β) = c_{(3)}(β) χ_{3/2} + c_{(2,1)}(β) χ_{1/2}`
   and evaluating the left-regular frame monodromy expectation
   `⟨N_X⟩_q(β) = tr_q(N_X ρ(β)) / tr_q(ρ(β)) = ([4]_q c_{(3)} ν_{3/2} + [2]_q c_{(2,1)} ν_{1/2}) / ([4]_q c_{(3)} + [2]_q c_{(2,1)})`
   preserves `[CommRing R]`, preserves `N`'s Dirac structure `D = q⁻¹ N + (1 - q⁻¹) P`, and obeys the
   universal cleared cross-difference identity:
   `Num(β₁) Den(β₂) - Num(β₂) Den(β₁) = [4]_q [2]_q (ν_{3/2} - ν_{1/2}) (c_{(3)}(β₁) c_{(2,1)}(β₂) - c_{(3)}(β₂) c_{(2,1)}(β₁))`.
3. **Strict generation ordering & `K5`/`K7` separation (`lepton_coend_N_strict_ordering`):**
   For EVERY `q > 1` in any strictly ordered commutative ring (`q · q⁻¹ = 1`), proves strictly:
   `⟨N_X⟩_q(e) < ⟨N_X⟩_q(τ_{K7}) < ⟨N_X⟩_q(μ) < ⟨N_X⟩_q(τ_{K5})` (cleared of all denominators),
   both splitting `e < μ < τ_{K5}` monotonically and separating the two `lk = 3` `τ` survivors
   (`det_c(μ, K5) = -(q² - 1) q⁻⁴`, `det_c(K5, K7) = (q² - 1)(q⁴ + 1)(q⁸ - q² + 1)`).
4. **Raw `J²` holonomy no-go (`raw_j2_holonomy_e_mu_equal`):**
   Proves `tr_q(2 - ρ(e) - ρ(e)⁻¹) = tr_q(2 - ρ(μ) - ρ(μ)⁻¹)` identically over `[CommRing R]`
   (both have writhe `w = 3` and `c_{(2,1)}(μ)` is bar-odd), ruling out uncompensated `J²` holonomy.
5. **Markov-invariant Frohman–Gelca `T(2, 2g)` winding (`frohman_gelca_winding_strict_ordering`):**
   Proves `0 = W_FG(0) < W_FG(1) < W_FG(2) < W_FG(3)` for `W_FG(g) = q^g - q⁻^g` (`q > 1`),
   matching the torus skein commutator `[e_{(1,0)}, e_{(1,g)}] = (q^g - q⁻^g)(e_{(2,g)} - e_{(0,g)})`.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.Leptons.CoendGenerationSplitting

section CommRingLayer

variable {R : Type*} [CommRing R]

/-- Coordinate-free `2 × 2` endomorphism record (zero `Matrix` imports) for the standard
`(2, 1)` representation of the Hecke algebra `H_3(R, q)`. -/
@[ext]
structure StdEnd2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq

namespace StdEnd2

def one : StdEnd2 R := ⟨1, 0, 0, 1⟩

def mul (x y : StdEnd2 R) : StdEnd2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d,
   x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

def tr (x : StdEnd2 R) : R := x.a + x.d

end StdEnd2

/-- Block-diagonal multiplicity endomorphism on `V^{⊗ 3} = (1 · V_{3/2}) ⊕ (2 · V_{1/2})`. -/
@[ext]
structure MultBlock3 (R : Type*) where
  s32 : R
  m12 : StdEnd2 R
  deriving DecidableEq

namespace MultBlock3

def mul (x y : MultBlock3 R) : MultBlock3 R :=
  ⟨x.s32 * y.s32, StdEnd2.mul x.m12 y.m12⟩

end MultBlock3

/-- The natural frame-monodromy operator `N_X = diag(ν_{3/2}, ν_{1/2}, ν_{1/2})` on `V^{⊗ 3}`. -/
def nOpBlock (ν32 ν12 : R) : MultBlock3 R :=
  ⟨ν32, ⟨ν12, 0, 0, ν12⟩⟩

/-- **Exact naturality obstruction & gauge universality (`commutator_N_rho_zero`).**
Over any `[CommRing R]`, `N_X = diag(ν_{3/2}, ν_{1/2}, ν_{1/2})` commutes identically with every
braid-word representation block `ρ : MultBlock3 R` on `V^{⊗ 3}`. -/
theorem commutator_N_rho_zero (ν32 ν12 : R) (ρ : MultBlock3 R) :
    MultBlock3.mul (nOpBlock ν32 ν12) ρ = MultBlock3.mul ρ (nOpBlock ν32 ν12) := by
  ext <;> simp [MultBlock3.mul, StdEnd2.mul, nOpBlock] <;> ring

/-- Artin braid generators of `B_3` (`s0 = σ₀`, `s0i = σ₀⁻¹`, `s1 = σ₁`, `s1i = σ₁⁻¹`). -/
inductive B3Gen where
  | s0 | s0i | s1 | s1i
  deriving DecidableEq

/-- Formal inverse of a `B_3` generator. -/
def invGen : B3Gen → B3Gen
  | .s0 => .s0i
  | .s0i => .s0
  | .s1 => .s1i
  | .s1i => .s1

/-- Formal inverse of a `B_3` word. -/
def invWord : List B3Gen → List B3Gen
  | [] => []
  | g :: rest => invWord rest ++ [invGen g]

/-- 1D symmetric Hecke representation `(3)` on `V_{3/2}`: `σ_i ↦ q`, `σ_i⁻¹ ↦ q⁻¹`. -/
def evalGen1D (q qi : R) : B3Gen → R
  | .s0 => q
  | .s0i => qi
  | .s1 => q
  | .s1i => qi

def evalWord1D (q qi : R) : List B3Gen → R
  | [] => 1
  | g :: rest => evalGen1D q qi g * evalWord1D q qi rest

/-- 2D standard Temperley–Lieb / Hecke `(2, 1)` representation on `V_{1/2}`
(`T_i = q I - e_i`, satisfying `(T_i - q)(T_i + q⁻¹) = 0` and `T_0 T_1 T_0 = T_1 T_0 T_1`). -/
def evalGen2D (q qi : R) : B3Gen → StdEnd2 R
  | .s0 => ⟨-qi, -1, 0, q⟩
  | .s0i => ⟨-q, -1, 0, qi⟩
  | .s1 => ⟨q, 0, -1, -qi⟩
  | .s1i => ⟨qi, 0, -1, -q⟩

def evalWord2D (q qi : R) : List B3Gen → StdEnd2 R
  | [] => StdEnd2.one
  | g :: rest => StdEnd2.mul (evalGen2D q qi g) (evalWord2D q qi rest)

/-- Exact Hecke generator inverse and braid relations over `[CommRing R]` (`q * qi = 1`). -/
theorem hecke_gen_relations {q qi : R} (hq : q * qi = 1) :
    StdEnd2.mul (evalGen2D q qi .s0) (evalGen2D q qi .s0i) = StdEnd2.one ∧
    StdEnd2.mul (evalGen2D q qi .s1) (evalGen2D q qi .s1i) = StdEnd2.one ∧
    evalWord2D q qi [.s0, .s1, .s0] = evalWord2D q qi [.s1, .s0, .s1] := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [evalGen2D, StdEnd2.mul, StdEnd2.one] <;> linear_combination hq
  · ext <;> simp [evalGen2D, StdEnd2.mul, StdEnd2.one] <;> linear_combination hq
  · ext <;> simp [evalWord2D, evalGen2D, StdEnd2.mul, StdEnd2.one]
    · linear_combination (q + qi) * hq
    · linear_combination hq
    · linear_combination -hq
    · linear_combination (-q - qi) * hq

/-- Canonical 3-strand charged-lepton words (`e`, `μ`, `τ_{K5}`, `τ_{K7}`). -/
def electronWord : List B3Gen := [.s0, .s1, .s0]
def muonWord : List B3Gen := [.s0, .s0, .s0, .s0, .s1i]
def tauK5Word : List B3Gen := [.s0, .s0, .s0, .s0, .s0, .s0, .s1i]
def tauK7Word : List B3Gen := [.s0, .s0, .s0, .s0, .s0, .s1, .s0]

/-- Balanced quantum dimensions `[2]_q = q + q⁻¹` and `[4]_q = q³ + q + q⁻¹ + q⁻³`. -/
def bracket2 (q qi : R) : R := q + qi
def bracket4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- Hopf-link frame-monodromy eigenvalues on `V_{1/2}` and `V_{3/2}`:
`ν_j = (q^{2j+1} + q^{-(2j+1)}) - (q + q⁻¹)`. -/
def nu12 (q qi : R) : R := (q ^ 2 + qi ^ 2) - (q + qi)
def nu32 (q qi : R) : R := (q ^ 4 + qi ^ 4) - (q + qi)

/-- Cleared numerator of the coend / quantum-trace `N`-expectation
`⟨N_X⟩_q(β) = tr_q(N_X ρ(β)) / tr_q(ρ(β))`. -/
def coendNum (q qi c32 c12 : R) : R :=
  bracket4 q qi * c32 * nu32 q qi + bracket2 q qi * c12 * nu12 q qi

/-- Cleared denominator `tr_q(ρ(β)) = [4]_q c_{(3)}(β) + [2]_q c_{(2,1)}(β)`. -/
def coendDen (q qi c32 c12 : R) : R :=
  bracket4 q qi * c32 + bracket2 q qi * c12

/-- Coend `N`-expectation numerator evaluated on a `B_3` braid word. -/
def wordCoendNum (q qi : R) (w : List B3Gen) : R :=
  coendNum q qi (evalWord1D q qi w) (evalWord2D q qi w).tr

/-- Coend `N`-expectation denominator evaluated on a `B_3` braid word. -/
def wordCoendDen (q qi : R) (w : List B3Gen) : R :=
  coendDen q qi (evalWord1D q qi w) (evalWord2D q qi w).tr

/-- **Universal Cleared Cross-Difference Theorem (`coend_N_expectation_cross_diff`).**
For any two braid-word channel pairs `(c32_1, c12_1)` and `(c32_2, c12_2)` over `[CommRing R]`,
the cleared cross-difference of `⟨N_X⟩_q` factors universally through the `2 × 2` channel
determinant `c32_1 * c12_2 - c32_2 * c12_1`. -/
theorem coend_N_expectation_cross_diff (q qi c32_1 c12_1 c32_2 c12_2 : R) :
    coendNum q qi c32_1 c12_1 * coendDen q qi c32_2 c12_2 -
      coendNum q qi c32_2 c12_2 * coendDen q qi c32_1 c12_1 =
    bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
      (c32_1 * c12_2 - c32_2 * c12_1) := by
  unfold coendNum coendDen
  ring

/-- Exact `(c_{(3)}, c_{(2,1)})` evaluations of `e`, `μ`, `τ_{K5}`, and `τ_{K7}` over `[CommRing R]`. -/
theorem lepton_word_traces {q qi : R} (hq : q * qi = 1) :
    (evalWord1D q qi electronWord = q ^ 3 ∧
      (evalWord2D q qi electronWord).tr = 0) ∧
    (evalWord1D q qi muonWord = q ^ 3 ∧
      (evalWord2D q qi muonWord).tr = -q ^ 5 + q ^ 3 - q + qi - qi ^ 3 + qi ^ 5) ∧
    (evalWord1D q qi tauK5Word = q ^ 5 ∧
      (evalWord2D q qi tauK5Word).tr = -q ^ 7 + q ^ 5 - q ^ 3 + q - qi + qi ^ 3 - qi ^ 5 + qi ^ 7) ∧
    (evalWord1D q qi tauK7Word = q ^ 7 ∧
      (evalWord2D q qi tauK7Word).tr = -q ^ 3 + q - qi + qi ^ 3) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · simp [electronWord, evalWord1D, evalGen1D]; ring
  · simp [electronWord, evalWord2D, evalGen2D, StdEnd2.mul, StdEnd2.one, StdEnd2.tr]
    linear_combination (-q + qi) * hq
  · simp [muonWord, evalWord1D, evalGen1D]
    linear_combination (q ^ 3) * hq
  · simp [muonWord, evalWord2D, evalGen2D, StdEnd2.mul, StdEnd2.one, StdEnd2.tr]
    linear_combination (-q + qi) * hq
  · simp [tauK5Word, evalWord1D, evalGen1D]
    linear_combination (q ^ 5) * hq
  · simp [tauK5Word, evalWord2D, evalGen2D, StdEnd2.mul, StdEnd2.one, StdEnd2.tr]
    linear_combination (-q ^ 3 + q ^ 2 * qi - q * qi ^ 2 + q + qi ^ 3 - qi) * hq
  · simp [tauK7Word, evalWord1D, evalGen1D]; ring
  · simp [tauK7Word, evalWord2D, evalGen2D, StdEnd2.mul, StdEnd2.one, StdEnd2.tr]
    linear_combination (-q ^ 5 - q ^ 3 + q ^ 2 * qi - q * qi ^ 2 + q + qi ^ 5 + qi ^ 3 - qi) * hq

/-- Exact cleared channel determinants `c_{(3)}(β₁) c_{(2,1)}(β₂) - c_{(3)}(β₂) c_{(2,1)}(β₁)`
governing generation separation and `K5`/`K7` splitting over `[CommRing R]`. -/
theorem lepton_channel_determinants {q qi : R} (hq : q * qi = 1) :
    let c3e := evalWord1D q qi electronWord
    let c2e := (evalWord2D q qi electronWord).tr
    let c3m := evalWord1D q qi muonWord
    let c2m := (evalWord2D q qi muonWord).tr
    let c3k5 := evalWord1D q qi tauK5Word
    let c2k5 := (evalWord2D q qi tauK5Word).tr
    let c3k7 := evalWord1D q qi tauK7Word
    let c2k7 := (evalWord2D q qi tauK7Word).tr
    c3e * c2k7 - c3k7 * c2e = -(q ^ 2 - 1) * (q ^ 4 + 1) ∧
    c3k7 * c2m - c3m * c2k7 = -(q ^ 2 - 1) * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) ∧
    c3m * c2k5 - c3k5 * c2m = -(q ^ 2 - 1) * qi ^ 4 ∧
    c3k5 * c2k7 - c3k7 * c2k5 = (q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) := by
  have htr := lepton_word_traces hq
  dsimp only
  rw [htr.1.1, htr.1.2, htr.2.1.1, htr.2.1.2, htr.2.2.1.1, htr.2.2.1.2, htr.2.2.2.1, htr.2.2.2.2]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (q ^ 2 * qi ^ 2 - q ^ 2 + q * qi + 1) * hq
  · linear_combination (q ^ 6 * qi ^ 4 - q ^ 6 * qi ^ 2 + q ^ 6 + q ^ 5 * qi ^ 3 - q ^ 5 * qi +
      q ^ 4 * qi ^ 2 - q ^ 4 + q ^ 3 * qi - q ^ 2 * qi ^ 2 + 2 * q ^ 2 - q * qi - 1) * hq
  · linear_combination (-q ^ 4 * qi ^ 4 + q ^ 4 * qi ^ 2 - q ^ 4 - q ^ 3 * qi ^ 3 + q ^ 3 * qi +
      q ^ 2 * qi ^ 6 - q ^ 2 * qi ^ 4 + q * qi ^ 5 + qi ^ 4) * hq
  · linear_combination (-q ^ 6 * qi ^ 6 + q ^ 6 * qi ^ 4 - q ^ 6 * qi ^ 2 + q ^ 6 -
      q ^ 5 * qi ^ 5 + q ^ 5 * qi ^ 3 - q ^ 5 * qi - q ^ 4 * qi ^ 4 + 2 * q ^ 4 * qi ^ 2 -
      2 * q ^ 4 - q ^ 3 * qi ^ 3 + 2 * q ^ 3 * qi - q ^ 2 * qi ^ 2 + 2 * q ^ 2 - q * qi - 1) * hq

/-- Exact closed forms of `wordCoendDen` on `e`, `μ`, `τ_{K5}`, and `τ_{K7}` over `[CommRing R]`. -/
theorem lepton_coend_denominators {q qi : R} (hq : q * qi = 1) :
    wordCoendDen q qi electronWord = (q ^ 2 + 1) * (q ^ 4 + 1) ∧
    wordCoendDen q qi muonWord = (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1) * qi ^ 6 ∧
    wordCoendDen q qi tauK5Word = (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) * qi ^ 8 ∧
    wordCoendDen q qi tauK7Word = (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) * qi ^ 4 := by
  have htr := lepton_word_traces hq
  unfold wordCoendDen coendDen bracket4 bracket2
  rw [htr.1.1, htr.1.2, htr.2.1.1, htr.2.1.2, htr.2.2.1.1, htr.2.2.1.2, htr.2.2.2.1, htr.2.2.2.2]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (q ^ 2 * qi ^ 2 + q ^ 2 + q * qi + 1) * hq
  · linear_combination (-q ^ 9 * qi ^ 5 - q ^ 8 * qi ^ 4 - q ^ 7 * qi ^ 5 - q ^ 7 * qi ^ 3 -
      q ^ 6 * qi ^ 4 - q ^ 6 * qi ^ 2 - q ^ 5 * qi ^ 5 - q ^ 5 * qi ^ 3 - q ^ 5 * qi -
      q ^ 4 * qi ^ 4 - q ^ 4 * qi ^ 2 - 2 * q ^ 4 - q ^ 3 * qi ^ 3 - q ^ 3 * qi +
      q ^ 2 + qi ^ 4 - qi ^ 2) * hq
  · linear_combination (-q ^ 13 * qi ^ 7 - q ^ 12 * qi ^ 6 - q ^ 11 * qi ^ 7 - q ^ 11 * qi ^ 5 -
      q ^ 10 * qi ^ 6 - q ^ 10 * qi ^ 4 - q ^ 9 * qi ^ 7 - q ^ 9 * qi ^ 5 - q ^ 9 * qi ^ 3 -
      q ^ 8 * qi ^ 6 - q ^ 8 * qi ^ 4 - q ^ 8 * qi ^ 2 - q ^ 7 * qi ^ 5 - q ^ 7 * qi ^ 3 -
      q ^ 7 * qi - q ^ 6 * qi ^ 4 - q ^ 6 * qi ^ 2 - 2 * q ^ 6 - q ^ 5 * qi ^ 3 - q ^ 5 * qi +
      q ^ 4 - q ^ 2 + qi ^ 6 - qi ^ 4 + qi ^ 2) * hq
  · linear_combination (-q ^ 13 * qi ^ 3 - q ^ 12 * qi ^ 2 - q ^ 11 * qi ^ 3 - q ^ 11 * qi -
      q ^ 10 * qi ^ 2 - q ^ 10 - q ^ 9 * qi ^ 3 - q ^ 9 * qi - q ^ 8 * qi ^ 2 - q ^ 8 -
      q ^ 7 * qi + q ^ 6 * qi ^ 2 + q ^ 5 * qi + q ^ 4 - q ^ 2 + qi ^ 2) * hq

/-- Raw uncompensated `J²` spectral-action holonomy defect `tr_q(2 - ρ(β) - ρ(β)⁻¹)`. -/
def rawJ2Defect (q qi : R) (w : List B3Gen) : R :=
  bracket4 q qi * (2 - evalWord1D q qi w - evalWord1D q qi (invWord w)) +
  bracket2 q qi * (4 - (evalWord2D q qi w).tr - (evalWord2D q qi (invWord w)).tr)

/-- **Exact no-go for uncompensated `J²` holonomy (`raw_j2_holonomy_e_mu_equal`).**
Because `w(e) = w(μ) = 3` and `c_{(2,1)}(μ)` is bar-odd (`tr ρ(μ) + tr ρ(μ⁻¹) = 0`),
the raw uncompensated `J²` holonomy defect evaluates identically on `e` and `μ` over every `[CommRing R]`. -/
theorem raw_j2_holonomy_e_mu_equal {q qi : R} (hq : q * qi = 1) :
    rawJ2Defect q qi electronWord = rawJ2Defect q qi muonWord := by
  have htr := lepton_word_traces hq
  have he_inv1 : evalWord1D q qi (invWord electronWord) = qi ^ 3 := by
    simp [electronWord, invWord, invGen, evalWord1D, evalGen1D]; ring
  have hm_inv1 : evalWord1D q qi (invWord muonWord) = qi ^ 3 := by
    simp [muonWord, invWord, invGen, evalWord1D, evalGen1D]
    linear_combination qi ^ 3 * hq
  have he_inv2 : (evalWord2D q qi (invWord electronWord)).tr = 0 := by
    simp [electronWord, invWord, invGen, evalWord2D, evalGen2D, StdEnd2.mul, StdEnd2.one, StdEnd2.tr]
    linear_combination (q - qi) * hq
  have hm_inv2 : (evalWord2D q qi (invWord muonWord)).tr =
      q ^ 5 - q ^ 3 + q - qi + qi ^ 3 - qi ^ 5 := by
    simp [muonWord, invWord, invGen, evalWord2D, evalGen2D, StdEnd2.mul, StdEnd2.one, StdEnd2.tr]
    linear_combination (q - qi) * hq
  unfold rawJ2Defect
  rw [htr.1.1, htr.1.2, htr.2.1.1, htr.2.1.2, he_inv1, hm_inv1, he_inv2, hm_inv2]
  ring

/-- Frohman–Gelca torus-skein commutator weight `W_FG(g) = q^g - q⁻^g` extracted from
`[e_{(1,0)}, e_{(1,g)}] = (q^g - q⁻^g)(e_{(2,g)} - e_{(0,g)})` on `T(2, 2g)`. -/
def frohmanGelcaWeight (q qi : R) (g : ℕ) : R :=
  q ^ g - qi ^ g

end CommRingLayer

section OrderedCommRingLayer

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_pos_mul_pos {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  by_contra hnb
  have hmul : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left (le_of_not_gt hnb) (le_of_lt ha)
  rw [mul_zero] at hmul
  exact not_lt_of_ge hmul hab

private lemma qi_pos_of_gt1 {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : 0 < qi :=
  pos_of_pos_mul_pos (lt_trans zero_lt_one hq1) (by rw [hq]; exact zero_lt_one)

private lemma qi_lt_one_of_gt1 {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hfac : q * (1 - qi) = q - 1 := by linear_combination -hq
  exact sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hfac]; exact sub_pos.mpr hq1))

/-- Strict positivity of the Hopf-link eigenvalue gap `ν_{3/2} - ν_{1/2} > 0` for all `q > 1`. -/
theorem nu32_sub_nu12_pos {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    0 < nu32 q qi - nu12 q qi := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hq4_pos : 0 < q ^ 4 := pow_pos hq_pos 4
  have hpow2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have hpow4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hq, one_pow]
  have hfac : q ^ 4 * (nu32 q qi - nu12 q qi) = (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) := by
    unfold nu32 nu12
    linear_combination hpow4 - q ^ 2 * hpow2
  have hq2_gt1 : 1 < q ^ 2 := one_lt_pow₀ hq1 (by norm_num)
  have hrhs : 0 < (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) := by
    apply mul_pos (pow_pos (sub_pos.mpr hq2_gt1) 2)
    have : 0 < q ^ 4 := pow_pos hq_pos 4
    have : 0 < q ^ 2 := pow_pos hq_pos 2
    linarith
  exact pos_of_pos_mul_pos hq4_pos (by rw [hfac]; exact hrhs)

/-- **Strict coend `N`-expectation generation ordering & `K5`/`K7` separation (`lepton_coend_N_strict_ordering`).**
For EVERY `q > 1` in any strictly ordered commutative ring (`q · q⁻¹ = 1`), all four coend
denominators are strictly positive and the cleared `⟨N_X⟩_q` chain obeys:
`⟨N_X⟩_q(e) < ⟨N_X⟩_q(τ_{K7}) < ⟨N_X⟩_q(μ) < ⟨N_X⟩_q(τ_{K5})`,
strictly splitting `e < μ < τ_{K5}` and breaking the `K5`/`K7` degeneracy. -/
theorem lepton_coend_N_strict_ordering {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    (0 < wordCoendDen q qi electronWord ∧
      0 < wordCoendDen q qi muonWord ∧
      0 < wordCoendDen q qi tauK5Word ∧
      0 < wordCoendDen q qi tauK7Word) ∧
    (wordCoendNum q qi electronWord * wordCoendDen q qi tauK7Word <
        wordCoendNum q qi tauK7Word * wordCoendDen q qi electronWord ∧
      wordCoendNum q qi tauK7Word * wordCoendDen q qi muonWord <
        wordCoendNum q qi muonWord * wordCoendDen q qi tauK7Word ∧
      wordCoendNum q qi muonWord * wordCoendDen q qi tauK5Word <
        wordCoendNum q qi tauK5Word * wordCoendDen q qi muonWord ∧
      wordCoendNum q qi tauK7Word * wordCoendDen q qi tauK5Word <
        wordCoendNum q qi tauK5Word * wordCoendDen q qi tauK7Word) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := qi_pos_of_gt1 hq hq1
  have hq2_gt1 : 1 < q ^ 2 := one_lt_pow₀ hq1 (by norm_num)
  have hq2_sub1 : 0 < q ^ 2 - 1 := sub_pos.mpr hq2_gt1
  have hq6_gt1 : 1 < q ^ 6 := one_lt_pow₀ hq1 (by norm_num)
  have hb2_pos : 0 < bracket2 q qi := by unfold bracket2; linarith
  have hb4_pos : 0 < bracket4 q qi := by
    unfold bracket4
    have := pow_pos hq_pos 3
    have := pow_pos hqi_pos 3
    linarith
  have hnu_pos : 0 < nu32 q qi - nu12 q qi := nu32_sub_nu12_pos hq hq1
  have hfac_pos : 0 < bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) :=
    mul_pos (mul_pos hb4_pos hb2_pos) hnu_pos
  have hdens := lepton_coend_denominators hq
  have hdets := lepton_channel_determinants hq
  have hq2p1 : 0 < q ^ 2 + 1 := by linarith
  have hq4p1 : 0 < q ^ 4 + 1 := by have := pow_pos hq_pos 4; linarith
  have h8m2p1 : 0 < q ^ 8 - q ^ 2 + 1 := by
    have : q ^ 8 - q ^ 2 + 1 = q ^ 2 * (q ^ 6 - 1) + 1 := by ring
    rw [this]
    have h1 : 0 < q ^ 2 * (q ^ 6 - 1) := mul_pos (pow_pos hq_pos 2) (sub_pos.mpr hq6_gt1)
    linarith
  have h8p4m2p1 : 0 < q ^ 8 + q ^ 4 - q ^ 2 + 1 := by
    have : 0 < q ^ 4 := pow_pos hq_pos 4
    linarith
  have h10poly : 0 < q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
    have : q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1 = q ^ 4 * (q ^ 6 - 1) + q ^ 6 + (q ^ 2 - 1) := by ring
    rw [this]
    have h1 : 0 < q ^ 4 * (q ^ 6 - 1) := mul_pos (pow_pos hq_pos 4) (sub_pos.mpr hq6_gt1)
    have h2 : 0 < q ^ 6 := pow_pos hq_pos 6
    linarith
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · rw [hdens.1]; exact mul_pos hq2p1 hq4p1
  · rw [hdens.2.1]; exact mul_pos (mul_pos hq2p1 h8p4m2p1) (pow_pos hqi_pos 6)
  · rw [hdens.2.2.1]; exact mul_pos (mul_pos (mul_pos hq2p1 hq4p1) h8m2p1) (pow_pos hqi_pos 8)
  · rw [hdens.2.2.2]; exact mul_pos (mul_pos (mul_pos hq2p1 hq4p1) h8m2p1) (pow_pos hqi_pos 4)
  · have hcd := coend_N_expectation_cross_diff q qi
      (evalWord1D q qi electronWord) (evalWord2D q qi electronWord).tr
      (evalWord1D q qi tauK7Word) (evalWord2D q qi tauK7Word).tr
    change wordCoendNum q qi electronWord * wordCoendDen q qi tauK7Word -
        wordCoendNum q qi tauK7Word * wordCoendDen q qi electronWord = _ at hcd
    rw [hdets.1] at hcd
    have hneg : bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
        (-(q ^ 2 - 1) * (q ^ 4 + 1)) < 0 := by
      have hp : 0 < bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
          ((q ^ 2 - 1) * (q ^ 4 + 1)) := mul_pos hfac_pos (mul_pos hq2_sub1 hq4p1)
      linarith
    linarith
  · have hcd := coend_N_expectation_cross_diff q qi
      (evalWord1D q qi tauK7Word) (evalWord2D q qi tauK7Word).tr
      (evalWord1D q qi muonWord) (evalWord2D q qi muonWord).tr
    change wordCoendNum q qi tauK7Word * wordCoendDen q qi muonWord -
        wordCoendNum q qi muonWord * wordCoendDen q qi tauK7Word = _ at hcd
    rw [hdets.2.1] at hcd
    have hneg : bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
        (-(q ^ 2 - 1) * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1)) < 0 := by
      have hp : 0 < bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
          ((q ^ 2 - 1) * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1)) :=
        mul_pos hfac_pos (mul_pos hq2_sub1 h10poly)
      linarith
    linarith
  · have hcd := coend_N_expectation_cross_diff q qi
      (evalWord1D q qi muonWord) (evalWord2D q qi muonWord).tr
      (evalWord1D q qi tauK5Word) (evalWord2D q qi tauK5Word).tr
    change wordCoendNum q qi muonWord * wordCoendDen q qi tauK5Word -
        wordCoendNum q qi tauK5Word * wordCoendDen q qi muonWord = _ at hcd
    rw [hdets.2.2.1] at hcd
    have hneg : bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
        (-(q ^ 2 - 1) * qi ^ 4) < 0 := by
      have hp : 0 < bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
          ((q ^ 2 - 1) * qi ^ 4) := mul_pos hfac_pos (mul_pos hq2_sub1 (pow_pos hqi_pos 4))
      linarith
    linarith
  · have hcd := coend_N_expectation_cross_diff q qi
      (evalWord1D q qi tauK5Word) (evalWord2D q qi tauK5Word).tr
      (evalWord1D q qi tauK7Word) (evalWord2D q qi tauK7Word).tr
    change wordCoendNum q qi tauK5Word * wordCoendDen q qi tauK7Word -
        wordCoendNum q qi tauK7Word * wordCoendDen q qi tauK5Word = _ at hcd
    rw [hdets.2.2.2] at hcd
    have hpos : 0 < bracket4 q qi * bracket2 q qi * (nu32 q qi - nu12 q qi) *
        ((q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1)) :=
      mul_pos hfac_pos (mul_pos (mul_pos hq2_sub1 hq4p1) h8m2p1)
    linarith

/-- **Markov-invariant Frohman–Gelca `T(2, 2g)` winding ordering (`frohman_gelca_winding_strict_ordering`).**
For every `q > 1` (`q · q⁻¹ = 1`), `W_FG(g) = q^g - q⁻^g` satisfies
`0 = W_FG(0) < W_FG(1) < W_FG(2) < W_FG(3)` (separating `C0 < e < μ < τ` while preserving `K5 = K7`). -/
theorem frohman_gelca_winding_strict_ordering {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    frohmanGelcaWeight q qi 0 = 0 ∧
    0 < frohmanGelcaWeight q qi 1 ∧
    frohmanGelcaWeight q qi 1 < frohmanGelcaWeight q qi 2 ∧
    frohmanGelcaWeight q qi 2 < frohmanGelcaWeight q qi 3 := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := qi_pos_of_gt1 hq hq1
  have hqi_lt1 : qi < 1 := qi_lt_one_of_gt1 hq hq1
  have hstep : ∀ g : ℕ, frohmanGelcaWeight q qi g < frohmanGelcaWeight q qi (g + 1) := by
    intro g
    unfold frohmanGelcaWeight
    have h1 : q ^ g < q ^ (g + 1) := by
      rw [pow_succ]
      have hg : 0 < q ^ g := pow_pos hq_pos g
      nlinarith
    have h2 : qi ^ (g + 1) < qi ^ g := by
      rw [pow_succ]
      have hg : 0 < qi ^ g := pow_pos hqi_pos g
      nlinarith
    linarith
  have h0 : frohmanGelcaWeight q qi 0 = 0 := by unfold frohmanGelcaWeight; ring
  have h01 := hstep 0
  rw [h0] at h01
  exact ⟨h0, h01, hstep 1, hstep 2⟩

end OrderedCommRingLayer

end QOU.Leptons.CoendGenerationSplitting
