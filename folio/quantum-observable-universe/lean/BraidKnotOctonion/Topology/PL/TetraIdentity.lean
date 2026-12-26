/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.SignedIntersection

set_option autoImplicit false

/-!
# The tetrahedron identity for signed intersections

For a segment `pq` and a tetrahedron `v₀v₁v₂v₃` in general position, the signed intersection
of `pq` with the oriented boundary of the tetrahedron is the difference of the indicators
of `p` and `q` lying inside it:

    o · ι(pq, ∂[v₀v₁v₂v₃]) = [p inside] − [q inside],

where `o` is the orientation sign of the tetrahedron. A point `x` is inside when replacing any
one vertex `vᵢ` by `x` keeps the orientation.

This is the step behind two invariances of the PL linking number: a Δ-move of the curve
carrying the edges, and a change of the cone point.

## Proof

As for `iotaBoundary_symm`: everything is a function of the fifteen orientations of the six
points. The orientations satisfy the three-term Grassmann–Plücker relations (`plucker`) and,
for each five of the points, the five-term relation `five_point` (the expansion of a `5 × 5`
determinant with a repeated column of ones). The second says no five of the points are in
"cyclic" position, which the Grassmann–Plücker relations alone do not exclude, and without
which the identity fails. The identity holds for every sign pattern obeying both families
(`tetra_sign_identity`, by `decide`).
-/

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- **Five-point relation.** The alternating sum of the orientations of five points of `𝕜³`,
each omitting one point, vanishes. -/
theorem five_point (x0 x1 x2 x3 x4 : Fin 3 → 𝕜) :
    det4 x1 x2 x3 x4 - det4 x0 x2 x3 x4 + det4 x0 x1 x3 x4 - det4 x0 x1 x2 x4 +
      det4 x0 x1 x2 x3 = 0 := by
  simp only [det4]; ring

/-- Five nonzero scalars with alternating sum zero are not all of one alternating sign. -/
lemma alt5_core {d0 d1 d2 d3 d4 : 𝕜} (h : d0 - d1 + d2 - d3 + d4 = 0) (h0 : d0 ≠ 0)
    (h1 : d1 ≠ 0) (h2 : d2 ≠ 0) (h3 : d3 ≠ 0) (h4 : d4 ≠ 0) :
    ¬ (posB d0 = !posB d1 ∧ (!posB d1) = posB d2 ∧ posB d2 = !posB d3 ∧ (!posB d3) = posB d4) := by
  unfold posB
  rintro ⟨e1, e2, e3, e4⟩
  rcases lt_or_gt_of_ne h0 with h0 | h0
  · have a1 : 0 < d1 := by
      by_contra hc; simp [not_lt.mpr h0.le, hc] at e1
    have a2 : ¬ 0 < d2 := by simpa [a1] using e2.symm
    have a3 : 0 < d3 := by
      by_contra hc; simp [a2, hc] at e3
    have a4 : ¬ 0 < d4 := by simpa [a3] using e4.symm
    have := lt_of_le_of_ne (not_lt.mp a2) h2
    have := lt_of_le_of_ne (not_lt.mp a4) h4
    linarith
  · have a1 : ¬ 0 < d1 := by
      intro hc; simp [h0, hc] at e1
    have a2 : 0 < d2 := by simpa [a1] using e2.symm
    have a3 : ¬ 0 < d3 := by
      intro hc; simp [a2, hc] at e3
    have a4 : 0 < d4 := by simpa [a3] using e4.symm
    have := lt_of_le_of_ne (not_lt.mp a1) h1
    have := lt_of_le_of_ne (not_lt.mp a3) h3
    linarith

/-- The five-point relation as a sign constraint. -/
lemma acyc_real (x0 x1 x2 x3 x4 : Fin 3 → 𝕜) (h0 : det4 x1 x2 x3 x4 ≠ 0)
    (h1 : det4 x0 x2 x3 x4 ≠ 0) (h2 : det4 x0 x1 x3 x4 ≠ 0) (h3 : det4 x0 x1 x2 x4 ≠ 0)
    (h4 : det4 x0 x1 x2 x3 ≠ 0) :
    ¬ (posB (det4 x1 x2 x3 x4) = !posB (det4 x0 x2 x3 x4) ∧
        (!posB (det4 x0 x2 x3 x4)) = posB (det4 x0 x1 x3 x4) ∧
        posB (det4 x0 x1 x3 x4) = !posB (det4 x0 x1 x2 x4) ∧
        (!posB (det4 x0 x1 x2 x4)) = posB (det4 x0 x1 x2 x3)) :=
  alt5_core (five_point x0 x1 x2 x3 x4) h0 h1 h2 h3 h4

/-- Whether `x` lies inside the tetrahedron `v₀v₁v₂v₃`: replacing any vertex by `x` keeps
the orientation. -/
noncomputable def inside (x v0 v1 v2 v3 : Fin 3 → 𝕜) : ℤ :=
  if posB (det4 x v1 v2 v3) = posB (det4 v0 v1 v2 v3) ∧
      posB (det4 v0 x v2 v3) = posB (det4 v0 v1 v2 v3) ∧
      posB (det4 v0 v1 x v3) = posB (det4 v0 v1 v2 v3) ∧
      posB (det4 v0 v1 v2 x) = posB (det4 v0 v1 v2 v3) then 1 else 0

private instance boolForall' (p : Bool → Prop) [DecidablePred p] : Decidable (∀ b, p b) :=
  decidable_of_iff (p false ∧ p true) ⟨fun h b => by cases b <;> simp_all, fun h => ⟨h _, h _⟩⟩

set_option maxRecDepth 100000 in
set_option synthInstance.maxHeartbeats 0 in
set_option synthInstance.maxSize 100000 in
set_option maxHeartbeats 0 in
/-- **The tetrahedron identity on sign patterns**, for every assignment of signs to the fifteen
orientations of six points that obeys the Grassmann–Plücker and five-point relations. -/
theorem tetra_sign_identity : ∀ x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 : Bool,
    ¬ ((x0 == x5) = (!(x1 == x4)) ∧ (!(x1 == x4)) = (x2 == x3)) →
    ¬ (((!x0) == x8) = (!((!x1) == x7)) ∧ (!((!x1) == x7)) = ((!x2) == x6)) →
    ¬ ((x0 == x9) = (!((!x3) == (!x7))) ∧ (!((!x3) == (!x7))) = ((!x4) == (!x6))) →
    ¬ ((x1 == (!x9)) = (!(x3 == (!x8))) ∧ (!(x3 == (!x8))) = ((!x5) == x6)) →
    ¬ ((x2 == x9) = (!(x4 == x8)) ∧ (!(x4 == x8)) = (x5 == x7)) →
    ¬ ((x0 == x12) = (!(x1 == x11)) ∧ (!(x1 == x11)) = (x2 == x10)) →
    ¬ (((!x0) == x13) = (!(x3 == (!x11))) ∧ (!(x3 == (!x11))) = (x4 == (!x10))) →
    ¬ (((!x1) == (!x13)) = (!((!x3) == (!x12))) ∧ (!((!x3) == (!x12))) = (x5 == x10)) →
    ¬ (((!x2) == x13) = (!((!x4) == x12)) ∧ (!((!x4) == x12)) = ((!x5) == x11)) →
    ¬ ((x0 == x14) = (!(x6 == x11)) ∧ (!(x6 == x11)) = (x7 == x10)) →
    ¬ ((x1 == (!x14)) = (!((!x6) == x12)) ∧ (!((!x6) == x12)) = (x8 == (!x10))) →
    ¬ ((x2 == x14) = (!((!x7) == (!x12))) ∧ (!((!x7) == (!x12))) = ((!x8) == (!x11))) →
    ¬ ((x3 == x14) = (!(x6 == x13)) ∧ (!(x6 == x13)) = (x9 == x10)) →
    ¬ ((x4 == (!x14)) = (!(x7 == (!x13))) ∧ (!(x7 == (!x13))) = ((!x9) == x11)) →
    ¬ ((x5 == x14) = (!(x8 == x13)) ∧ (!(x8 == x13)) = (x9 == x12)) →
    ¬ (x10 = (!x6) ∧ (!x6) = x3 ∧ x3 = (!x1) ∧ (!x1) = x0) →
    ¬ (x11 = (!x7) ∧ (!x7) = x4 ∧ x4 = (!x2) ∧ (!x2) = x0) →
    ¬ (x12 = (!x8) ∧ (!x8) = x5 ∧ x5 = (!x2) ∧ (!x2) = x1) →
    ¬ (x13 = (!x9) ∧ (!x9) = x5 ∧ x5 = (!x4) ∧ (!x4) = x3) →
    ¬ (x14 = (!x9) ∧ (!x9) = x8 ∧ x8 = (!x7) ∧ (!x7) = x6) →
    ¬ (x14 = (!x13) ∧ (!x13) = x12 ∧ x12 = (!x11) ∧ (!x11) = x10) →
    sI x14 * ((if (!x9) ≠ (!x13) ∧ x3 = x5 ∧ x5 = (!x4) then sI (!x13) else 0) -
      (if (!x8) ≠ (!x12) ∧ x1 = x5 ∧ x5 = (!x2) then sI (!x12) else 0) +
      (if (!x7) ≠ (!x11) ∧ x0 = x4 ∧ x4 = (!x2) then sI (!x11) else 0) -
      (if (!x6) ≠ (!x10) ∧ x0 = x3 ∧ x3 = (!x1) then sI (!x10) else 0)) =
    (if x9 = x14 ∧ (!x8) = x14 ∧ x7 = x14 ∧ (!x6) = x14 then (1 : ℤ) else 0) - (if x13 = x14 ∧ (!x12) = x14 ∧ x11 = x14 ∧ (!x10) = x14 then (1 : ℤ) else 0) := by
  decide

set_option maxHeartbeats 0 in
/-- **The tetrahedron identity.** For a segment `pq` and a tetrahedron `v₀v₁v₂v₃` with the six
points in general position, `o · ι(pq, ∂[v₀v₁v₂v₃]) = [p inside] − [q inside]`. -/
theorem tetra_identity {p q v0 v1 v2 v3 : Fin 3 → 𝕜} (h : GenPos6 p q v0 v1 v2 v3) :
    sI (posB (det4 v0 v1 v2 v3)) * (iota p q v1 v2 v3 - iota p q v0 v2 v3 + iota p q v0 v1 v3 -
      iota p q v0 v1 v2) = inside p v0 v1 v2 v3 - inside q v0 v1 v2 v3 := by
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ := h
  have g0 := gp_real p q v0 v1 v2 v3
    h0
    h5
    h1
    h4
    h2
    h3
  have g1 := gp_real p v0 q v1 v2 v3
    (by rw [det4_p0213 p q v0 v1]; simpa using h0)
    h8
    (by rw [det4_p0213 p q v0 v2]; simpa using h1)
    h7
    (by rw [det4_p0213 p q v0 v3]; simpa using h2)
    h6
  have g2 := gp_real p v1 q v0 v2 v3
    (by rw [det4_p0312 p q v0 v1]; simpa using h0)
    h9
    (by rw [det4_p0213 p q v1 v2]; simpa using h3)
    (by rw [det4_p0213 p v0 v1 v3]; simpa using h7)
    (by rw [det4_p0213 p q v1 v3]; simpa using h4)
    (by rw [det4_p0213 p v0 v1 v2]; simpa using h6)
  have g3 := gp_real p v2 q v0 v1 v3
    (by rw [det4_p0312 p q v0 v2]; simpa using h1)
    (by rw [det4_p0213 p v1 v2 v3]; simpa using h9)
    (by rw [det4_p0312 p q v1 v2]; simpa using h3)
    (by rw [det4_p0213 p v0 v2 v3]; simpa using h8)
    (by rw [det4_p0213 p q v2 v3]; simpa using h5)
    (by rw [det4_p0312 p v0 v1 v2]; simpa using h6)
  have g4 := gp_real p v3 q v0 v1 v2
    (by rw [det4_p0312 p q v0 v3]; simpa using h2)
    (by rw [det4_p0312 p v1 v2 v3]; simpa using h9)
    (by rw [det4_p0312 p q v1 v3]; simpa using h4)
    (by rw [det4_p0312 p v0 v2 v3]; simpa using h8)
    (by rw [det4_p0312 p q v2 v3]; simpa using h5)
    (by rw [det4_p0312 p v0 v1 v3]; simpa using h7)
  have g5 := gp_real q v0 p v1 v2 v3
    (by rw [det4_p1203 p q v0 v1]; simpa using h0)
    h12
    (by rw [det4_p1203 p q v0 v2]; simpa using h1)
    h11
    (by rw [det4_p1203 p q v0 v3]; simpa using h2)
    h10
  have g6 := gp_real q v1 p v0 v2 v3
    (by rw [det4_p1302 p q v0 v1]; simpa using h0)
    h13
    (by rw [det4_p1203 p q v1 v2]; simpa using h3)
    (by rw [det4_p0213 q v0 v1 v3]; simpa using h11)
    (by rw [det4_p1203 p q v1 v3]; simpa using h4)
    (by rw [det4_p0213 q v0 v1 v2]; simpa using h10)
  have g7 := gp_real q v2 p v0 v1 v3
    (by rw [det4_p1302 p q v0 v2]; simpa using h1)
    (by rw [det4_p0213 q v1 v2 v3]; simpa using h13)
    (by rw [det4_p1302 p q v1 v2]; simpa using h3)
    (by rw [det4_p0213 q v0 v2 v3]; simpa using h12)
    (by rw [det4_p1203 p q v2 v3]; simpa using h5)
    (by rw [det4_p0312 q v0 v1 v2]; simpa using h10)
  have g8 := gp_real q v3 p v0 v1 v2
    (by rw [det4_p1302 p q v0 v3]; simpa using h2)
    (by rw [det4_p0312 q v1 v2 v3]; simpa using h13)
    (by rw [det4_p1302 p q v1 v3]; simpa using h4)
    (by rw [det4_p0312 q v0 v2 v3]; simpa using h12)
    (by rw [det4_p1302 p q v2 v3]; simpa using h5)
    (by rw [det4_p0312 q v0 v1 v3]; simpa using h11)
  have g9 := gp_real v0 v1 p q v2 v3
    (by rw [det4_p2301 p q v0 v1]; simpa using h0)
    h14
    (by rw [det4_p1203 p v0 v1 v2]; simpa using h6)
    (by rw [det4_p1203 q v0 v1 v3]; simpa using h11)
    (by rw [det4_p1203 p v0 v1 v3]; simpa using h7)
    (by rw [det4_p1203 q v0 v1 v2]; simpa using h10)
  have g10 := gp_real v0 v2 p q v1 v3
    (by rw [det4_p2301 p q v0 v2]; simpa using h1)
    (by rw [det4_p0213 v0 v1 v2 v3]; simpa using h14)
    (by rw [det4_p1302 p v0 v1 v2]; simpa using h6)
    (by rw [det4_p1203 q v0 v2 v3]; simpa using h12)
    (by rw [det4_p1203 p v0 v2 v3]; simpa using h8)
    (by rw [det4_p1302 q v0 v1 v2]; simpa using h10)
  have g11 := gp_real v0 v3 p q v1 v2
    (by rw [det4_p2301 p q v0 v3]; simpa using h2)
    (by rw [det4_p0312 v0 v1 v2 v3]; simpa using h14)
    (by rw [det4_p1302 p v0 v1 v3]; simpa using h7)
    (by rw [det4_p1302 q v0 v2 v3]; simpa using h12)
    (by rw [det4_p1302 p v0 v2 v3]; simpa using h8)
    (by rw [det4_p1302 q v0 v1 v3]; simpa using h11)
  have g12 := gp_real v1 v2 p q v0 v3
    (by rw [det4_p2301 p q v1 v2]; simpa using h3)
    (by rw [det4_p1203 v0 v1 v2 v3]; simpa using h14)
    (by rw [det4_p2301 p v0 v1 v2]; simpa using h6)
    (by rw [det4_p1203 q v1 v2 v3]; simpa using h13)
    (by rw [det4_p1203 p v1 v2 v3]; simpa using h9)
    (by rw [det4_p2301 q v0 v1 v2]; simpa using h10)
  have g13 := gp_real v1 v3 p q v0 v2
    (by rw [det4_p2301 p q v1 v3]; simpa using h4)
    (by rw [det4_p1302 v0 v1 v2 v3]; simpa using h14)
    (by rw [det4_p2301 p v0 v1 v3]; simpa using h7)
    (by rw [det4_p1302 q v1 v2 v3]; simpa using h13)
    (by rw [det4_p1302 p v1 v2 v3]; simpa using h9)
    (by rw [det4_p2301 q v0 v1 v3]; simpa using h11)
  have g14 := gp_real v2 v3 p q v0 v1
    (by rw [det4_p2301 p q v2 v3]; simpa using h5)
    (by rw [det4_p2301 v0 v1 v2 v3]; simpa using h14)
    (by rw [det4_p2301 p v0 v2 v3]; simpa using h8)
    (by rw [det4_p2301 q v1 v2 v3]; simpa using h13)
    (by rw [det4_p2301 p v1 v2 v3]; simpa using h9)
    (by rw [det4_p2301 q v0 v2 v3]; simpa using h12)
  have c0 := acyc_real p q v0 v1 v2 h10 h6 h3 h1 h0
  have c1 := acyc_real p q v0 v1 v3 h11 h7 h4 h2 h0
  have c2 := acyc_real p q v0 v2 v3 h12 h8 h5 h2 h1
  have c3 := acyc_real p q v1 v2 v3 h13 h9 h5 h4 h3
  have c4 := acyc_real p v0 v1 v2 v3 h14 h9 h8 h7 h6
  have c5 := acyc_real q v0 v1 v2 v3 h14 h13 h12 h11 h10
  have e0142 : posB (det4 p q v2 v0) = !posB (det4 p q v0 v2) := by
    rw [det4_p0132 p q v0 v2]; exact posB_neg h1
  have e0152 : posB (det4 p q v3 v0) = !posB (det4 p q v0 v3) := by
    rw [det4_p0132 p q v0 v3]; exact posB_neg h2
  have e0153 : posB (det4 p q v3 v1) = !posB (det4 p q v1 v3) := by
    rw [det4_p0132 p q v1 v3]; exact posB_neg h4
  have e0213 : posB (det4 p v0 q v1) = !posB (det4 p q v0 v1) := by
    rw [det4_p0213 p q v0 v1]; exact posB_neg h0
  have e0214 : posB (det4 p v0 q v2) = !posB (det4 p q v0 v2) := by
    rw [det4_p0213 p q v0 v2]; exact posB_neg h1
  have e0215 : posB (det4 p v0 q v3) = !posB (det4 p q v0 v3) := by
    rw [det4_p0213 p q v0 v3]; exact posB_neg h2
  have e0312 : posB (det4 p v1 q v0) = posB (det4 p q v0 v1) := by
    rw [det4_p0312 p q v0 v1]
  have e0314 : posB (det4 p v1 q v2) = !posB (det4 p q v1 v2) := by
    rw [det4_p0213 p q v1 v2]; exact posB_neg h3
  have e0315 : posB (det4 p v1 q v3) = !posB (det4 p q v1 v3) := by
    rw [det4_p0213 p q v1 v3]; exact posB_neg h4
  have e0324 : posB (det4 p v1 v0 v2) = !posB (det4 p v0 v1 v2) := by
    rw [det4_p0213 p v0 v1 v2]; exact posB_neg h6
  have e0325 : posB (det4 p v1 v0 v3) = !posB (det4 p v0 v1 v3) := by
    rw [det4_p0213 p v0 v1 v3]; exact posB_neg h7
  have e0412 : posB (det4 p v2 q v0) = posB (det4 p q v0 v2) := by
    rw [det4_p0312 p q v0 v2]
  have e0413 : posB (det4 p v2 q v1) = posB (det4 p q v1 v2) := by
    rw [det4_p0312 p q v1 v2]
  have e0415 : posB (det4 p v2 q v3) = !posB (det4 p q v2 v3) := by
    rw [det4_p0213 p q v2 v3]; exact posB_neg h5
  have e0423 : posB (det4 p v2 v0 v1) = posB (det4 p v0 v1 v2) := by
    rw [det4_p0312 p v0 v1 v2]
  have e0425 : posB (det4 p v2 v0 v3) = !posB (det4 p v0 v2 v3) := by
    rw [det4_p0213 p v0 v2 v3]; exact posB_neg h8
  have e0435 : posB (det4 p v2 v1 v3) = !posB (det4 p v1 v2 v3) := by
    rw [det4_p0213 p v1 v2 v3]; exact posB_neg h9
  have e0512 : posB (det4 p v3 q v0) = posB (det4 p q v0 v3) := by
    rw [det4_p0312 p q v0 v3]
  have e0513 : posB (det4 p v3 q v1) = posB (det4 p q v1 v3) := by
    rw [det4_p0312 p q v1 v3]
  have e0514 : posB (det4 p v3 q v2) = posB (det4 p q v2 v3) := by
    rw [det4_p0312 p q v2 v3]
  have e0523 : posB (det4 p v3 v0 v1) = posB (det4 p v0 v1 v3) := by
    rw [det4_p0312 p v0 v1 v3]
  have e0524 : posB (det4 p v3 v0 v2) = posB (det4 p v0 v2 v3) := by
    rw [det4_p0312 p v0 v2 v3]
  have e0534 : posB (det4 p v3 v1 v2) = posB (det4 p v1 v2 v3) := by
    rw [det4_p0312 p v1 v2 v3]
  have e1203 : posB (det4 q v0 p v1) = posB (det4 p q v0 v1) := by
    rw [det4_p1203 p q v0 v1]
  have e1204 : posB (det4 q v0 p v2) = posB (det4 p q v0 v2) := by
    rw [det4_p1203 p q v0 v2]
  have e1205 : posB (det4 q v0 p v3) = posB (det4 p q v0 v3) := by
    rw [det4_p1203 p q v0 v3]
  have e1302 : posB (det4 q v1 p v0) = !posB (det4 p q v0 v1) := by
    rw [det4_p1302 p q v0 v1]; exact posB_neg h0
  have e1304 : posB (det4 q v1 p v2) = posB (det4 p q v1 v2) := by
    rw [det4_p1203 p q v1 v2]
  have e1305 : posB (det4 q v1 p v3) = posB (det4 p q v1 v3) := by
    rw [det4_p1203 p q v1 v3]
  have e1324 : posB (det4 q v1 v0 v2) = !posB (det4 q v0 v1 v2) := by
    rw [det4_p0213 q v0 v1 v2]; exact posB_neg h10
  have e1325 : posB (det4 q v1 v0 v3) = !posB (det4 q v0 v1 v3) := by
    rw [det4_p0213 q v0 v1 v3]; exact posB_neg h11
  have e1402 : posB (det4 q v2 p v0) = !posB (det4 p q v0 v2) := by
    rw [det4_p1302 p q v0 v2]; exact posB_neg h1
  have e1403 : posB (det4 q v2 p v1) = !posB (det4 p q v1 v2) := by
    rw [det4_p1302 p q v1 v2]; exact posB_neg h3
  have e1405 : posB (det4 q v2 p v3) = posB (det4 p q v2 v3) := by
    rw [det4_p1203 p q v2 v3]
  have e1423 : posB (det4 q v2 v0 v1) = posB (det4 q v0 v1 v2) := by
    rw [det4_p0312 q v0 v1 v2]
  have e1425 : posB (det4 q v2 v0 v3) = !posB (det4 q v0 v2 v3) := by
    rw [det4_p0213 q v0 v2 v3]; exact posB_neg h12
  have e1435 : posB (det4 q v2 v1 v3) = !posB (det4 q v1 v2 v3) := by
    rw [det4_p0213 q v1 v2 v3]; exact posB_neg h13
  have e1502 : posB (det4 q v3 p v0) = !posB (det4 p q v0 v3) := by
    rw [det4_p1302 p q v0 v3]; exact posB_neg h2
  have e1503 : posB (det4 q v3 p v1) = !posB (det4 p q v1 v3) := by
    rw [det4_p1302 p q v1 v3]; exact posB_neg h4
  have e1504 : posB (det4 q v3 p v2) = !posB (det4 p q v2 v3) := by
    rw [det4_p1302 p q v2 v3]; exact posB_neg h5
  have e1523 : posB (det4 q v3 v0 v1) = posB (det4 q v0 v1 v3) := by
    rw [det4_p0312 q v0 v1 v3]
  have e1524 : posB (det4 q v3 v0 v2) = posB (det4 q v0 v2 v3) := by
    rw [det4_p0312 q v0 v2 v3]
  have e1534 : posB (det4 q v3 v1 v2) = posB (det4 q v1 v2 v3) := by
    rw [det4_p0312 q v1 v2 v3]
  have e2045 : posB (det4 v0 p v2 v3) = !posB (det4 p v0 v2 v3) := by
    rw [det4_p1023 p v0 v2 v3]; exact posB_neg h8
  have e2145 : posB (det4 v0 q v2 v3) = !posB (det4 q v0 v2 v3) := by
    rw [det4_p1023 q v0 v2 v3]; exact posB_neg h12
  have e2301 : posB (det4 v0 v1 p q) = posB (det4 p q v0 v1) := by
    rw [det4_p2301 p q v0 v1]
  have e2304 : posB (det4 v0 v1 p v2) = posB (det4 p v0 v1 v2) := by
    rw [det4_p1203 p v0 v1 v2]
  have e2305 : posB (det4 v0 v1 p v3) = posB (det4 p v0 v1 v3) := by
    rw [det4_p1203 p v0 v1 v3]
  have e2314 : posB (det4 v0 v1 q v2) = posB (det4 q v0 v1 v2) := by
    rw [det4_p1203 q v0 v1 v2]
  have e2315 : posB (det4 v0 v1 q v3) = posB (det4 q v0 v1 v3) := by
    rw [det4_p1203 q v0 v1 v3]
  have e2340 : posB (det4 v0 v1 v2 p) = !posB (det4 p v0 v1 v2) := by
    rw [det4_p1230 p v0 v1 v2]; exact posB_neg h6
  have e2341 : posB (det4 v0 v1 v2 q) = !posB (det4 q v0 v1 v2) := by
    rw [det4_p1230 q v0 v1 v2]; exact posB_neg h10
  have e2350 : posB (det4 v0 v1 v3 p) = !posB (det4 p v0 v1 v3) := by
    rw [det4_p1230 p v0 v1 v3]; exact posB_neg h7
  have e2351 : posB (det4 v0 v1 v3 q) = !posB (det4 q v0 v1 v3) := by
    rw [det4_p1230 q v0 v1 v3]; exact posB_neg h11
  have e2401 : posB (det4 v0 v2 p q) = posB (det4 p q v0 v2) := by
    rw [det4_p2301 p q v0 v2]
  have e2403 : posB (det4 v0 v2 p v1) = !posB (det4 p v0 v1 v2) := by
    rw [det4_p1302 p v0 v1 v2]; exact posB_neg h6
  have e2405 : posB (det4 v0 v2 p v3) = posB (det4 p v0 v2 v3) := by
    rw [det4_p1203 p v0 v2 v3]
  have e2413 : posB (det4 v0 v2 q v1) = !posB (det4 q v0 v1 v2) := by
    rw [det4_p1302 q v0 v1 v2]; exact posB_neg h10
  have e2415 : posB (det4 v0 v2 q v3) = posB (det4 q v0 v2 v3) := by
    rw [det4_p1203 q v0 v2 v3]
  have e2435 : posB (det4 v0 v2 v1 v3) = !posB (det4 v0 v1 v2 v3) := by
    rw [det4_p0213 v0 v1 v2 v3]; exact posB_neg h14
  have e2450 : posB (det4 v0 v2 v3 p) = !posB (det4 p v0 v2 v3) := by
    rw [det4_p1230 p v0 v2 v3]; exact posB_neg h8
  have e2451 : posB (det4 v0 v2 v3 q) = !posB (det4 q v0 v2 v3) := by
    rw [det4_p1230 q v0 v2 v3]; exact posB_neg h12
  have e2501 : posB (det4 v0 v3 p q) = posB (det4 p q v0 v3) := by
    rw [det4_p2301 p q v0 v3]
  have e2503 : posB (det4 v0 v3 p v1) = !posB (det4 p v0 v1 v3) := by
    rw [det4_p1302 p v0 v1 v3]; exact posB_neg h7
  have e2504 : posB (det4 v0 v3 p v2) = !posB (det4 p v0 v2 v3) := by
    rw [det4_p1302 p v0 v2 v3]; exact posB_neg h8
  have e2513 : posB (det4 v0 v3 q v1) = !posB (det4 q v0 v1 v3) := by
    rw [det4_p1302 q v0 v1 v3]; exact posB_neg h11
  have e2514 : posB (det4 v0 v3 q v2) = !posB (det4 q v0 v2 v3) := by
    rw [det4_p1302 q v0 v2 v3]; exact posB_neg h12
  have e2534 : posB (det4 v0 v3 v1 v2) = posB (det4 v0 v1 v2 v3) := by
    rw [det4_p0312 v0 v1 v2 v3]
  have e3401 : posB (det4 v1 v2 p q) = posB (det4 p q v1 v2) := by
    rw [det4_p2301 p q v1 v2]
  have e3402 : posB (det4 v1 v2 p v0) = posB (det4 p v0 v1 v2) := by
    rw [det4_p2301 p v0 v1 v2]
  have e3405 : posB (det4 v1 v2 p v3) = posB (det4 p v1 v2 v3) := by
    rw [det4_p1203 p v1 v2 v3]
  have e3412 : posB (det4 v1 v2 q v0) = posB (det4 q v0 v1 v2) := by
    rw [det4_p2301 q v0 v1 v2]
  have e3415 : posB (det4 v1 v2 q v3) = posB (det4 q v1 v2 v3) := by
    rw [det4_p1203 q v1 v2 v3]
  have e3425 : posB (det4 v1 v2 v0 v3) = posB (det4 v0 v1 v2 v3) := by
    rw [det4_p1203 v0 v1 v2 v3]
  have e3450 : posB (det4 v1 v2 v3 p) = !posB (det4 p v1 v2 v3) := by
    rw [det4_p1230 p v1 v2 v3]; exact posB_neg h9
  have e3451 : posB (det4 v1 v2 v3 q) = !posB (det4 q v1 v2 v3) := by
    rw [det4_p1230 q v1 v2 v3]; exact posB_neg h13
  have e3501 : posB (det4 v1 v3 p q) = posB (det4 p q v1 v3) := by
    rw [det4_p2301 p q v1 v3]
  have e3502 : posB (det4 v1 v3 p v0) = posB (det4 p v0 v1 v3) := by
    rw [det4_p2301 p v0 v1 v3]
  have e3504 : posB (det4 v1 v3 p v2) = !posB (det4 p v1 v2 v3) := by
    rw [det4_p1302 p v1 v2 v3]; exact posB_neg h9
  have e3512 : posB (det4 v1 v3 q v0) = posB (det4 q v0 v1 v3) := by
    rw [det4_p2301 q v0 v1 v3]
  have e3514 : posB (det4 v1 v3 q v2) = !posB (det4 q v1 v2 v3) := by
    rw [det4_p1302 q v1 v2 v3]; exact posB_neg h13
  have e3524 : posB (det4 v1 v3 v0 v2) = !posB (det4 v0 v1 v2 v3) := by
    rw [det4_p1302 v0 v1 v2 v3]; exact posB_neg h14
  have e4501 : posB (det4 v2 v3 p q) = posB (det4 p q v2 v3) := by
    rw [det4_p2301 p q v2 v3]
  have e4502 : posB (det4 v2 v3 p v0) = posB (det4 p v0 v2 v3) := by
    rw [det4_p2301 p v0 v2 v3]
  have e4503 : posB (det4 v2 v3 p v1) = posB (det4 p v1 v2 v3) := by
    rw [det4_p2301 p v1 v2 v3]
  have e4512 : posB (det4 v2 v3 q v0) = posB (det4 q v0 v2 v3) := by
    rw [det4_p2301 q v0 v2 v3]
  have e4513 : posB (det4 v2 v3 q v1) = posB (det4 q v1 v2 v3) := by
    rw [det4_p2301 q v1 v2 v3]
  have e4523 : posB (det4 v2 v3 v0 v1) = posB (det4 v0 v1 v2 v3) := by
    rw [det4_p2301 v0 v1 v2 v3]
  simp only [iota, inside]
  simp only [e0142, e0152, e0153, e0213, e0214, e0215, e0312, e0314, e0315, e0324, e0325, e0412, e0413, e0415, e0423, e0425, e0435, e0512, e0513, e0514, e0523, e0524, e0534, e1203, e1204, e1205, e1302, e1304, e1305, e1324, e1325, e1402, e1403, e1405, e1423, e1425, e1435, e1502, e1503, e1504, e1523, e1524, e1534, e2045, e2145, e2301, e2304, e2305, e2314, e2315, e2340, e2341, e2350, e2351, e2401, e2403, e2405, e2413, e2415, e2435, e2450, e2451, e2501, e2503, e2504, e2513, e2514, e2534, e3401, e3402, e3405, e3412, e3415, e3425, e3450, e3451, e3501, e3502, e3504, e3512, e3514, e3524, e4501, e4502, e4503, e4512, e4513, e4523] at g0 g1 g2 g3 g4 g5 g6 g7 g8 g9 g10 g11 g12 g13 g14 ⊢
  exact tetra_sign_identity _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ g0 g1 g2 g3 g4 g5 g6 g7 g8 g9 g10 g11 g12 g13 g14 c0 c1 c2 c3 c4 c5

end QOU.MathlibExt.PL
