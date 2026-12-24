import Mathlib.Tactic

/-!
# The regular shape solves the gluing equations of the letter `V`'s mapping torus

Human statement. Let `V = σ₁σ₂⁻¹ ∈ B₃` and let `M_V` be the complement of
`closure(V) ∪ braid axis` (SnapPy census `m203`, the link `6²₂`). `M_V` has an ideal
triangulation by 4 tetrahedra. Over any commutative ring `R` with an element `ζ` satisfying
`ζ² − ζ + 1 = 0` (a primitive sixth root of unity), this file proves:

* `shape_prime` / `shape_double_prime`: the three shape parameters of a tetrahedron with shape
  `z = ζ` coincide: `z' = 1/(1 − z) = ζ` and `z'' = 1 − 1/z = ζ` (stated without division,
  through the unit `ζ` with inverse `1 − ζ`);
* `gluing_holds`: every one of the 8 gluing equations of `m203` (4 edge rows, meridian and
  longitude of both cusps; exponent matrix exported from SnapPy 3.3.2) holds at `z = ζ` on all
  four tetrahedra, as an identity of units of `R`.

So the regular shape is an algebraic solution of the gluing variety of `M_V`, and its pre-Bloch
class is `4[ζ]`, twice the class `2[ζ]` of the figure-eight knot complement
(`Fig8WeightTwoPrimitive`, PR 11408). The archimedean step (Thurston: `Vol = Σ D(zᵢ)` with the
Bloch–Wigner function `D`), which turns this into `Vol(M_V) = 2·Vol(4₁)`, is not in this file.

No physics: nothing here says the `q₀` pin uses `Vol(M_V)`. That reading needs the owner's tap.

Base ring (§7c): any `CommRing`. Nothing archimedean.

-- Ref: [thurston1978] W. P. Thurston, *The geometry and topology of three-manifolds*, ch. 4
--   (gluing equations).
-/

namespace QOU.MassTheory.MappingTorusLetterVolume

variable {R : Type*} [CommRing R] (ζ : R) (hζ : ζ ^ 2 - ζ + 1 = 0)

include hζ

/-- `ζ (1 − ζ) = 1`: `ζ` is a unit with inverse `1 − ζ`. -/
theorem mul_one_sub : ζ * (1 - ζ) = 1 := by linear_combination (-1 : R) * hζ

/-- `ζ` as a unit of `R`. -/
def u : Rˣ := ⟨ζ, 1 - ζ, mul_one_sub ζ hζ, by rw [mul_comm]; exact mul_one_sub ζ hζ⟩

@[simp] theorem u_val : (u ζ hζ : R) = ζ := rfl

/-- `z' = 1/(1 − z)` equals `ζ` at `z = ζ`: `ζ · (1 − ζ) = 1`. -/
theorem shape_prime : ζ * (1 - ζ) = 1 := mul_one_sub ζ hζ

/-- `z'' = 1 − 1/z = (z − 1)/z` equals `ζ` at `z = ζ`: `ζ − 1 = ζ · ζ`. -/
theorem shape_double_prime : ζ - 1 = ζ * ζ := by linear_combination (-1 : R) * hζ

/-- `ζ⁶ = 1`. -/
theorem u_pow_six : (u ζ hζ) ^ (6 : ℤ) = 1 := by
  have h3 : ζ ^ 3 = -1 := by linear_combination (ζ + 1) * hζ
  ext
  simp only [zpow_ofNat, Units.val_pow_eq_pow_val, u_val, Units.val_one]
  calc ζ ^ 6 = (ζ ^ 3) ^ 2 := by ring
    _ = 1 := by rw [h3]; ring

omit hζ in
/-- SnapPy gluing-equation exponent matrix of `m203` (rows: 4 edges, then meridian and
longitude of the 2 cusps; columns `(a, b, c)` per tetrahedron, exponents of `z, z', z''`). -/
def gluing : List (List ℤ) :=
  [[ 1, 0, 0, 1, 0, 1, 0, 0, 1, 1, 1, 0],
   [ 1, 1, 0, 0, 0, 1, 1, 0, 1, 1, 0, 0],
   [ 0, 1, 1, 0, 1, 0, 1, 1, 0, 0, 0, 1],
   [ 0, 0, 1, 1, 1, 0, 0, 1, 0, 0, 1, 1],
   [-1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
   [-1, 0, 0, 0, 1, 0, 0, 2, 0,-2, 0, 0],
   [ 0, 0, 0, 0, 0, 0, 0, 0,-1, 0, 0, 1],
   [ 0,-1, 0, 0, 0, 1, 0,-1, 0, 0, 1, 0]]

/-- The value of one gluing row at the regular shape, `∏ⱼ zⱼ^{eⱼ}` with every `zⱼ = ζ`
(by `shape_prime`, `shape_double_prime`). -/
def rowValue (row : List ℤ) : Rˣ := (row.map fun e => (u ζ hζ) ^ e).prod

theorem rowValue_eq (row : List ℤ) : rowValue ζ hζ row = (u ζ hζ) ^ row.sum := by
  unfold rowValue
  induction row with
  | nil => simp
  | cons e es ih => rw [List.map_cons, List.prod_cons, ih, List.sum_cons, zpow_add]

omit hζ in
theorem row_sums : gluing.map List.sum = [6, 6, 6, 6, 0, 0, 0, 0] := by decide

/-- **The regular shape solves all 8 gluing equations of `m203`.** -/
theorem gluing_holds : ∀ row ∈ gluing, rowValue ζ hζ row = 1 := by
  intro row hrow
  rw [rowValue_eq]
  have hs : row.sum = 6 ∨ row.sum = 0 := by
    simp only [gluing, List.mem_cons, List.not_mem_nil, or_false] at hrow
    rcases hrow with h | h | h | h | h | h | h | h <;> subst h <;> decide
  rcases hs with h | h
  · rw [h]; exact u_pow_six ζ hζ
  · rw [h, zpow_zero]

end QOU.MassTheory.MappingTorusLetterVolume
