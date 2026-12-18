/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic


set_option autoImplicit false

/-!
# Stage-`T2` Fano/Octonion Genus-3 Restriction Obstruction (`qou-ys29`), Colour Elliptic Curve `E_q` Degree-12 Seiberg–Witten Discriminant Positivity (`qou-swqq`), and Bring `Γ₄` `End₂` Spanning & `SL₂` State-Carrier Obstruction (`qou-pu2x`)

Drains Wave-11D Eightfold Way derivation-gap beans `qou-ys29`, `qou-swqq`, and `qou-pu2x` under
Epic `qou-8lxd` (tracking `#15270`), strictly at pre-transcription Stage `T2`
(`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` coordinate-array or post-transcription linear-map types, `0` division-ring
hypotheses, `0` `Classical` openings, `0` `noncomputable`, `0` empirical decimal literals,
`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-ys29` — Directed Fano Plane `PG(2, 2)`, Octonion Algebra `Octonion8 R`,
   Genus-3 Pinch, and `168 ∤ 120` Symmetry-Inheritance Obstruction):**
   - Formalises the directed cyclic Fano plane `PG(2, 2)` on `Fin 7` (`7` imaginary units, `7`
     cyclic lines `(m, m + 1, m + 3) mod 7`, unique line through every distinct pair, `3` lines per
     point, `|GL₃(𝔽₂)| = (2³ - 1)(2³ - 2)(2³ - 4) = 168 = |PSL(2, 7)|`).
   - Constructs the 8-component octonion ring `Octonion8 R` over `[CommRing R]` from the 7 cyclic
     Fano lines and proves `eᵢ² = -1`, `eᵢ eⱼ = -eⱼ eᵢ` (`i ≠ j`), full left and right alternative
     laws `(x x) y = x (x y)` and `(y x) x = y (x x)`, exact associativity `[eᵢ, eⱼ, eₖ] = 0` on
     all `7` Fano lines, and non-vanishing anti-associator `[eᵢ, eⱼ, eₖ] = ±2 eₘ` off Fano lines
     whenever `(2 : R) ≠ 0`.
   - Verifies Seifert genus `g(T(2, 7)) = (7 - 1)/2 = 3`, non-separating handle pinch `g = 4 → 3`
     (`χ : -6 → -4`), and the symmetry-inheritance obstruction `¬ (168 ∣ 120)` with maximal shared
     bridge `gcd(120, 168) = 24 = |S₄|`, isolating `BringToFanoOctonionRestrictionPremise` (`0`
     instances, `selected = "none"`).

2. **Section 2 (`qou-swqq` — Colour Elliptic Curve `E_q` Cleared Degree-12 Discriminant `N(s) > 0`
   vs Classical `SU(2)` Seiberg–Witten Real Monopole/Dyon Singularities):**
   - Defines the cleared Weierstrass coefficients `P₄(s) = 2 s⁴ + s³ - 2 s² - s + 2` and
     `R₆(s) = 5 (s² + s - 1)(4 s⁴ - s³ - 4 s² + s + 4)` (`s = √q`) and cleared degree-12
     discriminant polynomial `N(s) = 16 s¹² + 24 s¹¹ - 61 s¹⁰ - 70 s⁹ + 135 s⁸ + 114 s⁷ - 164 s⁶
     - 114 s⁵ + 135 s⁴ + 70 s³ - 61 s² - 24 s + 16`, proving `4 P₄(s)³ + R₆(s)² = 27 N(s)` and
     bar-branch symmetry `s¹² N(s⁻¹) = N(-s)`.
   - Proves the exact sum-of-squares decomposition
     `2 N(s) = 2 (4 s⁶ + 3 s⁵ - 9 s⁴ - 2 s³ + 9 s² + 3 s - 4)² + s² (s² - 1)² ((2 s² - 1)² + 3)`
     and deduces `0 < N(s)` (`N(s) ≠ 0`, `0` real roots!) for **every** `s : R` in every
     `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`.
   - Contrasts `E_q` (`12` complex singular fibres, `0` real roots) against the classical `SU(2)`
     Seiberg–Witten curve `y² = (x - u)(x² - Λ⁴)` whose discriminant `16 Λ⁴ (u² - Λ⁴)²` vanishes at
     the two real monopole/dyon points `u = ±Λ²`, refuting any real-to-real modulus identification
     and isolating `ColourCurveSeibergWittenIdentificationPremise` (`0` instances, `selected = "none"`).

3. **Section 3 (`qou-pu2x` — Coordinate-Array-Free `End₂` Spanning Determinant, `(2, 5, 4)`
   Commutator Unit `1 - φ`, and `SL₂` Reduced-Norm State-Carrier Obstruction):**
   - On coordinate-array-free `End2 R`, proves `det4End2(1, x, y, xy) = -det(xy - yx)`, Cramer's
     4-element universal spanning identity, and Schur's scalar-commutant theorem (`u x = x u`,
     `u y = y u` with `det(xy - yx)` invertible forces `u = u₁₁ · 1`).
   - Proves over `[CommRing R]` with `φ² = φ + 1` and `r² = 2` that the `(2, 5, 4)` triangle-group
     elements `x = s u²`, `y = u² s` satisfy `det(xy - yx) = 1 - φ` with explicit inverse `-φ`
     (`(1 - φ)(-φ) = 1`), plus affine Chebyshev power scaling `det([α + β x, γ + δ y]) = (β δ)² det([x, y])`,
     eliminating analytic Borel density in favour of finite-index kernel power membership.
   - Proves the reduced-norm obstruction `det(p · I) = +det(p)` vs `det(p · J) = -det(p)` (`M_j`
     maps `SL₂(R)` to `det = -1 ≠ 1` when `(2 : R) ≠ 0`), isolating
     `BringConeChiralityStateCarrierPremise` (`0` instances, `selected = "none"`).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [baez2002] J. C. Baez, Bull. Amer. Math. Soc. 39 (2002), 145–205
-- Ref: [klein1879] F. Klein, Math. Ann. 14 (1879), 428–471
-- Ref: [seiberg-witten1994] N. Seiberg & E. Witten, Nucl. Phys. B 426 (1994), 19–52
-- Ref: [fricke-klein1897] R. Fricke & F. Klein, Vorlesungen über die Theorie der automorphen Functionen, Vol. 1 (1897)
-- Ref: [kattan-singerman2024] D. Kattan & D. Singerman, Bring's curve and Δ(2, 4, 5), arXiv:2402.08782 (2024)
-/

namespace QOU.EightfoldWay.FanoOctonionRestrictionSeibergWittenDiscAndBringSpan

/-! ## Section 1: `qou-ys29` — Directed Fano Plane `PG(2, 2)`, Octonion Algebra `Octonion8 R` & Genus-3 Restriction Obstruction -/

section FanoOctonionRestriction

/-- The `7` directed cyclic lines `(m, m + 1, m + 3) mod 7` of the Fano projective plane `PG(2, 2)`
on `Fin 7`, encoding the `7` associative quaternion sub-triples of the octonions (`qou-ys29`). -/
def fanoDirectedLines : List (Fin 7 × Fin 7 × Fin 7) :=
  [ (0, 1, 3),
    (1, 2, 4),
    (2, 3, 5),
    (3, 4, 6),
    (4, 5, 0),
    (5, 6, 1),
    (6, 0, 2) ]

/-- Boolean predicate testing whether `p` lies on a Fano triple `(a, b, c)`. -/
def onFanoLine (p : Fin 7) (L : Fin 7 × Fin 7 × Fin 7) : Bool :=
  let (a, b, c) := L
  (p == a) || (p == b) || (p == c)

/-- Unordered collinearity of three distinct points `(i, j, k)` in `PG(2, 2)`. -/
def isFanoCollinear (i j k : Fin 7) : Bool :=
  fanoDirectedLines.any fun L => onFanoLine i L && onFanoLine j L && onFanoLine k L

/-- Exact projective-plane axioms of `PG(2, 2)` and `|GL₃(𝔽₂)| = 168 = |PSL(2, 7)|` (`qou-ys29`):
- `7` lines, each containing `3` distinct points;
- every point `p ∈ Fin 7` lies on `3` lines;
- every pair of distinct points `i ≠ j` lies on **exactly `1`** line;
- `|GL₃(𝔽₂)| = (2³ - 1)(2³ - 2)(2³ - 4) = 168`. -/
theorem fanoPlane_incidence_and_gl3f2_order :
    let pts : List (Fin 7) := [0, 1, 2, 3, 4, 5, 6]
    fanoDirectedLines.length = 7 ∧
      (fanoDirectedLines.all fun (a, b, c) => (a != b) && (b != c) && (a != c)) = true ∧
      (pts.all fun p => (fanoDirectedLines.filter (onFanoLine p)).length == 3) = true ∧
      (pts.all fun i => pts.all fun j =>
        if i == j then true
        else (fanoDirectedLines.filter fun L => onFanoLine i L && onFanoLine j L).length == 1) = true ∧
      (2 ^ 3 - 1) * (2 ^ 3 - 2) * (2 ^ 3 - 4) = 168 := by
  decide

/-- Coordinate-array-free 8-component octonion element `Octonion8 R` (`c₀ · 1 + ∑_{m=1}^7 cₘ eₘ`)
over `[CommRing R]`. -/
@[ext]
structure Octonion8 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R
  c3 : R
  c4 : R
  c5 : R
  c6 : R
  c7 : R
  deriving DecidableEq, Repr

namespace Octonion8

def zero {R : Type*} [CommRing R] : Octonion8 R := ⟨0, 0, 0, 0, 0, 0, 0, 0⟩
def one {R : Type*} [CommRing R] : Octonion8 R := ⟨1, 0, 0, 0, 0, 0, 0, 0⟩

def neg {R : Type*} [CommRing R] (x : Octonion8 R) : Octonion8 R :=
  ⟨-x.c0, -x.c1, -x.c2, -x.c3, -x.c4, -x.c5, -x.c6, -x.c7⟩

def add {R : Type*} [CommRing R] (x y : Octonion8 R) : Octonion8 R :=
  ⟨x.c0 + y.c0, x.c1 + y.c1, x.c2 + y.c2, x.c3 + y.c3,
   x.c4 + y.c4, x.c5 + y.c5, x.c6 + y.c6, x.c7 + y.c7⟩

def sub {R : Type*} [CommRing R] (x y : Octonion8 R) : Octonion8 R :=
  ⟨x.c0 - y.c0, x.c1 - y.c1, x.c2 - y.c2, x.c3 - y.c3,
   x.c4 - y.c4, x.c5 - y.c5, x.c6 - y.c6, x.c7 - y.c7⟩

def smul {R : Type*} [CommRing R] (a : R) (x : Octonion8 R) : Octonion8 R :=
  ⟨a * x.c0, a * x.c1, a * x.c2, a * x.c3, a * x.c4, a * x.c5, a * x.c6, a * x.c7⟩

/-- The `7` imaginary octonion units `e₀ … e₆` (corresponding to `c₁ … c₇`) indexed by `Fin 7`. -/
def imagUnit {R : Type*} [CommRing R] : Fin 7 → Octonion8 R
  | 0 => ⟨0, 1, 0, 0, 0, 0, 0, 0⟩
  | 1 => ⟨0, 0, 1, 0, 0, 0, 0, 0⟩
  | 2 => ⟨0, 0, 0, 1, 0, 0, 0, 0⟩
  | 3 => ⟨0, 0, 0, 0, 1, 0, 0, 0⟩
  | 4 => ⟨0, 0, 0, 0, 0, 1, 0, 0⟩
  | 5 => ⟨0, 0, 0, 0, 0, 0, 1, 0⟩
  | 6 => ⟨0, 0, 0, 0, 0, 0, 0, 1⟩

/-- Bilinear octonion product on `Octonion8 R` determined by the `7` directed cyclic Fano lines
`(0,1,3), (1,2,4), (2,3,5), (3,4,6), (4,5,0), (5,6,1), (6,0,2)` (`c₁ … c₇`) (`qou-ys29`). -/
def mul {R : Type*} [CommRing R] (x y : Octonion8 R) : Octonion8 R :=
  ⟨x.c0 * y.c0 - x.c1 * y.c1 - x.c2 * y.c2 - x.c3 * y.c3 -
     x.c4 * y.c4 - x.c5 * y.c5 - x.c6 * y.c6 - x.c7 * y.c7,
   x.c0 * y.c1 + x.c1 * y.c0 + (x.c2 * y.c4 - x.c4 * y.c2) +
     (x.c5 * y.c6 - x.c6 * y.c5) + (x.c3 * y.c7 - x.c7 * y.c3),
   x.c0 * y.c2 + x.c2 * y.c0 + (x.c3 * y.c5 - x.c5 * y.c3) +
     (x.c6 * y.c7 - x.c7 * y.c6) + (x.c4 * y.c1 - x.c1 * y.c4),
   x.c0 * y.c3 + x.c3 * y.c0 + (x.c4 * y.c6 - x.c6 * y.c4) +
     (x.c7 * y.c1 - x.c1 * y.c7) + (x.c5 * y.c2 - x.c2 * y.c5),
   x.c0 * y.c4 + x.c4 * y.c0 + (x.c5 * y.c7 - x.c7 * y.c5) +
     (x.c1 * y.c2 - x.c2 * y.c1) + (x.c6 * y.c3 - x.c3 * y.c6),
   x.c0 * y.c5 + x.c5 * y.c0 + (x.c6 * y.c1 - x.c1 * y.c6) +
     (x.c2 * y.c3 - x.c3 * y.c2) + (x.c7 * y.c4 - x.c4 * y.c7),
   x.c0 * y.c6 + x.c6 * y.c0 + (x.c7 * y.c2 - x.c2 * y.c7) +
     (x.c3 * y.c4 - x.c4 * y.c3) + (x.c1 * y.c5 - x.c5 * y.c1),
   x.c0 * y.c7 + x.c7 * y.c0 + (x.c1 * y.c3 - x.c3 * y.c1) +
     (x.c4 * y.c5 - x.c5 * y.c4) + (x.c2 * y.c6 - x.c6 * y.c2)⟩

/-- Associator `[x, y, z] = (x y) z - x (y z)` on `Octonion8 R`. -/
def associator {R : Type*} [CommRing R] (x y z : Octonion8 R) : Octonion8 R :=
  sub (mul (mul x y) z) (mul x (mul y z))

/-- Euclidean inner product on the `7` imaginary coordinates of `Octonion8 R`. -/
def dotImag {R : Type*} [CommRing R] (x y : Octonion8 R) : R :=
  x.c1 * y.c1 + x.c2 * y.c2 + x.c3 * y.c3 + x.c4 * y.c4 +
    x.c5 * y.c5 + x.c6 * y.c6 + x.c7 * y.c7

theorem pureImag_sq_and_orthog_anticomm {R : Type*} [CommRing R] {x y : Octonion8 R}
    (hx : x.c0 = 0) (hy : y.c0 = 0) :
    mul x x = smul (-dotImag x x) one ∧
      (dotImag x y = 0 → mul x y = neg (mul y x)) := by
  constructor
  · ext <;> dsimp [mul, smul, dotImag, one] <;> rw [hx] <;> ring
  · intro hdot
    ext
    · dsimp [mul, neg]
      rw [hx, hy]
      dsimp [dotImag] at hdot
      linear_combination -2 * hdot
    all_goals (dsimp [mul, neg]; rw [hx, hy]; ring)

/-- Every imaginary unit squares to `-1` (`eᵢ² = -1`) and distinct imaginary units anticommute
(`eᵢ eⱼ = -eⱼ eᵢ` for `i ≠ j`) over `[CommRing R]` (`qou-ys29`). -/
theorem imagUnit_sq_and_anticomm {R : Type*} [CommRing R] :
    (∀ i : Fin 7, mul (imagUnit i : Octonion8 R) (imagUnit i) = neg one) ∧
      (∀ i j : Fin 7, i ≠ j →
        mul (imagUnit i : Octonion8 R) (imagUnit j) = neg (mul (imagUnit j) (imagUnit i))) := by
  have hc0 : ∀ i : Fin 7, (imagUnit i : Octonion8 R).c0 = 0 := by
    intro i; fin_cases i <;> rfl
  have hdiag : ∀ i : Fin 7, dotImag (imagUnit i : Octonion8 R) (imagUnit i) = 1 := by
    intro i; fin_cases i <;> (dsimp [dotImag, imagUnit]; ring)
  constructor
  · intro i
    rw [(pureImag_sq_and_orthog_anticomm (hc0 i) (hc0 i)).1, hdiag i]
    ext <;> dsimp [smul, neg, one] <;> ring
  · intro i j hij
    apply (pureImag_sq_and_orthog_anticomm (hc0 i) (hc0 j)).2
    fin_cases i <;> fin_cases j
    all_goals try (exfalso; apply hij; rfl)
    all_goals (dsimp [dotImag, imagUnit]; ring)

/-- Left and right alternative laws `(x x) y = x (x y)` and `(y x) x = y (x x)` hold identically on
`Octonion8 R` over every `[CommRing R]` (`qou-ys29`). -/
theorem octonion_left_and_right_alternative {R : Type*} [CommRing R] (x y : Octonion8 R) :
    mul (mul x x) y = mul x (mul x y) ∧ mul (mul y x) x = mul y (mul x x) := by
  constructor
  · ext <;> dsimp [mul] <;> ring
  · ext <;> dsimp [mul] <;> ring

/-- Cyclic multiplication law `eᵢ eⱼ = eₖ` and `eⱼ eₖ = eᵢ` on all `7` directed Fano lines (`qou-ys29`). -/
theorem fanoDirectedLines_cyclic_mul {R : Type*} [CommRing R] :
    ∀ i j k : Fin 7, (i, j, k) ∈ fanoDirectedLines →
      mul (imagUnit i : Octonion8 R) (imagUnit j) = imagUnit k ∧
        mul (imagUnit j : Octonion8 R) (imagUnit k) = imagUnit i := by
  intro i j k hmem
  simp only [fanoDirectedLines, List.mem_cons, List.not_mem_nil, or_false] at hmem
  rcases hmem with h | h | h | h | h | h | h <;>
    rcases Prod.mk.inj h with ⟨rfl, h'⟩ <;>
    rcases Prod.mk.inj h' with ⟨rfl, rfl⟩ <;>
    (constructor <;> (ext <;> dsimp [mul, imagUnit] <;> ring))

/-- Exact Fano-line associativity (`[eᵢ, eⱼ, eₖ] = 0` on every Fano line) and off-line
anti-associativity (`[eᵢ, eⱼ, eₖ] = ±2 eₘ ≠ 0` off Fano lines whenever `(2 : R) ≠ 0`) (`qou-ys29`). -/
theorem fano_associator_dichotomy {R : Type*} [CommRing R] :
    (∀ i j k : Fin 7, (i, j, k) ∈ fanoDirectedLines →
      associator (imagUnit i : Octonion8 R) (imagUnit j) (imagUnit k) = zero) ∧
      associator (imagUnit 0 : Octonion8 R) (imagUnit 1) (imagUnit 2) = smul (-2) (imagUnit 5) ∧
      ((2 : R) ≠ 0 →
        associator (imagUnit 0 : Octonion8 R) (imagUnit 1) (imagUnit 2) ≠ zero) := by
  have h012 : associator (imagUnit 0 : Octonion8 R) (imagUnit 1) (imagUnit 2) =
      smul (-2) (imagUnit 5) := by
    have h01 : mul (imagUnit 0 : Octonion8 R) (imagUnit 1) = imagUnit 3 := by
      ext <;> dsimp [mul, imagUnit] <;> ring
    have h32 : mul (imagUnit 3 : Octonion8 R) (imagUnit 2) = neg (imagUnit 5) := by
      ext <;> dsimp [mul, neg, imagUnit] <;> ring
    have h12 : mul (imagUnit 1 : Octonion8 R) (imagUnit 2) = imagUnit 4 := by
      ext <;> dsimp [mul, imagUnit] <;> ring
    have h04 : mul (imagUnit 0 : Octonion8 R) (imagUnit 4) = imagUnit 5 := by
      ext <;> dsimp [mul, imagUnit] <;> ring
    unfold associator
    rw [h01, h32, h12, h04]
    ext <;> dsimp [sub, neg, smul, imagUnit] <;> ring
  refine ⟨?_, h012, ?_⟩
  · intro i j k hmem
    obtain ⟨hij, hjk⟩ := @fanoDirectedLines_cyclic_mul R _ i j k hmem
    unfold associator
    rw [hij, hjk, imagUnit_sq_and_anticomm.1 k, imagUnit_sq_and_anticomm.1 i]
    ext <;> dsimp [sub, zero] <;> ring
  · intro h2 hzero
    rw [h012] at hzero
    have hc6 := congrArg Octonion8.c6 hzero
    dsimp [smul, imagUnit, zero] at hc6
    apply h2
    linear_combination -hc6

end Octonion8

/-- Genus-3 topology of `T(2, 7)` (`g = (7 - 1)/2 = 3`), non-separating handle pinch `g = 4 → 3`
(`χ : -6 → -4`), Hurwitz genus-3 maximum `84 (3 - 1) = 168 = |PSL(2, 7)|`, and the exact
symmetry-inheritance obstruction `¬ (168 ∣ 120)` with maximal shared bridge
`Nat.gcd 120 168 = 24 = |S₄|` (index `5` in `S₅` and index `7` in `PSL(2, 7)`) (`qou-ys29`). -/
theorem bring_to_fano_genus_and_symmetry_obstruction :
    (7 - 1) / 2 = 3 ∧
      (2 - 2 * (4 : Int)) = -6 ∧
      (2 - 2 * (3 : Int)) = -4 ∧
      84 * (3 - 1) = 168 ∧
      ¬ (168 ∣ 120) ∧
      Nat.gcd 120 168 = 24 ∧
      1 * 2 * 3 * 4 = 24 ∧
      120 / 24 = 5 ∧
      168 / 24 = 7 := by
  refine ⟨by decide, by decide, by decide, by decide, ?_, by decide, by decide, by decide, by decide⟩
  intro hdiv
  have : 120 % 168 = 0 := Nat.mod_eq_zero_of_dvd hdiv
  omega

/-- Zero-instance premise for deriving Fano/octonion `PSL(2, 7)` structure from Bring's genus-4
degeneration (`qou-ys29`, `selected = "none"`): requires an `S₄`-equivariant degeneration bridge
(`bridgeOrder = 24`, dividing both `|S₅| = 120` and `|PSL(2, 7)| = 168`) plus a justification for
genus-3 Hurwitz symmetry enhancement `24 → 168` (`enhancementIndex = 7`). Per `AGENTS.md` §3b-cond,
**no global instance is declared**. -/
class BringToFanoOctonionRestrictionPremise
    (bridgeOrder enhancementIndex : Nat) : Prop where
  bridge_divides_bring_s5 : bridgeOrder ∣ 120
  enhanced_order_eq_psl27 : bridgeOrder * enhancementIndex = 168
  bridge_nontrivial_s4 : 24 ≤ bridgeOrder

/-- Conditional consequence under `BringToFanoOctonionRestrictionPremise`: the preserved symmetry
bridge has exact order `24 = |S₄|` with Hurwitz enhancement index `7` (`qou-ys29`). -/
theorem bringToFanoPremise_forces_s4_bridge_index_seven
    {bridgeOrder enhancementIndex : Nat}
    [hPrem : BringToFanoOctonionRestrictionPremise bridgeOrder enhancementIndex] :
    bridgeOrder = 24 ∧ enhancementIndex = 7 := by
  have hd120 : bridgeOrder ∣ 120 := hPrem.bridge_divides_bring_s5
  have hd168 : bridgeOrder ∣ 168 := ⟨enhancementIndex, hPrem.enhanced_order_eq_psl27.symm⟩
  have hdgcd : bridgeOrder ∣ Nat.gcd 120 168 := Nat.dvd_gcd hd120 hd168
  have hgcd : Nat.gcd 120 168 = 24 := by decide
  rw [hgcd] at hdgcd
  have hle : bridgeOrder ≤ 24 := Nat.le_of_dvd (by decide) hdgcd
  have hge : 24 ≤ bridgeOrder := hPrem.bridge_nontrivial_s4
  have hb : bridgeOrder = 24 := by omega
  have he := hPrem.enhanced_order_eq_psl27
  rw [hb] at he
  exact ⟨hb, by omega⟩

/-- Falsifiability refutation (`qou-ys29`): direct un-pinched subgroup/quotient inheritance
(`enhancementIndex = 1`, claiming `PSL(2, 7)` embeds in or quotients `S₅`) is provably false. -/
theorem not_bringToFanoPremise_of_direct_inheritance (bridgeOrder : Nat) :
    ¬ BringToFanoOctonionRestrictionPremise bridgeOrder 1 := by
  intro hPrem
  have h168 : bridgeOrder = 168 := by
    have h := hPrem.enhanced_order_eq_psl27
    omega
  have hdiv := hPrem.bridge_divides_bring_s5
  rw [h168] at hdiv
  exact bring_to_fano_genus_and_symmetry_obstruction.2.2.2.2.1 hdiv

end FanoOctonionRestriction

/-! ## Section 2: `qou-swqq` — Colour Elliptic Curve `E_q` Cleared Degree-12 Discriminant `N(s) > 0` vs `SU(2)` Seiberg–Witten Curve -/

section ColourCurveSeibergWittenDiscriminant

/-- Cleared degree-4 Weierstrass numerator `P₄(s) = 3 s² p(s) = 2 s⁴ + s³ - 2 s² - s + 2` of the
colour elliptic curve `E_q : y² = x³ + p(s) x + r(s)` (`s = √q`, `qou-swqq`). -/
def colourCurveP4 {R : Type*} [CommRing R] (s : R) : R :=
  2 * s ^ 4 + s ^ 3 - 2 * s ^ 2 - s + 2

/-- Cleared degree-6 Weierstrass numerator `R₆(s) = 27 s³ r(s) = 5 (s² + s - 1)(4 s⁴ - s³ - 4 s² + s + 4)`
of `E_q` (`qou-swqq`). -/
def colourCurveR6 {R : Type*} [CommRing R] (s : R) : R :=
  5 * (s ^ 2 + s - 1) * (4 * s ^ 4 - s ^ 3 - 4 * s ^ 2 + s + 4)

/-- Cleared degree-12 discriminant polynomial `N(s)` (`disc(E_q) = -16 N(s) / s⁶`) (`qou-swqq`). -/
def colourDiscNum12 {R : Type*} [CommRing R] (s : R) : R :=
  16 * s ^ 12 + 24 * s ^ 11 - 61 * s ^ 10 - 70 * s ^ 9 + 135 * s ^ 8 +
    114 * s ^ 7 - 164 * s ^ 6 - 114 * s ^ 5 + 135 * s ^ 4 + 70 * s ^ 3 -
    61 * s ^ 2 - 24 * s + 16

/-- Degree-6 dominant square core `P₆(s) = 4 s⁶ + 3 s⁵ - 9 s⁴ - 2 s³ + 9 s² + 3 s - 4` of `N(s)`. -/
def colourDiscCore6 {R : Type*} [CommRing R] (s : R) : R :=
  4 * s ^ 6 + 3 * s ^ 5 - 9 * s ^ 4 - 2 * s ^ 3 + 9 * s ^ 2 + 3 * s - 4

/-- Exact cleared Weierstrass discriminant identity `4 P₄(s)³ + R₆(s)² = 27 N(s)` (`qou-swqq`). -/
theorem colourCurve_cleared_weierstrass_disc {R : Type*} [CommRing R] (s : R) :
    4 * (colourCurveP4 s) ^ 3 + (colourCurveR6 s) ^ 2 = 27 * colourDiscNum12 s := by
  dsimp [colourCurveP4, colourCurveR6, colourDiscNum12]
  ring

/-- Exact bar-involution + branch-flip symmetry `s¹² N(s⁻¹) = N(-s)` whenever `s · s⁻¹ = 1` (`qou-swqq`). -/
theorem colourDiscNum12_bar_branch_symmetry {R : Type*} [CommRing R]
    {s sinv : R} (hs : s * sinv = 1) :
    s ^ 12 * colourDiscNum12 sinv = colourDiscNum12 (-s) := by
  have h1 : s * sinv = 1 := hs
  have h2 : s ^ 2 * sinv ^ 2 = 1 := by linear_combination (s * sinv + 1) * h1
  have h3 : s ^ 3 * sinv ^ 3 = 1 := by linear_combination s * sinv * h2 + h1
  have h4 : s ^ 4 * sinv ^ 4 = 1 := by linear_combination (s ^ 2 * sinv ^ 2 + 1) * h2
  have h5 : s ^ 5 * sinv ^ 5 = 1 := by linear_combination s * sinv * h4 + h1
  have h6 : s ^ 6 * sinv ^ 6 = 1 := by linear_combination (s ^ 3 * sinv ^ 3 + 1) * h3
  have h7 : s ^ 7 * sinv ^ 7 = 1 := by linear_combination s * sinv * h6 + h1
  have h8 : s ^ 8 * sinv ^ 8 = 1 := by linear_combination (s ^ 4 * sinv ^ 4 + 1) * h4
  have h9 : s ^ 9 * sinv ^ 9 = 1 := by linear_combination s * sinv * h8 + h1
  have h10 : s ^ 10 * sinv ^ 10 = 1 := by linear_combination (s ^ 5 * sinv ^ 5 + 1) * h5
  have h11 : s ^ 11 * sinv ^ 11 = 1 := by linear_combination s * sinv * h10 + h1
  have h12 : s ^ 12 * sinv ^ 12 = 1 := by linear_combination (s ^ 6 * sinv ^ 6 + 1) * h6
  dsimp [colourDiscNum12]
  calc
    s ^ 12 * (16 * sinv ^ 12 + 24 * sinv ^ 11 - 61 * sinv ^ 10 - 70 * sinv ^ 9 +
        135 * sinv ^ 8 + 114 * sinv ^ 7 - 164 * sinv ^ 6 - 114 * sinv ^ 5 +
        135 * sinv ^ 4 + 70 * sinv ^ 3 - 61 * sinv ^ 2 - 24 * sinv + 16)
      = 16 * (s ^ 12 * sinv ^ 12) + 24 * s * (s ^ 11 * sinv ^ 11) -
          61 * s ^ 2 * (s ^ 10 * sinv ^ 10) - 70 * s ^ 3 * (s ^ 9 * sinv ^ 9) +
          135 * s ^ 4 * (s ^ 8 * sinv ^ 8) + 114 * s ^ 5 * (s ^ 7 * sinv ^ 7) -
          164 * s ^ 6 * (s ^ 6 * sinv ^ 6) - 114 * s ^ 7 * (s ^ 5 * sinv ^ 5) +
          135 * s ^ 8 * (s ^ 4 * sinv ^ 4) + 70 * s ^ 9 * (s ^ 3 * sinv ^ 3) -
          61 * s ^ 10 * (s ^ 2 * sinv ^ 2) - 24 * s ^ 11 * (s * sinv) + 16 * s ^ 12 := by ring
    _ = 16 * 1 + 24 * s * 1 - 61 * s ^ 2 * 1 - 70 * s ^ 3 * 1 + 135 * s ^ 4 * 1 +
          114 * s ^ 5 * 1 - 164 * s ^ 6 * 1 - 114 * s ^ 7 * 1 + 135 * s ^ 8 * 1 +
          70 * s ^ 9 * 1 - 61 * s ^ 10 * 1 - 24 * s ^ 11 * 1 + 16 * s ^ 12 := by
            rw [h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12]
    _ = 16 * (-s) ^ 12 + 24 * (-s) ^ 11 - 61 * (-s) ^ 10 - 70 * (-s) ^ 9 +
          135 * (-s) ^ 8 + 114 * (-s) ^ 7 - 164 * (-s) ^ 6 - 114 * (-s) ^ 5 +
          135 * (-s) ^ 4 + 70 * (-s) ^ 3 - 61 * (-s) ^ 2 - 24 * (-s) + 16 := by ring

/-- **Exact Stage-`T2` sum-of-squares decomposition of `2 · N(s)` (`qou-swqq`):**
`2 N(s) = 2 P₆(s)² + s² (s² - 1)² ((2 s² - 1)² + 3)`. -/
theorem twice_colourDiscNum12_sum_of_squares {R : Type*} [CommRing R] (s : R) :
    2 * colourDiscNum12 s =
      2 * (colourDiscCore6 s) ^ 2 + s ^ 2 * (s ^ 2 - 1) ^ 2 * ((2 * s ^ 2 - 1) ^ 2 + 3) := by
  dsimp [colourDiscNum12, colourDiscCore6]
  ring

/-- **Strict positivity `0 < N(s)` and zero real roots (`N(s) ≠ 0`) across EVERY `s : R` in any
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`qou-swqq`).** -/
theorem colourDiscNum12_pos_and_no_real_roots
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (s : R) :
    0 < colourDiscNum12 s ∧ colourDiscNum12 s ≠ 0 := by
  have h2N : 0 < 2 * colourDiscNum12 s := by
    rw [twice_colourDiscNum12_sum_of_squares]
    have hcore_nn : 0 ≤ (colourDiscCore6 s) ^ 2 := sq_nonneg _
    have h2s_nn : 0 ≤ (2 * s ^ 2 - 1) ^ 2 := sq_nonneg _
    have hfac3_pos : 0 < (2 * s ^ 2 - 1) ^ 2 + 3 := by linarith
    by_cases hs0 : s = 0
    · subst hs0
      dsimp [colourDiscCore6]
      norm_num
    · by_cases hs2 : s ^ 2 - 1 = 0
      · have hs2_eq : s ^ 2 = 1 := by linear_combination hs2
        have hcore_sq : (colourDiscCore6 s) ^ 2 = 16 := by
          dsimp [colourDiscCore6]
          have h4 : s ^ 4 = 1 := by linear_combination (s ^ 2 + 1) * hs2
          have h6 : s ^ 6 = 1 := by linear_combination s ^ 2 * h4 + hs2
          calc
            (4 * s ^ 6 + 3 * s ^ 5 - 9 * s ^ 4 - 2 * s ^ 3 + 9 * s ^ 2 + 3 * s - 4) ^ 2
              = (4 * s ^ 6 - 9 * s ^ 4 + 9 * s ^ 2 - 4 + s * (3 * s ^ 4 - 2 * s ^ 2 + 3)) ^ 2 := by ring
            _ = (4 * 1 - 9 * 1 + 9 * 1 - 4 + s * (3 * 1 - 2 * 1 + 3)) ^ 2 := by rw [hs2_eq, h4, h6]
            _ = 16 * s ^ 2 := by ring
            _ = 16 := by rw [hs2_eq]; ring
        rw [hcore_sq, hs2]
        norm_num
      · have hsq_pos : ∀ {x : R}, x ≠ 0 → 0 < x ^ 2 := by
          intro x hx
          rcases lt_or_gt_of_ne hx with hlt | hgt
          · have hp : 0 < (-x) * (-x) := mul_pos (neg_pos.mpr hlt) (neg_pos.mpr hlt)
            have heq : (-x) * (-x) = x ^ 2 := by ring
            rwa [heq] at hp
          · have hp : 0 < x * x := mul_pos hgt hgt
            have heq : x * x = x ^ 2 := by ring
            rwa [heq] at hp
        have hs_sq_pos : 0 < s ^ 2 := hsq_pos hs0
        have hs2_sq_pos : 0 < (s ^ 2 - 1) ^ 2 := hsq_pos hs2
        have hterm2_pos : 0 < s ^ 2 * (s ^ 2 - 1) ^ 2 * ((2 * s ^ 2 - 1) ^ 2 + 3) :=
          mul_pos (mul_pos hs_sq_pos hs2_sq_pos) hfac3_pos
        linarith
  have hpos : 0 < colourDiscNum12 s := by linarith
  exact ⟨hpos, ne_of_gt hpos⟩

/-- Classical `SU(2)` `\mathcal{N} = 2` Seiberg–Witten curve discriminant
`Δ_SW(u, Λ²) = 16 Λ⁴ (u² - Λ⁴)² = 16 (Λ²)² (u - Λ²)² (u + Λ²)²` for `y² = (x - u)(x² - Λ⁴)`
(`qou-swqq`). -/
def swSu2Discriminant {R : Type*} [CommRing R] (u lamSq : R) : R :=
  16 * lamSq ^ 2 * (u - lamSq) ^ 2 * (u + lamSq) ^ 2

/-- The classical `SU(2)` Seiberg–Witten curve has two real singular fibres on the real `u`-line at
the monopole point `u = +Λ²` and the dyon point `u = -Λ²` (`qou-swqq`). -/
theorem swSu2Discriminant_vanishes_at_monopole_and_dyon {R : Type*} [CommRing R] (lamSq : R) :
    swSu2Discriminant lamSq lamSq = 0 ∧ swSu2Discriminant (-lamSq) lamSq = 0 := by
  dsimp [swSu2Discriminant]
  constructor <;> ring

/-- Zero-instance Seiberg–Witten curve identification premise (`qou-swqq`, `selected = "none"`):
requires an explicit modulus map `sOfU : R → R` and scale `lamSq : R` identifying the singular
locus of the `SU(2)` Seiberg–Witten family with singular fibres of `E_q`. Per `AGENTS.md` §3b-cond,
**no global instance is declared**. -/
class ColourCurveSeibergWittenIdentificationPremise
    {R : Type*} [CommRing R] (sOfU : R → R) (lamSq : R) : Prop where
  monopole_maps_to_singular_fibre : colourDiscNum12 (sOfU lamSq) = 0
  dyon_maps_to_singular_fibre : colourDiscNum12 (sOfU (-lamSq)) = 0

/-- Conditional consequence under `ColourCurveSeibergWittenIdentificationPremise`: both monopole and
dyon images zero out `4 P₄³ + R₆²` (`qou-swqq`). -/
theorem colourCurveSwPremise_zeros_weierstrass_disc
    {R : Type*} [CommRing R] {sOfU : R → R} {lamSq : R}
    [hPrem : ColourCurveSeibergWittenIdentificationPremise sOfU lamSq] :
    4 * (colourCurveP4 (sOfU lamSq)) ^ 3 + (colourCurveR6 (sOfU lamSq)) ^ 2 = 0 := by
  rw [colourCurve_cleared_weierstrass_disc, hPrem.monopole_maps_to_singular_fibre, mul_zero]

/-- **Refutation of any real-to-real `u ↦ s(u)` Seiberg–Witten modulus identification (`qou-swqq`):**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `ColourCurveSeibergWittenIdentificationPremise`
is provably false for every `sOfU : R → R` and every `lamSq : R` because `N(s) > 0` has zero real
roots while `Δ_SW(±Λ², Λ²) = 0`. -/
theorem not_colourCurveSwPremise_over_strictOrderedRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (sOfU : R → R) (lamSq : R) :
    ¬ ColourCurveSeibergWittenIdentificationPremise sOfU lamSq := by
  intro hPrem
  exact (colourDiscNum12_pos_and_no_real_roots (sOfU lamSq)).2 hPrem.monopole_maps_to_singular_fibre

end ColourCurveSeibergWittenDiscriminant

/-! ## Section 3: `qou-pu2x` — Coordinate-Array-Free `End₂` Spanning Determinant, `(2, 5, 4)` Commutator Unit `1 - φ`, and `SL₂` State-Carrier Obstruction -/

section BringSpanAndStateCarrier

/-- Coordinate-array-free 2-component endomorphism record `End2 R` over `[CommRing R]` (`0 Matrix`). -/
@[ext]
structure End2 (R : Type*) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R
  deriving DecidableEq, Repr

namespace End2

def zero {R : Type*} [CommRing R] : End2 R := ⟨0, 0, 0, 0⟩
def id {R : Type*} [CommRing R] : End2 R := ⟨1, 0, 0, 1⟩
def e12 {R : Type*} [CommRing R] : End2 R := ⟨0, 1, 0, 0⟩
def e21 {R : Type*} [CommRing R] : End2 R := ⟨0, 0, 1, 0⟩

/-- Compact fibre-rotation generator `I` (`I² = -1`, `det(I) = +1 ∈ SL₂(R)`) (`qou-pu2x`). -/
def splitUnitI {R : Type*} [CommRing R] : End2 R := ⟨0, -1, 1, 0⟩

/-- Hyperbolic geodesic-flow generator `J` (`J² = +1`, `det(J) = -1 ∉ SL₂(R)`) (`qou-pu2x`). -/
def splitUnitJ {R : Type*} [CommRing R] : End2 R := ⟨0, 1, 1, 0⟩

def add {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 + B.a11, A.a12 + B.a12, A.a21 + B.a21, A.a22 + B.a22⟩

def sub {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 - B.a11, A.a12 - B.a12, A.a21 - B.a21, A.a22 - B.a22⟩

def smul {R : Type*} [CommRing R] (c : R) (A : End2 R) : End2 R :=
  ⟨c * A.a11, c * A.a12, c * A.a21, c * A.a22⟩

def comp {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 * B.a11 + A.a12 * B.a21,
   A.a11 * B.a12 + A.a12 * B.a22,
   A.a21 * B.a11 + A.a22 * B.a21,
   A.a21 * B.a12 + A.a22 * B.a22⟩

def comm {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  sub (comp A B) (comp B A)

def tr {R : Type*} [CommRing R] (A : End2 R) : R :=
  A.a11 + A.a22

def det {R : Type*} [CommRing R] (A : End2 R) : R :=
  A.a11 * A.a22 - A.a12 * A.a21

end End2

/-- Division-free `3 × 3` determinant helper over `[CommRing R]` (`0 Matrix`). -/
def det3Poly {R : Type*} [CommRing R]
    (x0 x1 x2 y0 y1 y2 z0 z1 z2 : R) : R :=
  x0 * (y1 * z2 - y2 * z1) - x1 * (y0 * z2 - y2 * z0) + x2 * (y0 * z1 - y1 * z0)

/-- Division-free 4-element spanning determinant `det_End2(v₀, v₁, v₂, v₃)` on `End2 R` in the
canonical column-major basis `(E₁₁, E₂₁, E₁₂, E₂₂)` (`0 Matrix`, `qou-pu2x`). -/
def det4End2 {R : Type*} [CommRing R] (v0 v1 v2 v3 : End2 R) : R :=
  v0.a11 * det3Poly v1.a21 v1.a12 v1.a22 v2.a21 v2.a12 v2.a22 v3.a21 v3.a12 v3.a22 -
    v0.a21 * det3Poly v1.a11 v1.a12 v1.a22 v2.a11 v2.a12 v2.a22 v3.a11 v3.a12 v3.a22 +
    v0.a12 * det3Poly v1.a11 v1.a21 v1.a22 v2.a11 v2.a21 v2.a22 v3.a11 v3.a21 v3.a22 -
    v0.a22 * det3Poly v1.a11 v1.a21 v1.a12 v2.a11 v2.a21 v2.a12 v3.a11 v3.a21 v3.a12

/-- **Exact 4-element spanning determinant identity (`qou-pu2x`):**
`det_End2(1, x, y, x y) = -det(x y - y x)` over every `[CommRing R]`. -/
theorem det4End2_id_x_y_xy_eq_neg_det_comm {R : Type*} [CommRing R] (x y : End2 R) :
    det4End2 End2.id x y (End2.comp x y) = -End2.det (End2.comm x y) := by
  dsimp [det4End2, det3Poly, End2.id, End2.comp, End2.comm, End2.sub, End2.det]
  ring

/-- **Universal Cramer spanning identity on `End2 R` (`qou-pu2x`):**
for any four elements `a, b, c, d : End2 R` and any `z : End2 R`, `det_End2(a, b, c, d) · z` is an
explicit `R`-linear combination of `a, b, c, d`. -/
theorem end2_cramer_universal_span {R : Type*} [CommRing R] (a b c d z : End2 R) :
    End2.smul (det4End2 a b c d) z =
      End2.add
        (End2.add (End2.smul (det4End2 z b c d) a) (End2.smul (det4End2 a z c d) b))
        (End2.add (End2.smul (det4End2 a b z d) c) (End2.smul (det4End2 a b c z) d)) := by
  ext <;> dsimp [det4End2, det3Poly, End2.smul, End2.add] <;> ring

/-- **Schur scalar-commutant theorem on `End2 R` (`qou-pu2x`):**
if `u : End2 R` commutes with `x` and `y` (`u x = x u`, `u y = y u`) and `det(x y - y x)` is a unit
in `R` (`det(x y - y x) * inv = 1`), then `u = u₁₁ · 1` (pure scalar). -/
theorem end2_schur_scalar_commutant_of_comm_det_unit {R : Type*} [CommRing R]
    {x y u : End2 R} {inv : R}
    (hux : End2.comp u x = End2.comp x u)
    (huy : End2.comp u y = End2.comp y u)
    (hunit : End2.det (End2.comm x y) * inv = 1) :
    u = End2.smul u.a11 End2.id := by
  have huxy : End2.comp u (End2.comp x y) = End2.comp (End2.comp x y) u := by
    have hassoc : ∀ A B C : End2 R, End2.comp (End2.comp A B) C = End2.comp A (End2.comp B C) := by
      intro A B C; ext <;> dsimp [End2.comp] <;> ring
    rw [← hassoc, hux, hassoc, huy, ← hassoc]
  have hcomm_all : ∀ z : End2 R, End2.comp u z = End2.comp z u := by
    intro z
    set d := det4End2 End2.id x y (End2.comp x y)
    have hd_unit : (-inv) * d = 1 := by
      dsimp [d]
      rw [det4End2_id_x_y_xy_eq_neg_det_comm]
      linear_combination hunit
    have hcram := end2_cramer_universal_span End2.id x y (End2.comp x y) z
    have hdz : End2.comp u (End2.smul d z) = End2.comp (End2.smul d z) u := by
      rw [hcram]
      set c0 := det4End2 z x y (End2.comp x y)
      set c1 := det4End2 End2.id z y (End2.comp x y)
      set c2 := det4End2 End2.id x z (End2.comp x y)
      set c3 := det4End2 End2.id x y z
      have hlin : ∀ (s : R) (w : End2 R),
          End2.comp u w = End2.comp w u →
            End2.comp u (End2.smul s w) = End2.comp (End2.smul s w) u := by
        intro s w hw
        have hL : End2.comp u (End2.smul s w) = End2.smul s (End2.comp u w) := by
          ext <;> dsimp [End2.comp, End2.smul] <;> ring
        have hR : End2.comp (End2.smul s w) u = End2.smul s (End2.comp w u) := by
          ext <;> dsimp [End2.comp, End2.smul] <;> ring
        rw [hL, hR, hw]
      have hadd_comm : ∀ w₁ w₂ : End2 R,
          End2.comp u w₁ = End2.comp w₁ u →
          End2.comp u w₂ = End2.comp w₂ u →
            End2.comp u (End2.add w₁ w₂) = End2.comp (End2.add w₁ w₂) u := by
        intro w₁ w₂ h1 h2
        have hL : End2.comp u (End2.add w₁ w₂) = End2.add (End2.comp u w₁) (End2.comp u w₂) := by
          ext <;> dsimp [End2.comp, End2.add] <;> ring
        have hR : End2.comp (End2.add w₁ w₂) u = End2.add (End2.comp w₁ u) (End2.comp w₂ u) := by
          ext <;> dsimp [End2.comp, End2.add] <;> ring
        rw [hL, hR, h1, h2]
      have hid : End2.comp u End2.id = End2.comp End2.id u := by
        ext <;> dsimp [End2.comp, End2.id] <;> ring
      exact hadd_comm _ _
        (hadd_comm _ _ (hlin c0 End2.id hid) (hlin c1 x hux))
        (hadd_comm _ _ (hlin c2 y huy) (hlin c3 (End2.comp x y) huxy))
    have hscale : ∀ A : End2 R, End2.smul (-inv) (End2.smul d A) = A := by
      intro A
      ext <;> dsimp [End2.smul]
      · linear_combination A.a11 * hd_unit
      · linear_combination A.a12 * hd_unit
      · linear_combination A.a21 * hd_unit
      · linear_combination A.a22 * hd_unit
    have hpullL : End2.smul (-inv) (End2.comp u (End2.smul d z)) = End2.comp u z := by
      have : End2.smul (-inv) (End2.comp u (End2.smul d z)) =
          End2.comp u (End2.smul (-inv) (End2.smul d z)) := by
        ext <;> dsimp [End2.smul, End2.comp] <;> ring
      rw [this, hscale z]
    have hpullR : End2.smul (-inv) (End2.comp (End2.smul d z) u) = End2.comp z u := by
      have : End2.smul (-inv) (End2.comp (End2.smul d z) u) =
          End2.comp (End2.smul (-inv) (End2.smul d z)) u := by
        ext <;> dsimp [End2.smul, End2.comp] <;> ring
      rw [this, hscale z]
    rw [← hpullL, hdz, hpullR]
  have he12 := hcomm_all End2.e12
  have he21 := hcomm_all End2.e21
  have ha21 : u.a21 = 0 := by
    have h := congrArg End2.a11 he12
    dsimp [End2.comp, End2.e12] at h
    linear_combination -h
  have ha12 : u.a12 = 0 := by
    have h := congrArg End2.a22 he21
    dsimp [End2.comp, End2.e21] at h
    linear_combination -h
  have hdiag : u.a11 = u.a22 := by
    have h := congrArg End2.a12 he12
    dsimp [End2.comp, End2.e12] at h
    linear_combination h
  ext
  · dsimp [End2.smul, End2.id]; ring
  · dsimp [End2.smul, End2.id]; rw [ha12]; ring
  · dsimp [End2.smul, End2.id]; rw [ha21]; ring
  · dsimp [End2.smul, End2.id]; rw [← hdiag]; ring

/-- Cayley–Hamilton, determinant multiplicativity, Fricke commutator-determinant formula, and affine
Chebyshev power-commutator scaling on `End2 R` (`qou-pu2x`). -/
theorem end2_fricke_cayley_hamilton_and_affine_comm {R : Type*} [CommRing R]
    (x y : End2 R) (a b c d : R) :
    End2.comp x x = End2.sub (End2.smul x.tr x) (End2.smul x.det End2.id) ∧
      (End2.comp x y).det = x.det * y.det ∧
      (End2.comm x y).det =
        4 * x.det * y.det - y.det * x.tr ^ 2 - x.det * y.tr ^ 2 -
          (End2.comp x y).tr ^ 2 + x.tr * y.tr * (End2.comp x y).tr ∧
      (End2.comm (End2.add (End2.smul a End2.id) (End2.smul b x))
                 (End2.add (End2.smul c End2.id) (End2.smul d y))).det =
        (b * d) ^ 2 * (End2.comm x y).det := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [End2.comp, End2.sub, End2.smul, End2.tr, End2.det, End2.id] <;> ring
  · dsimp [End2.comp, End2.det]; ring
  · dsimp [End2.comm, End2.sub, End2.comp, End2.det, End2.tr]; ring
  · dsimp [End2.comm, End2.sub, End2.add, End2.smul, End2.comp, End2.id, End2.det]; ring

/-- **`(2, 5, 4)` Triangle-Group Commutator Unit Theorem (`qou-pu2x`):**
over any `[CommRing R]` containing `φ, r : R` with `φ² = φ + 1` and `r² = 2`, if `s, u : End2 R`
satisfy `det s = det u = 1`, `tr s = 0`, `tr u = φ`, `tr(s u) = r`, then `x = s u²` and `y = u² s`
satisfy `det x = det y = 1`, `tr x = tr y = φ r`, `tr(x y) = φ`, and
`det(x y - y x) = 1 - φ`, which is a unit in `R` with explicit inverse `-φ` (`(1 - φ)(-φ) = 1`). -/
theorem bring_254_triangle_commutator_det_is_unit {R : Type*} [CommRing R]
    {phi r : R} (hphi : phi ^ 2 = phi + 1) (hr : r ^ 2 = 2)
    {s u : End2 R} (hds : s.det = 1) (hdu : u.det = 1)
    (hts : s.tr = 0) (htu : u.tr = phi) (htsu : (End2.comp s u).tr = r) :
    let u2 := End2.comp u u
    let x := End2.comp s u2
    let y := End2.comp u2 s
    x.det = 1 ∧ y.det = 1 ∧
      x.tr = phi * r ∧ y.tr = phi * r ∧ (End2.comp x y).tr = phi ∧
      (End2.comm x y).det = 1 - phi ∧
      (1 - phi) * (-phi) = 1 := by
  dsimp only
  have hdet_mul : ∀ A B : End2 R, (End2.comp A B).det = A.det * B.det :=
    fun A B => (end2_fricke_cayley_hamilton_and_affine_comm A B 0 0 0 0).2.1
  have hdu2 : (End2.comp u u).det = 1 := by rw [hdet_mul, hdu, mul_one]
  have hdx : (End2.comp s (End2.comp u u)).det = 1 := by rw [hdet_mul, hds, hdu2, mul_one]
  have hdy : (End2.comp (End2.comp u u) s).det = 1 := by rw [hdet_mul, hdu2, hds, mul_one]
  have hu_ch : End2.comp u u = End2.sub (End2.smul phi u) End2.id := by
    have h := (end2_fricke_cayley_hamilton_and_affine_comm u u 0 0 0 0).1
    rw [htu, hdu] at h
    simpa [End2.smul, End2.id] using h
  have hs_ch : End2.comp s s = End2.smul (-1) End2.id := by
    have h := (end2_fricke_cayley_hamilton_and_affine_comm s s 0 0 0 0).1
    rw [hts, hds] at h
    rw [h]
    ext <;> dsimp [End2.sub, End2.smul, End2.id] <;> ring
  have htus : (End2.comp u s).tr = r := by
    have hcyc : (End2.comp u s).tr = (End2.comp s u).tr := by dsimp [End2.comp, End2.tr]; ring
    rw [hcyc, htsu]
  have htx : (End2.comp s (End2.comp u u)).tr = phi * r := by
    rw [hu_ch]
    have hexp : (End2.comp s (End2.sub (End2.smul phi u) End2.id)).tr =
        phi * (End2.comp s u).tr - s.tr := by
      dsimp [End2.comp, End2.sub, End2.smul, End2.id, End2.tr]; ring
    rw [hexp, htsu, hts]; ring
  have hty : (End2.comp (End2.comp u u) s).tr = phi * r := by
    rw [hu_ch]
    have hexp : (End2.comp (End2.sub (End2.smul phi u) End2.id) s).tr =
        phi * (End2.comp u s).tr - s.tr := by
      dsimp [End2.comp, End2.sub, End2.smul, End2.id, End2.tr]; ring
    rw [hexp, htus, hts]; ring
  have hu4 : End2.comp (End2.comp u u) (End2.comp u u) =
      End2.sub u (End2.smul phi End2.id) := by
    rw [hu_ch]
    have hsq : End2.comp (End2.sub (End2.smul phi u) End2.id)
                         (End2.sub (End2.smul phi u) End2.id) =
        End2.add (End2.sub (End2.smul (phi ^ 2) (End2.comp u u)) (End2.smul (2 * phi) u)) End2.id := by
      ext <;> dsimp [End2.comp, End2.sub, End2.add, End2.smul, End2.id] <;> ring
    rw [hsq, hu_ch]
    ext <;> dsimp [End2.add, End2.sub, End2.smul, End2.id]
    · linear_combination (u.a11 * (phi + 1) - 1) * hphi
    · linear_combination (u.a12 * (phi + 1)) * hphi
    · linear_combination (u.a21 * (phi + 1)) * hphi
    · linear_combination (u.a22 * (phi + 1) - 1) * hphi
  have htxy : (End2.comp (End2.comp s (End2.comp u u)) (End2.comp (End2.comp u u) s)).tr = phi := by
    have hassoc4 : (End2.comp (End2.comp s (End2.comp u u)) (End2.comp (End2.comp u u) s)).tr =
        (End2.comp (End2.comp (End2.comp u u) (End2.comp u u)) (End2.comp s s)).tr := by
      dsimp [End2.comp, End2.tr]; ring
    rw [hassoc4, hu4, hs_ch]
    have htr_eval : (End2.comp (End2.sub u (End2.smul phi End2.id)) (End2.smul (-1) End2.id)).tr =
        2 * phi - u.tr := by
      dsimp [End2.comp, End2.sub, End2.smul, End2.id, End2.tr]; ring
    rw [htr_eval, htu]; ring
  have hfricke := (end2_fricke_cayley_hamilton_and_affine_comm
    (End2.comp s (End2.comp u u)) (End2.comp (End2.comp u u) s) 0 0 0 0).2.2.1
  rw [hdx, hdy, htx, hty, htxy] at hfricke
  have hcomm_det : (End2.comm (End2.comp s (End2.comp u u)) (End2.comp (End2.comp u u) s)).det =
      1 - phi := by
    rw [hfricke]
    linear_combination (-2 * phi ^ 2 + phi ^ 3) * hr + (2 * phi - 3) * hphi
  have hinv : (1 - phi) * (-phi) = 1 := by
    linear_combination hphi
  exact ⟨hdx, hdy, htx, hty, htxy, hcomm_det, hinv⟩

/-- **Reduced-Norm State-Carrier Obstruction (`qou-pu2x` item 2):**
- Right multiplication by `I` (`M_i`, `I² = -1`, `det(I) = +1`) preserves `SL₂(R)` (`det = 1`);
- Right multiplication by `J` (`M_j`, `J² = +1`, `det(J) = -1`) flips `det` to `-1`, leaving
  `SL₂(R)` whenever `(2 : R) ≠ 0` (`1 ≠ -1`). -/
theorem split_reeb_sl2_norm_obstruction {R : Type*} [CommRing R] (p : End2 R) :
    End2.comp End2.splitUnitI (End2.splitUnitI : End2 R) = End2.smul (-1) End2.id ∧
      End2.comp End2.splitUnitJ (End2.splitUnitJ : End2 R) = End2.id ∧
      (End2.splitUnitI : End2 R).det = 1 ∧
      (End2.splitUnitJ : End2 R).det = -1 ∧
      (End2.comp p End2.splitUnitI).det = p.det ∧
      (End2.comp p End2.splitUnitJ).det = -p.det ∧
      (p.det = 1 → (2 : R) ≠ 0 → (End2.comp p End2.splitUnitJ).det ≠ 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [End2.comp, End2.splitUnitI, End2.smul, End2.id] <;> ring
  · ext <;> dsimp [End2.comp, End2.splitUnitJ, End2.id] <;> ring
  · dsimp [End2.det, End2.splitUnitI]; ring
  · dsimp [End2.det, End2.splitUnitJ]; ring
  · dsimp [End2.comp, End2.splitUnitI, End2.det]; ring
  · dsimp [End2.comp, End2.splitUnitJ, End2.det]; ring
  · intro hp1 h2 hdet1
    have hm1 : (End2.comp p End2.splitUnitJ).det = -p.det := by
      dsimp [End2.comp, End2.splitUnitJ, End2.det]; ring
    rw [hm1, hp1] at hdet1
    apply h2
    linear_combination -hdet1

/-- Zero-instance Bring-cone chirality state-carrier premise (`qou-pu2x`, `selected = "none"`):
isolates the open physical choice of whether `State` on Bring's cone is carried by projective rays
of `End₂`, points of `UT(Σ₄) = SL₂(ℝ)/Γ₄`, or bundle sections over `Σ₄` (requiring both an
involution `gradingOp` and a ray-free flip `flipOp` preserving the chosen state carrier `inCarrier`).
Per `AGENTS.md` §3b-cond and `NO FITTING`, **no global instance is declared**. -/
class BringConeChiralityStateCarrierPremise
    {S : Type*} (inCarrier : S → Prop) (gradingOp flipOp : S → S) : Prop where
  carrier_nonempty_witness : ∃ x : S, inCarrier x
  grading_preserves_carrier : ∀ x : S, inCarrier x → inCarrier (gradingOp x)
  flip_preserves_carrier : ∀ x : S, inCarrier x → inCarrier (flipOp x)

/-- Conditional consequence under `BringConeChiralityStateCarrierPremise`: composing `gradingOp` and
`flipOp` in either order preserves `inCarrier` on every admissible state (`qou-pu2x`). -/
theorem bringConeCarrier_closed_under_grading_and_flip
    {S : Type*} {inCarrier : S → Prop} {gradingOp flipOp : S → S}
    [hPrem : BringConeChiralityStateCarrierPremise inCarrier gradingOp flipOp]
    (x : S) (hx : inCarrier x) :
    inCarrier (gradingOp (flipOp x)) ∧ inCarrier (flipOp (gradingOp x)) :=
  ⟨hPrem.grading_preserves_carrier _ (hPrem.flip_preserves_carrier x hx),
   hPrem.flip_preserves_carrier _ (hPrem.grading_preserves_carrier x hx)⟩

/-- Falsifiability refutation (`qou-pu2x`): taking `inCarrier` to be the `SL₂(R)` point locus
`{p : End2 R | p.det = 1}` and `gradingOp` to be right multiplication `M_j` (`p ↦ p · J`) provably
fails `BringConeChiralityStateCarrierPremise` over every ring with `(2 : R) ≠ 0`. -/
theorem not_bringConeCarrierPremise_of_sl2_points_with_Mj
    {R : Type*} [CommRing R] (h2 : (2 : R) ≠ 0) (flipOp : End2 R → End2 R) :
    ¬ BringConeChiralityStateCarrierPremise
        (fun p : End2 R => p.det = 1)
        (fun p : End2 R => End2.comp p End2.splitUnitJ)
        flipOp := by
  intro hPrem
  have hid_sl2 : (End2.id : End2 R).det = 1 := by dsimp [End2.id, End2.det]; ring
  have hMj_sl2 : (End2.comp (End2.id : End2 R) End2.splitUnitJ).det = 1 :=
    hPrem.grading_preserves_carrier End2.id hid_sl2
  exact (split_reeb_sl2_norm_obstruction (End2.id : End2 R)).2.2.2.2.2.2 hid_sl2 h2 hMj_sl2

end BringSpanAndStateCarrier

end QOU.EightfoldWay.FanoOctonionRestrictionSeibergWittenDiscAndBringSpan
