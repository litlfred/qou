import FothLeitner2003.HP1LieGroup
import FothLeitner2003.UnitaryLieGroup

/-!
# The Lie group `Sp(n)`

The quaternionic matrices with `g* = ` conjugate transpose are a finite-dimensional real star algebra
with positive involution, so `UnitaryLieGroup` makes `Sp(n) = {g | g g* = 1}` a Lie group modelled on
the skew-Hermitian matrices. `isSp_val`: its inclusion in the matrices satisfies `IsSp`, the hypothesis
on `Sp(n)` in `prop_4_1_sp2` and `prop_5_4_sp`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §2.
-/

set_option autoImplicit false

namespace FothLeitner2003.SpLieGroup

open BruhatQuatrisson QuatrissonAction Quaternion UnitaryLie
open scoped Manifold ContDiff

attribute [local instance] Matrix.normedAddCommGroup Matrix.normedSpace

variable {n : ℕ}

/-- The quaternionic matrices with the supremum norm. -/
noncomputable instance matRing : NormedAddRing (Mat ℝ n) :=
  { (inferInstance : Ring (Mat ℝ n)), Matrix.normedAddCommGroup with
    dist_eq := fun x y => dist_eq_norm x y }

lemma re_sum {ι : Type*} (s : Finset ι) (f : ι → ℍ[ℝ]) : (∑ i ∈ s, f i).re = ∑ i ∈ s, (f i).re :=
  map_sum (AddMonoidHom.mk' (fun q : ℍ[ℝ] => q.re) fun _ _ => rfl) f s

lemma star_mul_self_diag (a : Matrix (Fin n) (Fin n) ℍ[ℝ]) (j : Fin n) :
    ((a.conjTranspose * a) j j).re = ∑ i, normSq (a i j) := by
  rw [Matrix.mul_apply, re_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Matrix.conjTranspose_apply, star_mul_self]; rfl

lemma eq_zero_of_star_mul_self_add (a b : Matrix (Fin n) (Fin n) ℍ[ℝ])
    (h : a.conjTranspose * a + b.conjTranspose * b = 0) : a = 0 := by
  ext1 i j
  have h1 : ((a.conjTranspose * a) j j + (b.conjTranspose * b) j j).re = 0 :=
    congrArg (fun q : ℍ[ℝ] => q.re) (congrFun (congrFun h j) j)
  rw [Quaternion.re_add, star_mul_self_diag, star_mul_self_diag] at h1
  have h2 : ∑ i, normSq (a i j) = 0 := ((add_eq_zero_iff_of_nonneg
    (Finset.sum_nonneg fun i _ => normSq_nonneg) (Finset.sum_nonneg fun i _ => normSq_nonneg)).1 h1).1
  exact normSq_eq_zero.1 ((Finset.sum_eq_zero_iff_of_nonneg fun i _ => normSq_nonneg).1 h2 i
    (Finset.mem_univ i))

lemma smul_mul' (r : ℝ) (a b : Matrix (Fin n) (Fin n) ℍ[ℝ]) : (r • a) * b = r • (a * b) :=
  Matrix.smul_mul r a b

lemma mul_smul' (r : ℝ) (a b : Matrix (Fin n) (Fin n) ℍ[ℝ]) : a * (r • b) = r • (a * b) :=
  Matrix.mul_smul a r b

lemma conjTranspose_smul' (r : ℝ) (a : Matrix (Fin n) (Fin n) ℍ[ℝ]) :
    (r • a).conjTranspose = r • a.conjTranspose := by
  ext1 i j; exact Quaternion.star_smul r (a j i)

instance : RealStar (Mat ℝ n) where
  smul_mul := smul_mul'
  mul_smul := mul_smul'
  star_smul := conjTranspose_smul'
  pos := eq_zero_of_star_mul_self_add

/-- The Lie group `Sp(n)`. -/
abbrev SpG (n : ℕ) : Type := U (Mat ℝ n)

/-- **The hypotheses on `Sp(n)` are met by `Sp(n)`.** -/
theorem isSp_val : IsSp 𝓘(ℝ, skew (Mat ℝ n)) n (val (Mat ℝ n)) where
  injective := val_injective
  range g := ⟨by rintro ⟨h, rfl⟩; exact val_mul_star h, fun h => ⟨mkG g h, rfl⟩⟩
  smooth := contMDiff_val
  injective_deriv := by
    rw [hasMFDerivAt_val.mfderiv]
    intro (v : skew (Mat ℝ n)) (w : skew (Mat ℝ n)) h
    have h1 : (2 : ℝ) • (v : Mat ℝ n) = (2 : ℝ) • (w : Mat ℝ n) := h
    exact Subtype.ext (smul_right_injective (Mat ℝ n) two_ne_zero h1)
  range_deriv X := by
    rw [hasMFDerivAt_val.mfderiv]
    constructor
    · rintro ⟨v, rfl⟩
      exact mem_skew.1 ((skew (Mat ℝ n)).smul_mem (2 : ℝ) v.2)
    · intro h
      refine ⟨(⟨(1 / 2 : ℝ) • X, (skew (Mat ℝ n)).smul_mem _ (mem_skew.2 h)⟩ : skew (Mat ℝ n)), ?_⟩
      change (2 : ℝ) • ((1 / 2 : ℝ) • X) = X
      rw [smul_smul]; norm_num

end FothLeitner2003.SpLieGroup
