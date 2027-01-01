/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0.

# The frequency unit of the strand harmonics, from an energy unit, an inertia and a length

The strand-network form `E(x) = m² Σ xᵢ² + Σ_{bonds} (x_a − x_b)²` (`QOU.Nuclear.StrandHarmonic`)
is dimensionless. Read with displacements in units of a length `ℓ` and energies in units of `E`,
and with sites of inertia `M`, the potential is `V = (c E / 2ℓ²) · x·K̂·x`, where `c = 1` for
`V = (E/2) E(x/ℓ)` and `c = 2` for `V = E · E(x/ℓ)`. The normal-mode frequencies are then
`ħω = E_ω √(eig K̂)` with

  `E_ω² · (M c² ℓ²) = c · E · (ħc)²`,

and the centre-of-mass mode (`energy_uniform`, eigenvalue `m²`) carries the zero-point energy
`R = (3/2) m E_ω`. With `q m² = (q − 1)²` this gives, with the denominators cleared,

  `4 R² · (q M ℓ²) = 9 c (q − 1)² E (ħc)²`.

So the recoil is fixed by `(E, M, ℓ, c)`. The energy unit `E` is the ruled U-1 (owner, 2026-12-04).
`M`, `ℓ` and `c` are named premises; see `docs/audits/2026-12-29-strand-recoil-and-site-spread.md`.
Ring-first: any commutative ring.
-/
import Mathlib.Tactic.LinearCombination

namespace QOU.Nuclear.StrandHarmonic

/-- The recoil of the centre-of-mass harmonic in terms of the energy unit, inertia and length. -/
theorem recoil_sq_of_units {R : Type*} [CommRing R]
    (q m m2 Ew E M l hc c rec : R)
    (hm : m ^ 2 = m2) (hmass : q * m2 = (q - 1) ^ 2)
    (hunit : Ew ^ 2 * (M * l ^ 2) = c * E * hc ^ 2)
    (hrec : 2 * rec = 3 * m * Ew) :
    4 * rec ^ 2 * (q * M * l ^ 2) = 9 * c * (q - 1) ^ 2 * E * hc ^ 2 := by
  have h2 : 4 * rec ^ 2 = 9 * m ^ 2 * Ew ^ 2 := by
    linear_combination (2 * rec + 3 * m * Ew) * hrec
  linear_combination (q * M * l ^ 2) * h2 + 9 * q * Ew ^ 2 * M * l ^ 2 * hm
    + 9 * Ew ^ 2 * M * l ^ 2 * hmass + 9 * (q - 1) ^ 2 * hunit

end QOU.Nuclear.StrandHarmonic
