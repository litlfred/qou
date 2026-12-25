/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Real.Sqrt
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Dihedral angles in hyperbolic space: the vertex figure of a regular polyhedron

A point of hyperbolic space is a vector `P` with `B P P = -1` in a space with a symmetric bilinear
form `B` of signature `(d, 1)`, and the distance `ℓ` of two points satisfies `-B P Q = cosh ℓ`. All
of the geometry below is algebra in the numbers `B P Q`, so the lengths and angles appear only
through their cosines, and most of it holds over a commutative ring.

* `tang B P X` : the component of `X` orthogonal to `P`, the direction from `P` towards `X`.
* `edgeNormal B P Q X` : `(B P Q)² - 1` times the component of `X` orthogonal to `P` and `Q`. It
  points from the line `PQ` into the half-plane through `X`.
* `SameNorm B u v N t` : `u` and `v` have norm `N`, and `B u v = t N`. For `N > 0` this says that the
  cosine of their angle is `t`.

Results. `C` is `cosh ℓ` for the edge length `ℓ`.

* `edgeNormal_apply` : the products of edge normals.
* `face_triangle` : the face angle of an equilateral triangle has cosine `C / (C + 1)`.
* `dihedral_star` : if the neighbours of a vertex form a regular polygon with step `(c₁, s₁)`,
  `c₁ = cos (2π/n)`, and the face angle has cosine `c`, the dihedral angle has cosine
  `1 - 2 (1 + c₁) / (1 + c) = 1 - 4 cos²(π/n) / (1 + c)`.
* `opposite_vertices` : in rank `4` over a domain, the opposite vertices of an octahedron with
  twelve edges `C` have `-B = 2C - 1`.
* `IsTetrahedron.dihedral`, `IsOctahedron.dihedral` : `C / (2C + 1)` and `-1 / (2C + 1)`.
* `exists_isTetrahedron`, `exists_isOctahedron` : both cells exist.

The angles themselves are in `QOU.Transcendental.MathlibExt.HyperbolicAngle`.

Ref: [ratcliffe] §3.5 (hyperbolic law of cosines), §2.2 (spherical triangles).
-/

set_option autoImplicit false

open Module

namespace MathlibExt.HyperbolicDihedral

section Ring

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (B : LinearMap.BilinForm R M)

/-- The component of `X` orthogonal to the point `P` (`B P P = -1`). -/
def tang (P X : M) : M := X + B P X • P

/-- `(B P Q)² - 1` times the component of `X` orthogonal to the points `P` and `Q`. -/
def edgeNormal (P Q X : M) : M :=
  (B P Q ^ 2 - 1) • X - (B P X + B P Q * B Q X) • P - (B Q X + B P Q * B P X) • Q

/-- `u` and `v` have norm `N`, and `B u v = t N`: the cosine of their angle is `t`. -/
structure SameNorm (u v : M) (N t : R) : Prop where
  left : B u u = N
  right : B v v = N
  prod : B u v = t * N

variable {B}

/-- `tang B P X` is orthogonal to `P`. -/
theorem tang_orthogonal {P : M} (hP : B P P = -1) (X : M) : B P (tang B P X) = 0 := by
  simp [tang, hP]

variable (hB : B.IsSymm)

include hB

/-- `edgeNormal B P Q X` is orthogonal to `P` and to `Q`. -/
theorem edgeNormal_orthogonal {P Q : M} (hP : B P P = -1) (hQ : B Q Q = -1) (X : M) :
    B P (edgeNormal B P Q X) = 0 ∧ B Q (edgeNormal B P Q X) = 0 := by
  have h : B Q P = B P Q := hB.eq Q P
  constructor <;> simp [edgeNormal, hP, hQ, h] <;> ring

/-- The hyperbolic law of cosines, in cleared form. -/
theorem tang_apply {P : M} (hP : B P P = -1) (X Y : M) :
    B (tang B P X) (tang B P Y) = B X Y + B P X * B P Y := by
  have h : B X P = B P X := hB.eq X P
  simp [tang, hP, h]; ring

/-- The products of two edge normals. -/
theorem edgeNormal_apply {P Q : M} (hP : B P P = -1) (hQ : B Q Q = -1) (X Y : M) :
    B (edgeNormal B P Q X) (edgeNormal B P Q Y) = (B P Q ^ 2 - 1) *
      ((B P Q ^ 2 - 1) * (B X Y + B P X * B P Y)
        - (B Q X + B P Q * B P X) * (B Q Y + B P Q * B P Y)) := by
  have h : B Q P = B P Q := hB.eq Q P
  have h1 : B X P = B P X := hB.eq X P
  have h2 : B X Q = B Q X := hB.eq X Q
  simp [edgeNormal, hP, hQ, h, h1, h2]; ring

/-- **The face angle** at `P` between two points at distance cosine `C` from `P` and `G` from each
other: `c (C² - 1) = C² - G`. -/
theorem face_isosceles {P X Y : M} {C G c : R} (hP : B P P = -1) (hX : B X X = -1)
    (hY : B Y Y = -1) (hPX : B P X = -C) (hPY : B P Y = -C) (hXY : B X Y = -G)
    (hc : C ^ 2 - G = c * (C ^ 2 - 1)) :
    SameNorm B (tang B P X) (tang B P Y) (C ^ 2 - 1) c := by
  refine ⟨?_, ?_, ?_⟩
  · rw [tang_apply hB hP, hX, hPX]; ring
  · rw [tang_apply hB hP, hY, hPY]; ring
  · rw [tang_apply hB hP, hXY, hPX, hPY]; linear_combination hc

/-- **The face angle of an equilateral triangle**: `cos α = C / (C + 1)`. -/
theorem face_triangle {P X Y : M} {C : R} (hP : B P P = -1) (hX : B X X = -1) (hY : B Y Y = -1)
    (hPX : B P X = -C) (hPY : B P Y = -C) (hXY : B X Y = -C) (hC : IsUnit (C + 1)) :
    SameNorm B (tang B P X) (tang B P Y) (C ^ 2 - 1) (C * Ring.inverse (C + 1)) := by
  refine face_isosceles hB hP hX hY hPX hPY hXY ?_
  linear_combination (-C * (C - 1)) * Ring.mul_inverse_cancel _ hC

/-- **The dihedral angle from the vertex figure.** `Q, X, Y` have distance cosine `C` to `P`, and
`X, Y` have distance cosine `G` to `Q`. With the face angle cosine `c` and `E - 1 = 4k (G - 1)` for
the distance cosine `E` of `X` and `Y`, the dihedral angle along `P Q` has cosine
`1 - 4k / (1 + c)`. -/
theorem dihedral_of_chord {P Q X Y : M} {C G E c k : R} (hP : B P P = -1) (hQ : B Q Q = -1)
    (hX : B X X = -1) (hY : B Y Y = -1) (hPQ : B P Q = -C) (hPX : B P X = -C) (hPY : B P Y = -C)
    (hQX : B Q X = -G) (hQY : B Q Y = -G) (hXY : B X Y = -E)
    (hc : C ^ 2 - G = c * (C ^ 2 - 1)) (hE : E - 1 = 4 * k * (G - 1)) (hu : IsUnit (1 + c)) :
    SameNorm B (edgeNormal B P Q X) (edgeNormal B P Q Y) ((C ^ 2 - 1) ^ 3 * (1 - c ^ 2))
      (1 - 4 * k * Ring.inverse (1 + c)) := by
  have hr := Ring.mul_inverse_cancel _ hu
  refine ⟨?_, ?_, ?_⟩
  · rw [edgeNormal_apply hB hP hQ, hPQ, hPX, hQX, hX]
    linear_combination (-(C ^ 2 - 1) * (C ^ 2 - G + c * (C ^ 2 - 1))) * hc
  · rw [edgeNormal_apply hB hP hQ, hPQ, hPY, hQY, hY]
    linear_combination (-(C ^ 2 - 1) * (C ^ 2 - G + c * (C ^ 2 - 1))) * hc
  · rw [edgeNormal_apply hB hP hQ, hPQ, hPX, hPY, hQX, hQY, hXY]
    linear_combination (-(C ^ 2 - 1) * (C ^ 2 - G + c * (C ^ 2 - 1)) + 4 * k * (C ^ 2 - 1) ^ 2) * hc
      - (C ^ 2 - 1) ^ 2 * hE + 4 * k * (C ^ 2 - 1) ^ 3 * (1 - c) * hr

/-- In a regular polygon about an axis, `A + u`, `A + c₁ u + s₁ v`, `A + (c₁² - s₁²) u + 2 c₁ s₁ v`
are three consecutive vertices, `(c₁, s₁)` being the cosine and sine of the step. The short diagonal
and the side satisfy `|X₀X₂|² = 2 (1 + c₁) |X₀X₁|²`, and consecutive sides are equal. -/
theorem polygon_chord {A u v : M} {ρ c₁ s₁ : R} (h1 : c₁ ^ 2 + s₁ ^ 2 = 1) (hu : B u u = ρ)
    (hv : B v v = ρ) (huv : B u v = 0) (hAu : B A u = 0) (hAv : B A v = 0)
    (hA : B A A = -1 - ρ) :
    B (A + u) (A + u) = -1 ∧ B (A + c₁ • u + s₁ • v) (A + c₁ • u + s₁ • v) = -1 ∧
      B (A + (c₁ ^ 2 - s₁ ^ 2) • u + (2 * c₁ * s₁) • v)
        (A + (c₁ ^ 2 - s₁ ^ 2) • u + (2 * c₁ * s₁) • v) = -1 ∧
      B (A + u) (A + c₁ • u + s₁ • v) = -(1 + ρ * (1 - c₁)) ∧
      B (A + c₁ • u + s₁ • v) (A + (c₁ ^ 2 - s₁ ^ 2) • u + (2 * c₁ * s₁) • v)
        = -(1 + ρ * (1 - c₁)) ∧
      B (A + u) (A + (c₁ ^ 2 - s₁ ^ 2) • u + (2 * c₁ * s₁) • v)
        = -(1 + 2 * (1 + c₁) * (ρ * (1 - c₁))) := by
  have e1 : B v u = 0 := by rw [← huv]; exact hB.eq v u
  have e2 : B u A = 0 := by rw [← hAu]; exact hB.eq u A
  have e3 : B v A = 0 := by rw [← hAv]; exact hB.eq v A
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, hu, hv, huv, hAu, hAv,
    e1, e2, e3, hA, smul_eq_mul, mul_zero, add_zero, zero_add]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_⟩
  · linear_combination ρ * h1
  · linear_combination (ρ * (c₁ ^ 2 + s₁ ^ 2 + 1)) * h1
  · linear_combination (ρ * c₁) * h1
  · linear_combination (-ρ) * h1

/-- **The vertex figure of a regular polyhedron.** Let the neighbours of the vertex `P` be a regular
polygon with step `(c₁, s₁)` about an axis `A` through `P`, all at distance cosine `C` from `P`, and
let the face angle have cosine `c`. Then the dihedral angle along the edge from `P` to `X₁` has
cosine `1 - 2 (1 + c₁) / (1 + c)`. For `c₁ = cos (2π/n)` this is `1 - 4 cos²(π/n) / (1 + cos α)`. -/
theorem dihedral_star {P A u v : M} {ρ c₁ s₁ C c : R} (h1 : c₁ ^ 2 + s₁ ^ 2 = 1) (hu : B u u = ρ)
    (hv : B v v = ρ) (huv : B u v = 0) (hAu : B A u = 0) (hAv : B A v = 0)
    (hA : B A A = -1 - ρ) (hP : B P P = -1) (hPA : B P A = -C) (hPu : B P u = 0) (hPv : B P v = 0)
    (hc : C ^ 2 - (1 + ρ * (1 - c₁)) = c * (C ^ 2 - 1)) (h2 : IsUnit (2 : R))
    (hcu : IsUnit (1 + c)) :
    SameNorm B (tang B P (A + u)) (tang B P (A + c₁ • u + s₁ • v)) (C ^ 2 - 1) c ∧
      SameNorm B (edgeNormal B P (A + c₁ • u + s₁ • v) (A + u))
        (edgeNormal B P (A + c₁ • u + s₁ • v)
          (A + (c₁ ^ 2 - s₁ ^ 2) • u + (2 * c₁ * s₁) • v))
        ((C ^ 2 - 1) ^ 3 * (1 - c ^ 2)) (1 - 2 * (1 + c₁) * Ring.inverse (1 + c)) := by
  obtain ⟨p0, p1, p2, q01, q12, q02⟩ := polygon_chord hB h1 hu hv huv hAu hAv hA
  have hPX : ∀ x y : R, B P (A + x • u + y • v) = -C := fun x y => by simp [hPA, hPu, hPv]
  have hPX0 : B P (A + u) = -C := by simp [hPA, hPu]
  have q10 : B (A + c₁ • u + s₁ • v) (A + u) = -(1 + ρ * (1 - c₁)) := by
    rw [← q01]; exact hB.eq _ _
  have h2' := Ring.mul_inverse_cancel _ h2
  refine ⟨face_isosceles hB hP p0 p1 hPX0 (hPX _ _) q01 hc, ?_⟩
  have key := dihedral_of_chord hB (k := (1 + c₁) * Ring.inverse 2) hP p1 p0 p2 (hPX _ _) hPX0
    (hPX _ _) q10 q12 q02 hc
    (by linear_combination (-2 * (1 + c₁) * (ρ * (1 - c₁))) * h2') hcu
  have e : 4 * ((1 + c₁) * Ring.inverse 2) = 2 * (1 + c₁) := by
    linear_combination (2 * (1 + c₁)) * h2'
  rwa [e] at key

/-- The dihedral angle between two equilateral triangles with edge cosine `C` along a common edge,
when the two opposite vertices have distance cosine `E` with `2C² - E (C + 1) = t (C - 1) (2C + 1)`:
its cosine is `t`. -/
theorem dihedral_triangles {P Q X Y : M} {C E t : R} (hP : B P P = -1) (hQ : B Q Q = -1)
    (hX : B X X = -1) (hY : B Y Y = -1) (hPQ : B P Q = -C) (hPX : B P X = -C) (hPY : B P Y = -C)
    (hQX : B Q X = -C) (hQY : B Q Y = -C) (hXY : B X Y = -E)
    (ht : 2 * C ^ 2 - E * (C + 1) = t * ((C - 1) * (2 * C + 1))) :
    SameNorm B (edgeNormal B P Q X) (edgeNormal B P Q Y)
      ((C ^ 2 - 1) * (C - 1) ^ 2 * (2 * C + 1)) t := by
  refine ⟨?_, ?_, ?_⟩
  · rw [edgeNormal_apply hB hP hQ, hPQ, hPX, hQX, hX]; ring
  · rw [edgeNormal_apply hB hP hQ, hPQ, hPY, hQY, hY]; ring
  · rw [edgeNormal_apply hB hP hQ, hPQ, hPX, hPY, hQX, hQY, hXY]
    linear_combination ((C ^ 2 - 1) * (C - 1)) * ht

/-- **Opposite vertices of the octahedron**, from the rank. Let `M` be free of rank `4` over a domain
in which `2 ≠ 0`, and let `V i true`, `V i false`, `i = 0, 1, 2`, be six points such that points of
different pairs have distance cosine `C`. If no pair has distance cosine `±1`, then every pair has
distance cosine `2C - 1`. The three differences `V i true - V i false` are orthogonal to each other
and to the three sums, so two of the sums differ by a vector orthogonal to four independent ones;
hence the sums are equal. -/
theorem opposite_vertices [IsDomain R] [Module.Free R M] [Module.Finite R M] (h4 : finrank R M = 4)
    (h2 : (2 : R) ≠ 0) {V : Fin 3 → Bool → M} {C : R} (pt : ∀ i ε, B (V i ε) (V i ε) = -1)
    (edge : ∀ i j, i ≠ j → ∀ ε δ, B (V i ε) (V j δ) = -C)
    (h1 : ∀ i, B (V i true) (V i false) ≠ -1) (h1' : ∀ i, B (V i true) (V i false) ≠ 1)
    (i : Fin 3) : B (V i true) (V i false) = -(2 * C - 1) := by
  have sy : ∀ P Q : M, B P Q = B Q P := fun P Q => hB.eq P Q
  let D : Fin 3 → M := fun i => V i true - V i false
  let S : Fin 3 → M := fun i => V i true + V i false
  have hDD : ∀ i j, i ≠ j → B (D i) (D j) = 0 := fun i j hij => by simp [D, edge i j hij]
  have hDn : ∀ i, B (D i) (D i) ≠ 0 := fun i => by
    have e : B (D i) (D i) = -2 * (B (V i true) (V i false) + 1) := by
      simp [D, pt, sy (V i false) (V i true)]; ring
    rw [e]
    exact mul_ne_zero (neg_ne_zero.2 h2) fun h => h1 i (eq_neg_of_add_eq_zero_left h)
  have hDS : ∀ i j, B (D i) (S j) = 0 := fun i j => by
    by_cases hij : i = j
    · subst hij; simp [D, S, pt, sy (V i false) (V i true)]; ring
    · simp [D, S, edge i j hij]
  have hSS : ∀ i j, i ≠ j → B (S i) (S j) = -4 * C := fun i j hij => by
    simp [S, edge i j hij]; ring
  have hSn : ∀ i, B (S i) (S i) = -2 + 2 * B (V i true) (V i false) := fun i => by
    simp [S, pt, sy (V i false) (V i true)]; ring
  obtain ⟨j, k, hij, hik, hjk⟩ : ∃ j k : Fin 3, i ≠ j ∧ i ≠ k ∧ j ≠ k := by
    fin_cases i
    · exact ⟨1, 2, by decide, by decide, by decide⟩
    · exact ⟨0, 2, by decide, by decide, by decide⟩
    · exact ⟨0, 1, by decide, by decide, by decide⟩
  have hSk : B (S k) (S k) ≠ 0 := by
    have e : B (S k) (S k) = 2 * (B (V k true) (V k false) - 1) := by rw [hSn]; ring
    rw [e]
    exact mul_ne_zero h2 fun h => h1' k (sub_eq_zero.1 h)
  have hw : S i - S j = 0 := by
    by_contra hne
    let f : Option (Option (Fin 3)) → M
      | none => S i - S j
      | some none => S k
      | some (some a) => D a
    have hli : LinearIndependent R f := by
      rw [Fintype.linearIndependent_iff]
      intro g hg
      simp only [Fintype.sum_option, f] at hg
      have hD : ∀ a, g (some (some a)) = 0 := fun a => by
        have h1 := congrArg (B (D a)) hg
        simp only [map_add, map_smul, map_sub, map_sum, hDS, sub_zero, smul_zero, map_zero,
          zero_add] at h1
        rw [Finset.sum_eq_single a (fun c _ hc => by rw [hDD a c (Ne.symm hc), smul_zero])
          (by simp), smul_eq_mul] at h1
        exact (mul_eq_zero.1 h1).resolve_right (hDn a)
      simp only [hD, zero_smul, Finset.sum_const_zero, add_zero] at hg
      have hS : g (some none) = 0 := by
        have h1 := congrArg (B (S k)) hg
        simp only [map_add, map_smul, map_sub, hSS k i (Ne.symm hik), hSS k j (Ne.symm hjk),
          sub_self, map_zero, smul_eq_mul, mul_zero, zero_add] at h1
        exact (mul_eq_zero.1 h1).resolve_right hSk
      rw [hS, zero_smul, add_zero] at hg
      have h0 := (eq_zero_or_eq_zero_of_smul_eq_zero hg).resolve_right hne
      rintro (_ | _ | a)
      · exact h0
      · exact hS
      · exact hD a
    have := hli.fintype_card_le_finrank
    rw [h4] at this
    simp at this
  have h5 : B (S i) (S i) = B (S i) (S j) := by rw [← sub_eq_zero, ← map_sub, hw, map_zero]
  rw [hSn, hSS i j hij] at h5
  exact mul_left_cancel₀ h2 (by linear_combination h5)

end Ring

section Model

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The Lorentz form `⟪x, y⟫ - s t` on `E × ℝ`. -/
noncomputable def lor : LinearMap.BilinForm ℝ (E × ℝ) :=
  (innerₗ E).compl₁₂ (LinearMap.fst ℝ E ℝ) (LinearMap.fst ℝ E ℝ)
    - (LinearMap.mul ℝ ℝ).compl₁₂ (LinearMap.snd ℝ E ℝ) (LinearMap.snd ℝ E ℝ)

theorem lor_apply (P Q : E × ℝ) : lor P Q = inner ℝ P.1 Q.1 - P.2 * Q.2 := by
  simp [lor]

theorem lor_symm : (lor (E := E)).IsSymm :=
  ⟨fun P Q => by simp [lor_apply, real_inner_comm, mul_comm]⟩

/-- Hyperbolic space as the upper sheet of the hyperboloid. -/
def IsPoint (P : E × ℝ) : Prop := lor P P = -1 ∧ 0 < P.2

/-- A vector orthogonal to a point has nonnegative norm. -/
theorem nonneg_of_orthogonal {P w : E × ℝ} (hP : IsPoint P) (hw : lor P w = 0) : 0 ≤ lor w w := by
  obtain ⟨h1, h2⟩ := hP
  rw [lor_apply, real_inner_self_eq_norm_sq] at h1 ⊢
  rw [lor_apply] at hw
  have hc := abs_real_inner_le_norm P.1 w.1
  have h3 : inner ℝ P.1 w.1 ^ 2 ≤ (‖P.1‖ * ‖w.1‖) ^ 2 := sq_le_sq' (abs_le.1 hc).1 (abs_le.1 hc).2
  have h4 : inner ℝ P.1 w.1 = P.2 * w.2 := by linarith
  rw [h4] at h3
  have h5 : ‖P.1‖ ^ 2 = P.2 ^ 2 - 1 := by linarith
  have h6 : P.2 ^ 2 * w.2 ^ 2 ≤ (P.2 ^ 2 - 1) * ‖w.1‖ ^ 2 := by
    rw [← h5]; nlinarith
  have h7 : 0 < P.2 ^ 2 := by positivity
  have h8 : 0 ≤ P.2 ^ 2 * (‖w.1‖ ^ 2 - w.2 ^ 2) := by nlinarith [sq_nonneg ‖w.1‖]
  have := nonneg_of_mul_nonneg_right h8 h7
  linarith

/-- The direction from a point to any vector has nonnegative norm. -/
theorem tang_nonneg {P : E × ℝ} (hP : IsPoint P) (X : E × ℝ) :
    0 ≤ lor (tang lor P X) (tang lor P X) :=
  nonneg_of_orthogonal hP (tang_orthogonal hP.1 X)

/-- Two distinct points have `-B P Q > 1`. -/
theorem one_lt_of_ne {P Q : E × ℝ} (hP : IsPoint P) (hQ : IsPoint Q) (h : P ≠ Q) :
    1 < -lor P Q := by
  obtain ⟨h1, h2⟩ := hP
  obtain ⟨h3, h4⟩ := hQ
  rw [lor_apply, real_inner_self_eq_norm_sq] at h1 h3
  have hc := real_inner_le_norm P.1 Q.1
  have hs : ‖P.1‖ * ‖Q.1‖ ≤ P.2 * Q.2 - 1 := by
    have h5 : (‖P.1‖ * ‖Q.1‖) ^ 2 ≤ (P.2 * Q.2 - 1) ^ 2 := by
      have e1 : ‖P.1‖ ^ 2 = P.2 ^ 2 - 1 := by linarith
      have e2 : ‖Q.1‖ ^ 2 = Q.2 ^ 2 - 1 := by linarith
      rw [mul_pow, e1, e2]; nlinarith [sq_nonneg (P.2 - Q.2)]
    have h6 : 1 ≤ P.2 := by nlinarith [sq_nonneg ‖P.1‖]
    have h7 : 1 ≤ Q.2 := by nlinarith [sq_nonneg ‖Q.1‖]
    exact (le_abs_self _).trans (abs_le_of_sq_le_sq h5 (by nlinarith))
  rw [lor_apply]
  refine lt_of_le_of_ne (by linarith) fun he => h ?_
  have e0 : inner ℝ P.1 Q.1 = P.2 * Q.2 - 1 := by linarith
  have e1 : ‖P.1 - Q.1‖ ^ 2 = (P.2 - Q.2) ^ 2 := by
    rw [@norm_sub_sq_real, e0]; linarith
  have e2 : ‖P.1‖ * ‖Q.1‖ = P.2 * Q.2 - 1 := le_antisymm hs (by linarith)
  have e3 : (P.2 - Q.2) ^ 2 = 0 := by
    have := congrArg (· ^ 2) e2
    simp only [mul_pow] at this
    have a1 : ‖P.1‖ ^ 2 = P.2 ^ 2 - 1 := by linarith
    have a2 : ‖Q.1‖ ^ 2 = Q.2 ^ 2 - 1 := by linarith
    rw [a1, a2] at this
    linarith
  refine Prod.ext (sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 ?_)))
    (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 e3))
  rw [e1, e3]

/-- A regular hyperbolic tetrahedron with edge cosine `C = cosh ℓ`: four points at mutual distance
`ℓ`. -/
structure IsTetrahedron (T : Fin 4 → E × ℝ) (C : ℝ) : Prop where
  point : ∀ i, IsPoint (T i)
  edge : ∀ i j, i ≠ j → lor (T i) (T j) = -C

/-- A regular hyperbolic octahedron with edge cosine `C = cosh ℓ`: three pairs of distinct opposite
vertices `V i true`, `V i false`, with vertices of different pairs at distance `ℓ`. -/
structure IsOctahedron (V : Fin 3 → Bool → E × ℝ) (C : ℝ) : Prop where
  point : ∀ i ε, IsPoint (V i ε)
  opp : ∀ i, V i true ≠ V i false
  edge : ∀ i j, i ≠ j → ∀ ε δ, lor (V i ε) (V j δ) = -C

/-- The norm of the edge normals of a cell is positive for `C > 1`. -/
theorem norm_pos {C : ℝ} (hC : 1 < C) : 0 < (C ^ 2 - 1) * (C - 1) ^ 2 * (2 * C + 1) := by
  have h1 : 0 < C ^ 2 - 1 := by nlinarith
  have h2 : 0 < C - 1 := by linarith
  have h3 : 0 < 2 * C + 1 := by linarith
  positivity

/-- The cosines at a vertex with a regular vertex figure lie in the right range: with
`0 < ρ ≤ C² - 1` (the axis direction has nonnegative norm, `tang_nonneg`) and a step cosine `c₁`
strictly between `-1` and `1`, the face cosine `c` satisfies `c₁ ≤ c < 1`, and the dihedral cosine
lies between `-1` and `1`. -/
theorem star_bounds {ρ c₁ C : ℝ} (hC : 1 < C) (hρ : 0 < ρ) (hρ' : ρ ≤ C ^ 2 - 1) (h1 : -1 < c₁)
    (h1' : c₁ < 1) :
    ∃ c : ℝ, C ^ 2 - (1 + ρ * (1 - c₁)) = c * (C ^ 2 - 1) ∧ c₁ ≤ c ∧ c < 1 ∧
      0 < (C ^ 2 - 1) ^ 3 * (1 - c ^ 2) ∧ -1 ≤ 1 - 2 * (1 + c₁) / (1 + c) ∧
      1 - 2 * (1 + c₁) / (1 + c) ≤ 1 := by
  have hs : 0 < C ^ 2 - 1 := by nlinarith
  have h2 : 0 < 1 - c₁ := by linarith
  have hc : C ^ 2 - (1 + ρ * (1 - c₁))
      = (C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1) * (C ^ 2 - 1) := (div_mul_cancel₀ _ hs.ne').symm
  have k1 : c₁ ≤ (C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1) := by
    rw [le_div_iff₀ hs]
    have := mul_le_mul_of_nonneg_right hρ' h2.le
    linarith
  have k2 : (C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1) < 1 := by
    rw [div_lt_one hs]
    have := mul_pos hρ h2
    linarith
  refine ⟨_, hc, k1, k2, ?_, ?_, ?_⟩
  · have : 0 < 1 - ((C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1)) ^ 2 := by nlinarith
    positivity
  · have h3 : 0 < 1 + (C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1) := by linarith
    have : 2 * (1 + c₁) / (1 + (C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1)) ≤ 2 := by
      rw [div_le_iff₀ h3]; linarith
    linarith
  · have h3 : 0 < 1 + (C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1) := by linarith
    have : 0 ≤ 2 * (1 + c₁) / (1 + (C ^ 2 - (1 + ρ * (1 - c₁))) / (C ^ 2 - 1)) :=
      div_nonneg (by linarith) h3.le
    linarith

/-- **The dihedral angle of the regular tetrahedron** has cosine `C / (2C + 1)`. -/
theorem IsTetrahedron.dihedral {T : Fin 4 → E × ℝ} {C : ℝ} (h : IsTetrahedron T C) (hC : 1 < C)
    {i j k l : Fin 4} (hij : i ≠ j) (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l)
    (hkl : k ≠ l) :
    SameNorm lor (edgeNormal lor (T i) (T j) (T k)) (edgeNormal lor (T i) (T j) (T l))
      ((C ^ 2 - 1) * (C - 1) ^ 2 * (2 * C + 1)) (C / (2 * C + 1)) := by
  refine dihedral_triangles lor_symm (h.point i).1 (h.point j).1 (h.point k).1 (h.point l).1
    (h.edge i j hij) (h.edge i k hik) (h.edge i l hil) (h.edge j k hjk) (h.edge j l hjl)
    (h.edge k l hkl) ?_
  have h3 : 2 * C + 1 ≠ 0 := by linarith
  rw [div_mul_eq_mul_div, eq_div_iff h3]; ring

/-- **Opposite vertices of the octahedron** in hyperbolic three-space: `cosh ℓ' = 2C - 1`. -/
theorem IsOctahedron.opposite (hE : finrank ℝ E = 3) {V : Fin 3 → Bool → E × ℝ} {C : ℝ}
    (h : IsOctahedron V C) (i : Fin 3) : lor (V i true) (V i false) = -(2 * C - 1) := by
  have : FiniteDimensional ℝ E := FiniteDimensional.of_finrank_pos (by omega)
  have h1 : ∀ i, 1 < -lor (V i true) (V i false) :=
    fun i => one_lt_of_ne (h.point i _) (h.point i _) (h.opp i)
  exact opposite_vertices lor_symm (by rw [finrank_prod, hE, finrank_self]) two_ne_zero
    (fun i ε => (h.point i ε).1) h.edge (fun i e => by have := h1 i; linarith)
    (fun i e => by have := h1 i; linarith) i

/-- **The dihedral angle of the regular octahedron** has cosine `-1 / (2C + 1)`. -/
theorem IsOctahedron.dihedral (hE : finrank ℝ E = 3) {V : Fin 3 → Bool → E × ℝ} {C : ℝ}
    (h : IsOctahedron V C) (hC : 1 < C) {i j k : Fin 3} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (ε δ : Bool) :
    SameNorm lor (edgeNormal lor (V i ε) (V j δ) (V k true))
      (edgeNormal lor (V i ε) (V j δ) (V k false))
      ((C ^ 2 - 1) * (C - 1) ^ 2 * (2 * C + 1)) (-1 / (2 * C + 1)) := by
  refine dihedral_triangles lor_symm (h.point i ε).1 (h.point j δ).1 (h.point k _).1
    (h.point k _).1 (h.edge i j hij _ _) (h.edge i k hik _ _) (h.edge i k hik _ _)
    (h.edge j k hjk _ _) (h.edge j k hjk _ _) (h.opposite hE k) ?_
  have h3 : 2 * C + 1 ≠ 0 := by linarith
  rw [div_mul_eq_mul_div, eq_div_iff h3]; ring

/-- A nonnegative real number is the square of a nonnegative one. -/
theorem exists_root {x : ℝ} (hx : 0 ≤ x) : ∃ y : ℝ, 0 ≤ y ∧ y * y = x := by
  obtain ⟨y, rfl⟩ := Real.isSquare_iff.2 hx
  exact ⟨|y|, abs_nonneg y, abs_mul_abs_self y⟩

/-- There is a regular octahedron for every `C > 1`. -/
theorem exists_isOctahedron (hE : finrank ℝ E = 3) {C : ℝ} (hC : 1 < C) :
    ∃ V : Fin 3 → Bool → E × ℝ, IsOctahedron V C := by
  have : FiniteDimensional ℝ E := FiniteDimensional.of_finrank_pos (by omega)
  let e : OrthonormalBasis (Fin 3) ℝ E := (stdOrthonormalBasis ℝ E).reindex (finCongr hE)
  have he : ∀ i j, inner ℝ (e i) (e j) = if i = j then (1 : ℝ) else 0 :=
    fun i j => orthonormal_iff_ite.1 e.orthonormal i j
  obtain ⟨t, ht0, ht⟩ := exists_root (by linarith : 0 ≤ C)
  obtain ⟨s, -, hs⟩ := exists_root (by linarith : 0 ≤ C - 1)
  have htp : 0 < t := lt_of_le_of_ne ht0 fun h => by rw [← h] at ht; linarith
  let σ : Bool → ℝ := fun ε => if ε then 1 else -1
  have hσ : ∀ ε, σ ε * σ ε = 1 := by rintro (_ | _) <;> simp [σ]
  have key : ∀ i j ε δ, lor ((σ ε * s) • e i, t)
      ((σ δ * s) • e j, t)
      = σ ε * σ δ * (C - 1) * (if i = j then 1 else 0) - C := by
    intro i j ε δ
    rw [lor_apply]
    simp only [inner_smul_left, inner_smul_right, he, ht, RCLike.conj_to_real]
    linear_combination (σ ε * σ δ * (if i = j then 1 else 0)) * hs
  refine ⟨fun i ε => ((σ ε * s) • e i, t), fun i ε => ⟨?_, ?_⟩,
    fun i hi => ?_, fun i j hij ε δ => ?_⟩
  · rw [key, if_pos rfl, hσ]; ring
  · exact htp
  · have h1 := key i i true true
    have h2 := key i i true false
    rw [← hi, h1] at h2
    simp [σ] at h2
    linarith
  · beta_reduce; rw [key, if_neg hij]; ring

/-- There is a regular tetrahedron for every `C ≥ 1`. -/
theorem exists_isTetrahedron (hE : finrank ℝ E = 3) {C : ℝ} (hC : 1 ≤ C) :
    ∃ T : Fin 4 → E × ℝ, IsTetrahedron T C := by
  have : FiniteDimensional ℝ E := FiniteDimensional.of_finrank_pos (by omega)
  let e : OrthonormalBasis (Fin 3) ℝ E := (stdOrthonormalBasis ℝ E).reindex (finCongr hE)
  let σ : Fin 4 → Fin 3 → ℝ := ![![1, 1, 1], ![1, -1, -1], ![-1, 1, -1], ![-1, -1, 1]]
  have hσ : ∀ i j, ∑ k, σ i k * σ j k = if i = j then 3 else -1 := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [σ, Fin.sum_univ_three] <;> norm_num
  obtain ⟨a, -, ha⟩ := exists_root (by linarith : 0 ≤ (C - 1) / 4)
  obtain ⟨t, ht0, ht⟩ := exists_root (by linarith : 0 ≤ (3 * C + 1) / 4)
  have htp : 0 < t := lt_of_le_of_ne ht0 fun h => by rw [← h] at ht; linarith
  have key : ∀ i j, lor (a • ∑ k, σ i k • e k,
        t)
      (a • ∑ k, σ j k • e k, t)
      = (C - 1) / 4 * (if i = j then 3 else -1) - (3 * C + 1) / 4 := by
    intro i j
    rw [lor_apply]
    simp only [inner_smul_left, inner_smul_right, e.orthonormal.inner_sum, ht,
      RCLike.conj_to_real, hσ]
    linear_combination (if i = j then 3 else -1) * ha
  refine ⟨fun i => (a • ∑ k, σ i k • e k,
    t), fun i => ⟨?_, ?_⟩, fun i j hij => ?_⟩
  · rw [key, if_pos rfl]; ring
  · exact htp
  · beta_reduce; rw [key, if_neg hij]; ring

end Model

end MathlibExt.HyperbolicDihedral
