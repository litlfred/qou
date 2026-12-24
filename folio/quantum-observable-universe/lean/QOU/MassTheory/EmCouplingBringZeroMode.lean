import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Additive Bring Zero-Mode Combinatorics & Symbolic Period Identities (`[CommRing K]`)

Algebraic core of `QOU.MassTheory.EmCouplingBringZeroMode` (`epic qou-dk7p`):
* Exact `(2,4,5)` hyperbolic-triangle tiling counts (`bringTilingFaces = 240`,
  `bringTilingEdges = 360`, `bringTilingVertices = 114`, `bringTilingEuler = -6`,
  `bringTiling_b1 : 2 - bringTilingEuler = 8`) and `firstBetti g = 2 * g`.
* Symbolic-period (`p : K`) Hodge and Gauss–Bonnet identities over any commutative ring in
  which `2` and `5` are units (`bringZeroModeValueP p = 2 · (3p)⁻¹` with `Ring.inverse`,
  `gaussBonnetAreaP p g = 4 * p * (g - 1)`, `bringSurfaceAreaP p = 12 * p`,
  `hodgeRatioP_at_g4`, `bringZeroMode_fully_tiling_derivedP`).

The `ℝ` (`p = Real.pi`) specialization lives in
`QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal`, and the Bloch–Wigner conjecture
carrier `BringZeroModeBlochClass` lives in
`QOU.Transcendental.MassTheory.EmCouplingBringZeroModeBloch`.

-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-- Ref: [riera-rodriguez-1992] pp. 180–181 (Γ* the (2,4,5) triangle group; B = Δ/Γ, genus 4)
-- Ref: [beardon1983] Beardon (1983), The Geometry of Discrete Groups, Springer GTM 91, Theorem 7.13.1 & Theorem 10.4.3.
-- Ref: [ratcliffe] Ratcliffe (2019), Foundations of Hyperbolic Manifolds, 3rd ed., Springer GTM 149, Theorem 3.5.5 & Theorem 9.3.1.
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- First Betti number of a genus-`g` orientable surface over a generic semiring: `b₁ = 2g`. -/
def firstBettiP {R : Type*} [Semiring R] (g : R) : R := 2 * g

/-- First Betti number `b₁ = 2g` on `ℝ`. -/
def firstBetti (g : ℝ) : ℝ := 2 * g

-- Ref: [riera-rodriguez-1992] pp. 180–181 (Γ*/Γ ≅ S₅; 2·|S₅| = 240 triangles)
/-- Number of triangles in the `(2,4,5)` tiling of Bring's curve. -/
def bringTilingFaces : ℕ := 240

/-- Edge count forced by the tiling (`E = 3F/2 = 360`). -/
def bringTilingEdges : ℕ := 3 * bringTilingFaces / 2

/-- Vertex count forced by the corner angles (`V = F/4 + F/8 + F/10 = 60 + 30 + 24 = 114`). -/
def bringTilingVertices : ℕ :=
  bringTilingFaces / 4 + bringTilingFaces / 8 + bringTilingFaces / 10

/-- Euler characteristic of the tiled surface, `χ = V − E + F`. -/
def bringTilingEuler : ℤ :=
  (bringTilingVertices : ℤ) - (bringTilingEdges : ℤ) + (bringTilingFaces : ℤ)

/-- **`χ = −6`, computed from the tiling** (`114 − 360 + 240`). -/
theorem bringTilingEuler_eq : bringTilingEuler = -6 := by
  unfold bringTilingEuler bringTilingVertices bringTilingEdges bringTilingFaces
  norm_num

/-- **The genus is forced to `4`:** `χ = 2 − 2g` with `χ = −6` gives `g = 4`. -/
theorem bringTiling_genus_four : bringTilingEuler = 2 - 2 * (4 : ℤ) := by
  rw [bringTilingEuler_eq]; norm_num

/-- **The first Betti number is forced to `8`:** `b₁ = 2 − χ = 8`. -/
theorem bringTiling_b1 : 2 - bringTilingEuler = 8 := by
  rw [bringTilingEuler_eq]; norm_num

/-- Tiling-derived `b₁ = 8` matches `firstBettiP 4` over any ring `R`. -/
theorem bringTiling_b1_eq_firstBettiP {R : Type*} [Ring R] :
    ((2 - bringTilingEuler : ℤ) : R) = firstBettiP (4 : R) := by
  rw [bringTiling_b1]; unfold firstBettiP; norm_num

/-- Tiling-derived `b₁ = 8` matches `firstBetti 4` on `ℝ`. -/
theorem bringTiling_b1_eq_firstBetti :
    ((2 - bringTilingEuler : ℤ) : ℝ) = firstBetti 4 :=
  bringTiling_b1_eq_firstBettiP

/-- Symbolic Gauss–Bonnet area `4p(g - 1)` of a genus-`g` hyperbolic surface. Division-free, so
it is stated over any commutative ring. -/
def gaussBonnetAreaP {K : Type*} [CommRing K] (p g : K) : K := 4 * p * (g - 1)

section SymbolicPeriod

/-! Stated over a commutative ring, ring-first (qou-lean-rules §7c): `a / b` is
`a * Ring.inverse b` (`= a / b` over a field, `Ring.inverse_eq_inv'`), and the identities assume
only that the small integers `2` and `5` are units (automatic in characteristic zero). The
period `p` need not be a unit: `Ring.inverse (c * p) = Ring.inverse p * Ring.inverse c` always. -/

variable {K : Type*} [CommRing K]

/-- Symbolic Bring zero-mode `2 / (3p)` with period symbol `p : K`. -/
noncomputable def bringZeroModeValueP (p : K) : K := 2 * Ring.inverse (3 * p)

/-- Symbolic genus-Hodge ratio `2g / (4p(g - 1))`. -/
noncomputable def hodgeRatioP (p g : K) : K := 2 * g * Ring.inverse (4 * p * (g - 1))

/-- Symbolic `(2,4,5)` fundamental triangle angle defect `p - (p/2 + p/4 + p/5)`. -/
noncomputable def bringFundamentalTriangleAreaP (p : K) : K :=
  p - (p * Ring.inverse 2 + p * Ring.inverse 4 + p * Ring.inverse 5)

/-- Symbolic total tiling area `240 · (p / 20) = 12p` of Bring's curve. -/
noncomputable def bringSurfaceAreaP (p : K) : K :=
  240 * bringFundamentalTriangleAreaP p

/-- Symbolic topological homology ratio `(2 · 4) / Area`. -/
noncomputable def bringGroupHomologyRatioP (p : K) : K :=
  (2 * 4) * Ring.inverse (bringSurfaceAreaP p)

/-- `8 / (12p) = 2 / (3p)` for a unit `2` (`3` need not be a unit: both sides carry the same
`Ring.inverse (3p)`). -/
private theorem eight_inv_twelve (p : K) (h2 : IsUnit (2 : K)) :
    8 * Ring.inverse (12 * p) = bringZeroModeValueP p := by
  unfold bringZeroModeValueP
  have h4 : IsUnit (4 : K) := by
    have e : (4 : K) = 2 * 2 := by norm_num
    rw [e]; exact h2.mul h2
  have e12 : (12 : K) * p = 4 * (3 * p) := by ring
  rw [e12, Ring.mul_inverse_rev]
  have e4 := Ring.mul_inverse_cancel _ h4
  linear_combination 2 * Ring.inverse (3 * p) * e4

theorem hodgeRatioP_at_g4 (p : K) (h2 : IsUnit (2 : K)) :
    hodgeRatioP p 4 = bringZeroModeValueP p := by
  rw [← eight_inv_twelve p h2]
  unfold hodgeRatioP
  congr 1
  · norm_num
  · congr 1; ring

/-- The `(2,4,5)` tiling has total area `12p`, for units `2`, `5`. -/
theorem bringSurfaceAreaP_eq_twelve (p : K) (h2 : IsUnit (2 : K)) (h5 : IsUnit (5 : K)) :
    bringSurfaceAreaP p = 12 * p := by
  unfold bringSurfaceAreaP bringFundamentalTriangleAreaP
  have h4 : IsUnit (4 : K) := by
    have e : (4 : K) = 2 * 2 := by norm_num
    rw [e]; exact h2.mul h2
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := Ring.mul_inverse_cancel _ h4
  have e5 := Ring.mul_inverse_cancel _ h5
  linear_combination (-120 * p) * e2 - 60 * p * e4 - 48 * p * e5

theorem bring_group_homology_ratioP_exact (p : K) (h2 : IsUnit (2 : K)) (h5 : IsUnit (5 : K)) :
    bringGroupHomologyRatioP p = bringZeroModeValueP p := by
  rw [← eight_inv_twelve p h2]
  unfold bringGroupHomologyRatioP
  rw [bringSurfaceAreaP_eq_twelve p h2 h5]
  norm_num

theorem bringSurfaceAreaP_eq_gaussBonnet (p : K) (h2 : IsUnit (2 : K)) (h5 : IsUnit (5 : K)) :
    bringSurfaceAreaP p = gaussBonnetAreaP p 4 := by
  rw [bringSurfaceAreaP_eq_twelve p h2 h5]
  unfold gaussBonnetAreaP
  ring

theorem bringZeroModeP_genus_determined (p : K) (h2 : IsUnit (2 : K)) :
    bringZeroModeValueP p = firstBettiP (4 : K) * Ring.inverse (gaussBonnetAreaP p 4) := by
  rw [← eight_inv_twelve p h2]
  unfold firstBettiP gaussBonnetAreaP
  congr 1
  · norm_num
  · congr 1; ring

theorem bringZeroMode_fully_tiling_derivedP (p : K) (h2 : IsUnit (2 : K)) (h5 : IsUnit (5 : K)) :
    ((2 - bringTilingEuler : ℤ) : K) * Ring.inverse (bringSurfaceAreaP p) =
      bringZeroModeValueP p := by
  rw [bringTiling_b1_eq_firstBettiP, bringSurfaceAreaP_eq_gaussBonnet p h2 h5]
  exact (bringZeroModeP_genus_determined p h2).symm

end SymbolicPeriod

end QOU.Archimedean
