import Mathlib.Tactic

/-!
# Isotropy order of nearest-neighbour lattice symbols

The kinetic symbol of a lattice with nearest-neighbour vectors `V` is
`∑ v ∈ V, (1 - cos (k ⬝ v))`; its order-`2m` Taylor part is a multiple of the
power sum `p_{2m}(k) = ∑ v ∈ V, (k ⬝ v)^(2m)`. That part is rotation invariant
exactly when `p_{2m}(k)` is a constant multiple of `(k ⬝ k)^m`.

This file proves, as polynomial identities over a commutative ring:

* the 24 roots `±eᵢ ± eⱼ` of `D₄` have `p₂ = 12 |k|²` and `p₄ = 12 |k|⁴`
  (isotropic through order four);
* over `ℚ`, the `D₄` sextic `p₆` is not a constant multiple of `|k|⁶`
  (anisotropic at order six);
* over `ℚ`, the eight hypercubic vectors `±eᵢ` have a quartic `p₄` that is not a
  constant multiple of `|k|⁴` (anisotropic at order four).

Probe: `computations/probes/continuum_and_scales/isotropy_probe.py` (test T7b).
-/

namespace QOU.Units.LatticeIsotropy

variable {R : Type*} [CommRing R]

/-- Sum over the 24 roots `±eᵢ ± eⱼ` (`i < j`) of `D₄` of `(k ⬝ v)^n`; each pair
`±(eᵢ + eⱼ)`, `±(eᵢ - eⱼ)` is listed with both signs, hence the factor 2 at
even `n`. -/
def d4PowerSum (n : ℕ) (a b c d : R) : R :=
  2 * ((a + b) ^ n + (a - b) ^ n + (a + c) ^ n + (a - c) ^ n + (a + d) ^ n + (a - d) ^ n
     + (b + c) ^ n + (b - c) ^ n + (b + d) ^ n + (b - d) ^ n + (c + d) ^ n + (c - d) ^ n)

/-- Sum over the eight hypercubic vectors `±eᵢ` of `(k ⬝ v)^n` at even `n`. -/
def z4PowerSum (n : ℕ) (a b c d : R) : R := 2 * (a ^ n + b ^ n + c ^ n + d ^ n)

/-- Squared length `k ⬝ k`. -/
def normSq (a b c d : R) : R := a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2

theorem d4_quadratic (a b c d : R) : d4PowerSum 2 a b c d = 12 * normSq a b c d := by
  unfold d4PowerSum normSq; ring

theorem d4_quartic_isotropic (a b c d : R) :
    d4PowerSum 4 a b c d = 12 * normSq a b c d ^ 2 := by
  unfold d4PowerSum normSq; ring

theorem d4_sextic_anisotropic :
    ¬ ∃ C : ℚ, ∀ a b c d : ℚ, d4PowerSum 6 a b c d = C * normSq a b c d ^ 3 := by
  rintro ⟨C, h⟩
  have h1 := h 1 0 0 0
  have h2 := h 1 1 0 0
  unfold d4PowerSum normSq at h1 h2
  norm_num at h1 h2
  linarith

theorem z4_quartic_anisotropic :
    ¬ ∃ C : ℚ, ∀ a b c d : ℚ, z4PowerSum 4 a b c d = C * normSq a b c d ^ 2 := by
  rintro ⟨C, h⟩
  have h1 := h 1 0 0 0
  have h2 := h 1 1 0 0
  unfold z4PowerSum normSq at h1 h2
  norm_num at h1 h2
  linarith

end QOU.Units.LatticeIsotropy
