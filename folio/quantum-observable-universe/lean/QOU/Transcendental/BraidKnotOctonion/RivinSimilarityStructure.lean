/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.AngleStructure.Holonomy
import QOU.Transcendental.MathlibExt.AngleStructure.TriangleMonotone

/-!
# Rivin's uniqueness theorem for singular similarity structures

Source: I. Rivin, *Combinatorial optimization in geometry*, Theorem 1.4.

`T` is a triangulated oriented surface, possibly with boundary. A singular similarity structure gives
every face the shape of a Euclidean triangle, that is, three positive angles with sum `π`. Its
dilatational holonomy along a closed gallery of faces is the ratio by which the size of the first
triangle changes when each triangle is scaled to fit the one before it. By the law of sines the factor at
the side `s` is `sin (a s) / sin (a (glue s))`. The holonomy is trivial for a singular Euclidean metric.

Two similarity structures with the same dihedral angles and the same dilatational holonomy are equal.

Archimedean step: T3 similarityStructure_unique (the logarithm of the sines of the angles).
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.RivinSimilarityStructure

open MathlibExt.AngleStructure

variable {F : Type*}

/-- The angles of a singular similarity structure. -/
structure SimilarityStructure (F : Type*) where
  /-- The angle at a corner. -/
  angle : F × ZMod 3 → ℝ
  angle_pos : ∀ c, 0 < angle c
  angle_sum : ∀ f, ∑ i, angle (f, i) = Real.pi

theorem sin_angle_pos (x : SimilarityStructure F) (s : F × ZMod 3) : 0 < Real.sin (x.angle s) := by
  obtain ⟨f, i⟩ := s
  refine Real.sin_pos_of_pos_of_lt_pi (x.angle_pos _) ?_
  have h1 := Triangulation.sum_face x.angle f i
  rw [x.angle_sum f] at h1
  have h2 := x.angle_pos (f, i + 1)
  have h3 := x.angle_pos (f, i + 2)
  linarith

/-- The dilatational holonomy along a gallery. -/
noncomputable def dilatation (T : Triangulation F) (a : SimilarityStructure F)
    (l : List (F × ZMod 3)) : ℝ :=
  (l.map fun s => Real.sin (a.angle s) / Real.sin (a.angle (T.glue s))).prod

/-- **Rivin 2003, Theorem 1.4, for similarity structures.** Let `Δ` be a function on the edges and `H` a function on the closed
galleries of a finite triangulated surface. There is at most one singular similarity structure whose
dihedral angles are `Δ` and whose dilatational holonomy is `H`. -/
theorem similarityStructure_unique [Finite F] (T : Triangulation F) (Δ : F × ZMod 3 → ℝ)
    (H : List (F × ZMod 3) → ℝ) {a b : SimilarityStructure F}
    (ha : T.IsDihedral a.angle Δ) (hb : T.IsDihedral b.angle Δ)
    (hHa : ∀ f l, T.IsGallery f l f → dilatation T a l = H l)
    (hHb : ∀ f l, T.IsGallery f l f → dilatation T b l = H l) : a = b := by
  have := Fintype.ofFinite F
  have hsin := sin_angle_pos (F := F)
  obtain ⟨u, hu⟩ : ∃ u : F × ZMod 3 → ℝ, u = fun s =>
    Real.log (Real.sin (a.angle s)) - Real.log (Real.sin (b.angle s)) := ⟨_, rfl⟩
  have hdil : ∀ (x : SimilarityStructure F) (l : List (F × ZMod 3)), 0 < dilatation T x l :=
    fun x l => by
      induction l with
      | nil => exact one_pos
      | cons s l ih =>
        rw [show dilatation T x (s :: l)
            = Real.sin (x.angle s) / Real.sin (x.angle (T.glue s)) * dilatation T x l from
              List.prod_cons]
        exact mul_pos (div_pos (hsin x s) (hsin x _)) ih
  have halong : ∀ l, T.along u l = Real.log (dilatation T a l) - Real.log (dilatation T b l) := by
    intro l
    induction l with
    | nil => simp [Triangulation.along, dilatation]
    | cons s l ih =>
      have e : ∀ x : SimilarityStructure F, Real.log (dilatation T x (s :: l))
          = Real.log (Real.sin (x.angle s)) - Real.log (Real.sin (x.angle (T.glue s)))
            + Real.log (dilatation T x l) := fun x => by
        rw [show dilatation T x (s :: l)
            = Real.sin (x.angle s) / Real.sin (x.angle (T.glue s)) * dilatation T x l from
              List.prod_cons,
          Real.log_mul (div_pos (hsin x s) (hsin x _)).ne' (hdil x l).ne',
          Real.log_div (hsin x s).ne' (hsin x _).ne']
      rw [show T.along u (s :: l) = u s - u (T.glue s) + T.along u l from List.sum_cons, ih, e, e, hu]
      ring
  have horth := T.two_mul_sum_eq_zero (D := fun s => a.angle s - b.angle s) (u := u)
    (ha.sub_glue hb)
    (fun f => by rw [Finset.sum_sub_distrib, a.angle_sum, b.angle_sum, sub_self])
    fun f l hl => by rw [halong, hHa f l hl, hHb f l hl, sub_self]
  rw [Fintype.sum_prod_type] at horth
  have hface : ∀ f, ∑ i, (a.angle (f, i) - b.angle (f, i)) * u (f, i) ≤ 0 →
      ∀ i, a.angle (f, i) = b.angle (f, i) := fun f hf i =>
    congrFun (triangle_monotone (fun i => a.angle_pos (f, i)) (fun i => b.angle_pos (f, i))
      (a.angle_sum f) (b.angle_sum f) (by rw [hu] at hf; exact hf)) i
  have hnonneg : ∀ f, 0 ≤ ∑ i, (a.angle (f, i) - b.angle (f, i)) * u (f, i) := fun f => by
    by_contra h
    refine h (Finset.sum_nonneg fun i _ => ?_)
    rw [hface f (not_le.mp h).le i, sub_self, zero_mul]
  have hzero := (Finset.sum_eq_zero_iff_of_nonneg fun f _ => hnonneg f).mp
    ((mul_eq_zero.mp horth).resolve_left two_ne_zero)
  have hang : a.angle = b.angle := funext fun ⟨f, i⟩ => hface f (hzero f (Finset.mem_univ f)).le i
  cases a; cases b
  congr

end QOU.BraidKnotOctonion.RivinSimilarityStructure
