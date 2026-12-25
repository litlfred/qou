/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Core.CalculusDimensionObstruction

/-!
# Form C Mode Count (`b = 1`) and Bring Genus-4 Ratio (`r = 1/4 = 1/g_Bring`, `H = [2]_q/(8π)`)

Pure integer, `[CommRing R]`, and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
formalisation of the algebraic prefactors entering Form C for `1 / α_EM`:

1. **Section 1 — Woronowicz 3D Contact & `4D_+` Mode Count (`contact3d_and_4dplus_mode_count`):**
   Composing directly with `QOU.QuantumObservableUniverse.CalculusDimensionObstruction`,
   on the 3D Woronowicz contact calculus (`d = 3`, `distributionRank 3 = 2`, `starTarget 3 2 = 1`),
   subtracting 1 gauge parameter + 1 Gauss/transverse constraint leaves `3 - 2 = 1` propagating
   real Bose mode (`b = 1`), agreeing with the `4D_+` bicovariant calculus (`V = 1_θ ⊕ 3`) after
   removing the 1D non-classical central inner-derivation singlet `θ` (`4 - 1 - 2 = 1`), whereas
   4D Maxwell (`d = 4`) leaves `4 - 2 = 2` transverse polarizations.
2. **Section 2 — Bring Riemann–Hurwitz (`bring_riemann_hurwitz_forces_g4`):**
   For the `(2, 4, 5)` triangle group with `|S₅| = 120` and hyperbolic area defect
   `1 - (1/2 + 1/4 + 1/5) = 1/20`, the cleared Riemann–Hurwitz equation
   `20 * (2 - 2g) + 120 = 0` factors as `40 * (4 - g) = 0`, uniquely forcing Bring's genus
   `g = 4`, Euler characteristic `χ = -6`, and first Betti number `b₁ = 8`.
3. **Section 3 — Gauss–Bonnet / Betti Coincidence & Unified `r = 1/4 = 1/g_Bring`
   (`bring_quarter_ratio_unification`, `betti_eq_gauss_bonnet_iff_g4`):**
   Proves over any `[CommRing R]` (division-free) that:
   - the local Gauss–Bonnet ratios `|χ| / (2 Area) = 1 / (4π)` and `|χ| / (4 Area) = 1 / (8π)`
     are genus-independent,
   - the global Betti denominator `π b₁ = 2π g` coincides with `8π` iff `g = 4`,
   - `π b₁ = g · (2π)` identifies `r = μ₁^Betti / (1 / (2π)) = 1 / g` (equalling `1/4` at `g = 4`),
   - combined with the `S₅ × ℤ₂` Schur period-share equations `8 w₀₀ = a₀`, `μ₁ = 4 w₀₀`,
     `4π a₀ = 1`, `H = [2]_q μ₁`, `c₂ = H μ₁ Δ`, gives simultaneously `w₀₀ / μ₁ = 1/4`,
     `μ₁² / a₀² = 1/4`, `8π H = [2]_q`, and `64 π² c₂ = [2]_q Δ`.

Zero `ℝ`, zero `ℂ`, zero `[Field]`, zero `Matrix`, zero `sorry`, zero custom axioms.
-/

set_option autoImplicit false

namespace QOU.Core.FormCModeCountAndBringRatio

open QOU.QuantumObservableUniverse.CalculusDimensionObstruction

section ModeCount

/-- Number of physical propagating transverse gauge degrees of freedom in dimension `d`
after subtracting 1 gauge parameter and 1 Gauss/longitudinal constraint: `d - 2`. -/
def maxwellPropDof (d : ℕ) : ℕ := d - 2

/-- Number of physical propagating gauge degrees of freedom in a `d`-dimensional bicovariant
calculus with `innerDeriv` non-classical inner-derivation 1-forms (for `4D_+`, `d = 4`,
`innerDeriv = 1` for the central singlet `θ = cup_q`): `d - innerDeriv - 2`. -/
def bicovariantPropDof (d innerDeriv : ℕ) : ℕ := d - innerDeriv - 2

/-- **3D Contact & `4D_+` Mode Count (`contact3d_and_4dplus_mode_count`):**
Composing directly with `CalculusDimensionObstruction.woronowicz_is_contact` and `starTarget`:
1. On Woronowicz's 3D contact calculus (`d = 3`), `distributionRank 3 = 2`,
   `starTarget 3 2 = 1` (3D Hodge duality `⋆ : Ω² → Ω¹` dualizes curvature to 1 scalar mode),
   and `maxwellPropDof 3 = 1` (`b = 1` propagating scalar Bose mode);
2. On Woronowicz's `4D_+` calculus (`V = 1_θ ⊕ 3`), removing the 1D central inner-derivation
   singlet `θ` gives `bicovariantPropDof 4 1 = 1` (agreeing with `b = 1`);
3. By contrast, 4D Maxwell has `maxwellPropDof 4 = 2 ≠ maxwellPropDof 3`. -/
theorem contact3d_and_4dplus_mode_count :
    distributionRank 3 = 2 ∧
    starTarget 3 2 = 1 ∧
    maxwellPropDof 3 = 1 ∧
    bicovariantPropDof 4 1 = 1 ∧
    maxwellPropDof 4 = 2 ∧
    maxwellPropDof 3 ≠ maxwellPropDof 4 := by
  refine ⟨woronowicz_is_contact.1, rfl, rfl, rfl, rfl, by decide⟩

end ModeCount

section BringRingAlgebra

variable {R : Type*} [CommRing R]

/-- Euler characteristic `χ(Σ_g) = 2 - 2g` of a closed oriented genus-`g` surface. -/
def eulerChar (g : R) : R := 2 - 2 * g

/-- Positive Euler magnitude `|χ(Σ_g)| = 2g - 2` for hyperbolic surfaces (`g ≥ 2`). -/
def absEulerChar (g : R) : R := 2 * g - 2

/-- First Betti number `b₁(Σ_g) = 2g`. -/
def firstBetti (g : R) : R := 2 * g

/-- Hyperbolic Gauss–Bonnet area `Area(Σ_g) = -2π χ(Σ_g) = 4π(g - 1)`. -/
def hyperbolicArea (πSym g : R) : R := 4 * πSym * (g - 1)

/-- Cleared Riemann–Hurwitz identity for Bring's `(2, 4, 5)` triangle group (`|S₅| = 120`,
defect `1 - (1/2 + 1/4 + 1/5) = 1/20`): `20 * χ(Σ_g) + 120 = 40 * (4 - g)`. -/
theorem bring_riemann_hurwitz_cleared (g : R) :
    20 * eulerChar g + 120 = 40 * (4 - g) := by
  unfold eulerChar
  ring

/-- **Unified Gauss–Bonnet, Betti, Schur-Handle, and Form-C Clearing Identity
(`bring_quarter_ratio_unification`):**
Over every `[CommRing R]`:
1. `|χ(Σ_g)| * (4π) = 2 * Area(Σ_g)` (`a₀ = |χ|/(2 Area) = 1/(4π)`, genus-independent),
2. `|χ(Σ_g)| * (8π) = 4 * Area(Σ_g)` (`μ₁^GB = |χ|/(4 Area) = 1/(8π)`, genus-independent),
3. `π b₁(Σ_g) - 8π = 2π (g - 4)` (Betti denominator meets `8π` uniquely at `g = 4`),
4. `π b₁(Σ_g) = g * (2π)` (2D momentum-plane thermal ratio `r = μ₁^Betti / (1/(2π)) = 1/g`),
5. Given the `S₅ × ℤ₂` Schur period-share equations `8 w₀₀ = a₀`, `μ₁ = 4 w₀₀`, `4π a₀ = 1`,
   one-loop `H = (q + qi) μ₁`, and two-loop `c₂ = H μ₁ Δ`, we obtain simultaneously:
   `2 μ₁ = a₀`, `4 w₀₀ = μ₁` (`w₀₀ / μ₁ = 1/4 = 1/g_Bring`), `4 μ₁² = a₀²`,
   `8π μ₁ = 1`, `8π H = q + qi` (`H = [2]_q/(8π)`), and `64 π² c₂ = (q + qi) Δ`. -/
theorem bring_quarter_ratio_unification (πSym g q qi w00 a0 μ1 H c2 Δ : R) :
    absEulerChar g * (4 * πSym) = 2 * hyperbolicArea πSym g ∧
    absEulerChar g * (8 * πSym) = 4 * hyperbolicArea πSym g ∧
    πSym * firstBetti g - 8 * πSym = 2 * πSym * (g - 4) ∧
    πSym * firstBetti g = g * (2 * πSym) ∧
    (8 * w00 = a0 → μ1 = 4 * w00 → 4 * πSym * a0 = 1 →
      H = (q + qi) * μ1 → c2 = H * μ1 * Δ →
      2 * μ1 = a0 ∧
      4 * w00 = μ1 ∧
      4 * μ1 ^ 2 = a0 ^ 2 ∧
      8 * πSym * μ1 = 1 ∧
      8 * πSym * H = q + qi ∧
      64 * πSym ^ 2 * c2 = (q + qi) * Δ) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold absEulerChar hyperbolicArea; ring
  · unfold absEulerChar hyperbolicArea; ring
  · unfold firstBetti; ring
  · unfold firstBetti; ring
  · intro h8 h4 ha0 hH hc2
    have h2mu : 2 * μ1 = a0 := by linear_combination 2 * h4 + h8
    have h4w : 4 * w00 = μ1 := h4.symm
    have h4mu2 : 4 * μ1 ^ 2 = a0 ^ 2 := by linear_combination (2 * μ1 + a0) * h2mu
    have h8pi_mu : 8 * πSym * μ1 = 1 := by linear_combination 4 * πSym * h2mu + ha0
    have h8pi_H : 8 * πSym * H = q + qi := by
      rw [hH]
      linear_combination (q + qi) * h8pi_mu
    have h64 : 64 * πSym ^ 2 * c2 = (q + qi) * Δ := by
      rw [hc2]
      calc
        64 * πSym ^ 2 * (H * μ1 * Δ) = (8 * πSym * H) * (8 * πSym * μ1) * Δ := by ring
        _ = (q + qi) * 1 * Δ := by rw [h8pi_H, h8pi_mu]
        _ = (q + qi) * Δ := by ring
    exact ⟨h2mu, h4w, h4mu2, h8pi_mu, h8pi_H, h64⟩

end BringRingAlgebra

section OrderedRingUniqueness

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Bring Riemann–Hurwitz Uniquely Forces `g = 4` (`bring_riemann_hurwitz_forces_g4`):**
Over every strictly ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. `20 * eulerChar g + 120 = 0 ↔ g = 4`,
2. At `g = 4`: `eulerChar 4 = -6`, `absEulerChar 4 = 6`, and `firstBetti 4 = 8`. -/
theorem bring_riemann_hurwitz_forces_g4 (g : R) :
    (20 * eulerChar g + 120 = 0 ↔ g = 4) ∧
    eulerChar (4 : R) = -6 ∧
    absEulerChar (4 : R) = 6 ∧
    firstBetti (4 : R) = 8 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [bring_riemann_hurwitz_cleared]
    constructor
    · intro h
      linarith
    · intro h
      rw [h]
      ring
  · unfold eulerChar; norm_num
  · unfold absEulerChar; norm_num
  · unfold firstBetti; norm_num

/-- **Betti-vs-Gauss–Bonnet Uniqueness at Bring's Genus (`betti_eq_gauss_bonnet_iff_g4`):**
Over every strictly ordered commutative ring with `0 < πSym`, the global Betti denominator
`πSym * firstBetti g` equals the genus-independent Gauss–Bonnet denominator `8 * πSym`
if and only if `g = 4` (uniquely fixing `r = 1/g = 1/4`). -/
theorem betti_eq_gauss_bonnet_iff_g4 {πSym g : R} (hπ : 0 < πSym) :
    πSym * firstBetti g = 8 * πSym ↔ g = 4 := by
  constructor
  · intro h
    have hdiff : 2 * πSym * (g - 4) = 0 := by
      unfold firstBetti at h
      linear_combination h
    rcases lt_trichotomy (g - 4) 0 with hlt | heq | hgt
    · have : 2 * πSym * (g - 4) < 0 := mul_neg_of_pos_of_neg (by linarith) hlt
      linarith
    · exact sub_eq_zero.mp heq
    · have : 0 < 2 * πSym * (g - 4) := mul_pos (by linarith) hgt
      linarith
  · intro hg
    rw [hg]
    unfold firstBetti
    ring

end OrderedRingUniqueness

end QOU.Core.FormCModeCountAndBringRatio
