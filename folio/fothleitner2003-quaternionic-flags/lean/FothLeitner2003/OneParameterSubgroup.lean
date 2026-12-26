import Mathlib.Geometry.Manifold.GroupLieAlgebra
import Mathlib.Geometry.Manifold.IntegralCurve.UniformTime

/-!
# One-parameter subgroups of a Lie group

`exists_oneParameterSubgroup`: for every tangent vector `X` at the identity of a real Lie group there
is a curve `c : ℝ → G` with `c 0 = 1`, `c (s + t) = c s * c t` and velocity `X` at `0`, namely
`c t = exp (t X)`. It is the integral curve through `1` of the left-invariant vector field of `X`.
Local integral curves exist, left translation moves the one through `1` to every point without
changing its interval of definition, and a vector field whose integral curves are defined on a
uniform interval is complete. The homomorphism property is the uniqueness of integral curves.
-/

namespace FothLeitner2003.QuatrissonAction

open Set Filter
open scoped Manifold Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  [LieGroup J (minSmoothness ℝ 3) G]

lemma one_le_three : (1 : WithTop ℕ∞) ≤ minSmoothness ℝ 3 :=
  le_trans (by simp) le_minSmoothness

lemma mdiff_mul_left (g h : G) : MDifferentiableAt J J (g * ·) h :=
  (contMDiff_mul_left (I := J) (n := minSmoothness ℝ 3)).mdifferentiableAt (zero_lt_one.trans_le one_le_three).ne'

lemma mdiff_mul_right (g h : G) : MDifferentiableAt J J (· * g) h :=
  (contMDiff_mul_right (I := J) (n := minSmoothness ℝ 3)).mdifferentiableAt (zero_lt_one.trans_le one_le_three).ne'

/-- Left translation carries the left-invariant vector field to itself. -/
lemma mfderiv_mul_left_invariant (X : GroupLieAlgebra J G) (g h : G) :
    mfderiv J J (g * ·) h (mulInvariantVectorField X h) = mulInvariantVectorField X (g * h) := by
  have key : ∀ k, k = h → mfderiv J J (g * ·) k ∘L mfderiv J J (h * ·) (1 : G) =
      mfderiv J J (g * ·) h ∘L mfderiv J J (h * ·) (1 : G) := by rintro _ rfl; rfl
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := J) (1 : G)
    (mdiff_mul_left (J := J) g (h * 1)) (mdiff_mul_left (J := J) h 1)
  have h2 : (g * ·) ∘ (h * ·) = (g * h * · : G → G) := funext fun x => (mul_assoc g h x).symm
  rw [h2, key _ (mul_one h)] at h1
  exact (DFunLike.congr_fun h1 X).symm

/-- A left translate of an integral curve is an integral curve. -/
lemma translate {X : GroupLieAlgebra J G} {c : ℝ → G} {s : Set ℝ}
    (hc : IsMIntegralCurveOn c (mulInvariantVectorField X) s) (g : G) :
    IsMIntegralCurveOn (fun t => g * c t) (mulInvariantVectorField (I := J) X) s := by
  intro t ht
  have h := (mdiff_mul_left (J := J) g (c t)).hasMFDerivAt.comp_hasMFDerivWithinAt t (hc t ht)
  refine h.congr_mfderiv ?_
  refine ContinuousLinearMap.ext fun a => ?_
  change mfderiv J J (g * ·) (c t) ((a : ℝ) • mulInvariantVectorField X (c t)) =
    (a : ℝ) • mulInvariantVectorField X (g * c t)
  rw [map_smul, mfderiv_mul_left_invariant]

variable [CompleteSpace E] [BoundarylessManifold J G] [T2Space G]

/-- **One-parameter subgroups exist.** -/
theorem exists_oneParameterSubgroup (X : GroupLieAlgebra J G) :
    ∃ c : ℝ → G, c 0 = 1 ∧ (∀ s t, c (s + t) = c s * c t) ∧
      HasMFDerivAt 𝓘(ℝ, ℝ) J c 0 ((1 : ℝ →L[ℝ] ℝ).smulRight X) := by
  haveI : IsManifold J 1 G := IsManifold.of_le (n := minSmoothness ℝ 3) one_le_three
  have hv : ContMDiff J J.tangent 1
      (fun g : G => (⟨g, mulInvariantVectorField X g⟩ : TangentBundle J G)) :=
    (contMDiff_mulInvariantVectorField X).of_le (le_trans (by simp) le_minSmoothness)
  obtain ⟨c₀, h0, hc₀⟩ :=
    exists_isMIntegralCurveAt_of_contMDiffAt_boundaryless (t₀ := 0) (hv.contMDiffAt (x := 1))
  obtain ⟨ε, hε, hc₀⟩ := isMIntegralCurveAt_iff'.1 hc₀
  rw [Real.ball_eq_Ioo, zero_sub, zero_add] at hc₀
  obtain ⟨c, h1, hc⟩ := exists_isMIntegralCurve_of_isMIntegralCurveOn hv hε
    (fun g => ⟨fun t => g * c₀ t, by simp [h0], translate hc₀ g⟩) (1 : G)
  refine ⟨c, h1, fun s t => ?_, ?_⟩
  · have h2 : IsMIntegralCurve (fun t => c s * c t) (mulInvariantVectorField (I := J) X) := by
      rw [isMIntegralCurve_iff_isMIntegralCurveOn] at hc ⊢
      exact translate hc (c s)
    have h3 := isMIntegralCurve_Ioo_eq_of_contMDiff_boundaryless (t₀ := 0) hv (hc.comp_add s) h2
      (by simp [h1])
    have h4 := congrFun h3 t
    simpa [add_comm] using h4
  · have h2 := hc 0
    have h3 : mulInvariantVectorField X (c 0) = (X : E) := by
      rw [h1]
      have : ((1 : G) * ·) = (id : G → G) := funext one_mul
      rw [mulInvariantVectorField, this, mfderiv_id]; rfl
    exact h2.congr_mfderiv (by rw [h3])

end FothLeitner2003.QuatrissonAction
