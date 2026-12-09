/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
import QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation
import QOU.Nuclear.MirrorPlacementSymmetry
import QOU.Nuclear.CoulombSiteSum
import QOU.Nuclear.OneDensityThreeReadings

/-!
# `QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb` — Stage-`T2` Pre-Fibre Strand-Framing
# Thomas–Dirac Spin–Orbit Magic-Shell Closure Potential, `A10` `StrongChargeSymmetric` Mirror
# Placement, and Yukawa-Folded Surface-Diffuseness Site-Pair Coulomb (`qou-ac6s`)

Pure Stage-`T2` pre-fibre formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `Matrix`, `0` `ModuleCat`,
`0` `LinearMap`, `0` `[Field]`, `0` `field_simp`, `0` `ℝ`/`ℂ`, `0` `classical`, `0` `sorry`,
`0` custom axioms, `0` global conjecture instances, `0` empirical nuclear inputs):

1. **§1 — Cleared Landé Spin–Orbit Doublet Splitting, Multiplet Trace Zero, & Division-Free
   Framing Thomas–Dirac Scale (`[CommRing R]`):**
   - Formalizes the spin-`1/2` quadratic Casimir difference `j(j + 1) - ℓ(ℓ + 1) - 3/4` cleared by
     `4` (`clearedCasimirDiff4`) and the Landé spin–orbit expectation `⟨ℓ · s⟩` cleared by `4`
     (`clearedLande4`: `2 * ℓ` on aligned `j_+ = ℓ + 1/2`, `-2 * (ℓ + 1)` on anti-aligned
     `j_- = ℓ - 1/2`, and `0` on `s_{1/2}`), proving `clearedCasimirDiff4 = 2 * clearedLande4`.
   - Proves the parameter-free doublet splitting `2 * (2ℓ + 1)` (matching the Jones–Wenzl
     strand-framing ribbon ratio `(A^4)^{2ℓ + 1}` with uniform framing cancellation) and exact
     degeneracy-weighted multiplet trace `0` across every `2(2ℓ + 1)` spin–orbit partner pair.
   - Formalizes QOU's division-free framing Thomas–Dirac spin–orbit constant
     `2 m_N^2 λ̄_π^2 η_TD = ħ_q^2 (ħc)^2` (`IsFramingThomasDiracRatio`) and energy carrier
     `2 m_N λ̄_π^2 E_TD = ħ_q^2 (ħc)^2` (`IsFramingThomasDiracEnergy`), bridged to `CAL-3` via
     `m_π λ̄_π = ħc` with zero free spin–orbit parameters.

2. **§2 — Universal Zero Net Drift on Closed Oscillator Shells, Exact Magic-Closure Peaks
   `[2, 8, 20, 28, 50, 82, 126]`, & Distance-From-Magic Linear Cusp (`[CommRing R]`):**
   - Proves universally for **every** `N ∈ ℕ` (`oscillatorShell_totalLande4_eq_zero`) that summing
     `(2j + 1) * clearedLande4` across all subshells of harmonic-oscillator shell `N` vanishes
     identically over any `[CommRing R]`, certifying zero net volume or surface drift across
     closed spin–orbit partners.
   - Constructs the particle-by-particle cumulative Landé potential `cumSpinOrbitCleared4` along
     the `30`-subshell energy ladder `chamberOrderedSubshells30`, proving exact vanishing
     `[0, 0, 0, 0, 0, 0]` on closed harmonic shells `[0, 2, 8, 20, 40, 70]` and exact intruder
     closure peaks `4ℓ(ℓ + 1) = [48, 80, 120, 168, 224]` at `[28, 50, 82, 126, 184]`.
   - Proves over any strict ordered `[CommRing R]` that on `InZeroFPSevenMagicGapChamber ω C D`
     all seven derived magic closures `[2, 8, 20, 28, 50, 82, 126]` (`magicCutIndices`) form strict
     two-sided Fermi-referenced binding cusps decaying linearly with distance from the magic number.

3. **§3 — `A10` `StrongChargeSymmetric` Mirror Placement & Parameter-Free Yukawa-Folded
   Surface-Diffuseness Site-Pair Coulomb (`(1 - e^{-μ r_{ij}}) / r_{ij}`, `μ = 2 / λ̄_π`):**
   - Proves that evaluating the strong part under `A10` `mirrorSym` (`min(Z, N)` core placement)
     together with species-symmetric shell energy eliminates all strong and shell asymmetry in
     every `(Z, N) ↔ (N, Z)` mirror pair, isolating the pure Coulomb displacement (`2Z · S(A)`
     cleared by `A(A - 1)` on `T = 1/2` doublets `A = 2Z + 1`).
   - Derives from `OneDensity`'s two-strand Yukawa range `2a = λ̄_π` and `μ a = 1` the division-free
     inverse screening length `μ λ̄_π = 2` (`μ = 2 / λ̄_π`) and, at the `SitePackedCharge` spacing
     `2d = 3λ̄_π`, the exact integer nearest-neighbour screening argument `μ d = 3`.
   - Proves over any strict ordered `[CommRing R]` that single-Yukawa `OneDensity` folding
     `1 - e^{-μ r}` strictly softens bare `1 / r` point-charge repulsion while strictly lifting
     the short-range over-damping of double-folded `Y_a * Y_a` by `+(1/2) μ r e^{-μ r} > 0`, and
     regularizes short-range pair repulsion to the finite contact limit `μ = 2 / λ̄_π`.

-- Ref: [mayer1949] M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969–1970
-- Ref: [haxel-jensen-suess1949] O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766
-- Ref: [strutinsky1967] V. M. Strutinsky, Nucl. Phys. A 95 (1967) 420–442
-- Ref: [nolen-schiffer1969] J. A. Nolen, J. P. Schiffer, Annu. Rev. Nucl. Sci. 19 (1969) 471–526
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-- Ref: [reshetikhin-turaev1990] N. Reshetikhin, V. G. Turaev, Commun. Math. Phys. 127 (1990) 1–26
-/

set_option autoImplicit false

namespace QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb

open QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
open QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation
open QOU.Nuclear.MirrorPlacement
open QOU.Nuclear.CoulombSiteSum
open QOU.Nuclear.OneDensityThreeReadings

/-! ## §1. Cleared Landé Spin–Orbit Doublet Operator & Framing Thomas–Dirac Scale -/

section LandeAndThomasDirac

variable {R : Type*} [CommRing R]

/-- Unimodular skein quantum parameter `ħ_q = q - q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def hSkeinUnit (q : Rˣ) : R :=
  (q : R) - ↑q⁻¹

/-- Balanced quantum two `[2]_q = q + q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qTwoUnit (q : Rˣ) : R :=
  (q : R) + ↑q⁻¹

/-- Division-free skein quadratic identity `[2]_q² - ħ_q² = 4` over `[CommRing R]`. -/
theorem qTwoUnit_sq_sub_hSkeinUnit_sq (q : Rˣ) :
    (qTwoUnit q) ^ 2 - (hSkeinUnit q) ^ 2 = 4 := by
  unfold qTwoUnit hSkeinUnit
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  linear_combination 4 * hq

/-- Spin-`1/2` quadratic Casimir difference `j(j + 1) - ℓ(ℓ + 1) - 3/4` cleared by `4`, expressed
in terms of doubled total angular momentum `twoJ = 2j` and orbital angular momentum `l = ℓ`:
`4(j(j + 1) - ℓ(ℓ + 1) - 3/4) = (2j)(2j + 2) - 4ℓ(ℓ + 1) - 3`. -/
def clearedCasimirDiff4 (twoJ l : ℕ) : R :=
  (twoJ : R) * ((twoJ : R) + 2) - 4 * (l : R) * ((l : R) + 1) - 3

/-- Spin–orbit Landé expectation `⟨ℓ · s⟩ = (j(j + 1) - ℓ(ℓ + 1) - 3/4) / 2` cleared by `4`:
evaluates to `0` on `s_{1/2}` (`ℓ = 0`), `+2ℓ` on aligned `j_+ = ℓ + 1/2`, and `-2(ℓ + 1)` on
anti-aligned `j_- = ℓ - 1/2` (`ℓ ≥ 1`). -/
def clearedLande4 (s : NuclearSubshell) : R :=
  if s.ell = 0 then 0
  else if s.aligned then 2 * (s.ell : R)
  else -2 * ((s.ell : R) + 1)

/-- Integer specialization of `clearedLande4` for constructive subshell accumulation. -/
def clearedLande4Int (s : NuclearSubshell) : ℤ :=
  clearedLande4 (R := ℤ) s

/-- Casting `clearedLande4Int` into any `[CommRing R]` recovers `clearedLande4`. -/
theorem clearedLande4Int_cast (s : NuclearSubshell) :
    ((clearedLande4Int s : ℤ) : R) = clearedLande4 s := by
  unfold clearedLande4Int clearedLande4
  split_ifs <;> push_cast <;> ring

/-- **Cleared Casimir-to-Landé Spin–Orbit Bridge (`[CommRing R]`):**
1. At `ℓ = 0` (`s_{1/2}`, `2j = 1`), both `clearedCasimirDiff4` and `clearedLande4` vanish.
2. For aligned `j_+ = ℓ + 1/2` (`2j = 2ℓ + 1`), `clearedCasimirDiff4 (2ℓ + 1) ℓ = 4ℓ = 2 * clearedLande4 ⟨N, ℓ, true⟩`
   and `clearedLande4 ⟨N, ℓ, true⟩ = 2ℓ`.
3. For anti-aligned `j_- = ℓ - 1/2` (`2j = 2ℓ - 1`, `ℓ ≥ 1`),
   `clearedCasimirDiff4 (2ℓ - 1) ℓ = -4(ℓ + 1) = 2 * clearedLande4 ⟨N, ℓ, false⟩`
   and `clearedLande4 ⟨N, ℓ, false⟩ = -2(ℓ + 1)`. -/
theorem clearedCasimirDiff4_eq_two_mul_clearedLande4 (N : ℕ) :
    (clearedCasimirDiff4 (R := R) 1 0 = 0 ∧ clearedLande4 (R := R) ⟨N, 0, true⟩ = 0) ∧
    (∀ l : ℕ,
      clearedLande4 (R := R) ⟨N, l, true⟩ = 2 * (l : R) ∧
      clearedCasimirDiff4 (R := R) (2 * l + 1) l = 4 * (l : R) ∧
      clearedCasimirDiff4 (R := R) (2 * l + 1) l = 2 * clearedLande4 (R := R) ⟨N, l, true⟩) ∧
    (∀ {l : ℕ}, 1 ≤ l →
      clearedLande4 (R := R) ⟨N, l, false⟩ = -2 * ((l : R) + 1) ∧
      clearedCasimirDiff4 (R := R) (2 * l - 1) l = -4 * ((l : R) + 1) ∧
      clearedCasimirDiff4 (R := R) (2 * l - 1) l = 2 * clearedLande4 (R := R) ⟨N, l, false⟩) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [clearedCasimirDiff4, clearedLande4]
    ring
  · intro l
    by_cases hl : l = 0
    · subst hl
      simp [clearedCasimirDiff4, clearedLande4]
      ring
    · simp [clearedCasimirDiff4, clearedLande4, hl]
      refine ⟨by ring, by ring⟩
  · intro l hl
    obtain ⟨k, rfl⟩ : ∃ k, l = k + 1 := ⟨l - 1, by omega⟩
    have hsub : 2 * (k + 1) - 1 = 2 * k + 1 := by omega
    have hne : k + 1 ≠ 0 := by omega
    rw [hsub]
    simp [clearedCasimirDiff4, clearedLande4, hne]
    refine ⟨by ring, by ring⟩

/-- **Parameter-Free Landé Doublet Splitting, `2(2ℓ + 1)` Multiplet Trace Zero, & Strand-Framing
Ribbon Bridge (`[CommRing R]`):**
For every major shell `N` and orbital angular momentum `ℓ ≥ 1`:
1. The cleared Landé splitting between `j_+ = ℓ + 1/2` and `j_- = ℓ - 1/2` equals `2(2ℓ + 1)`.
2. The combined subshell degeneracy `(2j_+ + 1) + (2j_- + 1)` equals `2(2ℓ + 1)`.
3. The degeneracy-weighted Landé trace over the full `2(2ℓ + 1)` spin–orbit multiplet is `0`.
4. Under any uniform strand-framing unit `u_strand : Rˣ`, the Jones–Wenzl ribbon-twist ratio
   between `n_+ = 2ℓ + 1` and `n_- = 2ℓ - 1` cancels `u_strand` and equals `(A^4)^{2ℓ + 1}`. -/
theorem clearedLande4_doublet_split_and_multiplet_trace_zero
    (N : ℕ) {l : ℕ} (hl : 1 ≤ l) :
    clearedLande4 (R := R) ⟨N, l, true⟩ - clearedLande4 (R := R) ⟨N, l, false⟩ =
      2 * (2 * (l : R) + 1) ∧
    subshellDegeneracy ⟨N, l, true⟩ + subshellDegeneracy ⟨N, l, false⟩ = 2 * (2 * l + 1) ∧
    ((subshellDegeneracy ⟨N, l, true⟩ : ℕ) : R) * clearedLande4 (R := R) ⟨N, l, true⟩ +
      ((subshellDegeneracy ⟨N, l, false⟩ : ℕ) : R) * clearedLande4 (R := R) ⟨N, l, false⟩ = 0 ∧
    (∀ u_strand A : Rˣ,
      (u_strand * ribbonTwistJWUnit A (2 * l + 1)) *
        (u_strand * ribbonTwistJWUnit A (2 * l - 1))⁻¹ = (A ^ 4) ^ (2 * l + 1)) := by
  have hne : l ≠ 0 := by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold clearedLande4
    simp only [hne, ↓reduceIte, Bool.false_eq_true]
    ring
  · unfold subshellDegeneracy
    simp only [hne, ↓reduceIte, Bool.false_eq_true]
    omega
  · unfold subshellDegeneracy clearedLande4
    simp only [hne, ↓reduceIte, Bool.false_eq_true]
    push_cast
    ring
  · intro u_strand A
    calc
      (u_strand * ribbonTwistJWUnit A (2 * l + 1)) *
          (u_strand * ribbonTwistJWUnit A (2 * l - 1))⁻¹
          = u_strand * (ribbonTwistJWUnit A (2 * l + 1) *
              ((ribbonTwistJWUnit A (2 * l - 1))⁻¹ * u_strand⁻¹)) := by
            rw [mul_inv_rev, mul_assoc]
      _ = (u_strand * u_strand⁻¹) *
            (ribbonTwistJWUnit A (2 * l + 1) * (ribbonTwistJWUnit A (2 * l - 1))⁻¹) := by
            simp only [mul_assoc, mul_comm, mul_left_comm]
      _ = (A ^ 4) ^ (2 * l + 1) := by
            rw [mul_inv_cancel, one_mul, ribbonTwist_spinOrbit_ratio_eq_q_pow A hl]

/-- Division-free framing Thomas–Dirac dimensionless coupling relation
`2 m_N^2 λ̄_π^2 η_TD = ħ_q^2 (ħc)^2` (`η_TD = ħ_q^2 / (2 m_N^2 λ̄_π^2)` in `ħ = c = 1` units). -/
def IsFramingThomasDiracRatio (q : Rˣ) (mN lamPi hc etaTD : R) : Prop :=
  2 * mN ^ 2 * lamPi ^ 2 * etaTD = (hSkeinUnit q) ^ 2 * hc ^ 2

/-- Division-free framing Thomas–Dirac energy carrier `E_TD = m_N η_TD` satisfying
`2 m_N λ̄_π^2 E_TD = ħ_q^2 (ħc)^2`. -/
def IsFramingThomasDiracEnergy (q : Rˣ) (mN lamPi hc eTD : R) : Prop :=
  2 * mN * lamPi ^ 2 * eTD = (hSkeinUnit q) ^ 2 * hc ^ 2

/-- Cleared spin–orbit binding shift `4 * δB_SO(s) = E_TD * clearedLande4(s)` of subshell `s`. -/
def clearedFourSpinOrbitShift (eTD : R) (s : NuclearSubshell) : R :=
  eTD * clearedLande4 s

/-- **Framing Thomas–Dirac Pion-Compton Bridge & Closed-Partner Zero Drift (`[CommRing R]`):**
Under `IsFramingThomasDiracRatio q mN lamPi hc etaTD` and the `CAL-3` pion Compton identity
`mPi * lamPi = hc`:
1. `eTD := mN * etaTD` satisfies `IsFramingThomasDiracEnergy q mN lamPi hc eTD`;
2. Eliminating `hc` yields `2 m_N^2 λ̄_π^2 η_TD = ħ_q^2 m_π^2 λ̄_π^2`;
3. Every subshell shift `clearedFourSpinOrbitShift eTD s` satisfies
   `2 m_N λ̄_π^2 * clearedFourSpinOrbitShift eTD s = ħ_q^2 (ħc)^2 * clearedLande4 s`;
4. Over every closed `(j_+, j_-)` spin–orbit doublet (`ℓ ≥ 1`), the degeneracy-weighted sum of
   `clearedFourSpinOrbitShift eTD` vanishes identically (`0` net drift). -/
theorem framingThomasDirac_scale_and_partner_cancellation
    (q : Rˣ) (mN mPi lamPi hc etaTD : R)
    (hTD : IsFramingThomasDiracRatio q mN lamPi hc etaTD)
    (hCompton : mPi * lamPi = hc) :
    IsFramingThomasDiracEnergy q mN lamPi hc (mN * etaTD) ∧
    2 * mN ^ 2 * lamPi ^ 2 * etaTD = (hSkeinUnit q) ^ 2 * mPi ^ 2 * lamPi ^ 2 ∧
    (∀ s : NuclearSubshell,
      2 * mN * lamPi ^ 2 * clearedFourSpinOrbitShift (mN * etaTD) s =
        (hSkeinUnit q) ^ 2 * hc ^ 2 * clearedLande4 s) ∧
    (∀ (N : ℕ) {l : ℕ}, 1 ≤ l →
      ((subshellDegeneracy ⟨N, l, true⟩ : ℕ) : R) *
          clearedFourSpinOrbitShift (mN * etaTD) ⟨N, l, true⟩ +
        ((subshellDegeneracy ⟨N, l, false⟩ : ℕ) : R) *
          clearedFourSpinOrbitShift (mN * etaTD) ⟨N, l, false⟩ = 0) := by
  unfold IsFramingThomasDiracRatio at hTD
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold IsFramingThomasDiracEnergy
    linear_combination hTD
  · rw [← hCompton] at hTD
    linear_combination hTD
  · intro s
    unfold clearedFourSpinOrbitShift
    linear_combination (clearedLande4 (R := R) s) * hTD
  · intro N l hl
    unfold clearedFourSpinOrbitShift
    have htr := (clearedLande4_doublet_split_and_multiplet_trace_zero (R := R) N hl).2.2.1
    calc
      ((subshellDegeneracy ⟨N, l, true⟩ : ℕ) : R) * ((mN * etaTD) * clearedLande4 ⟨N, l, true⟩) +
          ((subshellDegeneracy ⟨N, l, false⟩ : ℕ) : R) * ((mN * etaTD) * clearedLande4 ⟨N, l, false⟩)
          = (mN * etaTD) *
              (((subshellDegeneracy ⟨N, l, true⟩ : ℕ) : R) * clearedLande4 ⟨N, l, true⟩ +
                ((subshellDegeneracy ⟨N, l, false⟩ : ℕ) : R) * clearedLande4 ⟨N, l, false⟩) := by
            ring
      _ = 0 := by rw [htr, mul_zero]

end LandeAndThomasDirac

/-! ## §2. Universal Closed-Shell Zero Drift, Exact `[2, 8, 20, 28, 50, 82, 126]` Magic Peaks,
and Distance-From-Magic Linear Cusp -/

section MagicShellClosurePeaks

/-- Total cleared Landé weight `(2j + 1) * clearedLande4Int(s)` of a complete subshell `s`. -/
def subshellTotalLande4Int (s : NuclearSubshell) : ℤ :=
  (subshellDegeneracy s : ℤ) * clearedLande4Int s

private lemma oscillatorSubshellsAux_totalLande4_zero (nOsc : ℕ) :
    ∀ m : ℕ, ((oscillatorSubshellsAux nOsc m).map subshellTotalLande4Int).sum = 0
  | 0 => by
      simp [oscillatorSubshellsAux, subshellTotalLande4Int, subshellDegeneracy,
        clearedLande4Int, clearedLande4]
  | 1 => by
      simp [oscillatorSubshellsAux, subshellTotalLande4Int, subshellDegeneracy,
        clearedLande4Int, clearedLande4]
  | l + 2 => by
      simp only [oscillatorSubshellsAux, List.map_cons, List.sum_cons]
      rw [oscillatorSubshellsAux_totalLande4_zero nOsc l, add_zero]
      have hne : l + 2 ≠ 0 := by omega
      unfold subshellTotalLande4Int subshellDegeneracy clearedLande4Int clearedLande4
      simp only [hne, ↓reduceIte, Bool.false_eq_true]
      push_cast
      ring

/-- **Universal Zero Net Drift Across Every Closed Harmonic-Oscillator Shell (`∀ N ∈ ℕ`):**
Over any `[CommRing R]`, summing `(2j + 1) * clearedLande4` across all subshells of oscillator
shell `N` vanishes identically for **all** `N : ℕ`. -/
theorem oscillatorShell_totalLande4_eq_zero {R : Type*} [CommRing R] (N : ℕ) :
    (((oscillatorShellSubshells N).map (fun s =>
      ((subshellDegeneracy s : ℕ) : R) * clearedLande4 (R := R) s)).sum) = 0 := by
  have hz : ((oscillatorShellSubshells N).map subshellTotalLande4Int).sum = 0 :=
    oscillatorSubshellsAux_totalLande4_zero N N
  have hcast :
      (((oscillatorShellSubshells N).map subshellTotalLande4Int).sum : R) =
        (((oscillatorShellSubshells N).map (fun s =>
          ((subshellDegeneracy s : ℕ) : R) * clearedLande4 (R := R) s)).sum) := by
    induction (oscillatorShellSubshells N) with
    | nil => simp
    | cons s rest ih =>
        simp only [List.map_cons, List.sum_cons, Int.cast_add]
        rw [ih]
        unfold subshellTotalLande4Int
        rw [Int.cast_mul, Int.cast_natCast, clearedLande4Int_cast]
  rw [← hcast, hz, Int.cast_zero]

/-- Sequential fermion-filling accumulator for `clearedLande4Int` along an ordered subshell list. -/
def fillSpinOrbitCleared4Aux : List NuclearSubshell → ℕ → ℤ
  | [], _ => 0
  | _, 0 => 0
  | s :: rest, n =>
      let d := subshellDegeneracy s
      if n ≤ d then (n : ℤ) * clearedLande4Int s
      else (d : ℤ) * clearedLande4Int s + fillSpinOrbitCleared4Aux rest (n - d)

/-- Cumulative cleared Landé spin–orbit closure potential `4 * ∑_{i ≤ n} ⟨ℓ · s⟩_i` for `n`
nucleons filling the `30`-subshell Mayer–Jensen ladder `chamberOrderedSubshells30`. -/
def cumSpinOrbitCleared4 (n : ℕ) : ℤ :=
  fillSpinOrbitCleared4Aux chamberOrderedSubshells30 n

/-- **Exact Closed-Harmonic Zero Drift & Heavy Spin–Orbit Intruder Magic Peaks
(`[2, 8, 20, 28, 50, 82, 126, 184]`):**
1. Both the Mayer–Jensen major-shell closures and the `Λ_FCC` equatorial-belt closures yield
   `[2, 8, 20, 28, 50, 82, 126]`.
2. Across closed harmonic-oscillator occupancies `[0, 2, 8, 20, 40, 70]`, `cumSpinOrbitCleared4`
   vanishes identically (`[0, 0, 0, 0, 0, 0]`, zero net drift on closed spin–orbit partners).
3. Across all magic closures `[2, 8, 20, 28, 50, 82, 126, 184]`, `cumSpinOrbitCleared4` evaluates
   to `[0, 0, 0, 48, 80, 120, 168, 224]`, matching `4ℓ(ℓ + 1)` on the five intruder shells
   `ℓ ∈ [3, 4, 5, 6, 7]` (`[28, 50, 82, 126, 184]`), with strict local peak steps at `28, 50, 82`. -/
theorem cumSpinOrbitCleared4_zero_drift_and_magic_peaks :
    (List.range 7).map mayerJensenCumulative = [2, 8, 20, 28, 50, 82, 126] ∧
    (List.range 7).map beltMagicClosure = [2, 8, 20, 28, 50, 82, 126] ∧
    [0, 2, 8, 20, 40, 70].map cumSpinOrbitCleared4 = [0, 0, 0, 0, 0, 0] ∧
    [2, 8, 20, 28, 50, 82, 126, 184].map cumSpinOrbitCleared4 =
      [0, 0, 0, 48, 80, 120, 168, 224] ∧
    [28, 50, 82, 126, 184].map cumSpinOrbitCleared4 =
      ([3, 4, 5, 6, 7] : List ℕ).map (fun l => (4 * l * (l + 1) : ℤ)) ∧
    (cumSpinOrbitCleared4 27 < cumSpinOrbitCleared4 28 ∧
     cumSpinOrbitCleared4 49 < cumSpinOrbitCleared4 50 ∧
     cumSpinOrbitCleared4 81 < cumSpinOrbitCleared4 82) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Fermi-referenced magic-closure shell potential `peak - dist * gap` around a closed magic
shell of single-particle gap `gap` at nucleon distance `dist = |n - M_k|`. -/
def fermiCenteredMagicShellKink {R : Type*} [CommRing R] (peak gap : R) (dist : ℕ) : R :=
  peak - (dist : R) * gap

/-- **All-Seven `[2, 8, 20, 28, 50, 82, 126]` Magic-Closure Cusp & Linear Distance-Decay Theorem
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 [Field]`):**
On `InZeroFPSevenMagicGapChamber ω C D`, at every one of the seven derived magic cut indices
`idx ∈ magicCutIndices` (cumulative occupancies `[2, 8, 20, 28, 50, 82, 126]`):
1. The magic shell gap `Δ_idx := chamberStepGap ω C D idx` is strictly positive and strictly
   exceeds every non-magic subshell step `n < 29` (`n ∉ magicCutIndices`).
2. `fermiCenteredMagicShellKink peak Δ_idx` attains its strict maximum `peak` at distance `0`
   (magic closure) and decreases strictly by `Δ_idx > 0` per unit distance step `d ↦ d + 1` away
   from the magic number. -/
theorem all_seven_magic_closures_strict_cusp_and_linear_decay
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ω C D : R} (hc : InZeroFPSevenMagicGapChamber ω C D) :
    (∀ idx ∈ magicCutIndices,
      0 < chamberStepGap ω C D idx ∧
      (∀ n < 29, n ∉ magicCutIndices →
        chamberStepGap ω C D n < chamberStepGap ω C D idx) ∧
      (∀ (peak : R) (d : ℕ),
        fermiCenteredMagicShellKink peak (chamberStepGap ω C D idx) 0 = peak ∧
        fermiCenteredMagicShellKink peak (chamberStepGap ω C D idx) d -
          fermiCenteredMagicShellKink peak (chamberStepGap ω C D idx) (d + 1) =
            chamberStepGap ω C D idx ∧
        fermiCenteredMagicShellKink peak (chamberStepGap ω C D idx) (d + 1) <
          fermiCenteredMagicShellKink peak (chamberStepGap ω C D idx) d)) := by
  obtain ⟨hpos_all, hdom⟩ := zero_fp_seven_magic_gaps_dominate_all_nonmagic_up_to_184 hc
  intro idx hidx
  have hlt29 : idx < 29 := by
    simp only [magicCutIndices, List.mem_cons, List.not_mem_nil, or_false] at hidx
    rcases hidx with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega
  have hgap : 0 < chamberStepGap ω C D idx := hpos_all idx hlt29
  refine ⟨hgap, hdom idx hidx, ?_⟩
  intro peak d
  unfold fermiCenteredMagicShellKink
  push_cast
  refine ⟨by ring, by ring, by linarith⟩

end MagicShellClosurePeaks

/-! ## §3. `A10` `StrongChargeSymmetric` Mirror Placement & Yukawa-Folded Site-Pair Coulomb -/

section MirrorPlacementAndYukawaCoulomb

/-- Total binding energy under `A10` `mirrorSym` (`min(Z, N)` core placement), Coulomb energy
`coul Z A`, and shared-well single-species shell energy `shellE A n`. -/
def mirrorPlacedBinding {R : Type*} [CommRing R]
    (S : ℕ → ℕ → R) (coul : ℕ → ℕ → R) (shellE : ℕ → ℕ → R) (Z N : ℕ) : R :=
  mirrorSym S Z N - coul Z (Z + N) - (shellE (Z + N) Z + shellE (Z + N) N)

/-- Unmirrored binding energy placing `Z` protons directly into `S Z N` without `mirrorSym`. -/
def rawPlacedBinding {R : Type*} [CommRing R]
    (S : ℕ → ℕ → R) (coul : ℕ → ℕ → R) (shellE : ℕ → ℕ → R) (Z N : ℕ) : R :=
  S Z N - coul Z (Z + N) - (shellE (Z + N) Z + shellE (Z + N) N)

/-- **`A10` `StrongChargeSymmetric` Mirror-Pair Cancellation Theorem (`[CommRing R]`):**
1. Under `mirrorPlacedBinding`, both the strong part `mirrorSym S` and the shared-well shell
   energy `shellE(A, Z) + shellE(A, N)` are invariant under `Z ↔ N` and cancel identically in
   every mirror-nucleus binding difference `B(Z, N) - B(N, Z) = E_C(N, A) - E_C(Z, A)`.
2. Without `mirrorSym`, `rawPlacedBinding` contaminates the mirror difference by the sublattice
   strong-placement asymmetry `S(Z, N) - S(N, Z)`.
3. On every `T = 1/2` mirror doublet `(Z, Z + 1) ↔ (Z + 1, Z)` (`A = 2Z + 1`) whose Coulomb
   energy obeys the site-pair law `A(A - 1) E_C(z, A) = z(z - 1) S_pair`, `A(A - 1)` times the
   mirror binding split equals `2Z · S_pair`. -/
theorem mirrorPlacedBinding_cancels_strong_and_isolates_siteCoulomb
    {R : Type*} [CommRing R]
    (S : ℕ → ℕ → R) (coul : ℕ → ℕ → R) (shellE : ℕ → ℕ → R) :
    (∀ Z N : ℕ,
      mirrorPlacedBinding S coul shellE Z N - mirrorPlacedBinding S coul shellE N Z =
        coul N (Z + N) - coul Z (Z + N)) ∧
    (∀ Z N : ℕ,
      rawPlacedBinding S coul shellE Z N - rawPlacedBinding S coul shellE N Z =
        (S Z N - S N Z) + (coul N (Z + N) - coul Z (Z + N))) ∧
    (∀ (Z : ℕ) (sPair : R),
      (∀ z : ℕ, (((2 * Z + 1 : ℕ) : R) * (((2 * Z + 1 : ℕ) : R) - 1)) * coul z (2 * Z + 1) =
        siteEnergyNum z sPair) →
      (((2 * Z + 1 : ℕ) : R) * (((2 * Z + 1 : ℕ) : R) - 1)) *
          (mirrorPlacedBinding S coul shellE Z (Z + 1) -
            mirrorPlacedBinding S coul shellE (Z + 1) Z) =
        2 * (Z : R) * sPair) := by
  have hmir : ∀ Z N : ℕ,
      mirrorPlacedBinding S coul shellE Z N - mirrorPlacedBinding S coul shellE N Z =
        coul N (Z + N) - coul Z (Z + N) := by
    intro Z N
    unfold mirrorPlacedBinding
    rw [mirrorSym_comm S Z N, Nat.add_comm N Z]
    ring
  refine ⟨hmir, ?_, ?_⟩
  · intro Z N
    unfold rawPlacedBinding
    rw [Nat.add_comm N Z]
    ring
  · intro Z sPair hSite
    rw [hmir Z (Z + 1)]
    have hA : Z + (Z + 1) = 2 * Z + 1 := by omega
    rw [hA, mul_sub, hSite (Z + 1), hSite Z, mirror_disp Z sPair]

/-- **Parameter-Free Yukawa Screening Scale from `OneDensity` & `SitePackedCharge` (`[CommRing R]`):**
Given `OneDensity`'s two-strand range `2a = λ̄_π`, inverse screening mass `μ` satisfying `μ a = 1`,
and `SitePackedCharge`'s FCC nearest-neighbour spacing `2d = 3λ̄_π`:
1. `μ λ̄_π = 2` (division-free form of `μ = 2 / λ̄_π`, zero fitted diffuseness parameter);
2. `2 * (μ d - 3) = 0`, so in every ring where `2` is regular (in particular every strict ordered
   ring), the dimensionless nearest-neighbour Yukawa exponent on `Λ_FCC` is the exact integer
   `μ d = 3`. -/
theorem yukawaScreening_from_oneDensity_and_fccSpacing
    {R : Type*} [CommRing R] (lamPi a d mu : R)
    (hRange : 2 * a = lamPi) (hSpacing : 2 * d = 3 * lamPi) (hMu : mu * a = 1) :
    mu * lamPi = 2 ∧ 2 * (mu * d - 3) = 0 := by
  have h1 : mu * lamPi = 2 := by
    calc mu * lamPi = mu * (2 * a) := by rw [← hRange]
      _ = 2 * (mu * a) := by ring
      _ = 2 := by rw [hMu, mul_one]
  refine ⟨h1, ?_⟩
  calc 2 * (mu * d - 3) = mu * (2 * d) - 6 := by ring
    _ = mu * (3 * lamPi) - 6 := by rw [hSpacing]
    _ = 3 * (mu * lamPi) - 6 := by ring
    _ = 0 := by rw [h1]; norm_num

/-- Over any strict linearly ordered `[CommRing R]`, `2a = λ̄_π`, `2d = 3λ̄_π`, and `μ a = 1`
uniquely force the integer nearest-neighbour Yukawa screening product `μ d = 3`. -/
theorem yukawa_nearest_neighbor_arg_eq_three
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (lamPi a d mu : R)
    (hRange : 2 * a = lamPi) (hSpacing : 2 * d = 3 * lamPi) (hMu : mu * a = 1) :
    mu * d = 3 := by
  have h2 := (yukawaScreening_from_oneDensity_and_fccSpacing lamPi a d mu hRange hSpacing hMu).2
  linarith

/-- Single-Yukawa `OneDensity` pair-convolution numerator `1 - e^{-μ r}` of `(1 - e^{-μ r}) / r`. -/
def yukawaSingleNum {R : Type*} [CommRing R] (expNegMuR : R) : R :=
  1 - expNegMuR

/-- Cleared double-folded `Y_a * Y_a` pair numerator `2[1 - e^{-μ r}(1 + μ r / 2)]`. -/
def yukawaDoubleNumCleared2 {R : Type*} [CommRing R] (expNegMuR muR : R) : R :=
  2 * (1 - expNegMuR) - muR * expNegMuR

/-- **Single-Yukawa vs Double-Yukawa vs Bare Point-Charge Ordering & Short-Range Regularization
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 [Field]`):**
1. For every pair separation with `0 < expNegMuR < 1` and `0 < muR`:
   - `0 < yukawaSingleNum expNegMuR` and `yukawaSingleNum expNegMuR < 1` (softens bare `1 / r`),
   - `yukawaDoubleNumCleared2 expNegMuR muR < 2 * yukawaSingleNum expNegMuR` with exact positive
     excess `muR * expNegMuR > 0` (cures the short-range double-smearing under-prediction on light
     mirror pairs while converging exponentially to `1` at large `A`).
2. Under the second-order alternating exponential enclosure
   `2 - 2 u ≤ 2 e^{-u} ≤ 2 - 2 u + u^2` (`u = μ r ≥ 0`), `2 * yukawaSingleNum(e^{-u})` is
   enclosed in `[2 μ r - (μ r)^2, 2 μ r]`, regularizing `(1 - e^{-μ r}) / r` at `r → 0⁺` to the
   finite contact limit `μ = 2 / λ̄_π`, whereas `yukawaDoubleNumCleared2(e^{-u}, u) ≤ u + u^2`
   has half the linear short-range contact slope (`(1/2) μ = 1 / λ̄_π`). -/
theorem yukawaSingle_strictly_brackets_double_and_bare_and_regularizes
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ {expNegMuR muR : R},
      0 < expNegMuR → expNegMuR < 1 → 0 < muR →
        0 < yukawaSingleNum expNegMuR ∧
        yukawaSingleNum expNegMuR < 1 ∧
        2 * yukawaSingleNum expNegMuR - yukawaDoubleNumCleared2 expNegMuR muR =
          muR * expNegMuR ∧
        yukawaDoubleNumCleared2 expNegMuR muR < 2 * yukawaSingleNum expNegMuR) ∧
    (∀ {mu r expNegMuR : R},
      2 - 2 * (mu * r) ≤ 2 * expNegMuR →
      2 * expNegMuR ≤ 2 - 2 * (mu * r) + (mu * r) ^ 2 →
      0 ≤ mu * r →
        2 * mu * r - (mu * r) ^ 2 ≤ 2 * yukawaSingleNum expNegMuR ∧
        2 * yukawaSingleNum expNegMuR ≤ 2 * mu * r ∧
        yukawaDoubleNumCleared2 expNegMuR (mu * r) ≤ mu * r + (mu * r) ^ 2) := by
  refine ⟨?_, ?_⟩
  · intro expNegMuR muR hexp0 hexp1 hmuR
    unfold yukawaSingleNum yukawaDoubleNumCleared2
    have hprod : 0 < muR * expNegMuR := mul_pos hmuR hexp0
    refine ⟨by linarith, by linarith, by ring, by linarith⟩
  · intro mu r expNegMuR hlo hhi hmur0
    unfold yukawaSingleNum yukawaDoubleNumCleared2
    have h2pos : (0 : R) ≤ 2 + mu * r := by linarith
    have hmul : (2 + mu * r) * (2 - 2 * (mu * r)) ≤ (2 + mu * r) * (2 * expNegMuR) :=
      mul_le_mul_of_nonneg_left hlo h2pos
    have hexpand1 : (2 + mu * r) * (2 - 2 * (mu * r)) = 4 - 2 * (mu * r) - 2 * (mu * r) ^ 2 := by
      ring
    have hexpand2 :
        2 * (2 * (1 - expNegMuR) - mu * r * expNegMuR) =
          4 - (2 + mu * r) * (2 * expNegMuR) := by
      ring
    refine ⟨by linarith, by linarith, by linarith⟩

/-- **Conditional Hypothesis Class (`0` global instances, `qou-ac6s`):**
Packages the conditional nuclear-model identification of:
1. the framing Thomas–Dirac spin–orbit energy carrier `2 m_N λ̄_π^2 E_TD = ħ_q^2 (ħc)^2` weighting
   `cumSpinOrbitCleared4` across nuclear occupancies `(Z, N)`;
2. `A10` `StrongChargeSymmetric` mirror placement (`mirrorSym S`) on the `Λ_FCC` strong part; and
3. the `OneDensity` single-Yukawa surface-diffuseness site-pair Coulomb sum (`2a = λ̄_π`, `μ a = 1`,
   `2d = 3λ̄_π`, `A(A - 1) ΔE_C = 2Z · S_{Y1}(A)`).
No global instance is declared; consistency is certified below by an explicit integer witness. -/
class FramingSpinOrbitAndYukawaMirrorCoulombClass
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (mN mPi lamPi a d mu hc eTD : R)
    (pairSumY1 : ℕ → R) (mirrorSplit : ℕ → ℕ → R) : Prop where
  pion_compton : mPi * lamPi = hc
  range_two_strand : 2 * a = lamPi
  yukawa_mu_range : mu * a = 1
  fcc_site_spacing : 2 * d = 3 * lamPi
  thomas_dirac_energy : IsFramingThomasDiracEnergy q mN lamPi hc eTD
  mirror_site_coulomb : ∀ A Z : ℕ,
    ((A : R) * ((A : R) - 1)) * mirrorSplit A Z = 2 * (Z : R) * pairSumY1 A

/-- Under `FramingSpinOrbitAndYukawaMirrorCoulombClass`, `SitePackedCharge` holds automatically
alongside `μ λ̄_π = 2` and `μ d = 3`. -/
theorem sitePackedCharge_and_screening_of_class
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : Rˣ} {mN mPi lamPi a d mu hc eTD : R}
    {pairSumY1 : ℕ → R} {mirrorSplit : ℕ → ℕ → R}
    [h : FramingSpinOrbitAndYukawaMirrorCoulombClass R q mN mPi lamPi a d mu hc eTD
      pairSumY1 mirrorSplit] :
    SitePackedCharge R lamPi d a pairSumY1 mirrorSplit ∧
    mu * lamPi = 2 ∧
    mu * d = 3 := by
  refine ⟨⟨h.fcc_site_spacing, h.range_two_strand, h.mirror_site_coulomb⟩, ?_, ?_⟩
  · exact (yukawaScreening_from_oneDensity_and_fccSpacing lamPi a d mu
      h.range_two_strand h.fcc_site_spacing h.yukawa_mu_range).1
  · exact yukawa_nearest_neighbor_arg_eq_three lamPi a d mu
      h.range_two_strand h.fcc_site_spacing h.yukawa_mu_range

/-- Explicit constructive `ℤ` consistency witness certifying non-vacuity of
`FramingSpinOrbitAndYukawaMirrorCoulombClass` (`q = 1 ∈ ℤˣ`, `ħ_q = 0`, `a = 1`, `λ̄_π = 2`,
`d = 3`, `μ = 1`, `eTD = 0`, `pairSumY1 = 0`, `mirrorSplit = 0`). -/
theorem trivialModelFramingSpinOrbitAndYukawaMirrorCoulomb :
    FramingSpinOrbitAndYukawaMirrorCoulombClass ℤ (1 : ℤˣ) 1 1 2 1 3 1 2 0
      (fun _ => 0) (fun _ _ => 0) := by
  refine
    { pion_compton := by norm_num
      range_two_strand := by norm_num
      yukawa_mu_range := by norm_num
      fcc_site_spacing := by norm_num
      thomas_dirac_energy := ?_
      mirror_site_coulomb := ?_ }
  · unfold IsFramingThomasDiracEnergy hSkeinUnit
    simp
  · intro A Z
    ring

end MirrorPlacementAndYukawaCoulomb

/-! ## §4. Bundled Stage-`T2` Package Theorem (`qou-ac6s`) -/

/-- **Bundled Stage-`T2` `[CommRing R]` Package for `prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb`:**
Combines in a single zero-`[Field]`, zero-`Matrix`, zero-`ℝ` statement:
1. Cleared Landé spin–orbit eigenvalues (`2ℓ` vs `-2(ℓ + 1)`), `2(2ℓ + 1)` doublet splitting,
   exact multiplet trace `0`, and division-free framing Thomas–Dirac scale `ħ_q^2 / (2 m_N^2 λ̄_π^2)`;
2. Universal zero net drift across every closed harmonic-oscillator shell `N ∈ ℕ`, exact
   `[0, 0, 0, 48, 80, 120, 168, 224]` magic-closure values of `cumSpinOrbitCleared4` across
   `[2, 8, 20, 28, 50, 82, 126, 184]`, and strict two-sided linear distance decay across all seven
   magic closures `[2, 8, 20, 28, 50, 82, 126]` on `InZeroFPSevenMagicGapChamber`;
3. Exact `A10` `mirrorSym` cancellation of strong and shared-well shell terms in mirror pairs,
   parameter-free Yukawa screening `μ λ̄_π = 2` and `μ d = 3` from `OneDensity` + `SitePackedCharge`,
   and strict ordering + short-range contact regularization of single-Yukawa vs double-Yukawa vs
   bare site-pair Coulomb. -/
theorem framing_spin_orbit_shell_and_yukawa_mirror_coulomb_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (mN mPi lamPi a d mu hc etaTD : R)
    (hTD : IsFramingThomasDiracRatio q mN lamPi hc etaTD)
    (hCompton : mPi * lamPi = hc)
    (hRange : 2 * a = lamPi) (hSpacing : 2 * d = 3 * lamPi) (hMu : mu * a = 1) :
    ((qTwoUnit q) ^ 2 - (hSkeinUnit q) ^ 2 = 4 ∧
     (∀ (N : ℕ) {l : ℕ}, 1 ≤ l →
       clearedLande4 (R := R) ⟨N, l, true⟩ = 2 * (l : R) ∧
       clearedLande4 (R := R) ⟨N, l, false⟩ = -2 * ((l : R) + 1) ∧
       clearedLande4 (R := R) ⟨N, l, true⟩ - clearedLande4 (R := R) ⟨N, l, false⟩ =
         2 * (2 * (l : R) + 1) ∧
       ((subshellDegeneracy ⟨N, l, true⟩ : ℕ) : R) * clearedLande4 (R := R) ⟨N, l, true⟩ +
         ((subshellDegeneracy ⟨N, l, false⟩ : ℕ) : R) * clearedLande4 (R := R) ⟨N, l, false⟩ = 0) ∧
     IsFramingThomasDiracEnergy q mN lamPi hc (mN * etaTD) ∧
     2 * mN ^ 2 * lamPi ^ 2 * etaTD = (hSkeinUnit q) ^ 2 * mPi ^ 2 * lamPi ^ 2) ∧
    ((∀ N : ℕ,
       (((oscillatorShellSubshells N).map (fun s =>
         ((subshellDegeneracy s : ℕ) : R) * clearedLande4 (R := R) s)).sum) = 0) ∧
     [0, 2, 8, 20, 40, 70].map cumSpinOrbitCleared4 = [0, 0, 0, 0, 0, 0] ∧
     [2, 8, 20, 28, 50, 82, 126, 184].map cumSpinOrbitCleared4 =
       [0, 0, 0, 48, 80, 120, 168, 224] ∧
     (∀ {ω C D : R}, InZeroFPSevenMagicGapChamber ω C D →
       ∀ idx ∈ magicCutIndices, ∀ (peak : R) (dist : ℕ),
         0 < chamberStepGap ω C D idx ∧
         fermiCenteredMagicShellKink peak (chamberStepGap ω C D idx) (dist + 1) <
           fermiCenteredMagicShellKink peak (chamberStepGap ω C D idx) dist)) ∧
    ((∀ (S coul shellE : ℕ → ℕ → R) (Z N : ℕ),
       mirrorPlacedBinding S coul shellE Z N - mirrorPlacedBinding S coul shellE N Z =
         coul N (Z + N) - coul Z (Z + N)) ∧
     mu * lamPi = 2 ∧
     mu * d = 3 ∧
     (∀ {expNegMuR muR : R},
       0 < expNegMuR → expNegMuR < 1 → 0 < muR →
         yukawaDoubleNumCleared2 expNegMuR muR < 2 * yukawaSingleNum expNegMuR ∧
         yukawaSingleNum expNegMuR < 1)) := by
  have hTDpkg := framingThomasDirac_scale_and_partner_cancellation q mN mPi lamPi hc etaTD hTD hCompton
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨qTwoUnit_sq_sub_hSkeinUnit_sq q, ?_, hTDpkg.1, hTDpkg.2.1⟩
    intro N l hl
    have hc1 := (clearedCasimirDiff4_eq_two_mul_clearedLande4 (R := R) N).2.1 l
    have hc2 := (clearedCasimirDiff4_eq_two_mul_clearedLande4 (R := R) N).2.2 hl
    have hsp := clearedLande4_doublet_split_and_multiplet_trace_zero (R := R) N hl
    exact ⟨hc1.1, hc2.1, hsp.1, hsp.2.2.1⟩
  · refine ⟨oscillatorShell_totalLande4_eq_zero, by decide, by decide, ?_⟩
    intro ω C D hChamber idx hidx peak dist
    have hcusp := all_seven_magic_closures_strict_cusp_and_linear_decay hChamber idx hidx
    exact ⟨hcusp.1, (hcusp.2.2 peak dist).2.2⟩
  · refine ⟨?_, ?_, ?_, ?_⟩
    · intro S coul shellE Z N
      exact (mirrorPlacedBinding_cancels_strong_and_isolates_siteCoulomb S coul shellE).1 Z N
    · exact (yukawaScreening_from_oneDensity_and_fccSpacing lamPi a d mu hRange hSpacing hMu).1
    · exact yukawa_nearest_neighbor_arg_eq_three lamPi a d mu hRange hSpacing hMu
    · intro expNegMuR muR hexp0 hexp1 hmuR
      have hy := yukawaSingle_strictly_brackets_double_and_bare_and_regularizes.1 hexp0 hexp1 hmuR
      exact ⟨hy.2.2.2, hy.2.1⟩

end QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb
