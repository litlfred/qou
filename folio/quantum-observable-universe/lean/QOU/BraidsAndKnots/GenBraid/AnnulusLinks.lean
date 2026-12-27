/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.HomogeneousGenus
import BraidKnotOctonion.Topology.PL.Seifert.AnnulusSurface

set_option autoImplicit false

/-!
# Which closed braids bound an annulus

* `boundsAnnulus_homogeneous_iff` : the closure of a homogeneous word in which all `m` generators occur
  bounds an annulus if and only if it has two components and the word has `m + 1` letters,
* `boundsAnnulus_parallel_iff` : for `k ≠ 0` the closure of `σ^{± 2 k}` on two strands, both strands
  oriented the same way, bounds an annulus if and only if `k = 1`,
* `boundsAnnulus_antiparallel` : with one of the two components reversed it always bounds an annulus.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

/-- **Closed homogeneous braids that bound an annulus.** -/
theorem boundsAnnulus_homogeneous_iff {m : ℕ} (w : List (Fin m × Bool)) (hw : ∀ i, ∃ x ∈ w, x.1 = i)
    (hh : IsHomogeneous w) :
    BoundsAnnulus (closureLink (toBraidWord w)) ↔ components (toBraidWord w) = 2 ∧ w.length = m + 1 := by
  obtain ⟨h1, h2, h3⟩ := braidSurface_minimal_of_homogeneous w hw hh
  have hk := closureLink_k_eq_components (toBraidWord w)
  have hg := two_mul_seifertGenus_homogeneous w hw hh
  constructor
  · rintro ⟨h4, L', S, h5, h6⟩
    refine ⟨hk.symm.trans h4, ?_⟩
    have h7 := h3 L' S h5 h6.1
    have h8 : L'.k = 2 := (DeltaEquiv.card_eq h5).symm.trans h4
    rw [h6.2, h8, h2] at h7
    push_cast at h7
    omega
  · rintro ⟨h4, h5⟩
    refine ⟨hk.trans h4, _, braidSurface (toBraidWord w), Relation.EqvGen.refl _, h1, ?_⟩
    rw [h2, hk, h4, h5]
    push_cast
    ring

/-- The word `σ^{n}`, or `σ^{-n}`, on two strands. -/
def twistWord (n : ℕ) (b : Bool) : List (Fin 1 × Bool) := List.replicate n (0, b)

lemma closurePerm_twistWord (k : ℕ) (b : Bool) : closurePerm (toBraidWord (twistWord (2 * k) b)) = 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have h : twistWord (2 * (k + 1)) b = (0, b) :: (0, b) :: twistWord (2 * k) b := rfl
    have h' : toBraidWord (twistWord (2 * (k + 1)) b) =
        letter (0, b) :: letter (0, b) :: toBraidWord (twistWord (2 * k) b) := by rw [h]; rfl
    rw [h', closurePerm_cons, closurePerm_cons, ih, mul_one]
    exact Equiv.swap_mul_self _ _

/-- **The parallel orientation.** For `k ≠ 0` the closure of `σ^{± 2 k}` bounds an annulus if and only
if `k = 1`, the Hopf link. -/
theorem boundsAnnulus_parallel_iff {k : ℕ} (hk : k ≠ 0) (b : Bool) :
    BoundsAnnulus (closureLink (toBraidWord (twistWord (2 * k) b))) ↔ k = 1 := by
  rw [boundsAnnulus_homogeneous_iff (twistWord (2 * k) b) (fun i => ⟨(0, b), List.mem_replicate.2 ⟨by omega, rfl⟩,
    Subsingleton.elim _ _⟩) (fun x hx y hy _ => by
      rw [List.eq_of_mem_replicate hx, List.eq_of_mem_replicate hy])]
  have h : components (toBraidWord (twistWord (2 * k) b)) = 2 := by
    rw [components_eq_numCycles, closurePerm_twistWord]
    decide
  rw [h, twistWord, List.length_replicate]
  omega

/-- **The antiparallel orientation.** For `k ≠ 0` the closure of `σ^{± 2 k}` with one component
reversed bounds an annulus. -/
theorem boundsAnnulus_antiparallel {k : ℕ} (hk : k ≠ 0) (b : Bool) :
    BoundsAnnulus (antiparallelClosure (toBraidWord (twistWord (2 * k) b))) :=
  antiparallelClosure_boundsAnnulus _ (by rw [endPerm_eq_inv, closurePerm_twistWord, inv_one])
    (by rw [toBraidWord, List.length_map, twistWord, List.length_replicate]; omega)

end QOU.MathlibExt.PL.GeomBraid
