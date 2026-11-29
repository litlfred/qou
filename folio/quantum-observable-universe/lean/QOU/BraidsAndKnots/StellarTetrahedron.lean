import Mathlib.Tactic

/-!
# A 3D Kennelly lemma: the 1 → 4 stellar refinement of a tetrahedron is Kron-exact

Item (f) of the two-photon model (options doc §6, bean `qou-g2ph`). A tetrahedron's 1-skeleton is
`K₄`. Refine it by a centroid `u` joined to the four corners by legs of conductance `w`, and let
each of the six old edges give up the share `w/4`. Eliminating `u` (one Schur complement, i.e. Kron
reduction) returns exactly `K₄` with its original conductance `g` (`stellar_tet_exact`). In
general a star with `n` equal legs `w` reduces to the complete mesh with conductance `w/n`
(`star_mesh_equal`); `n = 3` is Kennelly's triangle rule, `n = 4` the tetrahedron.

So the refinement that fills a triangulated ball with inner q-tetrahedra, one centroid per
tetrahedron, is Kron-exact level by level, exactly like the face refinement (Kirchhoff thread,
`MathlibExt.Electrical.stellar_refine_exact`). The 4 tetrahedra `abcu, abdu, acdu, bcdu` replace
`abcd`. Pure linear algebra over a field; no physical input.
-/

namespace QOU.QTetrahedron.Stellar

variable {K : Type*} [Field K]

/-- **Star–mesh with equal legs.** Eliminating the centre of a star with `n` legs `w` adds
`w · w / (n · w) = w / n` between every two corners. -/
theorem star_mesh_equal (w : K) (n : ℕ) (hw : w ≠ 0) (hn : (n : K) ≠ 0) :
    w * w / (n * w) = w / n := by
  field_simp

/-- The weighted Laplacian of the refined tetrahedron on `Fin 5` (`4` is the centroid):
conductance `g − w/4` on the six old edges and `w` on the four legs. -/
def lapRefined (g w : K) : Fin 5 → Fin 5 → K := fun a b =>
  if a = b then (if a = 4 then 4 * w else 3 * (g - w / 4) + w)
  else if a = 4 ∨ b = 4 then -w else -(g - w / 4)

/-- The Laplacian of `K₄` with conductance `g`. -/
def lapK4 (g : K) : Fin 4 → Fin 4 → K := fun a b => if a = b then 3 * g else -g

/-- One-vertex Kron reduction (Schur complement) at the centroid. -/
def kronCentroid (L : Fin 5 → Fin 5 → K) : Fin 4 → Fin 4 → K := fun a b =>
  L a.castSucc b.castSucc - L a.castSucc 4 * L 4 b.castSucc / L 4 4

/-- **The 1 → 4 stellar refinement is Kron-exact.** -/
theorem stellar_tet_exact (g w : K) (hw : w ≠ 0) (h4 : (4 : K) ≠ 0) :
    kronCentroid (lapRefined g w) = lapK4 g := by
  funext a b
  fin_cases a <;> fin_cases b <;>
    simp [kronCentroid, lapRefined, lapK4, Fin.castSucc, h4] <;> field_simp <;> ring

/-- The refined conductances are positive exactly when `0 < w < 4g`, so a positive tower exists
at every level (take `w = 2g`, say). -/
theorem refined_positive (g w : K) [LinearOrder K] [IsStrictOrderedRing K]
    (hwg : w < 4 * g) : 0 < g - w / 4 := by
  linarith

end QOU.QTetrahedron.Stellar
