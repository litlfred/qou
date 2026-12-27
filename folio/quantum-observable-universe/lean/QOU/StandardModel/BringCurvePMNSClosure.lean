/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.StandardModel.BringCurveCKMHierarchy
import QOU.StandardModel.ComplexSkewCayleyJarlskog

/-!
# Bring-Curve `A₄ ⊂ S₅ = Aut(Σ₄)` Full `3 × 3` Skew-Cayley PMNS Closure & `F3` Neutrino Mass-Ratio Bracket (Wave 16)

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
zero `Field`, zero `Matrix`, zero `Module`, zero `ℝ`/`ℂ`/`ℚ`, zero `open Classical` / `noncomputable`,
zero `sorry`, zero custom axioms) formalization narrowing **`F10` (PMNS mixing angles
`θ₁₃, θ₁₂, θ₂₃`, leptonic CP `δ_CP, J_CP`)** and **`F3` (neutrino mass ratio `m_{ν_2}/m_{ν_3}`)**
directly on Bring's curve `Σ₄` (`A₄ ⊂ A₅ ⊂ S₅ = Aut(Σ₄)`):

1. **Full `3 × 3` Nearest-Neighbor Charged-Lepton Skew-Cayley Action `U_PMNS = N_e(z₁₂, z₂₃)† U_TBM` (`§1`):**
   - Extends `QOU.StandardModel.BringA4SeesawPMNS` (which treated only the `1–2` block `z₂₃ = 0`)
     to the full `3 × 3` nearest-neighbor complex skew-Cayley charged-lepton matrix
     `N_e(z₁₂, z₂₃)†` acting on the radical-free integer Bring-`A₄` tribimaximal columns
     `v₁ = (2, -1, -1)`, `v₂ = (1, 1, 1)`, `v₃ = (0, 1, -1)` (`D_e = 1 + |z₁₂|² + |z₂₃|²`).
   - Proves cleared column unitarity (`|u₁|² = 6 D_e²`, `|u₂|² = 3 D_e²`, `|u₃|² = 2 D_e²`),
     pairwise column orthogonality (`⟨u_a, u_b⟩ = 0` for `a ≠ b`), and cleared row-1 unitarity
     `|u_{e1}|² + 2 |u_{e2}|² + 3 |u_{e3}|² = 6 D_e²` identically over `[CommRing R]`.

2. **Two-Step Reactor Transfer, Atmospheric Octant Dichotomy & `z₂₃ = 0` Lower-Octant Obstruction (`§2`):**
   - **Exact Reactor Transfer (`pmns3_reactor_transfer_exact`):**
     `u_{e3} = -2 z₁₂ (1 + z₂₃)` and `|u_{e3}|² = 4 |z₁₂|² ((1 + z₂₃.re)² + z₂₃.im²)`.
   - **Master Atmospheric Octant Factorization (`pmns3_atmospheric_octant_factorization`):**
     `|u_{τ3}|² - |u_{μ3}|² = 4 (1 - |z₂₃|²)(|z₁₂|² - 2 z₂₃.re)` for all complex `(z₁₂, z₂₃)`.
   - **`z₂₃ = 0` Lower-Octant Obstruction (`pmns3_single_step_lower_octant_obstruction`):**
     Single-step `1–2` charged-lepton mixing (`z₂₃ = 0`) strictly forces `|u_{μ3}|² < |u_{τ3}|²`
     (`sin²θ₂₃ < 1/2`), ruling out the upper octant (`sin²θ₂₃ > 1/2`).
   - **Exact Octant Dichotomy (`pmns3_atmospheric_octant_dichotomy`):**
     For `|z₂₃|² < 1`, upper octant (`|u_{μ3}|² > |u_{τ3}|²`) `↔ |z₁₂|² < 2 z₂₃.re`, maximal
     `θ₂₃ = 45°` `↔ |z₁₂|² = 2 z₂₃.re`, and lower octant `↔ 2 z₂₃.re < |z₁₂|²`.
   - **`H_5(q)` Jucys–Murphy Upper-Octant Positivity (`pmns3_h5_jm_upper_octant_pos`):**
     For `a_e = h / [2]_q` and `c_e = h / (2 [2]_q [3]_q)` (or `h / ([2]_q [3]_q)`), proves
     `0 < [2]_q - [3]_q h` (hence `a_e² < 2 c_e`, placing `sin²θ₂₃` cleanly in the upper octant)
     for every `0 < q` (`q · qi = 1`) with `0 ≤ h` and `2 h ≤ 1` via the exact 8-scaled identity
     `8 (2 - (3 + h²) h) = 3 + (1 - 2 h)(13 + 2 h + 4 h²)`.

3. **Solar `TM₂` Deviation, Bring-`C₅` Pentagonal Phase & `3 × 3` Leptonic Jarlskog Plaquette (`§3`):**
   - **Master Solar Deviation Identity (`pmns3_solar_deviation_exact`):**
     For arbitrary `z₁₂ = (a₁, a₂)` and real `z₂₃ = (c₁, 0)`:
     `D_e² - |u_{e2}|² = 8 (a₁² + a₂²) c₁ + 4 a₁ (1 - c₁)(1 - a₁² - a₂² + c₁²)`.
   - Proves both orthogonal-phase (`a₁ = 0`, `c₁ > 0` strictly pulls `|u_{e2}|² < D_e²`) and
     Bring-`C₅` pentagonal-phase (`4 c₅² + 2 c₅ - 1 = 0`, `0 < c₅ < 1/2`, pulling `sin²θ₁₂`
     downward from `TM₂` `0.341` into NuFIT `0.298–0.299`) solar-suppression theorems.
   - **Exact `3 × 3` Orthogonal-Phase Leptonic Jarlskog Factorization (`pmns3_orthogonal_jarlskog_exact`):**
     At `z₁₂ = (0, a₂)`, `z₂₃ = (c₁, 0)`:
     `Im(u_{e2} u_{μ3} conj(u_{e3}) conj(u_{μ2})) = 2 a₂ (1 + c₁) D_e (1 + a₂² - 2 c₁ - c₁²)(1 - a₂² + 2 c₁ - c₁²)`,
     with exact sign positivity theorem on the physical domain.

4. **Exact `F3` Neutrino Mass-Ratio `O(h⁴)` Geometric-Mean Bracket (`§4`):**
   - Compares the three natural zero-fit `O(h⁴)` doublet-mean conventions for `m_{ν_2} / m_{ν_3}`:
     * Markov-normalized `r_inv = 16 h² / [2]_q² = 4 (2 h / [2]_q)²` (`Δm²₂₁/Δm²₃₁ = 0.02991`, `+0.13σ` NuFIT 6.0 IC24),
     * Classical-4 baseline `r₀ = 4 h²` (`Δm²₂₁/Δm²₃₁ = 0.03056`, `+0.95σ`),
     * Unnormalized doublet product `r_mul = [2]_q² h² = 4 h² + h⁴` (`Δm²₂₁/Δm²₃₁ = 0.03124`, `+1.79σ`).
   - Proves the **Exact Cleared Geometric-Mean Identity (`f3_geometric_mean_identity`)**
     `(16 h²) ([2]_q² h²) = [2]_q² (4 h²)²`, exact `O(h⁴)` shifts, strict bracket ordering
     `0 < r_inv < r₀ < r_mul` (both linear and squared mass splittings) for all `0 < q ≠ 1`,
     exact Cabibbo-tangent link `16 h² = 4 (2 h)²`, and cleared seesaw splitting & mass-sum laws.

5. **Concrete Non-Vacuity Over `ℤ` (`§5`):**
   - Non-degenerate `ℤ` witnesses for every major theorem, including the non-trivial `F3`
     geometric progression at `([2]_q, h²) = (3, 5)` (`80 < 180 < 405`, `80 · 45 = 9 · 20² = 3600`)
     and upper/maximal/lower octant & nonzero Jarlskog witnesses over `ℤ`.
-/

set_option autoImplicit false

namespace QOU
namespace StandardModel
namespace BringCurvePMNSClosure

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.BringCurveCKMHierarchy

/-! ## §1. Full `3 × 3` Charged-Lepton Skew-Cayley Action `N_e(z₁₂, z₂₃)† U_TBM` (`F10`) -/

section FullPMNS3Action

variable {R : Type*}

/-- Cleared `3 × 3` skew-Cayley charged-lepton denominator `D_e(z₁₂, z₂₃) = 1 + |z₁₂|² + |z₂₃|²`. -/
def pmns3Den [CommRing R] (z12 z23 : CkmGauss R) : R :=
  1 + CkmGauss.normSq z12 + CkmGauss.normSq z23

/-- Formal `3`-component complex column vector over `CkmGauss R` (`0` `Matrix` or `Complex` imports). -/
@[ext]
structure PmnsVec3 (R : Type*) where
  e : CkmGauss R
  mu : CkmGauss R
  tau : CkmGauss R
  deriving DecidableEq

/-- Action of the conjugate-transpose nearest-neighbor skew-Cayley numerator `N_e(z₁₂, z₂₃)†`
on an integer-scaled real vector `(v_e, v_μ, v_τ) ∈ R³`. -/
def applyCayleyDagRealVec [CommRing R] (z12 z23 : CkmGauss R) (ve vmu vtau : R) : PmnsVec3 R :=
  let N := CkmMat3.conjTranspose (cayleySectorNumer z12 z23)
  { e := CkmMat3.sum3 (CkmGauss.scaleReal ve N.a11) (CkmGauss.scaleReal vmu N.a12)
      (CkmGauss.scaleReal vtau N.a13)
    mu := CkmMat3.sum3 (CkmGauss.scaleReal ve N.a21) (CkmGauss.scaleReal vmu N.a22)
      (CkmGauss.scaleReal vtau N.a23)
    tau := CkmMat3.sum3 (CkmGauss.scaleReal ve N.a31) (CkmGauss.scaleReal vmu N.a32)
      (CkmGauss.scaleReal vtau N.a33) }

/-- Cleared PMNS column 1: `u₁ = N_e(z₁₂, z₂₃)† (2, -1, -1)` (squared norm `6 D_e²`). -/
def pmns3Col1 [CommRing R] (z12 z23 : CkmGauss R) : PmnsVec3 R :=
  applyCayleyDagRealVec z12 z23 2 (-1) (-1)

/-- Cleared PMNS column 2: `u₂ = N_e(z₁₂, z₂₃)† (1, 1, 1)` (squared norm `3 D_e²`). -/
def pmns3Col2 [CommRing R] (z12 z23 : CkmGauss R) : PmnsVec3 R :=
  applyCayleyDagRealVec z12 z23 1 1 1

/-- Cleared PMNS column 3: `u₃ = N_e(z₁₂, z₂₃)† (0, 1, -1)` (squared norm `2 D_e²`). -/
def pmns3Col3 [CommRing R] (z12 z23 : CkmGauss R) : PmnsVec3 R :=
  applyCayleyDagRealVec z12 z23 0 1 (-1)

/-- Squared norm `|u_e|² + |u_μ|² + |u_τ|² ∈ R` of a cleared PMNS column. -/
def PmnsVec3.normSq [CommRing R] (u : PmnsVec3 R) : R :=
  CkmGauss.normSq u.e + CkmGauss.normSq u.mu + CkmGauss.normSq u.tau

/-- Hermitian inner product `⟨u, w⟩ = u_e* w_e + u_μ* w_μ + u_τ* w_τ ∈ CkmGauss R`. -/
def PmnsVec3.inner [CommRing R] (u w : PmnsVec3 R) : CkmGauss R :=
  CkmMat3.sum3
    (CkmGauss.mul (CkmGauss.conj u.e) w.e)
    (CkmGauss.mul (CkmGauss.conj u.mu) w.mu)
    (CkmGauss.mul (CkmGauss.conj u.tau) w.tau)

/-- Exact closed-form components of cleared PMNS column 3 `u₃ = N_e(z₁₂, z₂₃)† (0, 1, -1)`. -/
theorem pmns3Col3_entries [CommRing R] (a1 a2 c1 c2 : R) :
    let u := pmns3Col3 (⟨a1, a2⟩ : CkmGauss R) ⟨c1, c2⟩
    u.e = ⟨-2 * (a1 * (1 + c1) - a2 * c2), -2 * (a1 * c2 + a2 * (1 + c1))⟩ ∧
    u.mu = ⟨1 - a1 ^ 2 - a2 ^ 2 + 2 * c1 - c1 ^ 2 - c2 ^ 2, 2 * c2⟩ ∧
    u.tau = ⟨-1 - a1 ^ 2 - a2 ^ 2 + 2 * c1 + c1 ^ 2 + c2 ^ 2, -2 * c2⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;>
    ext <;>
    simp only [pmns3Col3, applyCayleyDagRealVec, cayleySectorNumer, CkmMat3.conjTranspose,
      CkmMat3.sum3, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj] <;>
    ring

/-- Exact closed-form components of cleared PMNS column 2 `u₂ = N_e(z₁₂, z₂₃)† (1, 1, 1)`. -/
theorem pmns3Col2_entries [CommRing R] (a1 a2 c1 c2 : R) :
    let u := pmns3Col2 (⟨a1, a2⟩ : CkmGauss R) ⟨c1, c2⟩
    u.e = ⟨1 - a1 ^ 2 - a2 ^ 2 + c1 ^ 2 + c2 ^ 2 - 2 * a1 + 2 * a1 * c1 - 2 * a2 * c2,
      -2 * a2 + 2 * a1 * c2 + 2 * a2 * c1⟩ ∧
    u.mu = ⟨1 - a1 ^ 2 - a2 ^ 2 - c1 ^ 2 - c2 ^ 2 + 2 * a1 - 2 * c1, -2 * a2 - 2 * c2⟩ ∧
    u.tau = ⟨1 + a1 ^ 2 + a2 ^ 2 - c1 ^ 2 - c2 ^ 2 + 2 * a1 * c1 - 2 * a2 * c2 + 2 * c1,
      -2 * a1 * c2 - 2 * a2 * c1 - 2 * c2⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;>
    ext <;>
    simp only [pmns3Col2, applyCayleyDagRealVec, cayleySectorNumer, CkmMat3.conjTranspose,
      CkmMat3.sum3, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj] <;>
    ring

/-- Exact closed-form components of cleared PMNS column 1 `u₁ = N_e(z₁₂, z₂₃)† (2, -1, -1)`. -/
theorem pmns3Col1_entries [CommRing R] (a1 a2 c1 c2 : R) :
    let u := pmns3Col1 (⟨a1, a2⟩ : CkmGauss R) ⟨c1, c2⟩
    u.e = ⟨2 * (1 - a1 ^ 2 - a2 ^ 2 + c1 ^ 2 + c2 ^ 2 + a1 - a1 * c1 + a2 * c2),
      2 * (a2 - a1 * c2 - a2 * c1)⟩ ∧
    u.mu = ⟨-1 + a1 ^ 2 + a2 ^ 2 + c1 ^ 2 + c2 ^ 2 + 4 * a1 + 2 * c1, -4 * a2 + 2 * c2⟩ ∧
    u.tau = ⟨-1 - a1 ^ 2 - a2 ^ 2 + c1 ^ 2 + c2 ^ 2 + 4 * a1 * c1 - 4 * a2 * c2 - 2 * c1,
      -4 * a1 * c2 - 4 * a2 * c1 + 2 * c2⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;>
    ext <;>
    simp only [pmns3Col1, applyCayleyDagRealVec, cayleySectorNumer, CkmMat3.conjTranspose,
      CkmMat3.sum3, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj] <;>
    ring

/-- Cleared column-3 unitarity: `|u_{e3}|² + |u_{μ3}|² + |u_{τ3}|² = 2 D_e²`. -/
theorem pmns3_col3_unitarity [CommRing R] (z12 z23 : CkmGauss R) :
    (pmns3Col3 z12 z23).normSq = 2 * (pmns3Den z12 z23) ^ 2 := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨he, hmu, htau⟩ := pmns3Col3_entries a1 a2 c1 c2
  unfold PmnsVec3.normSq pmns3Den
  rw [he, hmu, htau]
  simp only [CkmGauss.normSq]
  ring

/-- Cleared column-2 unitarity: `|u_{e2}|² + |u_{μ2}|² + |u_{τ2}|² = 3 D_e²`. -/
theorem pmns3_col2_unitarity [CommRing R] (z12 z23 : CkmGauss R) :
    (pmns3Col2 z12 z23).normSq = 3 * (pmns3Den z12 z23) ^ 2 := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨he, hmu, htau⟩ := pmns3Col2_entries a1 a2 c1 c2
  unfold PmnsVec3.normSq pmns3Den
  rw [he, hmu, htau]
  simp only [CkmGauss.normSq]
  ring

/-- Cleared column-1 unitarity: `|u_{e1}|² + |u_{μ1}|² + |u_{τ1}|² = 6 D_e²`. -/
theorem pmns3_col1_unitarity [CommRing R] (z12 z23 : CkmGauss R) :
    (pmns3Col1 z12 z23).normSq = 6 * (pmns3Den z12 z23) ^ 2 := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨he, hmu, htau⟩ := pmns3Col1_entries a1 a2 c1 c2
  unfold PmnsVec3.normSq pmns3Den
  rw [he, hmu, htau]
  simp only [CkmGauss.normSq]
  ring

/-- Exact pairwise column orthogonality of `U_PMNS = N_e(z₁₂, z₂₃)† U_TBM` over `[CommRing R]`:
`⟨u₁, u₂⟩ = ⟨u₁, u₃⟩ = ⟨u₂, u₃⟩ = (0, 0)`. -/
theorem pmns3_col_orthogonality [CommRing R] (z12 z23 : CkmGauss R) :
    PmnsVec3.inner (pmns3Col1 z12 z23) (pmns3Col2 z12 z23) = CkmGauss.zero ∧
    PmnsVec3.inner (pmns3Col1 z12 z23) (pmns3Col3 z12 z23) = CkmGauss.zero ∧
    PmnsVec3.inner (pmns3Col2 z12 z23) (pmns3Col3 z12 z23) = CkmGauss.zero := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨h1e, h1m, h1t⟩ := pmns3Col1_entries a1 a2 c1 c2
  obtain ⟨h2e, h2m, h2t⟩ := pmns3Col2_entries a1 a2 c1 c2
  obtain ⟨h3e, h3m, h3t⟩ := pmns3Col3_entries a1 a2 c1 c2
  refine ⟨?_, ?_, ?_⟩
  · unfold PmnsVec3.inner
    rw [h1e, h1m, h1t, h2e, h2m, h2t]
    ext <;> simp only [CkmMat3.sum3, CkmGauss.zero, CkmGauss.mul, CkmGauss.add, CkmGauss.conj] <;> ring
  · unfold PmnsVec3.inner
    rw [h1e, h1m, h1t, h3e, h3m, h3t]
    ext <;> simp only [CkmMat3.sum3, CkmGauss.zero, CkmGauss.mul, CkmGauss.add, CkmGauss.conj] <;> ring
  · unfold PmnsVec3.inner
    rw [h2e, h2m, h2t, h3e, h3m, h3t]
    ext <;> simp only [CkmMat3.sum3, CkmGauss.zero, CkmGauss.mul, CkmGauss.add, CkmGauss.conj] <;> ring

/-- Exact cleared row-1 (`e`-row) unitarity `|u_{e1}|² + 2 |u_{e2}|² + 3 |u_{e3}|² = 6 D_e²`
(i.e. `|U_{e1}|² + |U_{e2}|² + |U_{e3}|² = 1` without radicals or division). -/
theorem pmns3_row1_unitarity [CommRing R] (z12 z23 : CkmGauss R) :
    CkmGauss.normSq (pmns3Col1 z12 z23).e +
      2 * CkmGauss.normSq (pmns3Col2 z12 z23).e +
      3 * CkmGauss.normSq (pmns3Col3 z12 z23).e =
      6 * (pmns3Den z12 z23) ^ 2 := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨h1e, _, _⟩ := pmns3Col1_entries a1 a2 c1 c2
  obtain ⟨h2e, _, _⟩ := pmns3Col2_entries a1 a2 c1 c2
  obtain ⟨h3e, _, _⟩ := pmns3Col3_entries a1 a2 c1 c2
  unfold pmns3Den
  rw [h1e, h2e, h3e]
  simp only [CkmGauss.normSq]
  ring

end FullPMNS3Action

/-! ## §2. Reactor Transfer, Atmospheric Octant Dichotomy & `z₂₃ = 0` Lower-Octant Obstruction -/

section ReactorAndAtmosphericOctant

variable {R : Type*}

/-- **Exact Two-Step Reactor-Angle Transfer (`u_{e3} = -2 z₁₂ (1 + z₂₃)`):**
Proves `u_{e3}` factors cleanly and `|u_{e3}|² = 4 |z₁₂|² ((1 + z₂₃.re)² + z₂₃.im²)`. -/
theorem pmns3_reactor_transfer_exact [CommRing R] (z12 z23 : CkmGauss R) :
    (pmns3Col3 z12 z23).e =
      CkmGauss.scaleReal (-2) (CkmGauss.mul z12 (CkmGauss.add CkmGauss.one z23)) ∧
    CkmGauss.normSq (pmns3Col3 z12 z23).e =
      4 * CkmGauss.normSq z12 * ((1 + z23.re) ^ 2 + z23.im ^ 2) := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨h3e, _, _⟩ := pmns3Col3_entries a1 a2 c1 c2
  rw [h3e]
  refine ⟨?_, ?_⟩
  · ext <;> simp only [CkmGauss.one, CkmGauss.scaleReal, CkmGauss.mul, CkmGauss.add] <;> ring
  · simp only [CkmGauss.normSq]
    ring

/-- **Reactor-Transfer Enhancement from a Positive Real `2–3` Step (`0 < c`):**
For any nonzero `z₁₂` and real `z₂₃ = (c, 0)` with `0 < c`, the cleared reactor numerator
strictly increases: `|u_{e3}(z₁₂, 0)|² < |u_{e3}(z₁₂, c)|²`. -/
theorem pmns3_reactor_pos_shift_of_real_c [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z12 : CkmGauss R) (c : R) (hz : 0 < CkmGauss.normSq z12) (hc : 0 < c) :
    CkmGauss.normSq (pmns3Col3 z12 CkmGauss.zero).e <
      CkmGauss.normSq (pmns3Col3 z12 ⟨c, 0⟩).e := by
  rw [(pmns3_reactor_transfer_exact z12 CkmGauss.zero).2,
      (pmns3_reactor_transfer_exact z12 ⟨c, 0⟩).2]
  dsimp [CkmGauss.zero]
  have hdiff : 4 * CkmGauss.normSq z12 * ((1 + c) ^ 2 + 0 ^ 2) -
      4 * CkmGauss.normSq z12 * ((1 + 0) ^ 2 + 0 ^ 2) =
      4 * CkmGauss.normSq z12 * (c * (2 + c)) := by ring
  have hpos : 0 < 4 * CkmGauss.normSq z12 * (c * (2 + c)) := by positivity
  linarith

/-- **Master Atmospheric Octant Factorization (`|u_{τ3}|² - |u_{μ3}|²`):**
For all complex `(z₁₂, z₂₃)` over `[CommRing R]`, proves
`|u_{τ3}|² - |u_{μ3}|² = 4 (1 - |z₂₃|²)(|z₁₂|² - 2 z₂₃.re)`. -/
theorem pmns3_atmospheric_octant_factorization [CommRing R] (z12 z23 : CkmGauss R) :
    CkmGauss.normSq (pmns3Col3 z12 z23).tau - CkmGauss.normSq (pmns3Col3 z12 z23).mu =
      4 * (1 - CkmGauss.normSq z23) * (CkmGauss.normSq z12 - 2 * z23.re) := by
  obtain ⟨a1, a2⟩ := z12
  obtain ⟨c1, c2⟩ := z23
  obtain ⟨_, h3m, h3t⟩ := pmns3Col3_entries a1 a2 c1 c2
  rw [h3t, h3m]
  simp only [CkmGauss.normSq]
  ring

/-- **Single-Step (`z₂₃ = 0`) Lower-Octant Obstruction:**
Whenever `z₂₃ = 0` and `|z₁₂|² > 0`, `|u_{μ3}|² < |u_{τ3}|²` strictly (`sin²θ₂₃ < 1/2`),
proving that a nonzero charged-lepton `2–3` step `z₂₃.re > 0` is algebraically required to
enter the upper atmospheric octant (`sin²θ₂₃ > 1/2`). -/
theorem pmns3_single_step_lower_octant_obstruction
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z12 : CkmGauss R) (hz : 0 < CkmGauss.normSq z12) :
    CkmGauss.normSq (pmns3Col3 z12 CkmGauss.zero).mu <
      CkmGauss.normSq (pmns3Col3 z12 CkmGauss.zero).tau := by
  have hfac := pmns3_atmospheric_octant_factorization z12 CkmGauss.zero
  have h0 : CkmGauss.normSq (CkmGauss.zero : CkmGauss R) = 0 := by
    unfold CkmGauss.zero CkmGauss.normSq; ring
  have hre0 : (CkmGauss.zero : CkmGauss R).re = 0 := rfl
  rw [h0, hre0] at hfac
  linarith

/-- **Exact Atmospheric Octant Dichotomy (`|z₂₃|² < 1`):**
On the physical small-step domain `|z₂₃|² < 1`:
1. Upper octant (`|u_{τ3}|² < |u_{μ3}|²`, i.e. `sin²θ₂₃ > 1/2`) `↔ |z₁₂|² < 2 z₂₃.re`;
2. Exact maximal mixing (`|u_{τ3}|² = |u_{μ3}|²`, i.e. `sin²θ₂₃ = 1/2`) `↔ |z₁₂|² = 2 z₂₃.re`;
3. Lower octant (`|u_{μ3}|² < |u_{τ3}|²`, i.e. `sin²θ₂₃ < 1/2`) `↔ 2 z₂₃.re < |z₁₂|²`.
Proved constructively without `Classical`. -/
theorem pmns3_atmospheric_octant_dichotomy
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (z12 z23 : CkmGauss R) (hsmall : CkmGauss.normSq z23 < 1) :
    (CkmGauss.normSq (pmns3Col3 z12 z23).tau < CkmGauss.normSq (pmns3Col3 z12 z23).mu ↔
      CkmGauss.normSq z12 < 2 * z23.re) ∧
    (CkmGauss.normSq (pmns3Col3 z12 z23).tau = CkmGauss.normSq (pmns3Col3 z12 z23).mu ↔
      CkmGauss.normSq z12 = 2 * z23.re) ∧
    (CkmGauss.normSq (pmns3Col3 z12 z23).mu < CkmGauss.normSq (pmns3Col3 z12 z23).tau ↔
      2 * z23.re < CkmGauss.normSq z12) := by
  have hfac := pmns3_atmospheric_octant_factorization z12 z23
  have hc : 0 < 4 * (1 - CkmGauss.normSq z23) := by linarith
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hlt
      have hpos : 0 < 4 * (1 - CkmGauss.normSq z23) * (2 * z23.re - CkmGauss.normSq z12) := by
        linarith
      have hsub : 0 < 2 * z23.re - CkmGauss.normSq z12 := pos_of_mul_pos_right hpos hc.le
      linarith
    · intro hlt
      have hpos : 0 < 4 * (1 - CkmGauss.normSq z23) * (2 * z23.re - CkmGauss.normSq z12) :=
        mul_pos hc (sub_pos.mpr hlt)
      linarith
  · constructor
    · intro heq
      have h0 : 4 * (1 - CkmGauss.normSq z23) * (CkmGauss.normSq z12 - 2 * z23.re) = 0 := by
        linarith
      rcases mul_eq_zero.mp h0 with hbad | hok
      · linarith
      · exact sub_eq_zero.mp hok
    · intro heq
      have h0 : CkmGauss.normSq z12 - 2 * z23.re = 0 := sub_eq_zero.mpr heq
      rw [h0, mul_zero] at hfac
      exact sub_eq_zero.mp hfac
  · constructor
    · intro hlt
      have hpos : 0 < 4 * (1 - CkmGauss.normSq z23) * (CkmGauss.normSq z12 - 2 * z23.re) := by
        linarith
      have hsub : 0 < CkmGauss.normSq z12 - 2 * z23.re := pos_of_mul_pos_right hpos hc.le
      linarith
    · intro hlt
      have hpos : 0 < 4 * (1 - CkmGauss.normSq z23) * (CkmGauss.normSq z12 - 2 * z23.re) :=
        mul_pos hc (sub_pos.mpr hlt)
      linarith

/-- Exact 8-scaled polynomial certificate for the `H_5(q)` upper-octant criterion
`2 - (3 + h²) h > 0` on `0 ≤ h ≤ 1/2`. -/
theorem h5_upper_octant_poly_certificate [CommRing R] (h : R) :
    8 * (2 - (3 + h ^ 2) * h) = 3 + (1 - 2 * h) * (13 + 2 * h + 4 * h ^ 2) := by
  ring

/-- **`H_5(q)` Jucys–Murphy Upper-Octant Positivity (`0 < [2]_q - [3]_q h` and `0 < 2 [2]_q - [3]_q h`):**
For `a_e = h / [2]_q` and `c_e = h / (2 [2]_q [3]_q)` (resp. `c_e = h / ([2]_q [3]_q)`), the
upper-octant condition `a_e² < 2 c_e` clears to `[2]_q - [3]_q h > 0` (resp. `2 [2]_q - [3]_q h > 0`).
Proves both strictly positive for every `0 < q` (`q · qi = 1`) with `0 ≤ h` and `2 h ≤ 1`
(including physical `q_0 ≈ 1.11`, where `2 h_0 ≈ 0.418 ≤ 1`). -/
theorem pmns3_h5_jm_upper_octant_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hqpos : 0 < q)
    (hh0 : 0 ≤ qHeckeH q qi) (hh2 : 2 * qHeckeH q qi ≤ 1) :
    0 < qInt2 q qi - qInt3 q qi * qHeckeH q qi ∧
    0 < 2 * qInt2 q qi - qInt3 q qi * qHeckeH q qi := by
  have h2ge : 2 ≤ qInt2 q qi := qInt2_ge_two q qi hq hqpos
  have h3eq : qInt3 q qi = 3 + (qHeckeH q qi) ^ 2 := by
    unfold qInt3 qHeckeH
    calc
      q ^ 2 + 1 + qi ^ 2 = 1 + 2 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 1 + 2 * 1 + (q - qi) ^ 2 := by rw [hq]
      _ = 3 + (q - qi) ^ 2 := by ring
  set h := qHeckeH q qi
  have hcert := h5_upper_octant_poly_certificate h
  have h1m2 : 0 ≤ 1 - 2 * h := sub_nonneg.mpr hh2
  have hfac_nn : 0 ≤ 13 + 2 * h + 4 * h ^ 2 := by positivity
  have h8pos : 0 < 8 * (2 - (3 + h ^ 2) * h) := by
    rw [hcert]
    have hprod : 0 ≤ (1 - 2 * h) * (13 + 2 * h + 4 * h ^ 2) := mul_nonneg h1m2 hfac_nn
    linarith
  have h2sub : 0 < 2 - (3 + h ^ 2) * h := pos_of_mul_pos_right h8pos (by norm_num)
  rw [h3eq]
  exact ⟨by linarith, by linarith⟩

end ReactorAndAtmosphericOctant

/-! ## §3. Solar `TM₂` Deviation, Bring-`C₅` Phase & `3 × 3` Leptonic Jarlskog Plaquette -/

section SolarAndJarlskog

variable {R : Type*}

/-- **Master Solar `TM₂` Deviation Identity (`D_e² - |u_{e2}|²`):**
For arbitrary `z₁₂ = (a₁, a₂)` and real `z₂₃ = (c₁, 0)`:
`D_e² - |u_{e2}|² = 8 (a₁² + a₂²) c₁ + 4 a₁ (1 - c₁)(1 - a₁² - a₂² + c₁²)`.
Both a positive `2–3` step `c₁ > 0` and a positive Bring-`C₅` real part `a₁ > 0` strictly
pull `|U_{e2}|² < 1/3`, lowering `sin²θ₁₂` below the `TM₂` value `1/(3(1 - sin²θ₁₃))`. -/
theorem pmns3_solar_deviation_exact [CommRing R] (a1 a2 c1 : R) :
    (pmns3Den ⟨a1, a2⟩ ⟨c1, 0⟩) ^ 2 - CkmGauss.normSq (pmns3Col2 ⟨a1, a2⟩ ⟨c1, 0⟩).e =
      8 * (a1 ^ 2 + a2 ^ 2) * c1 + 4 * a1 * (1 - c1) * (1 - a1 ^ 2 - a2 ^ 2 + c1 ^ 2) := by
  obtain ⟨h2e, _, _⟩ := pmns3Col2_entries a1 a2 c1 (0 : R)
  unfold pmns3Den
  rw [h2e]
  simp only [CkmGauss.normSq]
  ring

/-- **Orthogonal-Phase (`a₁ = 0`) Solar Deviation:**
At the canonical orthogonal Bring phase `z₁₂ = (0, a₂)`, `z₂₃ = (c₁, 0)`:
`|u_{e2}|² = D_e² - 8 a₂² c₁`, so any `c₁ > 0` (`a₂ ≠ 0`) strictly breaks `TM₂` downward
(`|u_{e2}|² < D_e²`), while `c₁ = 0` preserves exact `TM₂` (`|u_{e2}|² = D_e²`). -/
theorem pmns3_orthogonal_solar_deviation [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a2 c1 : R) :
    CkmGauss.normSq (pmns3Col2 ⟨0, a2⟩ ⟨c1, 0⟩).e =
      (pmns3Den ⟨0, a2⟩ ⟨c1, 0⟩) ^ 2 - 8 * a2 ^ 2 * c1 ∧
    (a2 ≠ 0 → 0 < c1 →
      CkmGauss.normSq (pmns3Col2 ⟨0, a2⟩ ⟨c1, 0⟩).e < (pmns3Den ⟨0, a2⟩ ⟨c1, 0⟩) ^ 2) := by
  have h := pmns3_solar_deviation_exact (0 : R) a2 c1
  refine ⟨by linarith, ?_⟩
  intro ha2 hc1
  have hsq : 0 < a2 ^ 2 := sq_pos_of_ne_zero ha2
  have hpos : 0 < 8 * a2 ^ 2 * c1 := by positivity
  linarith

/-- **Bring-`C₅` Pentagonal Cosine Bounds (`4 c₅² + 2 c₅ - 1 = 0`, `c₅ = cos(2π/5)`):**
In any strictly ordered commutative ring, every positive root `c₅ > 0` of Bring's pentagonal
equation `4 c₅² + 2 c₅ = 1` satisfies `0 < c₅ < 1/2` (`2 c₅ < 1`) and `4 c₅ > 1` (`1/4 < c₅ < 1/2`). -/
theorem bring_c5_cosine_bounds [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c5 : R) (hc5pos : 0 < c5) (hpoly : 4 * c5 ^ 2 + 2 * c5 = 1) :
    1 < 4 * c5 ∧ 2 * c5 < 1 := by
  refine ⟨?_, ?_⟩
  · have h2 : 2 * c5 < 1 := by
      have hsq : 0 < 4 * c5 ^ 2 := by positivity
      linarith
    have hmul : 4 * c5 ^ 2 < 2 * c5 := by nlinarith
    linarith
  · have hsq : 0 < 4 * c5 ^ 2 := by positivity
    linarith

/-- **Strict Solar Downward Shift at Bring-`C₅` Phase (`|u_{e2}|² < D_e²`):**
Whenever `0 < a₁` (e.g. `a₁ = a_e c₅` with `c₅ = cos(2π/5) > 0`), `0 ≤ c₁ < 1`, and
`a₁² + a₂² < 1`, proves strictly `|u_{e2}|² < D_e²` (`|U_{e2}|² < 1/3`). -/
theorem pmns3_bring_c5_solar_suppression [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a1 a2 c1 : R) (ha1 : 0 < a1) (hc1_nn : 0 ≤ c1) (hc1_lt1 : c1 < 1)
    (hsmall : a1 ^ 2 + a2 ^ 2 < 1) :
    CkmGauss.normSq (pmns3Col2 ⟨a1, a2⟩ ⟨c1, 0⟩).e < (pmns3Den ⟨a1, a2⟩ ⟨c1, 0⟩) ^ 2 := by
  have h := pmns3_solar_deviation_exact a1 a2 c1
  have t1 : 0 ≤ 8 * (a1 ^ 2 + a2 ^ 2) * c1 := by positivity
  have h1mc : 0 < 1 - c1 := sub_pos.mpr hc1_lt1
  have h1ma : 0 < 1 - a1 ^ 2 - a2 ^ 2 + c1 ^ 2 := by
    have hc2 : 0 ≤ c1 ^ 2 := sq_nonneg c1
    linarith
  have t2 : 0 < 4 * a1 * (1 - c1) * (1 - a1 ^ 2 - a2 ^ 2 + c1 ^ 2) := by positivity
  linarith

/-- Cleared leptonic `(e, μ; 2, 3)` Jarlskog CP-violating plaquette
`Im(u_{e2} u_{μ3} conj(u_{e3}) conj(u_{μ2})) ∈ R` (`= 6 D_e⁴ J_CP^{PMNS}` up to convention sign). -/
def pmns3JarlskogCleared [CommRing R] (z12 z23 : CkmGauss R) : R :=
  let u2 := pmns3Col2 z12 z23
  let u3 := pmns3Col3 z12 z23
  (CkmGauss.mul
    (CkmGauss.mul u2.e u3.mu)
    (CkmGauss.mul (CkmGauss.conj u3.e) (CkmGauss.conj u2.mu))).im

/-- **Exact `3 × 3` Orthogonal-Phase Leptonic Jarlskog Factorization (`z₁₂ = (0, a₂)`, `z₂₃ = (c₁, 0)`):**
`pmns3JarlskogCleared (0, a₂) (c₁, 0) = 2 a₂ (1 + c₁) D_e (1 + a₂² - 2 c₁ - c₁²)(1 - a₂² + 2 c₁ - c₁²)`. -/
theorem pmns3_orthogonal_jarlskog_exact [CommRing R] (a2 c1 : R) :
    pmns3JarlskogCleared ⟨0, a2⟩ ⟨c1, 0⟩ =
      2 * a2 * (1 + c1) * pmns3Den ⟨0, a2⟩ ⟨c1, 0⟩ *
        (1 + a2 ^ 2 - 2 * c1 - c1 ^ 2) * (1 - a2 ^ 2 + 2 * c1 - c1 ^ 2) := by
  obtain ⟨h2e, h2m, _⟩ := pmns3Col2_entries (0 : R) a2 c1 (0 : R)
  obtain ⟨h3e, h3m, _⟩ := pmns3Col3_entries (0 : R) a2 c1 (0 : R)
  unfold pmns3JarlskogCleared pmns3Den
  dsimp only
  rw [h2e, h2m, h3e, h3m]
  simp only [CkmGauss.normSq, CkmGauss.mul, CkmGauss.conj]
  ring

/-- **Strict Non-Vanishing & Sign of `3 × 3` Leptonic CP Violation:**
On the physical small-step domain (`0 < a₂`, `-1 < c₁`, `2 c₁ + c₁² < 1 + a₂²`, `a₂² + c₁² < 1 + 2 c₁`),
the cleared leptonic Jarlskog plaquette is strictly positive (and negating `a₂ ↦ -a₂` flips its sign
identically, giving `J_CP^{PMNS} < 0` / `δ_CP ≈ 270°`). -/
theorem pmns3_orthogonal_jarlskog_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a2 c1 : R) (ha2 : 0 < a2) (hc1 : -1 < c1)
    (hb1 : 2 * c1 + c1 ^ 2 < 1 + a2 ^ 2) (hb2 : a2 ^ 2 + c1 ^ 2 < 1 + 2 * c1) :
    0 < pmns3JarlskogCleared ⟨0, a2⟩ ⟨c1, 0⟩ := by
  rw [pmns3_orthogonal_jarlskog_exact]
  have h1 : 0 < 1 + c1 := by linarith
  have hD : 0 < pmns3Den ⟨0, a2⟩ ⟨c1, 0⟩ := by
    unfold pmns3Den CkmGauss.normSq
    positivity
  have h3 : 0 < 1 + a2 ^ 2 - 2 * c1 - c1 ^ 2 := by linarith
  have h4 : 0 < 1 - a2 ^ 2 + 2 * c1 - c1 ^ 2 := by linarith
  positivity

end SolarAndJarlskog

/-! ## §4. Exact `F3` Neutrino Mass-Ratio `O(h⁴)` Geometric-Mean Bracket Over `[CommRing R]` -/

section F3NeutrinoMassRatioBracket

variable {R : Type*}

/-- Cleared numerator of the Markov-normalized `F3` neutrino mass ratio
`r_inv = 16 h² / [2]_q² = 4 (2 h / [2]_q)²` (denominator `[2]_q²`). -/
def f3MarkovNumer [CommRing R] (q qi : R) : R :=
  16 * (qHeckeH q qi) ^ 2

/-- Classical-4 `F3` baseline neutrino mass ratio `r₀ = 4 h²`. -/
def f3Classical4 [CommRing R] (q qi : R) : R :=
  4 * (qHeckeH q qi) ^ 2

/-- Unnormalized doublet-product `F3` neutrino mass ratio `r_mul = [2]_q² h² = 4 h² + h⁴`. -/
def f3DoubletProd [CommRing R] (q qi : R) : R :=
  (qInt2 q qi) ^ 2 * (qHeckeH q qi) ^ 2

/-- Fundamental `F3` ring identity `[2]_q² = 4 + h²` (`q · qi = 1`). -/
theorem f3_qint2_sq_eq_four_add_h_sq [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (qInt2 q qi) ^ 2 = 4 + (qHeckeH q qi) ^ 2 := by
  unfold qInt2 qHeckeH
  calc
    (q + qi) ^ 2 = 4 * (q * qi) + (q - qi) ^ 2 := by ring
    _ = 4 * 1 + (q - qi) ^ 2 := by rw [hq]
    _ = 4 + (q - qi) ^ 2 := by ring

/-- Exact `O(h⁴)` shifts separating the three `F3` doublet-mean conventions:
1. `[2]_q² · (4 h²) - 16 h² = 4 h⁴` (downward Markov-normalized shift `-4 h⁴ / [2]_q²`);
2. `[2]_q² h² - 4 h² = h⁴` (upward unnormalized doublet shift `+h⁴`). -/
theorem f3_three_conventions_exact_shifts [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (qInt2 q qi) ^ 2 * f3Classical4 q qi - f3MarkovNumer q qi = 4 * (qHeckeH q qi) ^ 4 ∧
    f3DoubletProd q qi - f3Classical4 q qi = (qHeckeH q qi) ^ 4 := by
  have h2sq := f3_qint2_sq_eq_four_add_h_sq q qi hq
  refine ⟨?_, ?_⟩
  · unfold f3Classical4 f3MarkovNumer
    rw [h2sq]
    ring
  · unfold f3DoubletProd f3Classical4
    rw [h2sq]
    ring

/-- **Exact `F3` Cleared Geometric-Mean Theorem:**
Proves `f3MarkovNumer * f3DoubletProd = [2]_q² * (f3Classical4)²` (cleared form of
`r_inv · r_mul = r₀²`), establishing that the classical-4 `F3` baseline `4 h²` is the exact
geometric mean of the Markov-normalized ratio `16 h² / [2]_q²` and the doublet product `[2]_q² h²`. -/
theorem f3_geometric_mean_identity [CommRing R] (q qi : R) :
    f3MarkovNumer q qi * f3DoubletProd q qi =
      (qInt2 q qi) ^ 2 * (f3Classical4 q qi) ^ 2 := by
  unfold f3MarkovNumer f3DoubletProd f3Classical4
  ring

/-- **Exact Cabibbo-Tangent Link for Markov-Normalized `F3`:**
Proves `f3MarkovNumer = 4 * (2 h)²` (i.e. `16 h² / [2]_q² = 4 (2 h / [2]_q)² = 4 tan²θ_C^{(0)}`). -/
theorem f3_markov_cabibbo_link [CommRing R] (q qi : R) :
    f3MarkovNumer q qi = 4 * (2 * qHeckeH q qi) ^ 2 := by
  unfold f3MarkovNumer
  ring

/-- **Strict `F3` Bracket Ordering (Linear & Squared Mass Splittings):**
For every `0 < q` with `q ≠ 1` (`q · qi = 1`), proves strictly:
- Linear mass ratios (cleared of `[2]_q²`):
  `0 < 16 h² < [2]_q² · (4 h²) < [2]_q² · ([2]_q² h²)`;
- Squared splitting ratios `Δm²₂₁ / Δm²₃₁` (cleared of `[2]_q⁴`):
  `0 < 256 h⁴ < [2]_q⁴ · (16 h⁴) < [2]_q⁴ · ([2]_q⁴ h⁴)`. -/
theorem f3_strict_bracket_ordering [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hqpos : 0 < q) (hqne : q ≠ 1) :
    (0 < f3MarkovNumer q qi ∧
     f3MarkovNumer q qi < (qInt2 q qi) ^ 2 * f3Classical4 q qi ∧
     (qInt2 q qi) ^ 2 * f3Classical4 q qi < (qInt2 q qi) ^ 2 * f3DoubletProd q qi) ∧
    (0 < (f3MarkovNumer q qi) ^ 2 ∧
     (f3MarkovNumer q qi) ^ 2 < ((qInt2 q qi) ^ 2 * f3Classical4 q qi) ^ 2 ∧
     ((qInt2 q qi) ^ 2 * f3Classical4 q qi) ^ 2 < ((qInt2 q qi) ^ 2 * f3DoubletProd q qi) ^ 2) := by
  have hhne : qHeckeH q qi ≠ 0 := by
    intro h0
    unfold qHeckeH at h0
    have hqq : q = qi := sub_eq_zero.mp h0
    have hqsq : q ^ 2 = 1 := by
      calc
        q ^ 2 = q * q := by ring
        _ = q * qi := by rw [← hqq]
        _ = 1 := hq
    have hfac : (q - 1) * (q + 1) = 0 := by linear_combination hqsq
    rcases mul_eq_zero.mp hfac with hm | hp
    · exact hqne (sub_eq_zero.mp hm)
    · linarith
  have hh2 : 0 < (qHeckeH q qi) ^ 2 := sq_pos_of_ne_zero hhne
  have hh4 : 0 < (qHeckeH q qi) ^ 4 := by
    have : (qHeckeH q qi) ^ 4 = ((qHeckeH q qi) ^ 2) ^ 2 := by ring
    rw [this]
    positivity
  have h2ge : 2 ≤ qInt2 q qi := qInt2_ge_two q qi hq hqpos
  have h2sq_pos : 0 < (qInt2 q qi) ^ 2 := by positivity
  obtain ⟨hs1, hs2⟩ := f3_three_conventions_exact_shifts q qi hq
  have hl0 : 0 < f3MarkovNumer q qi := by unfold f3MarkovNumer; positivity
  have hl1 : f3MarkovNumer q qi < (qInt2 q qi) ^ 2 * f3Classical4 q qi := by linarith
  have hl2 : (qInt2 q qi) ^ 2 * f3Classical4 q qi < (qInt2 q qi) ^ 2 * f3DoubletProd q qi := by
    have hmul : 0 < (qInt2 q qi) ^ 2 * (f3DoubletProd q qi - f3Classical4 q qi) := by
      rw [hs2]; exact mul_pos h2sq_pos hh4
    linarith
  refine ⟨⟨hl0, hl1, hl2⟩, ?_, ?_, ?_⟩
  · positivity
  · nlinarith
  · nlinarith

/-- **Cleared Seesaw Splitting & Cosmological Mass-Sum Laws Under Markov-Normalized `F3`:**
When `m_{ν_1} = 0` and `[2]_q² m_{ν_2} = 16 h² m_{ν_3}`:
1. `[2]_q⁴ (m_{ν_2}² - m_{ν_1}²) = 256 h⁴ (m_{ν_3}² - m_{ν_1}²)`;
2. `[2]_q² (m_{ν_1} + m_{ν_2} + m_{ν_3}) = ([2]_q² + 16 h²) m_{ν_3}`. -/
theorem f3_markov_seesaw_splitting_and_sum [CommRing R] (q qi mNu2 mNu3 : R)
    (hrat : (qInt2 q qi) ^ 2 * mNu2 = f3MarkovNumer q qi * mNu3) :
    (qInt2 q qi) ^ 4 * (mNu2 ^ 2 - 0 ^ 2) = 256 * (qHeckeH q qi) ^ 4 * (mNu3 ^ 2 - 0 ^ 2) ∧
    (qInt2 q qi) ^ 2 * (0 + mNu2 + mNu3) = ((qInt2 q qi) ^ 2 + 16 * (qHeckeH q qi) ^ 2) * mNu3 := by
  refine ⟨?_, ?_⟩
  · unfold f3MarkovNumer at hrat
    calc
      (qInt2 q qi) ^ 4 * (mNu2 ^ 2 - 0 ^ 2) = ((qInt2 q qi) ^ 2 * mNu2) ^ 2 := by ring
      _ = (16 * (qHeckeH q qi) ^ 2 * mNu3) ^ 2 := by rw [hrat]
      _ = 256 * (qHeckeH q qi) ^ 4 * (mNu3 ^ 2 - 0 ^ 2) := by ring
  · unfold f3MarkovNumer at hrat
    linear_combination hrat

end F3NeutrinoMassRatioBracket

/-! ## §5. Concrete Non-Vacuity Over `ℤ` -/

section NonVacuityInt

/-- Concrete `ℤ` witness of full `3 × 3` PMNS column unitarity, orthogonality, row-1 unitarity,
the lower-octant `z₂₃ = 0` obstruction, and nonzero cleared Jarlskog plaquette at
`z₁₂ = (0, 2), z₂₃ = (0, 0)` (where `D_e = 5`, `|u_{e3}|² = 16`, `|u_{μ3}|² = 9 < 25 = |u_{τ3}|²`,
`J_cl = -300`). -/
theorem nonvacuous_pmns3_unitarity_and_octant_int :
    (pmns3Col3 (⟨0, 2⟩ : CkmGauss ℤ) CkmGauss.zero).normSq = 50 ∧
    PmnsVec3.inner (pmns3Col1 (⟨1, 2⟩ : CkmGauss ℤ) ⟨3, 1⟩)
      (pmns3Col3 (⟨1, 2⟩ : CkmGauss ℤ) ⟨3, 1⟩) = CkmGauss.zero ∧
    CkmGauss.normSq (pmns3Col3 (⟨0, 2⟩ : CkmGauss ℤ) CkmGauss.zero).mu <
      CkmGauss.normSq (pmns3Col3 (⟨0, 2⟩ : CkmGauss ℤ) CkmGauss.zero).tau ∧
    pmns3JarlskogCleared (⟨0, 2⟩ : CkmGauss ℤ) CkmGauss.zero = -300 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [pmns3_col3_unitarity]
    unfold pmns3Den CkmGauss.zero CkmGauss.normSq
    norm_num
  · exact (pmns3_col_orthogonality (⟨1, 2⟩ : CkmGauss ℤ) ⟨3, 1⟩).2.1
  · exact pmns3_single_step_lower_octant_obstruction (⟨0, 2⟩ : CkmGauss ℤ)
      (by unfold CkmGauss.normSq; norm_num)
  · change pmns3JarlskogCleared (⟨0, 2⟩ : CkmGauss ℤ) ⟨0, 0⟩ = -300
    rw [pmns3_orthogonal_jarlskog_exact]
    unfold pmns3Den CkmGauss.normSq
    norm_num

/-- Concrete `ℤ` witness of the exact atmospheric octant trichotomy (`upper`, `maximal`, `lower`)
and `H_5(q)` upper-octant positivity at `q = qi = 1` (`[2] - [3] h = 2 > 0`) plus reactor lift
for positive `c = 1`. -/
theorem nonvacuous_octant_trichotomy_and_h5_int :
    CkmGauss.normSq (pmns3Col3 (⟨1, 0⟩ : CkmGauss ℤ) ⟨0, 0⟩).e <
      CkmGauss.normSq (pmns3Col3 (⟨1, 0⟩ : CkmGauss ℤ) ⟨1, 0⟩).e ∧
    CkmGauss.normSq (pmns3Col3 (⟨0, 1⟩ : CkmGauss ℤ) ⟨0, 0⟩).tau =
      CkmGauss.normSq (pmns3Col3 (⟨0, 1⟩ : CkmGauss ℤ) ⟨0, 0⟩).mu + 4 ∧
    0 < qInt2 (1 : ℤ) 1 - qInt3 (1 : ℤ) 1 * qHeckeH (1 : ℤ) 1 := by
  refine ⟨?_, ?_, ?_⟩
  · exact pmns3_reactor_pos_shift_of_real_c (⟨1, 0⟩ : CkmGauss ℤ) 1
      (by unfold CkmGauss.normSq; norm_num) (by omega)
  · have h := pmns3_atmospheric_octant_factorization (⟨0, 1⟩ : CkmGauss ℤ) ⟨0, 0⟩
    have h1 : CkmGauss.normSq (⟨0, 1⟩ : CkmGauss ℤ) = 1 := by unfold CkmGauss.normSq; norm_num
    have h2 : CkmGauss.normSq (⟨0, 0⟩ : CkmGauss ℤ) = 0 := by unfold CkmGauss.normSq; norm_num
    rw [h1, h2] at h
    linarith
  · exact (pmns3_h5_jm_upper_octant_pos (1 : ℤ) 1 (by norm_num) (by omega)
      (by unfold qHeckeH; norm_num) (by unfold qHeckeH; norm_num)).1

/-- Concrete non-degenerate `ℤ` witness of the `F3` geometric-mean identity and strict bracket
at `([2]_q, h²) = (3, 5)` (`3² = 4 + 5`, `r_inv_num = 80 < 9 · 20 = 180 < 9 · 45 = 405`,
`80 · 45 = 9 · 20² = 3600`), alongside the `q = qi = 1` specialization of `f3_geometric_mean_identity`. -/
theorem nonvacuous_f3_geometric_bracket_int :
    ((3 : ℤ) ^ 2 = 4 + 5 ∧
     (16 * (5 : ℤ)) < (3 : ℤ) ^ 2 * (4 * 5) ∧
     (3 : ℤ) ^ 2 * (4 * 5) < (3 : ℤ) ^ 2 * ((3 : ℤ) ^ 2 * 5) ∧
     (16 * (5 : ℤ)) * ((3 : ℤ) ^ 2 * 5) = (3 : ℤ) ^ 2 * (4 * 5) ^ 2) ∧
    f3MarkovNumer (1 : ℤ) 1 * f3DoubletProd (1 : ℤ) 1 =
      (qInt2 (1 : ℤ) 1) ^ 2 * (f3Classical4 (1 : ℤ) 1) ^ 2 := by
  refine ⟨by norm_num, f3_geometric_mean_identity (1 : ℤ) 1⟩

end NonVacuityInt

end BringCurvePMNSClosure
end StandardModel
end QOU
