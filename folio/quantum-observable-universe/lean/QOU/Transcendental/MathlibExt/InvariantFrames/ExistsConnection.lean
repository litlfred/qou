import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.InvariantFrames.Koszul

/-!
# The Levi-Civita connection of a metric on an open set

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. The connection is given by the
Koszul formula.

Archimedean step: T3 `MathlibExt.InvariantFrames.exists_connection`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- **The Levi-Civita connection of a smooth metric is smooth.** -/
theorem exists_connection {g : E → E →L[ℝ] E →L[ℝ] ℝ} {T : Set E} (hT : IsOpen T)
    (hg : ContDiffOn ℝ ∞ g T) (symm : ∀ y ∈ T, ∀ v w, g y v w = g y w v)
    (pos : ∀ y ∈ T, ∀ v, v ≠ 0 → 0 < g y v v) :
    ∃ Γ : E → E →L[ℝ] E →L[ℝ] E, ContDiffOn ℝ ∞ Γ T ∧ ∀ y ∈ T, (∀ a b, Γ y a b = Γ y b a) ∧
      ∀ a b c, fderiv ℝ g y a b c = g y (Γ y a b) c + g y b (Γ y a c) := by
  have hgy (y) (hy : y ∈ T) : ContDiffAt ℝ ∞ g y := hg.contDiffAt (hT.mem_nhds hy)
  have dsymm (y) (hy : y ∈ T) (a v w : E) : fderiv ℝ g y a v w = fderiv ℝ g y a w v := by
    have dg := ((hgy y hy).differentiableAt (by simp)).hasFDerivAt
    have h2 (v w : E) := (dg.clm_apply (hasFDerivAt_const v y)).clm_apply (hasFDerivAt_const w y)
    have h3 := (h2 v w).unique ((h2 w v).congr_of_eventuallyEq (by
      filter_upwards [hT.mem_nhds hy] with z hz using symm z hz v w))
    simpa using DFunLike.congr_fun h3 a
  obtain ⟨Γ, h1, kos⟩ := exists_koszul hT hg symm pos
  refine ⟨Γ, h1, fun y hy => ⟨fun u v => ?_, fun u v c => ?_⟩⟩
  · have inj : ∀ v, g y v = 0 → v = 0 := fun v hv => by
      by_contra h
      have h1 := pos y hy v h
      rw [hv] at h1
      exact lt_irrefl _ h1
    refine sub_eq_zero.mp (inj _ (ContinuousLinearMap.ext fun c => ?_))
    have h1 := kos y hy u v c
    have h2 := kos y hy v u c
    have h3 := dsymm y hy c u v
    rw [map_sub]
    change g y (Γ y u v) c - g y (Γ y v u) c = 0
    linarith
  · have h1 := kos y hy u v c
    have h2 := kos y hy u c v
    have h3 := dsymm y hy u c v
    rw [symm y hy v]
    linarith

end MathlibExt.InvariantFrames
