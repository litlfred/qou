import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs

/-!
# Truncated hyperbolic tetrahedra

In the upper half-space, a vector `P = (a, b, c)` with `a, c` real and `b` complex gives the set of
points `(z, t)` with `a(|z|² + t²) + 2 Re(b̄ z) + c ≤ 0`. If
`form P P = |b|² - ac = 1` this is a half-space with outward unit normal `P`. Two half-spaces meet
at the internal dihedral angle `α` when `form P P' = - cos α`. Their boundary planes are disjoint,
or touch at infinity, and each half-space contains the boundary of the other when
`form P P' ≤ -1`.

A truncated tetrahedron is cut out by four half-spaces `P i` (the faces) and four half-spaces
`K i` (the truncation faces), where `K i` is orthogonal to the three faces that meet at the vertex
`i` and lies between that vertex and the opposite face `P i`. As limit cases two faces may touch at
infinity, with angle `0`.

The six edges are numbered so that `i` and `i + 3` are opposite and the vertices are the triples
`(0,1,2)`, `(0,4,5)`, `(3,1,5)`, `(3,4,2)`. The face `P i` lies opposite the `i`-th of them.

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Definition 2.1.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open QOU.FluidDynamics

/-- A vector that describes a half-space. -/
structure Vec where
  /-- The coefficient of `|z|² + t²`. -/
  a : ℝ
  /-- Half the coefficients of `Re z` and `Im z`, as a complex number. -/
  b : ℂ
  /-- The constant term. -/
  c : ℝ

/-- The bilinear form, of signature `(3, 1)`. -/
noncomputable def form (P Q : Vec) : ℝ :=
  P.b.re * Q.b.re + P.b.im * Q.b.im - (P.a * Q.c + P.c * Q.a) / 2

/-- The half-space of `P`. -/
def halfSpace (P : Vec) : Set H3 :=
  {p | P.a * (p.z.re ^ 2 + p.z.im ^ 2 + p.t ^ 2) +
    2 * (P.b.re * p.z.re + P.b.im * p.z.im) + P.c ≤ 0}

/-- The two faces that meet in an edge. -/
def edgeFaces : Fin 6 → Fin 4 × Fin 4 := ![(2, 3), (1, 3), (1, 2), (0, 1), (0, 2), (0, 3)]

/-- `S` is **a truncated tetrahedron** with internal dihedral angles `α`. -/
def IsTruncated (α : Fin 6 → ℝ) (S : Set H3) : Prop :=
  ∃ P K : Fin 4 → Vec,
    (∀ i, form (P i) (P i) = 1 ∧ form (K i) (K i) = 1 ∧ form (K i) (P i) < 0) ∧
    (∀ e, form (P (edgeFaces e).1) (P (edgeFaces e).2) = -Real.cos (α e)) ∧
    (∀ i j, i ≠ j → form (K i) (P j) = 0 ∧ form (K i) (K j) ≤ -1) ∧
    S = (⋂ i, halfSpace (P i)) ∩ ⋂ i, halfSpace (K i) ∧ S.Nonempty

end QOU.HyperbolicVolume.TruncatedTetrahedron
