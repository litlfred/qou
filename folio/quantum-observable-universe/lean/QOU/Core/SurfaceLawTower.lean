import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic

/-!
# The rational surface laws with `A = t^d`: integer powers over an ordered commutative ring

The compact-packing surface law `A_surf = c·A^(2/3)` and the max-contact exponents `θ = 2/3`
(`d = 3`) and `θ = 1/2` (`d = 2`) only use rational powers of `A`. Writing `A = t^d` turns each
into integer powers of `t`, so the statements hold over any (ordered) commutative ring, with no
real power and no fraction (owner card 2026-12-07, *"Substitute A = t^d"*; issue #12834). The
statements over every real exponent `θ` stay in
`QOU.Transcendental.MassTheory.{MaxContactHasBulk, CoordinationBulkCriterion,
SurfaceExponentIsDimension}`.

Integer units: the bond count is written doubled, `2M = k·A_int + k'·A_surf`, so the per-nucleon
law `B/A = ε·k/2 − (ε·c·(k−k')/2)·A^(−1/3)` reads, after multiplying by `2A = 2t³`,
`2B = ε·k·t³ − ε·c·(k−k')·t²`.

Replaces the real-power forms formerly in
`QOU.Transcendental.MassTheory.CoordinationSurfaceDeficit` and
`QOU.Transcendental.MassTheory.MaxContactHasBulk` (same names; old forms in the Recycle Bin,
`fsh-guts/retired-lean/mass-theory/`).
-/

set_option autoImplicit false

namespace QOU.Mass.CoordinationSurfaceDeficit

variable {R : Type*} [CommRing R]

/-- **The SEMF volume-minus-surface shape, exactly, with `A = t³`.** If `A_surf = c·t²` (the
compact-packing law `c·A^(2/3)`) and `A = A_int + A_surf`, then twice the binding is
`2B = ε·k·t³ − ε·c·(k−k')·t²`, that is `B/A = ε·k/2 − (ε·c·(k−k')/2)·t⁻¹` with `t = A^(1/3)`. -/
theorem perNucleon_surfaceLaw (ε k k' c t Aint : R) (hA : t ^ 3 = Aint + c * t ^ 2) :
    ε * (k * Aint + k' * (c * t ^ 2)) = ε * k * t ^ 3 - ε * c * (k - k') * t ^ 2 := by
  linear_combination (-(ε * k)) * hA

/-- **The plateau is approached at rate `t⁻¹ = A^(−1/3)`.** The surface correction to `B/A` is
`−ε·c·(k−k')/(2t)`; it is below any `δ > 0` once `t` is large: `|ε·c·(k−k')| < 2·δ·t` for all
`t ≥ t₀`. Over any Archimedean ordered commutative ring, so with no limit and no real power. -/
theorem perNucleon_tendsto_plateau [LinearOrder R] [IsStrictOrderedRing R] [Archimedean R]
    (ε k k' c : R) :
    ∀ δ : R, 0 < δ → ∃ t₀ : R, 0 < t₀ ∧ ∀ t : R, t₀ ≤ t → |ε * c * (k - k')| < 2 * δ * t := by
  intro δ hδ
  obtain ⟨n, hn⟩ := Archimedean.arch |ε * c * (k - k')| (by positivity : (0 : R) < 2 * δ)
  refine ⟨(n : R) + 1, by positivity, fun t ht => ?_⟩
  rw [nsmul_eq_mul] at hn
  have h2δ : 0 < 2 * δ := by positivity
  calc |ε * c * (k - k')| ≤ (n : R) * (2 * δ) := hn
    _ < ((n : R) + 1) * (2 * δ) := by nlinarith
    _ ≤ t * (2 * δ) := by nlinarith
    _ = 2 * δ * t := by ring

end QOU.Mass.CoordinationSurfaceDeficit

namespace QOU.Mass.MaxContactHasBulk

variable {R : Type*} [CommRing R]

/-- **`p = 1/d`, fraction-free.** If the count's sublinear exponent is `θ = (d−1)/d`, i.e.
`d·θ = d − 1`, the per-nucleon exponent `p = 1 − θ` satisfies `d·p = 1`. -/
theorem maxContact_exponent_eq_inv_dim (d θ : R) (hθ : d * θ = d - 1) : d * (1 - θ) = 1 := by
  linear_combination -hθ

/-- **At `d = 3` the exponent is `1/3`, the SEMF surface exponent.** With `A = t³`, the
sub-affine count `κ·A − c·A^(2/3)` is `κ·t³ − c·t²`, and `ε` times it is
`t³·(ε·κ) − t²·(ε·c)`: per nucleon `ε·κ − ε·c·t⁻¹ = ε·κ − ε·c·A^(−1/3)`. -/
theorem maxContact_d3_eq_semf (ε κ c t : R) :
    ε * (κ * t ^ 3 - c * t ^ 2) = t ^ 3 * (ε * κ) - t ^ 2 * (ε * c) := by
  ring

/-- **The `d = 2` case.** With `A = t²`, the count `κ·A − c·A^(1/2)` is `κ·t² − c·t`, and per
nucleon `ε·κ − ε·c·t⁻¹ = ε·κ − ε·c·A^(−1/2)`. -/
theorem maxContact_d2_exponent (ε κ c t : R) :
    ε * (κ * t ^ 2 - c * t) = t ^ 2 * (ε * κ) - t * (ε * c) := by
  ring

end QOU.Mass.MaxContactHasBulk
