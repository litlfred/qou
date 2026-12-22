import QOU.MassTheory.MappingTorusLetterVolume

/-!
# The regular shape solves the gluing equations of the mapping tori of `V²`, `V³`, `V⁴`

Human statement. Let `V = σ₁σ₂⁻¹ ∈ B₃` and, for `n ≥ 1`, let `M_{Vⁿ}` be the complement of
`closure(Vⁿ) ∪ braid axis` (the mapping torus of the `n`-th power of the letter). `M_{Vⁿ}` is the
`n`-fold cyclic cover of `M_V` (unwrap the circle direction of the fibration), so it carries the
lifted triangulation: `4n` ideal tetrahedra, `n` copies of the 4 tetrahedra of `M_V`.
Over any commutative ring `R` with an element `ζ` satisfying `ζ² − ζ + 1 = 0`, this file proves,
for `n = 2, 3, 4`, that the regular shape `z = ζ` on all `4n` tetrahedra solves every gluing equation
(edges, and meridian and longitude of every cusp) of `M_{Vⁿ}`: each row of the exponent matrix sums
to `0` or `6`, and `ζ⁶ = 1`. The case `n = 1` is `MappingTorusLetterVolume.gluing_holds`.

So the pre-Bloch class of `M_{Vⁿ}` is `4n[ζ] = n · 4[ζ]`, one letter at a time. At `n = 3`,
`β_Bor = V³`, and the class of the proton's mapping torus `M_{β_Bor}` (SnapPy `otet12_00009`, the
Borromean rings plus the braid axis) is `12[ζ]`: twelve regular ideal tetrahedra. This is the integer
reading R2 of the proton constant 12 (audit `2026-12-18-proton-twelve-history-and-arithmetic-readings`).
Nothing here says that the proton law's constant **is** this integer: that is a reading, and the
12 stays a fitted input (owner 2026-12-04).

The exponent matrices are the SnapPy 3.3.2 gluing equations of the canonical (all-regular)
triangulations, exported by `computations/probes/proton_twelve_arithmetic_index/mapping_torus_powers.py`.
The archimedean step `Vol = Σ D(zᵢ)` (so `Vol(M_{Vⁿ}) = 4n·v₃`) is not in this file.

Base ring (§7c): any `CommRing`. Nothing archimedean, no measured value.

-- Ref: [thurston1978] W. P. Thurston, *The geometry and topology of three-manifolds*, ch. 4.
-/

namespace QOU.MassTheory.MappingTorusLetterPowers

open QOU.MassTheory.MappingTorusLetterVolume

variable {R : Type*} [CommRing R] (ζ : R) (hζ : ζ ^ 2 - ζ + 1 = 0)

include hζ in
/-- A gluing row whose exponents sum to `0` or `6` holds at the regular shape. -/
theorem rowValue_eq_one_of_sum {row : List ℤ} (h : row.sum = 0 ∨ row.sum = 6) :
    rowValue ζ hζ row = 1 := by
  rw [rowValue_eq]
  rcases h with h | h
  · rw [h, zpow_zero]
  · rw [h]; exact u_pow_six ζ hζ

/-- SnapPy gluing-equation exponent matrix of `M_{V^2}` (8 tetrahedra, 2 cusps;
rows: edges, then meridian and longitude of each cusp; columns `(z, z', z'')` per tetrahedron). -/
def gluing2 : List (List ℤ) :=
  [[0, 0, 1, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0],
   [1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0],
   [0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0],
   [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 1],
   [0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1],
   [1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0],
   [0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
   [-1, 0, 1, 0, 0, 1, 1, 0, 0, 0, -1, -1, -1, 0, 0, 1, -1, 0, 0, 0, -1, 0, 1, 1],
   [-1, 0, 0, 0, 0, 2, 0, -2, 0, 1, 0, 0, -1, 0, 0, 0, -2, 0, 0, 1, 0, 0, 0, 2],
   [-1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0],
   [0, 0, -1, 1, 0, 0, 0, 1, 0, -1, 0, 0, 1, 0, 0, -1, 0, 0, 1, 0, 0, 0, -1, 0]]

/-- SnapPy gluing-equation exponent matrix of `M_{V^3}` (12 tetrahedra, 4 cusps;
rows: edges, then meridian and longitude of each cusp; columns `(z, z', z'')` per tetrahedron). -/
def gluing3 : List (List ℤ) :=
  [[0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0],
   [0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0],
   [1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1],
   [0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
   [0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0],
   [1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0],
   [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0],
   [0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0],
   [0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0],
   [-1, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0],
   [0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 1, 0, -1, 0, 0, 0, -1, 1, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0],
   [0, -1, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1],
   [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [-1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0]]

/-- SnapPy gluing-equation exponent matrix of `M_{V^4}` (16 tetrahedra, 2 cusps;
rows: edges, then meridian and longitude of each cusp; columns `(z, z', z'')` per tetrahedron). -/
def gluing4 : List (List ℤ) :=
  [[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0],
   [1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 1, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, -1, 0, 0, 0, 1, 0, 0, 1, -3, 1, 0, 0, 3, -1, -1, 0, 0, 1, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0, 0, -1, 0, 0, 1, 0, 0, 0, -1, 1, 0, 0, 0, 0, -1],
   [1, 1, 0, -1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, -1, 1, -1, 0, 0, -1, -1, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, -1, -1, -1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, 0, 0]]

theorem gluing2_sums : ∀ row ∈ gluing2, row.sum = 0 ∨ row.sum = 6 := by decide
theorem gluing3_sums : ∀ row ∈ gluing3, row.sum = 0 ∨ row.sum = 6 := by decide
theorem gluing4_sums : ∀ row ∈ gluing4, row.sum = 0 ∨ row.sum = 6 := by decide

/-- Every row has `3 · 4n` columns: `4n` tetrahedra, three shape parameters each. -/
theorem gluing2_width : ∀ row ∈ gluing2, row.length = 3 * (4 * 2) := by decide
theorem gluing3_width : ∀ row ∈ gluing3, row.length = 3 * (4 * 3) := by decide
theorem gluing4_width : ∀ row ∈ gluing4, row.length = 3 * (4 * 4) := by decide

include hζ in
/-- **`M_{V²}`: the regular shape on 8 tetrahedra solves all 12 gluing equations.** -/
theorem gluing2_holds : ∀ row ∈ gluing2, rowValue ζ hζ row = 1 :=
  fun row hrow => rowValue_eq_one_of_sum ζ hζ (gluing2_sums row hrow)

include hζ in
/-- **`M_{V³} = M_{β_Bor}`: the regular shape on 12 tetrahedra solves all 20 gluing equations.**
Its pre-Bloch class is `12[ζ]`. -/
theorem gluing3_holds : ∀ row ∈ gluing3, rowValue ζ hζ row = 1 :=
  fun row hrow => rowValue_eq_one_of_sum ζ hζ (gluing3_sums row hrow)

include hζ in
/-- **`M_{V⁴}`: the regular shape on 16 tetrahedra solves all 20 gluing equations.** -/
theorem gluing4_holds : ∀ row ∈ gluing4, rowValue ζ hζ row = 1 :=
  fun row hrow => rowValue_eq_one_of_sum ζ hζ (gluing4_sums row hrow)

end QOU.MassTheory.MappingTorusLetterPowers
