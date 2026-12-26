/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Symbolic Beta-Decay Phase-Space Antiderivative and Laurent Identities (`[CommRing R]`)

Pure ring-level (`{R : Type*} [CommRing R]`, zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`,
zero `sorry`, zero empirical literals) algebraic identities backing the exact closed-form
symbolic evaluation of the neutron beta-decay phase-space factor `f(W₀)` at tree level
(`f₀`), first Coulomb Bernoulli order (`O(π α)`), and second Coulomb Bernoulli order
(`O((π α)²)`):

1. **Tree-Level Cleared Antiderivative (`beta_tree_antideriv_ring`, `beta_tree_endpoint_ring`,
   `beta_tree_rapidity_deriv_ring`):**
   With `P̃₀(W, W₀) = 12 W⁴ - 30 W³ W₀ + (20 W₀² - 4) W² + 15 W₀ W - 20 W₀² - 8`,
   `W · P̃₀ + (W² - 1) · ∂_W P̃₀ + 15 W₀ = 60 W (W² - 1) (W₀ - W)²`,
   `P̃₀(W₀, W₀) = 2 W₀⁴ - 9 W₀² - 8`, and over any hyperbolic pair `c² - s² = 1`,
   `c · P̃₀(c, W₀) + s · (∂_W P̃₀(c, W₀) · s) + 15 W₀ = 60 c s² (W₀ - c)²`.
2. **Odd-Harmonic Hyperbolic Laurent Form (`beta_tree_laurent_ring`):**
   For any reciprocal unit pair `u · ui = 1`,
   `(u - ui) ((u + ui)⁴ - 18 (u + ui)² - 64) = (u⁵ - ui⁵) - 15 (u³ - ui³) - 80 (u - ui)`
   (vanishing even harmonics `k = 2, 4`).
3. **`O(π α)` Coulomb Polynomial Antiderivative (`beta_coulomb1_antideriv_ring`,
   `beta_coulomb1_poly_ring`):**
   With `F̃₁(W, W₀) = 6 W⁵ - 15 W₀ W⁴ + 10 W₀² W³`,
   `∂_W F̃₁ = 30 W² (W₀ - W)²` and `F̃₁(W₀, W₀) - F̃₁(1, W₀) = (W₀ - 1)³ (W₀² + 3 W₀ + 6)`.
4. **`O((π α)²)` Coulomb Cleared Antiderivative & Laurent Form (`beta_coulomb2_antideriv_ring`,
   `beta_coulomb2_endpoint_ring`, `beta_coulomb2_rapidity_deriv_ring`,
   `beta_coulomb2_laurent_ring`):**
   With `Q̃₂(W, W₀) = 12 W⁴ - 30 W³ W₀ + (20 W₀² + 16) W² - 45 W₀ W + 40 W₀² + 32`,
   `W · Q̃₂ + (W² - 1) · ∂_W Q̃₂ - 45 W₀ = 60 W³ (W₀ - W)²`,
   `Q̃₂(W₀, W₀) = 2 W₀⁴ + 11 W₀² + 32`, and
   `(u - ui) ((u + ui)⁴ + 22 (u + ui)² + 256) = (u⁵ - ui⁵) + 25 (u³ - ui³) + 280 (u - ui)`.

-- Ref: [wilkinson1982] D. H. Wilkinson, Analysis of neutron β-decay, Nucl. Phys. A 377 (1982) 474.
-/

set_option autoImplicit false

namespace QOU.Core.BetaPhaseSpaceSymbolic

variable {R : Type*} [CommRing R]

/-! ## Section 1 — Tree-Level Phase-Space Antiderivative and Laurent Form -/

/-- Cleared algebraic polynomial factor `P̃₀(W, W₀)` in `60 F₀(W; W₀) = √(W²-1) P̃₀ + 15 W₀ arccosh W`. -/
def betaTreePoly (W W0 : R) : R :=
  12 * W ^ 4 - 30 * W ^ 3 * W0 + (20 * W0 ^ 2 - 4) * W ^ 2 + 15 * W0 * W - 20 * W0 ^ 2 - 8

/-- Formal `W`-derivative `∂_W P̃₀(W, W₀)`. -/
def betaTreePolyDeriv (W W0 : R) : R :=
  48 * W ^ 3 - 90 * W ^ 2 * W0 + 2 * (20 * W0 ^ 2 - 4) * W + 15 * W0

/-- **Tree-level cleared differential equation over any `[CommRing R]`:**
`W P̃₀(W, W₀) + (W² - 1) ∂_W P̃₀(W, W₀) + 15 W₀ = 60 W (W² - 1) (W₀ - W)²`. -/
theorem beta_tree_antideriv_ring (W W0 : R) :
    W * betaTreePoly W W0 + (W ^ 2 - 1) * betaTreePolyDeriv W W0 + 15 * W0 =
      60 * W * (W ^ 2 - 1) * (W0 - W) ^ 2 := by
  unfold betaTreePoly betaTreePolyDeriv
  ring

/-- **Tree-level upper endpoint evaluation:** `P̃₀(W₀, W₀) = 2 W₀⁴ - 9 W₀² - 8`. -/
theorem beta_tree_endpoint_ring (W0 : R) :
    betaTreePoly W0 W0 = 2 * W0 ^ 4 - 9 * W0 ^ 2 - 8 := by
  unfold betaTreePoly
  ring

/-- **Tree-level rapidity-variable derivative identity:** whenever `c² - s² = 1`,
`c P̃₀(c, W₀) + s (∂_W P̃₀(c, W₀) · s) + 15 W₀ = 60 c s² (W₀ - c)²`. -/
theorem beta_tree_rapidity_deriv_ring {c s : R} (hcs : c ^ 2 - s ^ 2 = 1) (W0 : R) :
    c * betaTreePoly c W0 + s * (betaTreePolyDeriv c W0 * s) + 15 * W0 =
      60 * c * s ^ 2 * (W0 - c) ^ 2 := by
  have h1 : s ^ 2 = c ^ 2 - 1 := by linear_combination -hcs
  calc
    c * betaTreePoly c W0 + s * (betaTreePolyDeriv c W0 * s) + 15 * W0
      = c * betaTreePoly c W0 + s ^ 2 * betaTreePolyDeriv c W0 + 15 * W0 := by ring
    _ = c * betaTreePoly c W0 + (c ^ 2 - 1) * betaTreePolyDeriv c W0 + 15 * W0 := by rw [h1]
    _ = 60 * c * (c ^ 2 - 1) * (W0 - c) ^ 2 := beta_tree_antideriv_ring c W0
    _ = 60 * c * s ^ 2 * (W0 - c) ^ 2 := by rw [← h1]

/-- **Odd-harmonic hyperbolic Laurent identity (`960`-cleared, zero division):**
for any reciprocal unit pair `u · ui = 1`,
`(u - ui) ((u + ui)⁴ - 18 (u + ui)² - 64) = (u⁵ - ui⁵) - 15 (u³ - ui³) - 80 (u - ui)`. -/
theorem beta_tree_laurent_ring {u ui : R} (hu : u * ui = 1) :
    (u - ui) * ((u + ui) ^ 4 - 18 * (u + ui) ^ 2 - 64) =
      (u ^ 5 - ui ^ 5) - 15 * (u ^ 3 - ui ^ 3) - 80 * (u - ui) := by
  linear_combination
    (3 * u ^ 3 + 2 * u ^ 2 * ui - 2 * u * ui ^ 2 - 16 * u - 3 * ui ^ 3 + 16 * ui) * hu

/-! ## Section 2 — First Coulomb Bernoulli Order (`O(π α)`) Polynomial Identity -/

/-- Cleared polynomial antiderivative `F̃₁(W, W₀) = 6 W⁵ - 15 W₀ W⁴ + 10 W₀² W³`
for `30 ∫₁^{W₀} W² (W₀ - W)² dW`. -/
def betaCoulomb1Poly (W W0 : R) : R :=
  6 * W ^ 5 - 15 * W0 * W ^ 4 + 10 * W0 ^ 2 * W ^ 3

/-- Formal `W`-derivative `∂_W F̃₁(W, W₀)`. -/
def betaCoulomb1PolyDeriv (W W0 : R) : R :=
  30 * W ^ 4 - 60 * W0 * W ^ 3 + 30 * W0 ^ 2 * W ^ 2

/-- **`O(π α)` cleared antiderivative identity:** `∂_W F̃₁(W, W₀) = 30 W² (W₀ - W)²`. -/
theorem beta_coulomb1_antideriv_ring (W W0 : R) :
    betaCoulomb1PolyDeriv W W0 = 30 * W ^ 2 * (W0 - W) ^ 2 := by
  unfold betaCoulomb1PolyDeriv
  ring

/-- **`O(π α)` exact factored endpoint difference:**
`F̃₁(W₀, W₀) - F̃₁(1, W₀) = (W₀ - 1)³ (W₀² + 3 W₀ + 6)`. -/
theorem beta_coulomb1_poly_ring (W0 : R) :
    betaCoulomb1Poly W0 W0 - betaCoulomb1Poly 1 W0 =
      (W0 - 1) ^ 3 * (W0 ^ 2 + 3 * W0 + 6) := by
  unfold betaCoulomb1Poly
  ring

/-! ## Section 3 — Second Coulomb Bernoulli Order (`O((π α)²)`) Antiderivative & Laurent Form -/

/-- Cleared algebraic polynomial factor `Q̃₂(W, W₀)` in
`60 F₂(W; W₀) = √(W²-1) Q̃₂ - 45 W₀ arccosh W`. -/
def betaCoulomb2Poly (W W0 : R) : R :=
  12 * W ^ 4 - 30 * W ^ 3 * W0 + (20 * W0 ^ 2 + 16) * W ^ 2 - 45 * W0 * W + 40 * W0 ^ 2 + 32

/-- Formal `W`-derivative `∂_W Q̃₂(W, W₀)`. -/
def betaCoulomb2PolyDeriv (W W0 : R) : R :=
  48 * W ^ 3 - 90 * W ^ 2 * W0 + 2 * (20 * W0 ^ 2 + 16) * W - 45 * W0

/-- **`O((π α)²)` cleared differential equation over any `[CommRing R]`:**
`W Q̃₂(W, W₀) + (W² - 1) ∂_W Q̃₂(W, W₀) - 45 W₀ = 60 W³ (W₀ - W)²`. -/
theorem beta_coulomb2_antideriv_ring (W W0 : R) :
    W * betaCoulomb2Poly W W0 + (W ^ 2 - 1) * betaCoulomb2PolyDeriv W W0 - 45 * W0 =
      60 * W ^ 3 * (W0 - W) ^ 2 := by
  unfold betaCoulomb2Poly betaCoulomb2PolyDeriv
  ring

/-- **`O((π α)²)` upper endpoint evaluation:** `Q̃₂(W₀, W₀) = 2 W₀⁴ + 11 W₀² + 32`. -/
theorem beta_coulomb2_endpoint_ring (W0 : R) :
    betaCoulomb2Poly W0 W0 = 2 * W0 ^ 4 + 11 * W0 ^ 2 + 32 := by
  unfold betaCoulomb2Poly
  ring

/-- **`O((π α)²)` rapidity-variable derivative identity:** whenever `c² - s² = 1`,
`c Q̃₂(c, W₀) + s (∂_W Q̃₂(c, W₀) · s) - 45 W₀ = 60 c³ (W₀ - c)²`. -/
theorem beta_coulomb2_rapidity_deriv_ring {c s : R} (hcs : c ^ 2 - s ^ 2 = 1) (W0 : R) :
    c * betaCoulomb2Poly c W0 + s * (betaCoulomb2PolyDeriv c W0 * s) - 45 * W0 =
      60 * c ^ 3 * (W0 - c) ^ 2 := by
  have h1 : s ^ 2 = c ^ 2 - 1 := by linear_combination -hcs
  calc
    c * betaCoulomb2Poly c W0 + s * (betaCoulomb2PolyDeriv c W0 * s) - 45 * W0
      = c * betaCoulomb2Poly c W0 + s ^ 2 * betaCoulomb2PolyDeriv c W0 - 45 * W0 := by ring
    _ = c * betaCoulomb2Poly c W0 + (c ^ 2 - 1) * betaCoulomb2PolyDeriv c W0 - 45 * W0 := by rw [h1]
    _ = 60 * c ^ 3 * (W0 - c) ^ 2 := beta_coulomb2_antideriv_ring c W0

/-- **`O((π α)²)` odd-harmonic hyperbolic Laurent identity:**
for any reciprocal unit pair `u · ui = 1`,
`(u - ui) ((u + ui)⁴ + 22 (u + ui)² + 256) = (u⁵ - ui⁵) + 25 (u³ - ui³) + 280 (u - ui)`. -/
theorem beta_coulomb2_laurent_ring {u ui : R} (hu : u * ui = 1) :
    (u - ui) * ((u + ui) ^ 4 + 22 * (u + ui) ^ 2 + 256) =
      (u ^ 5 - ui ^ 5) + 25 * (u ^ 3 - ui ^ 3) + 280 * (u - ui) := by
  linear_combination
    (3 * u ^ 3 + 2 * u ^ 2 * ui - 2 * u * ui ^ 2 + 24 * u - 3 * ui ^ 3 - 24 * ui) * hu

end QOU.Core.BetaPhaseSpaceSymbolic
