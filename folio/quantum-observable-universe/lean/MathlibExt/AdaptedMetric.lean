import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.VectorBundle.Riemannian

/-!
# The metric with a given dual pair, in a trivialisation

In a trivialisation with coordinates `c i`, `a ⊗ a + ∑ i, f i ⊗ f i` with `f i = c i - c i (R) a` is a positive
definite symmetric form `G` with `G (R, ·) = a`. The global metric is in
`QOU/Transcendental/MathlibExt/ReebFlow/AdaptedMetric/`.
-/

set_option autoImplicit false

open Bundle Set Topology Manifold ContDiff Bornology

noncomputable section

namespace MathlibExt.AdaptedMetric

section model

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {ι : Type*} [Fintype ι]
  (b : Module.Basis ι ℝ F) [FiniteDimensional ℝ F]

/-- The coordinate forms. -/
def co (i : ι) : F →L[ℝ] ℝ := (b.coord i).toContinuousLinearMap

/-- The coordinate forms, corrected so that they vanish on `r`. -/
def corr (p : (F →L[ℝ] ℝ) × F) (i : ι) : F →L[ℝ] ℝ := co b i - co b i p.2 • p.1

/-- The metric `a ⊗ a + ∑ i, f i ⊗ f i` on the model space. -/
def G (p : (F →L[ℝ] ℝ) × F) : F →L[ℝ] F →L[ℝ] ℝ :=
  p.1.smulRight p.1 + ∑ i, (corr b p i).smulRight (corr b p i)

theorem G_apply (p : (F →L[ℝ] ℝ) × F) (u w : F) :
    G b p u w = p.1 u * p.1 w + ∑ i, corr b p i u * corr b p i w := by
  simp [G, ContinuousLinearMap.sum_apply]

theorem contDiff_G : ContDiff ℝ ∞ (G b) := by
  have hc : ∀ i, ContDiff ℝ ∞ fun p : (F →L[ℝ] ℝ) × F => corr b p i := fun i =>
    contDiff_const.sub (((co b i).contDiff.comp contDiff_snd).smul contDiff_fst)
  have hs : ∀ {f : (F →L[ℝ] ℝ) × F → F →L[ℝ] ℝ}, ContDiff ℝ ∞ f →
      ContDiff ℝ ∞ fun p => (f p).smulRight (f p) := fun hf => hf.smulRight hf
  exact (hs contDiff_fst).add (ContDiff.sum fun i _ => hs (hc i))

variable {p : (F →L[ℝ] ℝ) × F}

theorem G_symm (u w : F) : G b p u w = G b p w u := by
  simp only [G_apply, mul_comm]

theorem G_left (hp : p.1 p.2 = 1) (w : F) : G b p p.2 w = p.1 w := by
  have : ∀ i, corr b p i p.2 = 0 := fun i => by simp [corr, hp]
  simp [G_apply, this, hp]

theorem G_pos {u : F} (hu : u ≠ 0) : 0 < G b p u u := by
  rw [G_apply]
  have h0 : 0 ≤ ∑ i, corr b p i u * corr b p i u := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  rcases eq_or_ne (p.1 u) 0 with h | h
  · refine lt_of_le_of_ne (add_nonneg (mul_self_nonneg _) h0) fun h1 => hu ?_
    have h2 : ∑ i, corr b p i u * corr b p i u = 0 := by rw [h] at h1; linarith
    rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg _] at h2
    refine b.repr.map_eq_zero_iff.1 (Finsupp.ext fun i => ?_)
    have := mul_self_eq_zero.1 (h2 i (Finset.mem_univ i))
    simpa [corr, h, co] using this
  · exact add_pos_of_pos_of_nonneg (mul_self_pos.2 h) h0

end model

/-- The pullback of a bilinear form along a linear map. -/
def pull {A B : Type*} [AddCommGroup A] [Module ℝ A] [TopologicalSpace A] [IsTopologicalAddGroup A]
    [ContinuousSMul ℝ A] [AddCommGroup B] [Module ℝ B] [TopologicalSpace B] [IsTopologicalAddGroup B]
    [ContinuousSMul ℝ B] (g : B →L[ℝ] B →L[ℝ] ℝ) (L : A →L[ℝ] B) : A →L[ℝ] A →L[ℝ] ℝ :=
  (ContinuousLinearMap.precomp ℝ L).comp (g.comp L)

theorem pull_apply {A B : Type*} [AddCommGroup A] [Module ℝ A] [TopologicalSpace A]
    [IsTopologicalAddGroup A] [ContinuousSMul ℝ A] [AddCommGroup B] [Module ℝ B] [TopologicalSpace B]
    [IsTopologicalAddGroup B] [ContinuousSMul ℝ B] (g : B →L[ℝ] B →L[ℝ] ℝ) (L : A →L[ℝ] B) (v w : A) :
    pull g L v w = g (L v) (L w) := rfl

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [SigmaCompactSpace M] [T2Space M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  {V : M → Type*} [TopologicalSpace (TotalSpace F V)] [∀ x, TopologicalSpace (V x)]
  [∀ x, AddCommGroup (V x)] [∀ x, Module ℝ (V x)] [∀ x, IsTopologicalAddGroup (V x)]
  [∀ x, ContinuousSMul ℝ (V x)] [FiberBundle F V] [VectorBundle ℝ F V] [ContMDiffVectorBundle ∞ F V I]

end MathlibExt.AdaptedMetric
