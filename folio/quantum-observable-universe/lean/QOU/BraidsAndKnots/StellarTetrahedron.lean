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

variable {K : Type*} [CommRing K]

/-- **Star–mesh with equal legs.** Eliminating the centre of a star with `n` legs `w` adds
`w · w / (n · w) = w / n` between every two corners (`/` is `Ring.inverse`, `w` a unit). -/
theorem star_mesh_equal (w : K) (n : ℕ) (hw : IsUnit w) :
    w * w * Ring.inverse ((n : K) * w) = w * Ring.inverse (n : K) := by
  rw [Ring.mul_inverse_rev' (Commute.all _ _)]
  have h := Ring.mul_inverse_cancel w hw
  linear_combination (w * Ring.inverse (n : K)) * h

/-- The weighted Laplacian of the refined tetrahedron on `Fin 5` (`4` is the centroid):
conductance `g − w/4` on the six old edges and `w` on the four legs. -/
noncomputable def lapRefined (g w : K) : Fin 5 → Fin 5 → K := fun a b =>
  if a = b then (if a = 4 then 4 * w else 3 * (g - w * Ring.inverse 4) + w)
  else if a = 4 ∨ b = 4 then -w else -(g - w * Ring.inverse 4)

/-- The Laplacian of `K₄` with conductance `g`. -/
def lapK4 (g : K) : Fin 4 → Fin 4 → K := fun a b => if a = b then 3 * g else -g

/-- One-vertex Kron reduction (Schur complement) at the centroid. -/
noncomputable def kronCentroid (L : Fin 5 → Fin 5 → K) : Fin 4 → Fin 4 → K := fun a b =>
  L a.castSucc b.castSucc - L a.castSucc 4 * L 4 b.castSucc * Ring.inverse (L 4 4)

/-- **The 1 → 4 stellar refinement is Kron-exact.** -/
theorem stellar_tet_exact (g w : K) (hw : IsUnit w) (h4 : IsUnit (4 : K)) :
    kronCentroid (lapRefined g w) = lapK4 g := by
  have hw' : w * Ring.inverse w = 1 := Ring.mul_inverse_cancel w hw
  have h4' : (4 : K) * Ring.inverse 4 = 1 := Ring.mul_inverse_cancel _ h4
  have hinv : Ring.inverse ((4 : K) * w) = Ring.inverse w * Ring.inverse 4 :=
    Ring.mul_inverse_rev' (Commute.all _ _)
  funext a b
  fin_cases a <;> fin_cases b <;>
    simp [kronCentroid, lapRefined, lapK4, Fin.castSucc, hinv] <;>
    first
    | linear_combination (-w) * h4' - w * Ring.inverse 4 * hw'
    | linear_combination (-(w * Ring.inverse 4)) * hw'

/-- The refined conductances are positive exactly when `0 < w < 4g`, so a positive tower exists
at every level (take `w = 2g`, say). -/
theorem refined_positive (g w : K) [LinearOrder K] [IsStrictOrderedRing K] (h4 : IsUnit (4 : K))
    (hwg : w < 4 * g) : 0 < g - w * Ring.inverse 4 := by
  have h4' : (4 : K) * Ring.inverse 4 = 1 := Ring.mul_inverse_cancel _ h4
  have hI : 0 < Ring.inverse (4 : K) := by
    by_contra h
    push_neg at h
    have : (4 : K) * Ring.inverse 4 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by norm_num) h
    linarith
  have hp := mul_pos (sub_pos.mpr hwg) hI
  have e : g * ((4 : K) * Ring.inverse 4) = g := by rw [h4', mul_one]
  nlinarith [hp, e]

end QOU.QTetrahedron.Stellar
