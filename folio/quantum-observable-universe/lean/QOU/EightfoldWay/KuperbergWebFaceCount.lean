/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.Even
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Face counting for Kuperberg `A₂` (`sl₃`) webs

Kuperberg's `A₂` spider is spanned by bipartite trivalent graphs in a disk. A face with
`d` sides is *elliptic* when `d < 6`, and the three relations (circle, bigon, square) reduce
exactly the elliptic faces; hexagons are *flat* and no relation applies to them
(Kuperberg, *Spiders for rank 2 Lie algebras*, Comm. Math. Phys. 180 (1996), §1, where a face
is elliptic when its total exterior angle, `60°` per side, is below `360°`).

This module proves the counting behind that picture, a combinatorial Gauss–Bonnet identity.
For a trivalent graph with `V` vertices, `E` edges and faces of sizes `d f`,

  `∑ f, (6 - d f) = 6 (V - E + F)`,

so on the sphere the total curvature is `12` and some face is elliptic, while on the torus
every face of a web with no elliptic face is a hexagon. In a disk with `b` boundary points,

  `∑ internal (6 - d f) + ∑ boundary (4 - e f) = 6`,

so a non-elliptic disk web has a boundary face meeting at most three interior edges, which is
the lemma Kuperberg's basis arguments start from.

Euler's formula is a hypothesis of each statement, not proved here (Mathlib has no planar-graph
Euler formula). The statements are pure arithmetic in the counts; no embedding is formalised.

-- Ref: [kuperberg1996spiders] https://doi.org/10.1007/BF02101184
-/

namespace QOU.EightfoldWay.KuperbergWebFaceCount

open Finset

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- **Combinatorial Gauss–Bonnet for trivalent webs.** If every vertex is trivalent
(`3 V = 2 E`) and the face sizes `d f` count each edge twice (`∑ d f = 2 E`), the face
curvatures `6 - d f` sum to six times the Euler characteristic. -/
theorem web_curvature_sum (V E : ℕ) (d : ι → ℕ)
    (hdeg : 3 * V = 2 * E) (hface : ∑ f, d f = 2 * E) :
    ∑ f, (6 - (d f : ℤ)) = 6 * ((V : ℤ) - E + Fintype.card ι) := by
  have hsum : ∑ f, ((d f : ℕ) : ℤ) = 2 * (E : ℤ) := by
    rw [← Nat.cast_sum, hface]; push_cast; ring
  have hdegZ : 3 * (V : ℤ) = 2 * E := by exact_mod_cast hdeg
  rw [Finset.sum_sub_distrib, hsum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  linarith

/-- **A closed planar web has an elliptic face.** With Euler's inequality for a planar graph
with at least one component (`E + 2 ≤ V + F`), some face has fewer than six sides. -/
theorem closed_planar_web_has_elliptic_face (V E : ℕ) (d : ι → ℕ)
    (hdeg : 3 * V = 2 * E) (hface : ∑ f, d f = 2 * E)
    (heuler : E + 2 ≤ V + Fintype.card ι) :
    ∃ f, d f < 6 := by
  by_contra h
  push_neg at h
  have hcurv := web_curvature_sum V E d hdeg hface
  have hle : ∑ f, (6 - (d f : ℤ)) ≤ 0 :=
    Finset.sum_nonpos fun f _ => by have := h f; omega
  have heZ : (E : ℤ) + 2 ≤ V + Fintype.card ι := by exact_mod_cast heuler
  linarith

/-- **Bipartite refinement.** In a bipartite web every face has an even number of sides, so
the elliptic face is a circle, a bigon or a square: it has at most four sides. These are the
three faces Kuperberg's relations reduce. -/
theorem closed_planar_bipartite_web_has_reducible_face (V E : ℕ) (d : ι → ℕ)
    (hdeg : 3 * V = 2 * E) (hface : ∑ f, d f = 2 * E)
    (heuler : E + 2 ≤ V + Fintype.card ι) (heven : ∀ f, Even (d f)) :
    ∃ f, d f ≤ 4 := by
  obtain ⟨f, hf⟩ := closed_planar_web_has_elliptic_face V E d hdeg hface heuler
  obtain ⟨k, hk⟩ := heven f
  exact ⟨f, by omega⟩

/-- **Hexagons are the flat faces.** On a torus (`V + F = E`), a web with no elliptic face has
only hexagonal faces: curvature zero forces every `d f = 6`. -/
theorem torus_nonelliptic_web_all_hexagons (V E : ℕ) (d : ι → ℕ)
    (hdeg : 3 * V = 2 * E) (hface : ∑ f, d f = 2 * E)
    (heuler : V + Fintype.card ι = E) (hne : ∀ f, 6 ≤ d f) :
    ∀ f, d f = 6 := by
  have hcurv := web_curvature_sum V E d hdeg hface
  have heZ : (V : ℤ) + Fintype.card ι = E := by exact_mod_cast heuler
  have hzero : ∑ f, ((d f : ℤ) - 6) = 0 := by
    have : ∑ f, ((d f : ℤ) - 6) = -∑ f, (6 - (d f : ℤ)) := by
      rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun f _ => by ring
    rw [this, hcurv]; linarith
  have hnn : ∀ f ∈ (univ : Finset ι), 0 ≤ (d f : ℤ) - 6 := fun f _ => by
    have := hne f; omega
  intro f
  have := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 hzero f (mem_univ f)
  omega

/-- **Curvature identity for a web in a disk.** Take a trivalent web in a disk with `V`
interior vertices, `E` edges and `b` boundary points, each of degree one (`3 V + b = 2 E`).
Its internal faces have sizes `d i`; each of its `b` boundary faces contains one arc of the
boundary circle and `e k` edges of the web (`∑ d i + ∑ e k = 2 E`). Euler's formula for the
disk reads `V + F_int + b = E + 1`. Then the internal curvatures `6 - d i` and the boundary
curvatures `4 - e k` sum to `6`. -/
theorem disk_web_curvature_sum (V E : ℕ) (d : ι → ℕ) (e : κ → ℕ)
    (hdeg : 3 * V + Fintype.card κ = 2 * E)
    (hface : ∑ i, d i + ∑ k, e k = 2 * E)
    (heuler : V + Fintype.card ι + Fintype.card κ = E + 1) :
    ∑ i, (6 - (d i : ℤ)) + ∑ k, (4 - (e k : ℤ)) = 6 := by
  have hsum : ∑ i, ((d i : ℕ) : ℤ) + ∑ k, ((e k : ℕ) : ℤ) = 2 * (E : ℤ) := by
    rw [← Nat.cast_sum, ← Nat.cast_sum]; exact_mod_cast hface
  have hdegZ : 3 * (V : ℤ) + Fintype.card κ = 2 * E := by exact_mod_cast hdeg
  have heZ : (V : ℤ) + Fintype.card ι + Fintype.card κ = E + 1 := by exact_mod_cast heuler
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_const, Finset.sum_const,
    Finset.card_univ, Finset.card_univ, nsmul_eq_mul, nsmul_eq_mul]
  linarith

/-- **A non-elliptic disk web has a short boundary face.** If every internal face has at least
six sides, some boundary face meets at most three edges of the web. -/
theorem nonelliptic_disk_web_has_short_boundary_face (V E : ℕ) (d : ι → ℕ) (e : κ → ℕ)
    (hdeg : 3 * V + Fintype.card κ = 2 * E)
    (hface : ∑ i, d i + ∑ k, e k = 2 * E)
    (heuler : V + Fintype.card ι + Fintype.card κ = E + 1)
    (hne : ∀ i, 6 ≤ d i) :
    ∃ k, e k ≤ 3 := by
  by_contra h
  push_neg at h
  have hcurv := disk_web_curvature_sum V E d e hdeg hface heuler
  have hint : ∑ i, (6 - (d i : ℤ)) ≤ 0 :=
    Finset.sum_nonpos fun i _ => by have := hne i; omega
  have hbd : ∑ k, (4 - (e k : ℤ)) ≤ 0 :=
    Finset.sum_nonpos fun k _ => by have := h k; omega
  linarith

/-- The hypotheses are met by a real web: the theta web (two vertices, three edges, three
bigon faces) satisfies them, and its reducible face is a bigon. -/
example : ∃ f : Fin 3, (fun _ => 2 : Fin 3 → ℕ) f ≤ 4 :=
  closed_planar_bipartite_web_has_reducible_face 2 3 (fun _ => 2) (by norm_num) (by simp)
    (by simp) (fun _ => ⟨1, rfl⟩)

/-- The `Y` web in a disk (one vertex, three boundary points, three boundary faces meeting two
edges each) has total curvature `6`. -/
example : ∑ i : Fin 0, (6 - ((fun _ => 0 : Fin 0 → ℕ) i : ℤ)) +
    ∑ k : Fin 3, (4 - ((fun _ => 2 : Fin 3 → ℕ) k : ℤ)) = 6 :=
  disk_web_curvature_sum 1 3 _ _ (by simp) (by simp) (by simp)

end QOU.EightfoldWay.KuperbergWebFaceCount
