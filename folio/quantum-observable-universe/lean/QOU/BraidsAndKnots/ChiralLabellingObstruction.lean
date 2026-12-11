import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Rank
import QOU.BraidsAndKnots.PhotonSixJ

/-!
# Where a chiral edge labelling can live, and the rank of the chiral-odd transfer

Follow-up to `QOU.QTetrahedron.ChiralTransfer` (bean `qou-g2ph`). The physical reading is
speculative and stays out of this file.

1. **Vertex parity obstruction.** Label the edges of a triangulated surface by `ZMod 3` so that
   every face, read anticlockwise from outside, shows the labels `(ℓ, ℓ+1, ℓ+2)`. At a vertex of
   degree `n` with spokes `s₀, …, s_{n−1}` in anticlockwise order, the face between `sᵢ` and
   `sᵢ₊₁` reads `(sᵢ, rim, sᵢ₊₁)`, so `sᵢ₊₁ = sᵢ + 2`. Going once round gives `2n = 0` in
   `ZMod 3`, so `3 ∣ n` (`vertex_parity`). The icosahedron (degree 5) and the 24-vertex Bring
   lift (degrees 5 and 10) therefore carry **no** such labelling (`icosahedron_no_labelling`,
   `bring_lift_no_labelling`). This corrects the reading of `scalene_not_self_mirror`: the lemma
   is true, but its "every face carries the same cyclic labelling" premise is empty on those
   spheres.
2. **The disphenoid does carry one.** Label each edge of `K₄` by the perfect matching it lies in
   (`{01,23} ↦ 0`, `{02,13} ↦ 1`, `{03,12} ↦ 2`: opposite edges equal). With the outward
   orientations of `∂[0,1,2,3] = [1,2,3] − [0,2,3] + [0,1,3] − [0,1,2]`, all four faces read a
   rotation of `(0,1,2)` (`disphenoid_all_faces_same`); the mirror reads `(0,2,1)` on all four
   (`disphenoid_mirror_all_faces_reversed`). Every vertex has degree 3, as item 1 requires.
3. **The chiral-odd transfer has rank 2.** With `F` the involution of `PhotonSixJ`, the
   difference of the twist-weighted transfer and its mirror is `F · diag(0, θ₂−θ₂⁻¹, θ₄−θ₄⁻¹) · F`.
   `chiral_odd_rank_two`: when `F` is defined and both twist differences are nonzero, its rank
   is 2. The vacuum channel `c = 0` carries no chiral-odd component of its own.
-/

namespace QOU.QTetrahedron.ChiralLabelling

/-- **Vertex parity.** Spokes stepping by `2` in `ZMod 3` close up after `n` steps only if `3 ∣ n`. -/
theorem vertex_parity (s : ℕ → ZMod 3) (hstep : ∀ i, s (i + 1) = s i + 2) (n : ℕ)
    (hclose : s n = s 0) : 3 ∣ n := by
  have h : ∀ k, s k = s 0 + 2 * k := by
    intro k; induction k with
    | zero => simp
    | succ k ih => rw [hstep, ih]; push_cast; ring
  have h2 : (2 * n : ZMod 3) = 0 := by
    have := h n; rw [hclose] at this; linear_combination -this
  have h3 : ((2 * n : ℕ) : ZMod 3) = 0 := by push_cast; exact h2
  rw [ZMod.natCast_eq_zero_iff] at h3
  omega

/-- The step rule follows from the face rule: a face reading `(a, a+1, a+2)` anticlockwise with
spokes `a` and `a+2` at its apex. -/
theorem face_gives_step (a : ZMod 3) : a + 1 + 1 = a + 2 := by ring

theorem icosahedron_no_labelling : ¬ 3 ∣ 5 := by decide
theorem bring_lift_no_labelling : ¬ 3 ∣ 5 ∧ ¬ 3 ∣ 10 := by decide

/-- The matching label of an edge of `K₄`. -/
def matchLabel : Fin 4 → Fin 4 → ZMod 3
  | 0, 1 | 1, 0 | 2, 3 | 3, 2 => 0
  | 0, 2 | 2, 0 | 1, 3 | 3, 1 => 1
  | _, _ => 2

/-- The outward-oriented faces of `[0,1,2,3]`. -/
def outwardFaces : List (Fin 4 × Fin 4 × Fin 4) := [(1, 2, 3), (0, 3, 2), (0, 1, 3), (0, 2, 1)]

/-- The cyclic word of edge labels read round a face. -/
def faceWord (f : Fin 4 × Fin 4 × Fin 4) : List (ZMod 3) :=
  [matchLabel f.1 f.2.1, matchLabel f.2.1 f.2.2, matchLabel f.2.2 f.1]

def rotations (w : List (ZMod 3)) : List (List (ZMod 3)) := [w, w.rotate 1, w.rotate 2]

/-- **All four outward faces of the disphenoid read the same cyclic word.** -/
theorem disphenoid_all_faces_same :
    ∀ f ∈ outwardFaces, faceWord f ∈ rotations [0, 1, 2] := by decide

/-- **The mirror reads the reversed word on all four faces.** -/
theorem disphenoid_mirror_all_faces_reversed :
    ∀ f ∈ outwardFaces, faceWord (f.1, f.2.2, f.2.1) ∈ rotations [0, 2, 1] := by decide

open QOU.QTetrahedron.PhotonSixJ Matrix

/-- **The chiral-odd transfer has rank 2.** -/
theorem chiral_odd_rank_two {K : Type*} [Field K] [DecidableEq K] (d u v : K) (h1 : d ^ 2 - 1 ≠ 0)
    (h2 : d ^ 2 - 2 ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0) :
    (F d * diagonal ![0, u, v] * F d).rank = 2 := by
  have hF : IsUnit (F d).det := by
    have := congrArg Matrix.det
      (F_sq d (isUnit_iff_ne_zero.mpr h1) (isUnit_iff_ne_zero.mpr h2))
    rw [det_mul, det_one] at this
    exact isUnit_of_mul_eq_one _ _ this
  rw [rank_mul_eq_left_of_isUnit_det _ _ hF, rank_mul_eq_right_of_isUnit_det _ _ hF,
    rank_diagonal]
  rw [Fintype.card_subtype]
  rw [show (Finset.univ.filter fun i : Fin 3 => ![(0 : K), u, v] i ≠ 0) = {1, 2} by
    ext i; fin_cases i <;> simp [hu, hv]]
  rfl

end QOU.QTetrahedron.ChiralLabelling
