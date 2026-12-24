import Mathlib.Data.Set.Basic
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Cochains on the faces of a truncated tetrahedron

A function `T` of three points is **flat** on a set of points when `T b c d - T a c d + T a b d -
T a b c = 0` for all its points. Take a triangle `A B C` with two further points on each side, `ab`
and `ba` on `A B` with `ab` nearer to `A`, and so on. A flat alternating `T` that vanishes on
collinear triples then takes the same value on the hexagon as on the triangle without its corners.

These are the faces of a tetrahedron whose vertices are cut off, and `T a b c` will be the signed
cone, or its volume, over the triangle `a b c`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedChain

variable {P M : Type*} [CommRing M]

/-- `T` on the hexagon `a, b, c, d, e, f`, cut into four triangles at `a`. -/
def hexagon (T : P → P → P → M) (a b c d e f : P) : M :=
  T a b c + T a c d + T a d e + T a e f

/-- `T` on the quadrangle `a, b, c, d`, cut into two triangles at `a`. -/
def quad (T : P → P → P → M) (a b c d : P) : M := T a b c + T a c d

/-- **A hexagon is a triangle without its corners.** -/
theorem hexagon_eq {T : P → P → P → M}
    (h₂ : ∀ a b c, T a c b = -T a b c) {S : Set P} (hS : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
      T b c d - T a c d + T a b d - T a b c = 0)
    {A B C ab ba bc cb ca ac : P} (hA : A ∈ S) (hB : B ∈ S) (hC : C ∈ S) (hab : ab ∈ S)
    (hba : ba ∈ S) (hbc : bc ∈ S) (hcb : cb ∈ S) (hca : ca ∈ S) (hac : ac ∈ S)
    (z₁ : T A ab ba = 0) (z₂ : T A ba B = 0) (z₃ : T A ac ca = 0) (z₄ : T A ca C = 0)
    (z₅ : T B bc cb = 0) (z₆ : T B cb C = 0) :
    hexagon T ab ba bc cb ca ac = T A B C - T A ab ac - T B bc ba - T C ca cb := by
  have e1 := hS A hA ab hab ba hba bc hbc
  have e2 := hS A hA ab hab bc hbc cb hcb
  have e3 := hS A hA ab hab cb hcb ca hca
  have e4 := hS A hA ab hab ca hca ac hac
  have e5 := hS A hA B hB bc hbc ba hba
  have e6 := hS A hA C hC ca hca cb hcb
  have e7 := hS A hA B hB bc hbc cb hcb
  have e8 := hS A hA B hB cb hcb C hC
  have p1 := h₂ A ba bc
  have p2 := h₂ A cb ca
  have p3 := h₂ A cb C
  have p4 := h₂ A ca C
  have p5 := h₂ A ba B
  have p6 := h₂ A ac ca
  unfold hexagon
  linear_combination e1 + e2 + e3 + e4 + e5 + e6 - e7 - e8 + p1 + p2 - p3 + p4 - p5 + p6 +
    z₁ + z₂ - z₃ - z₄ + z₅ + z₆

/-- **A quadrangle is the difference of two triangles** with the common vertex `A`, when its sides
`ab ba` and `ac ca` lie on lines through `A`. -/
theorem quad_eq {T : P → P → P → M} (h₂ : ∀ a b c, T a c b = -T a b c) {S : Set P}
    (hS : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, T b c d - T a c d + T a b d - T a b c = 0)
    {A ab ba ca ac : P} (hA : A ∈ S) (hab : ab ∈ S) (hba : ba ∈ S) (hca : ca ∈ S) (hac : ac ∈ S)
    (z₁ : T A ab ba = 0) (z₃ : T A ac ca = 0) :
    quad T ab ba ca ac = T A ba ca - T A ab ac := by
  have e1 := hS A hA ab hab ba hba ca hca
  have e2 := hS A hA ab hab ca hca ac hac
  have p := h₂ A ac ca
  unfold quad
  linear_combination e1 + e2 + z₁ + p - z₃

/-- **The boundary of a truncated tetrahedron, doubled.** The point `(i, j)` lies on the edge from
the vertex `i` to the vertex `j`, nearer to `i`. The sum is over the triangles that cut off the
corners, nearer (`(0, 1), (0, 2), (0, 3)`) and farther (`(1, 0), (2, 0), (3, 0)`), the four hexagons
twice, and the sides of the four prisms between a nearer and a farther triangle. -/
def surface (T : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → M) : M :=
  -(T (0, 1) (0, 2) (0, 3) + T (1, 0) (1, 3) (1, 2) + T (2, 3) (2, 0) (2, 1) +
      T (3, 2) (3, 1) (3, 0)) -
    (T (1, 0) (2, 0) (3, 0) + T (0, 1) (3, 1) (2, 1) + T (3, 2) (0, 2) (1, 2) +
      T (2, 3) (1, 3) (0, 3)) +
    2 * (hexagon T (1, 2) (2, 1) (2, 3) (3, 2) (3, 1) (1, 3) -
      hexagon T (0, 2) (2, 0) (2, 3) (3, 2) (3, 0) (0, 3) +
      hexagon T (0, 1) (1, 0) (1, 3) (3, 1) (3, 0) (0, 3) -
      hexagon T (0, 1) (1, 0) (1, 2) (2, 1) (2, 0) (0, 2)) +
    ((quad T (0, 2) (2, 0) (3, 0) (0, 3) - quad T (0, 1) (1, 0) (3, 0) (0, 3) +
        quad T (0, 1) (1, 0) (2, 0) (0, 2)) +
      (quad T (1, 3) (3, 1) (2, 1) (1, 2) - quad T (1, 0) (0, 1) (2, 1) (1, 2) +
        quad T (1, 0) (0, 1) (3, 1) (1, 3)) +
      (quad T (2, 0) (0, 2) (1, 2) (2, 1) - quad T (2, 3) (3, 2) (1, 2) (2, 1) +
        quad T (2, 3) (3, 2) (0, 2) (2, 0)) +
      (quad T (3, 1) (1, 3) (0, 3) (3, 0) - quad T (3, 2) (2, 3) (0, 3) (3, 0) +
        quad T (3, 2) (2, 3) (1, 3) (3, 1)))

/-- **The boundary of a tetrahedron without its nearer corners.** -/
def outer (T : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → M) : M :=
  -(T (0, 1) (0, 2) (0, 3) + T (1, 0) (1, 3) (1, 2) + T (2, 3) (2, 0) (2, 1) +
      T (3, 2) (3, 1) (3, 0)) +
    (hexagon T (1, 2) (2, 1) (2, 3) (3, 2) (3, 1) (1, 3) -
      hexagon T (0, 2) (2, 0) (2, 3) (3, 2) (3, 0) (0, 3) +
      hexagon T (0, 1) (1, 0) (1, 3) (3, 1) (3, 0) (0, 3) -
      hexagon T (0, 1) (1, 0) (1, 2) (2, 1) (2, 0) (0, 2))

/-- The points used: the vertices `inl i` and the points `inr (i, j)` of the edges. -/
abbrev Pt := Fin 4 ⊕ Fin 4 × Fin 4

/-- `T` on the boundary of the tetrahedron `a b c d`. -/
def bd (T : P → P → P → M) (a b c d : P) : M := T b c d - T a c d + T a b d - T a b c

/-- **The sum over the boundary of the truncated tetrahedron does not involve its vertices.** -/
theorem surface_eq {T : Pt → Pt → Pt → M}
    (hhex : ∀ i j k : Fin 4, i ≠ j → i ≠ k → j ≠ k →
      hexagon T (.inr (i, j)) (.inr (j, i)) (.inr (j, k)) (.inr (k, j)) (.inr (k, i)) (.inr (i, k)) =
        T (.inl i) (.inl j) (.inl k) - T (.inl i) (.inr (i, j)) (.inr (i, k)) -
          T (.inl j) (.inr (j, k)) (.inr (j, i)) - T (.inl k) (.inr (k, i)) (.inr (k, j)))
    (hquad : ∀ i j k : Fin 4, i ≠ j → i ≠ k → j ≠ k →
      quad T (.inr (i, j)) (.inr (j, i)) (.inr (k, i)) (.inr (i, k)) =
        T (.inl i) (.inr (j, i)) (.inr (k, i)) - T (.inl i) (.inr (i, j)) (.inr (i, k)))
    (h₂ : ∀ a b c, T a c b = -T a b c) :
    2 * (bd T (.inl 0) (.inl 1) (.inl 2) (.inl 3) -
        (bd T (.inl 0) (.inr (0, 1)) (.inr (0, 2)) (.inr (0, 3)) +
        bd T (.inl 1) (.inr (1, 0)) (.inr (1, 3)) (.inr (1, 2)) +
        bd T (.inl 2) (.inr (2, 3)) (.inr (2, 0)) (.inr (2, 1)) +
        bd T (.inl 3) (.inr (3, 2)) (.inr (3, 1)) (.inr (3, 0)))) -
      ((bd T (.inl 0) (.inr (1, 0)) (.inr (2, 0)) (.inr (3, 0)) -
          bd T (.inl 0) (.inr (0, 1)) (.inr (0, 2)) (.inr (0, 3))) +
        (bd T (.inl 1) (.inr (0, 1)) (.inr (3, 1)) (.inr (2, 1)) -
          bd T (.inl 1) (.inr (1, 0)) (.inr (1, 3)) (.inr (1, 2))) +
        (bd T (.inl 2) (.inr (3, 2)) (.inr (0, 2)) (.inr (1, 2)) -
          bd T (.inl 2) (.inr (2, 3)) (.inr (2, 0)) (.inr (2, 1))) +
        (bd T (.inl 3) (.inr (2, 3)) (.inr (1, 3)) (.inr (0, 3)) -
          bd T (.inl 3) (.inr (3, 2)) (.inr (3, 1)) (.inr (3, 0)))) =
      surface fun a b c => T (.inr a) (.inr b) (.inr c) := by
  have a1 := hhex 1 2 3 (by decide) (by decide) (by decide)
  have a2 := hhex 0 2 3 (by decide) (by decide) (by decide)
  have a3 := hhex 0 1 3 (by decide) (by decide) (by decide)
  have a4 := hhex 0 1 2 (by decide) (by decide) (by decide)
  have b1 := hquad 0 2 3 (by decide) (by decide) (by decide)
  have b2 := hquad 0 1 3 (by decide) (by decide) (by decide)
  have b3 := hquad 0 1 2 (by decide) (by decide) (by decide)
  have b4 := hquad 1 3 2 (by decide) (by decide) (by decide)
  have b5 := hquad 1 0 2 (by decide) (by decide) (by decide)
  have b6 := hquad 1 0 3 (by decide) (by decide) (by decide)
  have b7 := hquad 2 0 1 (by decide) (by decide) (by decide)
  have b8 := hquad 2 3 1 (by decide) (by decide) (by decide)
  have b9 := hquad 2 3 0 (by decide) (by decide) (by decide)
  have b10 := hquad 3 1 0 (by decide) (by decide) (by decide)
  have b11 := hquad 3 2 0 (by decide) (by decide) (by decide)
  have b12 := hquad 3 2 1 (by decide) (by decide) (by decide)
  have c1 := h₂ (.inl 1) (.inr (1, 2)) (.inr (1, 3))
  have c5 := h₂ (.inl 3) (.inr (3, 0)) (.inr (3, 1))
  have c6 := h₂ (.inl 3) (.inr (3, 0)) (.inr (3, 2))
  have c7 := h₂ (.inl 3) (.inr (3, 1)) (.inr (3, 2))
  have c8 := h₂ (.inl 1) (.inr (1, 0)) (.inr (1, 2))
  have c9 := h₂ (.inl 1) (.inr (1, 0)) (.inr (1, 3))
  simp only [surface, bd]
  simp only [hexagon, quad] at *
  linear_combination (-2) * (a1 - a2 + a3 - a4) - (b1 - b2 + b3 + b4 - b5 + b6 + b7 - b8 + b9 +
    b10 - b11 + b12) + 2 * (c1 + c5 - c6 + c7 - c8 + c9)

/-- **The sum over the boundary of the tetrahedron without its nearer corners** does not involve the
vertices either. -/
theorem outer_eq {T : Pt → Pt → Pt → M}
    (hhex : ∀ i j k : Fin 4, i ≠ j → i ≠ k → j ≠ k →
      hexagon T (.inr (i, j)) (.inr (j, i)) (.inr (j, k)) (.inr (k, j)) (.inr (k, i)) (.inr (i, k)) =
        T (.inl i) (.inl j) (.inl k) - T (.inl i) (.inr (i, j)) (.inr (i, k)) -
          T (.inl j) (.inr (j, k)) (.inr (j, i)) - T (.inl k) (.inr (k, i)) (.inr (k, j)))
    (h₂ : ∀ a b c, T a c b = -T a b c) :
    bd T (.inl 0) (.inl 1) (.inl 2) (.inl 3) -
        (bd T (.inl 0) (.inr (0, 1)) (.inr (0, 2)) (.inr (0, 3)) +
        bd T (.inl 1) (.inr (1, 0)) (.inr (1, 3)) (.inr (1, 2)) +
        bd T (.inl 2) (.inr (2, 3)) (.inr (2, 0)) (.inr (2, 1)) +
        bd T (.inl 3) (.inr (3, 2)) (.inr (3, 1)) (.inr (3, 0))) =
      outer fun a b c => T (.inr a) (.inr b) (.inr c) := by
  have a1 := hhex 1 2 3 (by decide) (by decide) (by decide)
  have a2 := hhex 0 2 3 (by decide) (by decide) (by decide)
  have a3 := hhex 0 1 3 (by decide) (by decide) (by decide)
  have a4 := hhex 0 1 2 (by decide) (by decide) (by decide)
  have c1 := h₂ (.inl 1) (.inr (1, 2)) (.inr (1, 3))
  have c5 := h₂ (.inl 3) (.inr (3, 0)) (.inr (3, 1))
  have c6 := h₂ (.inl 3) (.inr (3, 0)) (.inr (3, 2))
  have c7 := h₂ (.inl 3) (.inr (3, 1)) (.inr (3, 2))
  have c8 := h₂ (.inl 1) (.inr (1, 0)) (.inr (1, 2))
  have c9 := h₂ (.inl 1) (.inr (1, 0)) (.inr (1, 3))
  simp only [outer, bd]
  simp only [hexagon] at *
  linear_combination (-1) * (a1 - a2 + a3 - a4) + (c1 + c5 - c6 + c7 - c8 + c9)

end QOU.HyperbolicVolume.TruncatedChain
