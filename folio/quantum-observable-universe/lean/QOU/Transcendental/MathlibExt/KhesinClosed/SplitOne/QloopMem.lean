import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.IsLoopQloop
import MathlibExt.CurvePieces.Joined

/-!
# The linking number of a loop with a closed orbit: `qloop_mem`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 qloop_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M} (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

include hρ in
/-- The quadrilateral lies on the curves. -/
lemma qloop_mem {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) (A B z : R3) (T : ℝ) (N : ℕ) (y : M) :
    ∀ s ∈ Icc (0 : ℝ) 1, qloop k ρ A B z (g T y) y s ∈ trc g k ρ A B z T N y := by
  have c1 : ∀ x, ρ x 1 = cseg k (tip k ρ x) z 0 := fun x => by rw [cseg_zero, hρ.symm_tip]
  have j1 : brk k ρ A B (g T y) y 1 = rev 1 (ρ y) 0 := by
    rw [brk_one, hρ.symm_tip, rev, sub_zero]
  have j2 : ρ (g T y) 1 = jn (brk k ρ A B (g T y) y) (rev 1 (ρ y)) 0 := by
    rw [jn_zero, brk_zero, hρ.symm_tip]
  have a1 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 2) y
  have a2 := (jn_parts j1 (jn_parts j2 a1).2).1
  have a3 := jn_parts (by rw [cseg_one, cseg_zero]) a2
  have a4 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 1) y
  have a5 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inl 0) y
  have e5 : crv g k ρ A B z T N (Sum.inl 0) y = cone k ρ z y := by
    simp [crv, h0]
  rw [e5] at a5
  refine bdry_mem a3.1 a3.2 ?_ (jn_parts (c1 _) a4).2
  have h1 := rev_mem (jn_parts (c1 _) a5).2
  rw [rev_cseg] at h1
  exact h1

end

end MathlibExt.KhesinClosed
