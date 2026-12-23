import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
import Mathlib.Topology.Homotopy.Contractible

/-!
# An equator is essential in the complement of a point on each side

Let `S` be the unit sphere of a real inner product space `V`, and `p`, `p'` points of `S` on the two
sides of the equator `e = 0`. If the inclusion of the equator in a subset of `S` that misses `p` and
`p'` is null-homotopic, then the equator is contractible
(`MathlibExt.SplitSphere.contractible_of_nullhomotopic`).

**Why.** Project `S` along the line through `p` and `p'` to the hyperplane `e = 0` (`proj`). The
line meets `S` only in `p` and `p'`, so the projection has no zero on the subset
(`eq_or_eq_of_proj_eq_zero`) and can be normalised to a map to the equator. On the equator the
projection is the translation by `-c`, where `c` is the point in which the line meets the
hyperplane. The line passes the inside of the ball there, `‖c‖ < 1` (`norm_cut_lt`), so moving `c`
to `0` deforms the normalised translation to the identity. So the identity of the equator is
null-homotopic when the inclusion is.
-/

set_option autoImplicit false

namespace MathlibExt.SplitSphere

open Metric Set
open scoped unitInterval

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- A point of the line through `p` and `p'` in the hyperplane `e = 0`. -/
noncomputable def cut (e p p' : V) : V := p - (inner ℝ p e / inner ℝ (p - p') e) • (p - p')

/-- The projection along the line through `p` and `p'` to the hyperplane `e = 0`. -/
noncomputable def proj (e p p' x : V) : V := x - p - (inner ℝ (x - p) e / inner ℝ (p - p') e) • (p - p')

theorem inner_proj {e p p' : V} (h : inner ℝ (p - p') e ≠ 0) (x : V) : inner ℝ (proj e p p' x) e = 0 := by
  rw [proj, inner_sub_left, inner_smul_left]
  simp only [conj_trivial]
  rw [div_mul_cancel₀ _ h, sub_self]

theorem proj_of_inner_eq_zero {e p p' x : V} (hx : inner ℝ x e = 0) : proj e p p' x = x - cut e p p' := by
  rw [proj, cut, inner_sub_left, hx, zero_sub, neg_div, neg_smul]; abel

/-- On a sphere the projection vanishes only at `p` and `p'`. -/
theorem eq_or_eq_of_proj_eq_zero {e p p' x : V} (hp : ‖p‖ = 1) (hp' : ‖p'‖ = 1) (hx : ‖x‖ = 1)
    (h : proj e p p' x = 0) : x = p ∨ x = p' := by
  set c := inner ℝ (x - p) e / inner ℝ (p - p') e
  have h1 : x = p + c • (p - p') := by rw [proj, sub_eq_zero] at h; rw [← h]; abel
  have h2 : ‖x‖ ^ 2 = 1 := by rw [hx]; norm_num
  have h3 : ‖p - p'‖ ^ 2 = 2 - 2 * inner ℝ p p' := by rw [norm_sub_sq_real, hp, hp']; ring
  have h4 : inner ℝ p (p - p') = 1 - inner ℝ p p' := by
    rw [inner_sub_right, real_inner_self_eq_norm_sq, hp]; norm_num
  have h5 : c * (c + 1) * ‖p - p'‖ ^ 2 = 0 := by
    rw [h1, norm_add_sq_real, norm_smul, inner_smul_right, hp, mul_pow, Real.norm_eq_abs, sq_abs, h4] at h2
    rw [h3] at h2 ⊢
    linarith
  rcases mul_eq_zero.mp h5 with h6 | h6
  · rcases mul_eq_zero.mp h6 with h7 | h7
    · left; rw [h1, h7, zero_smul, add_zero]
    · right
      have : c = -1 := by linarith
      rw [h1, this, neg_one_smul]; abel
  · left
    have h7 : p - p' = 0 := norm_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h6)
    rw [h1, h7, smul_zero, add_zero]

/-- The line meets the hyperplane inside the ball. -/
theorem norm_cut_lt {e p p' : V} (hp : ‖p‖ = 1) (hp' : ‖p'‖ = 1) (h : 0 < inner ℝ p e)
    (h' : inner ℝ p' e < 0) : ‖cut e p p'‖ < 1 := by
  set c := inner ℝ p e / inner ℝ (p - p') e with hc
  have h1 : inner ℝ (p - p') e = inner ℝ p e - inner ℝ p' e := inner_sub_left _ _ _
  have h2 : 0 < c := by rw [hc, h1]; exact div_pos h (by linarith)
  have h3 : c < 1 := by rw [hc, h1, div_lt_one (by linarith)]; linarith
  have h4 : cut e p p' = (1 - c) • p + c • p' := by
    rw [cut, ← hc, sub_smul, one_smul, smul_sub]; abel
  have hne : p ≠ p' := fun h5 => by rw [h5] at h; linarith
  rw [h4]
  exact norm_combo_lt_of_ne hp.le hp'.le hne (by linarith) h2 (by ring)

/-- **A sphere between two points of a sphere is essential in the complement of these points.** If the inclusion of
the equator `e = 0` of the unit sphere in a set that misses a point on each side is null-homotopic,
then the equator is contractible. -/
theorem contractible_of_nullhomotopic {e p p' : V} (hp : ‖p‖ = 1) (hp' : ‖p'‖ = 1) (h : 0 < inner ℝ p e)
    (h' : inner ℝ p' e < 0) {X : Set V} (hX : ∀ x ∈ X, ‖x‖ = 1 ∧ x ≠ p ∧ x ≠ p')
    (i : C(sphere (0 : (ℝ ∙ e)ᗮ) 1, X)) (hi : ∀ x, ((i x : X) : V) = ((x : (ℝ ∙ e)ᗮ) : V))
    (hn : i.Nullhomotopic) :
    ContractibleSpace (sphere (0 : (ℝ ∙ e)ᗮ) 1) := by
  have hd : inner ℝ (p - p') e ≠ 0 := by rw [inner_sub_left]; linarith
  have h0 : ∀ x : (ℝ ∙ e)ᗮ, inner ℝ (x : V) e = 0 := fun x =>
    Submodule.mem_orthogonal_singleton_iff_inner_left.mp x.2
  have hm : ∀ w : {w : (ℝ ∙ e)ᗮ // w ≠ 0}, ‖(w : (ℝ ∙ e)ᗮ)‖⁻¹ • (w : (ℝ ∙ e)ᗮ) ∈ sphere (0 : (ℝ ∙ e)ᗮ) 1 := fun w => by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr w.2)]
  let nrm : C({w : (ℝ ∙ e)ᗮ // w ≠ 0}, sphere (0 : (ℝ ∙ e)ᗮ) 1) :=
    ⟨fun w => ⟨‖(w : (ℝ ∙ e)ᗮ)‖⁻¹ • (w : (ℝ ∙ e)ᗮ), hm w⟩,
      (((continuous_norm.comp continuous_subtype_val).inv₀ fun w => norm_ne_zero_iff.mpr w.2).smul
        continuous_subtype_val).subtype_mk hm⟩
  let r : C(X, {w : (ℝ ∙ e)ᗮ // w ≠ 0}) :=
    ⟨fun x => ⟨⟨proj e p p' x, Submodule.mem_orthogonal_singleton_iff_inner_left.mpr (inner_proj hd _)⟩, fun h1 => by
      have h2 : proj e p p' (x : V) = 0 := congrArg (Subtype.val : (ℝ ∙ e)ᗮ → V) h1
      obtain ⟨h3, h4, h5⟩ := hX x x.2
      exact (eq_or_eq_of_proj_eq_zero hp hp' h3 h2).elim h4 h5⟩, by unfold proj; fun_prop⟩
  have hcut : cut e p p' ∈ (ℝ ∙ e)ᗮ := by
    rw [Submodule.mem_orthogonal_singleton_iff_inner_left, cut, inner_sub_left, inner_smul_left]
    simp only [conj_trivial]
    rw [div_mul_cancel₀ _ hd, sub_self]
  let c : (ℝ ∙ e)ᗮ := ⟨cut e p p', hcut⟩
  have hc : ‖c‖ < 1 := norm_cut_lt hp hp' h h'
  let F : C(I × sphere (0 : (ℝ ∙ e)ᗮ) 1, {w : (ℝ ∙ e)ᗮ // w ≠ 0}) :=
    ⟨fun z => ⟨(z.2 : (ℝ ∙ e)ᗮ) - (z.1 : ℝ) • c, fun h1 => by
      have h2 : ‖(z.2 : (ℝ ∙ e)ᗮ)‖ = 1 := mem_sphere_zero_iff_norm.mp z.2.2
      rw [sub_eq_zero.mp h1, norm_smul, Real.norm_of_nonneg z.1.2.1] at h2
      nlinarith [z.1.2.1, z.1.2.2, norm_nonneg c]⟩, by fun_prop⟩
  have hid : (ContinuousMap.id (sphere (0 : (ℝ ∙ e)ᗮ) 1)).Homotopic (nrm.comp (r.comp i)) := by
    refine ⟨⟨nrm.comp F, fun x => ?_, fun x => ?_⟩⟩
    · refine Subtype.ext ?_
      have h2 : ‖(x : (ℝ ∙ e)ᗮ)‖ = 1 := mem_sphere_zero_iff_norm.mp x.2
      change ‖(x : (ℝ ∙ e)ᗮ) - (0 : ℝ) • c‖⁻¹ • ((x : (ℝ ∙ e)ᗮ) - (0 : ℝ) • c) = x
      rw [zero_smul, sub_zero, h2, inv_one, one_smul]
    · change nrm (F (1, x)) = nrm (r (i x))
      congr 1
      refine Subtype.ext (Subtype.ext ?_)
      change ((x : (ℝ ∙ e)ᗮ) : V) - (1 : ℝ) • cut e p p' = proj e p p' (i x)
      rw [hi, proj_of_inner_eq_zero (h0 x), one_smul]
  obtain ⟨x, hx⟩ := hn
  have h2 : (nrm.comp (r.comp i)).Homotopic (ContinuousMap.const _ (nrm (r x))) :=
    (ContinuousMap.Homotopic.refl nrm).comp ((ContinuousMap.Homotopic.refl r).comp hx)
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨nrm (r x), hid.trans h2⟩

end MathlibExt.SplitSphere
