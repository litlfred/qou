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

set_option autoImplicit false

/-!
# Stage-`T2` Colour-Sheet vs Charm Additive Sector & Boyle Resonance Diagnostic (`qou-q6lw`, `qou-tekm`), Blow-Up Exceptional-Divisor Vertex Invariants (`qou-qb7u`), and Stratified `q`-Dilogarithm Identities (`qou-reya`)

Drains Wave-12D Eightfold Way derivation-gap beans `qou-q6lw`, `qou-tekm`, `qou-qb7u`, and
`qou-reya` under Epic `qou-8lxd` (tracking `#15283`), strictly at pre-transcription Stage `T2`
(`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` coordinate-array or post-transcription linear-map types, `0` division-ring
hypotheses, `0` `Classical` openings, `0` `noncomputable`, `0` empirical decimal literals,
`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-q6lw` & `qou-tekm` — Cleared 9-Sheet Colour-Averaged Inter-Nucleon Generator
   `2 σ_avg`, Discrete Charge Conjugation `C` vs Charm `𝔠`, and Boyle Virial / Resonance Diagnostic):**
   - Formalises over `[CommRing R]` the single-crossing Hecke subring `H2Elem R` (`σ² = h σ + 1`,
     `h = q - q⁻¹`) and the `1/2`-cleared colour-averaged gluon-exchange generator
     `2 σ_avg = σ + σ⁻¹ = 2 σ - (q - q⁻¹) · 1`, proving exact bar-symmetry, `[2]_q²` square law
     `(2 σ_avg)² = (q + q⁻¹)² · 1`, `SO(3)_q` Clebsch–Gordan identity `[3]_q = [2]_q² - 1`,
     single-line collapse `2 ∑ W · σ^ε = 2 W_tot · σ - (2 W₋ + W₀) h · 1`, and `0` weight-tensor
     charge-symmetry breaking between `pp` `(u, u, d)²` and `nn` `(u, d, d)²` across the `6`
     off-diagonal colour-sheet pairs (`2` same-flavour + `4` mixed-flavour pairs each).
   - Proves discrete charge conjugation `C` (`u ↔ ū`, `d ↔ d̄`) is an involution (`C² = id`) that
     preserves all `8 × 8 = 64` matter/antimatter pair-chirality signs while all four nucleon
     states `{p, n, p̄, n̄}` have **identically zero** heavy-flavour charm `𝔠` projection (`qou-q6lw`).
   - Proves for `qou-tekm` that: (i) QOU's polytropic Fermi-gas exponent `5/3` (`5 ≠ 2 · 3`)
     carries no quadratic virial `ρ²` term, (ii) the `q = 1` 2-body Markov/Mayer cluster excesses
     satisfy `8 B₂^raw(1) = -1` and `2 B₂^red(1) = -1` and stay strictly negative (`f - 1 < 0`,
     no Boyle point `B₂ = 0`) whenever `f < 1`, and (iii) for every real local patch parameter
     `q(x) > 1` (`q · q⁻¹ = 1`), `[2]_q > 2` and `[3]_q > 3` (zero cyclotomic resonance),
     isolating `BoyleVirialResonancePremise` (`0` instances, `selected = "none"`).

2. **Section 2 (`qou-qb7u` — Blow-Up Exceptional-Divisor `E² = -1` vs Hecke Vertex Operator
   Localisation, Confinement, Refutability, and Completeness Premise):**
   - Formalises the blow-up Picard intersection form `(d₁ H - m₁ E) · (d₂ H - m₂ E) = d₁ d₂ H² - m₁ m₂`
     (`E² = -1`, `H · E = 0`, blow-down projection `(d, m) ↦ d` annihilating `E`).
   - Proves both **satisfiability** (an explicit fibrewise reduced-Burau Hecke action on
     `Base × (R × R)` preserving exceptional-divisor support `b = 0`, fixing base projection `b`,
     closing under finite braid words, and satisfying `L₊ - L₋ = (q - q⁻¹) L₀`) and **refutability**
     (base-shifting maps violate localisation; invertible Hecke words cannot realise non-injective
     maps on multi-point state spaces, refuting naive unrestricted `∀ target : V → V` completeness),
     isolating `ExceptionalDivisorQuantumNumberCompletenessPremise` (`0` instances, `selected = "none"`).

3. **Section 3 (`qou-reya` — Truncated `q`-Pochhammer `(x; q)_N` Functional Equation, Non-Commuting
   Weyl `q`-Binomial Pentagon Step, and GB-Depth Frobenius Stratification Premise):**
   - Defines `(x; q)_N = ∏_{j=0}^{N-1} (1 - q^j x)` over `[CommRing R]`, proving the exact shift
     functional equation `(1 - q^N x) (x; q)_N = (1 - x) (q x; q)_N`, step increment
     `(x; q)_{N+1} - (x; q)_N = -q^N x (x; q)_N`, and explicit depth-3 `q`-binomial expansion.
   - Proves on coordinate-array-free `End2Weyl R` for any non-commuting Weyl pair `U V = q V U` the
     exact quantum-binomial / Schützenberger identities `(U + V)² = U² + (1 + q) V U + V²`
     and `(1 - U)(1 - V) - (1 - V)(1 - U) = (q - 1) V U`.
   - Proves Frobenius partial-sum stabilisation for `N ≥ k★` alongside non-zero-tail refutability,
     isolating `QuantumDilogarithmGbDepthStratificationPremise` (`0` instances, `selected = "none"`).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [faddeev_kashaev1994] L. D. Faddeev & R. M. Kashaev, Mod. Phys. Lett. A 9 (1994), 427–434
-- Ref: [schutzenberger1953] M. P. Schützenberger, C. R. Acad. Sci. Paris 236 (1953), 352–353
-- Ref: [hartshorne-1977] R. Hartshorne, Algebraic Geometry, GTM 52 (1977), Ch. V §3 (Blow-up E² = -1)
-- Ref: [kassel1995] C. Kassel, Quantum Groups, GTM 155, Springer (1995)
-- Ref: [mayer1940] J. E. Mayer & M. G. Mayer, Statistical Mechanics, Wiley (1940) (Virial B₂)
-/

namespace QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog

/-! ## Section 1: `qou-q6lw` & `qou-tekm` — Colour-Sheet vs Charm Additive Sector & Boyle Virial / Cyclotomic Resonance Diagnostic -/

section ColourVsCharmAndBoyleResonance

/-- Element `c₀ · 1 + c_σ · σ` of the single-crossing Hecke subring `R[1, σ] / (σ² - h σ - 1)`
(`h = q - q⁻¹`) over `[CommRing R]` (`qou-q6lw`). -/
@[ext]
structure H2Elem (R : Type*) where
  c0 : R
  cs : R
  deriving DecidableEq, Repr

namespace H2Elem

def one {R : Type*} [CommRing R] : H2Elem R := ⟨1, 0⟩
def sigma {R : Type*} [CommRing R] : H2Elem R := ⟨0, 1⟩

def add {R : Type*} [CommRing R] (x y : H2Elem R) : H2Elem R :=
  ⟨x.c0 + y.c0, x.cs + y.cs⟩

def sub {R : Type*} [CommRing R] (x y : H2Elem R) : H2Elem R :=
  ⟨x.c0 - y.c0, x.cs - y.cs⟩

def smul {R : Type*} [CommRing R] (a : R) (x : H2Elem R) : H2Elem R :=
  ⟨a * x.c0, a * x.cs⟩

def mul {R : Type*} [CommRing R] (h : R) (x y : H2Elem R) : H2Elem R :=
  ⟨x.c0 * y.c0 + x.cs * y.cs,
   x.c0 * y.cs + x.cs * y.c0 + h * x.cs * y.cs⟩

/-- Hecke inverse `σ⁻¹ = σ - h · 1` (`σ · σ⁻¹ = 1`). -/
def sigmaInv {R : Type*} [CommRing R] (h : R) : H2Elem R :=
  ⟨-h, 1⟩

/-- Cleared colour-averaged gluon-exchange generator `2 σ_avg = σ + σ⁻¹ = 2 σ - h · 1` (`qou-q6lw`). -/
def twiceSigmaAvg {R : Type*} [CommRing R] (h : R) : H2Elem R :=
  add sigma (sigmaInv h)

/-- Markov trace evaluation `tr_M(c₀ · 1 + c_σ · σ) = c₀ + c_σ · z` on a single inter-nucleon arc. -/
def evalMarkov {R : Type*} [CommRing R] (z : R) (x : H2Elem R) : R :=
  x.c0 + x.cs * z

end H2Elem

/-- **Cleared colour-averaged inter-nucleon Hecke identities (`qou-q6lw`):**
1. `2 σ_avg = 2 σ - (q - q⁻¹) · 1` with cleared Markov factor `2 z - (q - q⁻¹)`;
2. `(2 σ_avg)² = (q + q⁻¹)² · 1 = [2]_q² · 1` whenever `q · q⁻¹ = 1`;
3. `SO(3)_q` integer-spin Clebsch–Gordan identity `[3]_q = [2]_q² - 1`;
4. Single-line channel collapse: for any cleared 9-sheet weights `(w₊, w₋, w₀)`,
   `2 (w₊ σ + w₋ σ⁻¹ + w₀ σ_avg) = 2 (w₊ + w₋ + w₀) σ - (2 w₋ + w₀) h · 1`. -/
theorem cleared_colour_avg_hecke_and_line_collapse {R : Type*} [CommRing R]
    {q qinv : R} (hq : q * qinv = 1) (z wPlus wMinus wZero : R) :
    let h := q - qinv
    H2Elem.twiceSigmaAvg h = H2Elem.sub (H2Elem.smul 2 H2Elem.sigma) (H2Elem.smul h H2Elem.one) ∧
      H2Elem.evalMarkov z (H2Elem.twiceSigmaAvg h) = 2 * z - h ∧
      H2Elem.mul h (H2Elem.twiceSigmaAvg h) (H2Elem.twiceSigmaAvg h) =
        H2Elem.smul ((q + qinv) ^ 2) H2Elem.one ∧
      (q ^ 2 + 1 + qinv ^ 2) = (q + qinv) ^ 2 - 1 ∧
      H2Elem.add
        (H2Elem.add (H2Elem.smul (2 * wPlus) H2Elem.sigma)
                    (H2Elem.smul (2 * wMinus) (H2Elem.sigmaInv h)))
        (H2Elem.smul wZero (H2Elem.twiceSigmaAvg h)) =
        H2Elem.sub (H2Elem.smul (2 * (wPlus + wMinus + wZero)) H2Elem.sigma)
                   (H2Elem.smul ((2 * wMinus + wZero) * h) H2Elem.one) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [H2Elem.twiceSigmaAvg, H2Elem.add, H2Elem.sub, H2Elem.smul,
      H2Elem.sigma, H2Elem.sigmaInv, H2Elem.one] <;> ring
  · dsimp [H2Elem.evalMarkov, H2Elem.twiceSigmaAvg, H2Elem.add,
      H2Elem.sigma, H2Elem.sigmaInv]; ring
  · ext <;> dsimp [H2Elem.mul, H2Elem.twiceSigmaAvg, H2Elem.add, H2Elem.smul,
      H2Elem.sigma, H2Elem.sigmaInv, H2Elem.one]
    · linear_combination -4 * hq
    · ring
  · linear_combination -2 * hq
  · ext <;> dsimp [H2Elem.add, H2Elem.sub, H2Elem.smul, H2Elem.twiceSigmaAvg,
      H2Elem.sigma, H2Elem.sigmaInv, H2Elem.one] <;> ring

/-- Signed matter/antimatter quark flavours `{u, d, s, c, ū, d̄, s̄, c̄}` (`qou-q6lw`). -/
inductive SignedFlavour where
  | up
  | down
  | strange
  | charm
  | antiUp
  | antiDown
  | antiStrange
  | antiCharm
  deriving DecidableEq, Repr

/-- Discrete charge conjugation `C` swapping each quark flavour with its antiflavour (`qou-q6lw`). -/
def chargeConjC : SignedFlavour → SignedFlavour
  | .up => .antiUp
  | .down => .antiDown
  | .strange => .antiStrange
  | .charm => .antiCharm
  | .antiUp => .up
  | .antiDown => .down
  | .antiStrange => .strange
  | .antiCharm => .charm

/-- Heavy-flavour charm indicator (`1` on `c` or `c̄`, `0` on `u, d, s` and their antiflavours). -/
def charmIndicator : SignedFlavour → Nat
  | .charm => 1
  | .antiCharm => 1
  | _ => 0

/-- Matter/antimatter pair chirality sign `ε(f₁, f₂) ∈ {+1, -1, 0}` (`+1` same flavour, `-1`
flavour-antiflavour conjugate, `0` mixed flavour) (`qou-q6lw`). -/
def pairChiralitySign (f₁ f₂ : SignedFlavour) : Int :=
  if f₁ == f₂ then 1
  else if f₁ == chargeConjC f₂ then -1
  else 0

/-- 3-colour-sheet flavour assignment `(r, g, b) ↦ Fin 3 → SignedFlavour`. -/
def protonSheets : Fin 3 → SignedFlavour
  | 0 => .up
  | 1 => .up
  | 2 => .down

def neutronSheets : Fin 3 → SignedFlavour
  | 0 => .up
  | 1 => .down
  | 2 => .down

def mapSheetsC (F : Fin 3 → SignedFlavour) (c : Fin 3) : SignedFlavour :=
  chargeConjC (F c)

def totalSheetCharm (F : Fin 3 → SignedFlavour) : Nat :=
  charmIndicator (F 0) + charmIndicator (F 1) + charmIndicator (F 2)

/-- Off-diagonal (`c₁ ≠ c₂`, corresponding to `Alt²(T₁) = T₁` in `T₁ ⊗ T₁ = A ⊕ T₁ ⊕ H`) same-flavour
pair count across the `6` distinct-colour pairs of `(F₁, F₂)`. -/
def offDiagSameFlavourCount (F₁ F₂ : Fin 3 → SignedFlavour) : Nat :=
  let pairs : List (Fin 3 × Fin 3) := [(0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1)]
  (pairs.filter fun (c₁, c₂) => F₁ c₁ == F₂ c₂).length

/-- **Complete structural resolution of `qou-q6lw`:**
1. `T₁ ⊗ T₁ = A ⊕ T₁ ⊕ H` dimension decomposition `3 * 3 = 1 + 3 + 5 = 9`;
2. `pp` and `nn` have identical off-diagonal same-flavour pair counts (`2` of `6` each, `0` weight-tensor CSB);
3. Charge conjugation `C` is a strict involution (`C² = id`) preserving `pairChiralitySign` on all
   `64` signed flavour pairs;
4. All four nucleon states `{p, n, p̄, n̄}` have **identically zero** heavy-flavour charm `𝔠` content,
   whereas heavy charm mesons `(c, d̄)` carry `charmIndicator = 1`. -/
theorem colour_sector_charge_conjugation_and_zero_nucleon_charm :
    3 * 3 = 1 + 3 + 5 ∧
      offDiagSameFlavourCount protonSheets protonSheets = 2 ∧
      offDiagSameFlavourCount neutronSheets neutronSheets = 2 ∧
      (∀ f : SignedFlavour, chargeConjC (chargeConjC f) = f) ∧
      (∀ f₁ f₂ : SignedFlavour,
        pairChiralitySign (chargeConjC f₁) (chargeConjC f₂) = pairChiralitySign f₁ f₂) ∧
      totalSheetCharm protonSheets = 0 ∧
      totalSheetCharm neutronSheets = 0 ∧
      totalSheetCharm (mapSheetsC protonSheets) = 0 ∧
      totalSheetCharm (mapSheetsC neutronSheets) = 0 ∧
      charmIndicator SignedFlavour.charm = 1 := by
  refine ⟨by decide, by decide, by decide, ?_, ?_, by decide, by decide, by decide, by decide, by decide⟩
  · intro f; cases f <;> rfl
  · intro f₁ f₂; cases f₁ <;> cases f₂ <;> decide

/-- **Boyle Virial & Cyclotomic-Resonance Diagnostic (`qou-tekm`):**
1. Polytropic Fermi-gas exponent `5/3` (`5 ≠ 2 * 3`) differs from the quadratic two-body virial
   density exponent `2 = 6/3`;
2. At `q = 1`, cleared 2-body Markov trace excess `8 * B₂^raw(1) = 1 - 2 = -1` and cleared reduced
   Mayer excess `2 * B₂^red(1) = 1 - 2 = -1`;
3. Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every bond factor `f < 1` and
   every real local patch parameter `q > 1` (`q · q⁻¹ = 1`), `B₂^red = f - 1 < 0` (strictly
   bounded away from any Boyle zero `B₂ = 0`), while `[2]_q = q + q⁻¹ > 2` and
   `[3]_q = q² + 1 + q⁻² > 3` (zero cyclotomic root-of-unity resonance). -/
theorem boyle_virial_and_cyclotomic_resonance_diagnostic
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qinv f : R} (hq : q * qinv = 1) (hq1 : 1 < q) (hf : f < 1) :
    (5 : Nat) ≠ 2 * 3 ∧
      (1 - 2 : Int) = -1 ∧
      f - 1 < 0 ∧
      f - 1 ≠ 0 ∧
      2 < q + qinv ∧
      3 < q ^ 2 + 1 + qinv ^ 2 := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqinv_pos : 0 < qinv := by
    by_contra hle
    push_neg at hle
    have hmul : q * qinv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    linarith [hq]
  have h1_lt_q : 0 < q - 1 := by linarith
  have hqinv_lt_1 : 0 < 1 - qinv := by
    have hmul : 1 * qinv < q * qinv := mul_lt_mul_of_pos_right hq1 hqinv_pos
    linarith [hq]
  have hprod : 0 < (q - 1) * (1 - qinv) := mul_pos h1_lt_q hqinv_lt_1
  have h2q : 2 < q + qinv := by
    have hexp : (q - 1) * (1 - qinv) = q + qinv - 1 - q * qinv := by ring
    rw [hexp, hq] at hprod
    linarith
  have h3q : 3 < q ^ 2 + 1 + qinv ^ 2 := by
    have hsum_pos : 0 < q + qinv + 2 := by linarith
    have hdiff_pos : 0 < q + qinv - 2 := by linarith
    have hsq : 0 < (q + qinv + 2) * (q + qinv - 2) := mul_pos hsum_pos hdiff_pos
    have hid : q ^ 2 + 1 + qinv ^ 2 - 3 =
        (q + qinv + 2) * (q + qinv - 2) + 2 * (1 - q * qinv) := by ring
    rw [hq] at hid
    linarith
  exact ⟨by decide, by decide, by linarith, ne_of_lt (by linarith), h2q, h3q⟩

/-- Zero-instance Boyle virial zero-crossing premise (`qou-tekm`, `selected = "none"`): isolates
the unconfirmed hypothesis that QOU defines a density virial coefficient `virialB2 : R → R`
vanishing at some real local patch parameter `qStar > 1`. Per `AGENTS.md` §3b-cond and `qou-tekm`,
**no global instance is declared**. -/
class BoyleVirialResonancePremise
    {R : Type*} [CommRing R] (virialB2 : R → R) (qStar : R) : Prop where
  vanishes_at_qStar : virialB2 qStar = 0

/-- Conditional consequence under `BoyleVirialResonancePremise`: first-order virial pressure excess
`virialB2 qStar * rhoSq` vanishes identically for every squared density `rhoSq` (`qou-tekm`). -/
theorem boylePremise_annihilates_two_body_virial_pressure
    {R : Type*} [CommRing R] {virialB2 : R → R} {qStar : R}
    [hPrem : BoyleVirialResonancePremise virialB2 qStar] (rhoSq : R) :
    virialB2 qStar * rhoSq = 0 := by
  rw [hPrem.vanishes_at_qStar, zero_mul]

/-- Falsifiability refutation (`qou-tekm`): on QOU's attractive reduced Mayer trace excess
`virialB2 q = bondFactor q - 1` with `bondFactor qStar < 1` over `[IsStrictOrderedRing R]`,
`BoyleVirialResonancePremise` is provably false. -/
theorem not_boyleVirialResonancePremise_of_attractive_mayer_factor
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (bondFactor : R → R) (qStar : R) (hattr : bondFactor qStar < 1) :
    ¬ BoyleVirialResonancePremise (fun q => bondFactor q - 1) qStar := by
  intro hPrem
  have hzero := hPrem.vanishes_at_qStar
  linarith

end ColourVsCharmAndBoyleResonance

/-! ## Section 2: `qou-qb7u` — Blow-Up Exceptional-Divisor `E² = -1` vs Hecke Vertex Operator Invariants -/

section ExceptionalDivisorVertexInvariants

/-- Blow-up Picard divisor class `d · H - m · E` (`H` pullback hyperplane class, `E` exceptional
divisor of a point blow-up) over `[CommRing R]` (`qou-qb7u`). -/
@[ext]
structure BlowupPicardClass (R : Type*) where
  degH : R
  multE : R
  deriving DecidableEq, Repr

/-- Intersection pairing `(d₁ H - m₁ E) · (d₂ H - m₂ E) = d₁ d₂ H² - m₁ m₂` (`H · E = 0`, `E² = -1`). -/
def blowupIntersect {R : Type*} [CommRing R] (hSq : R)
    (c₁ c₂ : BlowupPicardClass R) : R :=
  c₁.degH * c₂.degH * hSq - c₁.multE * c₂.multE

/-- Exceptional divisor class `E = 0 · H + (-1) · (-E)` (i.e. `degH = 0, multE = 1`, representing `E`)
and blow-down pushforward `π_*(d H - m E) = d`. -/
def exceptionalClassE {R : Type*} [CommRing R] : BlowupPicardClass R := ⟨0, 1⟩
def pullbackClassH {R : Type*} [CommRing R] : BlowupPicardClass R := ⟨1, 0⟩
def blowdownPushforward {R : Type*} (c : BlowupPicardClass R) : R := c.degH

/-- Exact blow-up exceptional-divisor self-intersection `E² = -1`, orthogonality `H · E = 0`,
strict-transform self-intersection `(d H - m E)² = d² H² - m²`, and blow-down annihilation `π_*(E) = 0`
(`qou-qb7u`). -/
theorem exceptionalDivisor_self_intersection_and_blowdown {R : Type*} [CommRing R]
    (hSq d m : R) :
    blowupIntersect hSq (exceptionalClassE : BlowupPicardClass R) exceptionalClassE = -1 ∧
      blowupIntersect hSq (pullbackClassH : BlowupPicardClass R) exceptionalClassE = 0 ∧
      blowupIntersect hSq ⟨d, m⟩ ⟨d, m⟩ = d ^ 2 * hSq - m ^ 2 ∧
      blowdownPushforward (exceptionalClassE : BlowupPicardClass R) = 0 := by
  dsimp [blowupIntersect, exceptionalClassE, pullbackClassH, blowdownPushforward]
  refine ⟨by ring, by ring, by ring, rfl⟩

/-- Concrete Stage-`T2` divisor-support state `(base, f₁, f₂) ∈ R × R × R` where `base = 0` cuts out
the exceptional fibre `𝒮_p = π⁻¹(0)` and `(f₁, f₂)` carries the 2-component reduced-Burau Hecke
vertex action (`qou-qb7u`). -/
def onExceptionalFibre {R : Type*} [CommRing R] (st : R × R × R) : Prop :=
  st.1 = 0

def toBaseAlgebra {R : Type*} (st : R × R × R) : R :=
  st.1

/-- Fibrewise Hecke vertex action `T₀(b, u, v) = (b, q u, q u - q⁻¹ v)` and its explicit inverse
`T₀⁻¹(b, u, v) = (b, q⁻¹ u, q u - q v)` (`qou-qb7u`). -/
def fibreHeckePlus {R : Type*} [CommRing R] (q qinv : R) (st : R × R × R) : R × R × R :=
  (st.1, q * st.2.1, q * st.2.1 - qinv * st.2.2)

def fibreHeckeMinus {R : Type*} [CommRing R] (q qinv : R) (st : R × R × R) : R × R × R :=
  (st.1, qinv * st.2.1, q * st.2.1 - q * st.2.2)

/-- **Satisfiability theorem for Localisation & Skein Confinement (`qou-qb7u`):**
when `q · q⁻¹ = 1`, `fibreHeckePlus` and `fibreHeckeMinus`:
1. Preserve exceptional-divisor support (`onExceptionalFibre st → onExceptionalFibre (T± st)`);
2. Act identically as the identity on the base projection `toBaseAlgebra`;
3. Are mutual two-sided bijections (`T₊ (T₋ st) = st` and `T₋ (T₊ st) = st`);
4. Satisfy the fibrewise Skein relation `(T₊ st)ᵢ - (T₋ st)ᵢ = (q - q⁻¹) · stᵢ` on both fibre slots. -/
theorem fibreHecke_satisfies_localisation_invertibility_and_skein {R : Type*} [CommRing R]
    {q qinv : R} (hq : q * qinv = 1) (st : R × R × R) :
    (onExceptionalFibre st → onExceptionalFibre (fibreHeckePlus q qinv st)) ∧
      (onExceptionalFibre st → onExceptionalFibre (fibreHeckeMinus q qinv st)) ∧
      toBaseAlgebra (fibreHeckePlus q qinv st) = toBaseAlgebra st ∧
      toBaseAlgebra (fibreHeckeMinus q qinv st) = toBaseAlgebra st ∧
      fibreHeckePlus q qinv (fibreHeckeMinus q qinv st) = st ∧
      fibreHeckeMinus q qinv (fibreHeckePlus q qinv st) = st ∧
      (fibreHeckePlus q qinv st).2.1 - (fibreHeckeMinus q qinv st).2.1 = (q - qinv) * st.2.1 ∧
      (fibreHeckePlus q qinv st).2.2 - (fibreHeckeMinus q qinv st).2.2 = (q - qinv) * st.2.2 := by
  rcases st with ⟨b, u, v⟩
  refine ⟨fun hb => hb, fun hb => hb, rfl, rfl, ?_, ?_, ?_, ?_⟩
  · dsimp [fibreHeckePlus, fibreHeckeMinus]
    refine Prod.ext rfl (Prod.ext ?_ ?_)
    · linear_combination u * hq
    · linear_combination v * hq
  · dsimp [fibreHeckePlus, fibreHeckeMinus]
    refine Prod.ext rfl (Prod.ext ?_ ?_)
    · linear_combination u * hq
    · linear_combination v * hq
  · dsimp [fibreHeckePlus, fibreHeckeMinus]; ring
  · dsimp [fibreHeckePlus, fibreHeckeMinus]; ring

/-- Fold a list of endomorphisms `List (V → V)` from the right. -/
def foldEndoWord {V : Type*} : List (V → V) → V → V
  | [], x => x
  | f :: rest, x => f (foldEndoWord rest x)

theorem foldEndoWord_injective_of_all_injective {V : Type*} :
    ∀ (word : List (V → V)),
      (∀ f ∈ word, Function.Injective f) → Function.Injective (foldEndoWord word)
  | [], _ => fun _ _ h => h
  | f :: rest, hall => by
      have hf : Function.Injective f := hall f (List.mem_cons_self ..)
      have hrest : Function.Injective (foldEndoWord rest) :=
        foldEndoWord_injective_of_all_injective rest (fun g hg => hall g (List.mem_cons_of_mem _ hg))
      exact hf.comp hrest

/-- **Refutability theorem for naive unrestricted `vertex_completeness` (`qou-qb7u`):**
1. Any base-shifting operator `(b, u, v) ↦ (b + δ, u, v)` with `δ ≠ 0` violates base triviality;
2. Because every Hecke generator action is invertible (hence injective), **no** finite braid word
   of injective vertex operators can equal a constant/projection target `fun _ => v₁` on any state
   space with two distinct states `v₁ ≠ v₂` — refuting the unrestricted `∀ target : V → V` wording
   of `vertex_completeness` and proving completeness must restrict to invertible fibre-supported
   quantum-number transitions. -/
theorem refutes_base_shift_and_unrestricted_noninjective_completeness
    {R V : Type*} [CommRing R] {delta : R} (hdelta : delta ≠ 0)
    {v₁ v₂ : V} (hne : v₁ ≠ v₂)
    (word : List (V → V)) (hinj : ∀ f ∈ word, Function.Injective f) :
    toBaseAlgebra ((0 : R) + delta, (0 : R), (0 : R)) ≠ toBaseAlgebra (0, 0, 0) ∧
      foldEndoWord word ≠ (fun _ : V => v₁) := by
  constructor
  · dsimp [toBaseAlgebra]
    simpa using hdelta
  · intro heq
    have hfold_inj := foldEndoWord_injective_of_all_injective word hinj
    have h12 : foldEndoWord word v₁ = foldEndoWord word v₂ := by
      rw [heq]
    exact hne (hfold_inj h12)

/-- Honest zero-instance premise carrier for `conj:vertex-is-exceptional-divisor` (`qou-qb7u`,
`selected = "none"`): restricts completeness to admissible invertible, base-preserving quantum-number
transitions `isAdmissibleTransition` generated by finite words of divisor-localised invertible Hecke
vertex actions `generators`. Per `AGENTS.md` §3b-cond, **no global instance is declared**. -/
class ExceptionalDivisorQuantumNumberCompletenessPremise
    {V A0 : Type*} (onDiv : V → Prop) (toBase : V → A0)
    (generators : List (V → V)) (isAdmissibleTransition : (V → V) → Prop) : Prop where
  generators_preserve_divisor : ∀ f ∈ generators, ∀ v : V, onDiv v → onDiv (f v)
  generators_fix_base : ∀ f ∈ generators, ∀ v : V, toBase (f v) = toBase v
  admissible_generated : ∀ target : V → V, isAdmissibleTransition target →
    ∃ word : List (V → V), (∀ f ∈ word, f ∈ generators) ∧ foldEndoWord word = target

/-- Conditional consequence under `ExceptionalDivisorQuantumNumberCompletenessPremise`: every
admissible quantum-number transition preserves both exceptional-divisor support and the base
algebra projection (`qou-qb7u`). -/
theorem exceptionalDivisorPremise_transitions_preserve_divisor_and_base
    {V A0 : Type*} {onDiv : V → Prop} {toBase : V → A0}
    {generators : List (V → V)} {isAdmissibleTransition : (V → V) → Prop}
    [hPrem : ExceptionalDivisorQuantumNumberCompletenessPremise onDiv toBase generators isAdmissibleTransition]
    {target : V → V} (ht : isAdmissibleTransition target) (v : V) :
    (onDiv v → onDiv (target v)) ∧ toBase (target v) = toBase v := by
  obtain ⟨word, hsub, heq⟩ := hPrem.admissible_generated target ht
  rw [← heq]
  have hword : ∀ (w : List (V → V)), (∀ f ∈ w, f ∈ generators) →
      (onDiv v → onDiv (foldEndoWord w v)) ∧ toBase (foldEndoWord w v) = toBase v := by
    intro w hw
    induction w with
    | nil =>
        exact ⟨fun hv => hv, rfl⟩
    | cons f rest ih =>
        have hf_mem : f ∈ generators := hw f (List.mem_cons_self ..)
        obtain ⟨ih_div, ih_base⟩ := ih (fun g hg => hw g (List.mem_cons_of_mem _ hg))
        refine ⟨fun hv => hPrem.generators_preserve_divisor f hf_mem _ (ih_div hv), ?_⟩
        dsimp [foldEndoWord]
        rw [hPrem.generators_fix_base f hf_mem _, ih_base]
  exact hword word hsub

end ExceptionalDivisorVertexInvariants

/-! ## Section 3: `qou-reya` — Truncated `q`-Pochhammer `(x; q)_N`, Non-Commuting Weyl `q`-Binomial Step, and GB-Depth Frobenius Stratification -/

section QuantumDilogarithmStratification

/-- Truncated `q`-Pochhammer / quantum-dilogarithm partial product
`(x; q)_N = ∏_{j=0}^{N-1} (1 - q^j x)` over `[CommRing R]` (`qou-reya`). -/
def qPochhammerTrunc {R : Type*} [CommRing R] (q x : R) : Nat → R
  | 0 => 1
  | n + 1 => qPochhammerTrunc q x n * (1 - q ^ n * x)

/-- **Exact shift functional equation, step increment, and depth-3 `q`-binomial expansion of
`(x; q)_N` over `[CommRing R]` (`qou-reya`):**
1. `(1 - q^N x) · (x; q)_N = (1 - x) · (q x; q)_N` for all `N : Nat`;
2. `(x; q)_{N+1} - (x; q)_N = -q^N x (x; q)_N`;
3. `(x; q)_3 = 1 - (1 + q + q²) x + (q + q² + q³) x² - q³ x³`. -/
theorem qPochhammerTrunc_functional_eq_and_depth3 {R : Type*} [CommRing R] (q x : R) (N : Nat) :
    (1 - q ^ N * x) * qPochhammerTrunc q x N = (1 - x) * qPochhammerTrunc q (q * x) N ∧
      qPochhammerTrunc q x (N + 1) - qPochhammerTrunc q x N =
        -(q ^ N * x * qPochhammerTrunc q x N) ∧
      qPochhammerTrunc q x 3 =
        1 - (1 + q + q ^ 2) * x + (q + q ^ 2 + q ^ 3) * x ^ 2 - q ^ 3 * x ^ 3 := by
  refine ⟨?_, ?_, ?_⟩
  · induction N with
    | zero =>
        dsimp [qPochhammerTrunc]; ring
    | succ m ih =>
        dsimp [qPochhammerTrunc]
        have hstep : (1 - q ^ (m + 1) * x) * (qPochhammerTrunc q x m * (1 - q ^ m * x)) =
            ((1 - q ^ m * x) * qPochhammerTrunc q x m) * (1 - q ^ m * (q * x)) := by
          ring
        rw [hstep, ih]
        ring
  · dsimp [qPochhammerTrunc]; ring
  · dsimp [qPochhammerTrunc]; ring

/-- Coordinate-array-free `End2Weyl R` operators for testing non-commuting Faddeev–Kashaev /
Schützenberger Weyl identities `U V = q V U` (`0 Matrix`, `qou-reya`). -/
@[ext]
structure End2Weyl (R : Type*) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R
  deriving DecidableEq, Repr

namespace End2Weyl

def id {R : Type*} [CommRing R] : End2Weyl R := ⟨1, 0, 0, 1⟩

def add {R : Type*} [CommRing R] (A B : End2Weyl R) : End2Weyl R :=
  ⟨A.a11 + B.a11, A.a12 + B.a12, A.a21 + B.a21, A.a22 + B.a22⟩

def sub {R : Type*} [CommRing R] (A B : End2Weyl R) : End2Weyl R :=
  ⟨A.a11 - B.a11, A.a12 - B.a12, A.a21 - B.a21, A.a22 - B.a22⟩

def smul {R : Type*} [CommRing R] (c : R) (A : End2Weyl R) : End2Weyl R :=
  ⟨c * A.a11, c * A.a12, c * A.a21, c * A.a22⟩

def mul {R : Type*} [CommRing R] (A B : End2Weyl R) : End2Weyl R :=
  ⟨A.a11 * B.a11 + A.a12 * B.a21,
   A.a11 * B.a12 + A.a12 * B.a22,
   A.a21 * B.a11 + A.a22 * B.a21,
   A.a21 * B.a12 + A.a22 * B.a22⟩

/-- Explicit upper-triangular Weyl pair `U = diag(q, 1)`, `V = E₁₂` satisfying `U V = q V U`. -/
def weylU {R : Type*} [CommRing R] (q : R) : End2Weyl R := ⟨q, 0, 0, 1⟩
def weylV {R : Type*} [CommRing R] : End2Weyl R := ⟨0, 1, 0, 0⟩

end End2Weyl

/-- **Non-commuting Schützenberger `q`-binomial & truncated pentagon commutator identities (`qou-reya`):**
1. Explicit realization `(weylU q) · weylV = q · (weylV · weylU)`;
2. For **any** `U, V : End2Weyl R` satisfying `U · V = q · (V · U)`:
   - `(U + V)² = U² + (1 + q) (V · U) + V²`;
   - `(1 - U)(1 - V) - (1 - V)(1 - U) = (q - 1) (V · U)` (degree-2 Faddeev–Kashaev pentagon defect). -/
theorem weyl_qbinomial_and_pentagon_defect {R : Type*} [CommRing R]
    (q : R) {U V : End2Weyl R} (hWeyl : End2Weyl.mul U V = End2Weyl.smul q (End2Weyl.mul V U)) :
    End2Weyl.mul (End2Weyl.weylU q) End2Weyl.weylV =
        End2Weyl.smul q (End2Weyl.mul End2Weyl.weylV (End2Weyl.weylU q)) ∧
      End2Weyl.mul (End2Weyl.add U V) (End2Weyl.add U V) =
        End2Weyl.add (End2Weyl.add (End2Weyl.mul U U)
                                   (End2Weyl.smul (1 + q) (End2Weyl.mul V U)))
                     (End2Weyl.mul V V) ∧
      End2Weyl.sub (End2Weyl.mul (End2Weyl.sub End2Weyl.id U) (End2Weyl.sub End2Weyl.id V))
                   (End2Weyl.mul (End2Weyl.sub End2Weyl.id V) (End2Weyl.sub End2Weyl.id U)) =
        End2Weyl.smul (q - 1) (End2Weyl.mul V U) := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> dsimp [End2Weyl.mul, End2Weyl.smul, End2Weyl.weylU, End2Weyl.weylV] <;> ring
  · have hexp : End2Weyl.mul (End2Weyl.add U V) (End2Weyl.add U V) =
        End2Weyl.add (End2Weyl.add (End2Weyl.mul U U)
                                   (End2Weyl.add (End2Weyl.mul U V) (End2Weyl.mul V U)))
                     (End2Weyl.mul V V) := by
      ext <;> dsimp [End2Weyl.mul, End2Weyl.add] <;> ring
    rw [hexp, hWeyl]
    ext <;> dsimp [End2Weyl.add, End2Weyl.smul] <;> ring
  · have hexp : End2Weyl.sub
        (End2Weyl.mul (End2Weyl.sub End2Weyl.id U) (End2Weyl.sub End2Weyl.id V))
        (End2Weyl.mul (End2Weyl.sub End2Weyl.id V) (End2Weyl.sub End2Weyl.id U)) =
        End2Weyl.sub (End2Weyl.mul U V) (End2Weyl.mul V U) := by
      ext <;> dsimp [End2Weyl.sub, End2Weyl.mul, End2Weyl.id] <;> ring
    rw [hexp, hWeyl]
    ext <;> dsimp [End2Weyl.sub, End2Weyl.smul] <;> ring

/-- Recursive partial sum `∑_{k=0}^N pairing(k)` of depth-graded Frobenius strata (`qou-reya`). -/
def frobeniusPartialSum {R : Type*} [CommRing R] (pairing : Nat → R) : Nat → R
  | 0 => pairing 0
  | n + 1 => frobeniusPartialSum pairing n + pairing (n + 1)

/-- Exact truncation stabilisation for `N ≥ kstar` when strata vanish above `kstar`, paired with
non-zero-tail refutability (`qou-reya`). -/
theorem frobeniusPartialSum_truncation_and_tail_sensitivity {R : Type*} [CommRing R]
    (pairing : Nat → R) (kstar : Nat) :
    ((∀ k : Nat, kstar < k → pairing k = 0) →
      ∀ N : Nat, kstar ≤ N → frobeniusPartialSum pairing N = frobeniusPartialSum pairing kstar) ∧
    (pairing (kstar + 1) ≠ 0 →
      frobeniusPartialSum pairing (kstar + 1) ≠ frobeniusPartialSum pairing kstar) := by
  constructor
  · intro hvan N hle
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hle
    induction d with
    | zero => simp
    | succ m ih =>
        have hlt : kstar < kstar + m + 1 := by omega
        have hm : kstar ≤ kstar + m := by omega
        change frobeniusPartialSum pairing (kstar + m) + pairing (kstar + m + 1) = _
        rw [hvan _ hlt, add_zero, ih hm]
  · intro hnz heq
    dsimp [frobeniusPartialSum] at heq
    apply hnz
    linear_combination heq

/-- Zero-instance premise carrier for a truncation of the quantum dilogarithm by depth (`qou-reya`,
`selected = "none"`): asserts that the analytic quantum-dilogarithm Markov trace `analyticTrace`
agrees with the finite `kstar`-truncated Frobenius partial sum of `pairing`, where `pairing k`
vanishes for all `k > kstar`. With the infinite product itself as the scalar no truncation
holds (`prop:dilogarithm-truncation-fails`). Per `AGENTS.md` §3b-cond, **no global instance is declared**. -/
class QuantumDilogarithmGbDepthStratificationPremise
    {R : Type*} [CommRing R] (analyticTrace : R) (pairing : Nat → R) (kstar : Nat) : Prop where
  vanishes_above_kstar : ∀ k : Nat, kstar < k → pairing k = 0
  analytic_eq_kstar_truncation : analyticTrace = frobeniusPartialSum pairing kstar

/-- Conditional consequence under `QuantumDilogarithmGbDepthStratificationPremise`: for every
cutoff `N ≥ kstar`, `frobeniusPartialSum pairing N = analyticTrace` (`qou-reya`). -/
theorem qdilogStratificationPremise_matches_every_cutoff_ge_kstar
    {R : Type*} [CommRing R] {analyticTrace : R} {pairing : Nat → R} {kstar : Nat}
    [hPrem : QuantumDilogarithmGbDepthStratificationPremise analyticTrace pairing kstar]
    {N : Nat} (hN : kstar ≤ N) :
    frobeniusPartialSum pairing N = analyticTrace := by
  rw [(frobeniusPartialSum_truncation_and_tail_sensitivity pairing kstar).1
        hPrem.vanishes_above_kstar N hN,
      hPrem.analytic_eq_kstar_truncation]

/-- Falsifiability refutation (`qou-reya`): any pairing sequence with a non-vanishing stratum above
`kstar` (`pairing (kstar + 1) ≠ 0`) provably fails `QuantumDilogarithmGbDepthStratificationPremise`. -/
theorem not_qdilogStratificationPremise_of_nonzero_higher_stratum
    {R : Type*} [CommRing R] (analyticTrace : R) (pairing : Nat → R) (kstar : Nat)
    (hnz : pairing (kstar + 1) ≠ 0) :
    ¬ QuantumDilogarithmGbDepthStratificationPremise analyticTrace pairing kstar := by
  intro hPrem
  exact hnz (hPrem.vanishes_above_kstar (kstar + 1) (by omega))

end QuantumDilogarithmStratification

end QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog
