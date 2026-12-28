import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import MathlibExt.SmoothnessOrder

/-!
# Local automorphisms of a metric and an endomorphism field preserve the connection

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.IsLocalAut.connection`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A smooth metric `g` with its Levi-Civita connection `Γ`, and a smooth endomorphism field `J`,
on an open set `T`. -/
structure Geometry (T : Set E) (g : E → E →L[ℝ] E →L[ℝ] ℝ) (J : E → E →L[ℝ] E)
    (Γ : E → E →L[ℝ] E →L[ℝ] E) : Prop where
  isOpen : IsOpen T
  metric : ContDiffOn ℝ ∞ g T
  endo : ContDiffOn ℝ ∞ J T
  conn : ContDiffOn ℝ ∞ Γ T
  symm : ∀ y ∈ T, ∀ v w, g y v w = g y w v
  pos : ∀ y ∈ T, ∀ v, v ≠ 0 → 0 < g y v v
  torsion : ∀ y ∈ T, ∀ a b, Γ y a b = Γ y b a
  compat : ∀ y ∈ T, ∀ a b c, fderiv ℝ g y a b c = g y (Γ y a b) c + g y b (Γ y a c)

/-- `σ` is near `y` a smooth map that preserves `g` and `J`. -/
def IsLocalAut (T : Set E) (g : E → E →L[ℝ] E →L[ℝ] ℝ) (J : E → E →L[ℝ] E) (σ : E → E) (y : E) :
    Prop :=
  ∀ᶠ z in 𝓝 y, z ∈ T ∧ σ z ∈ T ∧ ContDiffAt ℝ ∞ σ z ∧
    (∀ v w, g (σ z) (fderiv ℝ σ z v) (fderiv ℝ σ z w) = g z v w) ∧
    ∀ v, fderiv ℝ σ z (J z v) = J (σ z) (fderiv ℝ σ z v)

variable {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **Local automorphisms preserve the connection.** -/
theorem IsLocalAut.connection [FiniteDimensional ℝ E] (G : Geometry T g J Γ) {σ : E → E} {y : E}
    (hσ : IsLocalAut T g J σ y) (a b : E) :
    fderiv ℝ (fderiv ℝ σ) y a b + Γ (σ y) (fderiv ℝ σ y a) (fderiv ℝ σ y b) =
      fderiv ℝ σ y (Γ y a b) := by
  obtain ⟨hy, hy', sm, iso, -⟩ := hσ.self_of_nhds
  have dσ := (sm.differentiableAt (by simp)).hasFDerivAt
  have dσ' : HasFDerivAt (fderiv ℝ σ) (fderiv ℝ (fderiv ℝ σ) y) y :=
    ((sm.fderiv_right (m := ∞) (by simp)).differentiableAt (by simp)).hasFDerivAt
  have dg {z : E} (hz : z ∈ T) : HasFDerivAt g (fderiv ℝ g z) z :=
    ((G.metric.contDiffAt (G.isOpen.mem_nhds hz)).differentiableAt (by simp)).hasFDerivAt
  have inj : Function.Injective (fderiv ℝ σ y).toLinearMap := by
    refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
    by_contra h
    have h1 := G.pos y hy v h
    have h2 : fderiv ℝ σ y v = 0 := hv
    rw [← iso, h2, map_zero] at h1
    exact lt_irrefl _ h1
  have sur := LinearMap.injective_iff_surjective.mp inj
  -- the derivative of the invariance of the metric
  have key (a b c : E) : g (σ y) (fderiv ℝ (fderiv ℝ σ) y a b) (fderiv ℝ σ y c) +
      g (σ y) (fderiv ℝ σ y b) (fderiv ℝ (fderiv ℝ σ) y a c) +
      fderiv ℝ g (σ y) (fderiv ℝ σ y a) (fderiv ℝ σ y b) (fderiv ℝ σ y c) =
        fderiv ℝ g y a b c := by
    have h1 : HasFDerivAt (fun z => g (σ z) (fderiv ℝ σ z b) (fderiv ℝ σ z c)) _ y :=
      (((dg hy').comp y dσ).clm_apply (dσ'.clm_apply (hasFDerivAt_const b y))).clm_apply
        (dσ'.clm_apply (hasFDerivAt_const c y))
    have h2 := ((dg hy).clm_apply (hasFDerivAt_const b y)).clm_apply (hasFDerivAt_const c y)
    have h3 := DFunLike.congr_fun (h1.unique (h2.congr_of_eventuallyEq
      (hσ.mono fun z hz => hz.2.2.2.1 b c))) a
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.flip_apply, ContinuousLinearMap.zero_apply, map_zero, zero_add] at h3
    linarith
  let S (a b : E) : E := fderiv ℝ (fderiv ℝ σ) y a b +
    Γ (σ y) (fderiv ℝ σ y a) (fderiv ℝ σ y b) - fderiv ℝ σ y (Γ y a b)
  have S1 (a b : E) : S a b = S b a := by
    have h1 := (sm.isSymmSndFDerivAt (by
      rw [minSmoothness_of_isRCLikeNormedField]; exact two_le_infty)).eq a b
    simp only [S]
    rw [h1, G.torsion _ hy', G.torsion _ hy a b]
  have S2 (a b c : E) : g (σ y) (S a b) (fderiv ℝ σ y c) = -g (σ y) (S a c) (fderiv ℝ σ y b) := by
    have h1 := key a b c
    rw [G.compat _ hy', G.compat _ hy, ← iso, ← iso b] at h1
    simp only [S, map_add, map_sub, ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply]
    rw [G.symm _ hy' _ (fderiv ℝ σ y b), G.symm _ hy' _ (fderiv ℝ σ y b),
      G.symm _ hy' _ (fderiv ℝ σ y b)]
    linarith
  have S3 (a b c : E) : g (σ y) (S a b) (fderiv ℝ σ y c) = 0 := by
    have h1 := S2 a b c
    have h2 := S2 c a b
    have h3 := S2 b c a
    rw [S1 a c] at h1
    rw [S1 c b] at h2
    rw [S1 b a] at h3
    linarith
  have S4 : S a b = 0 := by
    by_contra h
    obtain ⟨c, hc⟩ := sur (S a b)
    have h1 := G.pos _ hy' _ h
    have h2 := S3 a b c
    rw [show fderiv ℝ σ y c = S a b from hc] at h2
    exact h1.ne' h2
  exact sub_eq_zero.mp S4

end MathlibExt.InvariantFrames
