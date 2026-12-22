import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Skew operators as sums of brackets of plane rotations

For orthonormal `a`, `b`, `c` the bracket of `a ∧ c` and `c ∧ b` is `a ∧ b`, and a skew operator is
half the sum of its coordinates times the generators of the coordinate planes.

Archimedean step: T3 `skew_eq_sum_brackets`
-/

namespace QOU.InformationTheory

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The operator `v ↦ ⟨b, v⟩ a - ⟨a, v⟩ b`, the generator of rotations in the plane of `a` and
`b`. -/
noncomputable def wedgeOp (a b : E) : E →L[ℝ] E :=
  (innerSL ℝ b).smulRight a - (innerSL ℝ a).smulRight b

/-- In dimension at least three, a skew operator is a combination of brackets of rotation generators
in coordinate planes, with its own coordinates as coefficients. Here `third i j` is an index
different from `i` and `j`. -/
theorem skew_eq_sum_brackets [CompleteSpace E] {ι : Type*} [Fintype ι] (e : OrthonormalBasis ι ℝ E)
    {third : ι → ι → ι} (h1 : ∀ i j, third i j ≠ i) (h2 : ∀ i j, third i j ≠ j) {X : E →L[ℝ] E}
    (hX : star X = -X) :
    X = ∑ p : ι × ι, (1 / 2 * inner ℝ (e p.1) (X (e p.2))) •
      (wedgeOp (e p.1) (e (third p.1 p.2)) * wedgeOp (e (third p.1 p.2)) (e p.2) -
        wedgeOp (e (third p.1 p.2)) (e p.2) * wedgeOp (e p.1) (e (third p.1 p.2))) := by
  have wedgeOp_apply : ∀ a b v : E, wedgeOp a b v = inner ℝ b v • a - inner ℝ a v • b :=
    fun _ _ _ => rfl
  -- the bracket of `a ∧ c` and `c ∧ b` is `a ∧ b` when `c` is a unit vector orthogonal to both
  have hbr : ∀ {a b c : E}, inner ℝ c c = (1 : ℝ) → inner ℝ a c = (0 : ℝ) → inner ℝ b c = (0 : ℝ) →
      wedgeOp a c * wedgeOp c b - wedgeOp c b * wedgeOp a c = wedgeOp a b := by
    intro a b c hc ha hb
    have ha' : inner ℝ c a = (0 : ℝ) := by rw [real_inner_comm]; exact ha
    have hb' : inner ℝ c b = (0 : ℝ) := by rw [real_inner_comm]; exact hb
    ext1 v
    change wedgeOp a c (wedgeOp c b v) - wedgeOp c b (wedgeOp a c v) = wedgeOp a b v
    simp only [wedgeOp_apply, inner_sub_right, inner_smul_right, hc, ha, hb, ha', hb',
      real_inner_comm a b]
    module
  have he : ∀ i j : ι, i ≠ j → inner ℝ (e i) (e j) = (0 : ℝ) := fun i j h => e.orthonormal.2 h
  simp only [fun p : ι × ι => hbr (a := e p.1) (b := e p.2) (c := e (third p.1 p.2))
    (by rw [real_inner_self_eq_norm_sq, e.orthonormal.1, one_pow]) (he _ _ (h1 _ _).symm)
    (he _ _ (h2 _ _).symm)]
  have key : ∀ (Y : E →L[ℝ] E) (v : E),
      ∑ i, ∑ j, (inner ℝ (e i) (Y (e j)) * inner ℝ (e j) v) • e i = Y v := by
    intro Y v
    have h : ∀ i, ∑ j, (inner ℝ (e i) (Y (e j)) * inner ℝ (e j) v) • e i =
        inner ℝ (e i) (Y v) • e i := by
      intro i
      rw [← Finset.sum_smul]; congr 1
      have := e.sum_inner_mul_inner (ContinuousLinearMap.adjoint Y (e i)) v
      simpa only [ContinuousLinearMap.adjoint_inner_left] using this
    simp only [h]
    exact e.sum_repr' (Y v)
  have hsk : ∀ i j, inner ℝ (e i) (X (e j)) = -(inner ℝ (e j) (X (e i)) : ℝ) := by
    intro i j
    have h1 : inner ℝ (star X (e i)) (e j) = (inner ℝ (e i) (X (e j)) : ℝ) :=
      ContinuousLinearMap.adjoint_inner_left X (e j) (e i)
    rw [hX, ContinuousLinearMap.neg_apply, inner_neg_left, real_inner_comm] at h1
    exact h1.symm
  ext1 v
  rw [ContinuousLinearMap.sum_apply, Fintype.sum_prod_type]
  have h1 := key X v
  have h2 : ∑ i, ∑ j, (inner ℝ (e i) (X (e j)) * inner ℝ (e i) v) • e j = -(X v) := by
    rw [Finset.sum_comm, ← h1, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hsk j i]; module
  calc X v = (1 / 2 : ℝ) • X v - (1 / 2 : ℝ) • (-(X v)) := by module
    _ = _ := by
      rw [← h2]
      nth_rewrite 1 [← h1]
      simp only [Finset.smul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      rw [ContinuousLinearMap.smul_apply, wedgeOp_apply]
      module
end QOU.InformationTheory
