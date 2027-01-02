/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.GPush

/-!
# From a cell structure to a triangulation: `continuousOn_G`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `continuousOn_G`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

variable [Nonempty X]

theorem continuousOn_G {s : Finset C.V} (hs : s ∈ C.K) : ContinuousOn C.G (simplex s) := by
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  have h3 := C.three_le f
  have hmem : ∀ x : simplex (t.image (C.ιV f)), C.pull f x ∈ realization (Fan.faces (C.m f) _) :=
    fun x => mem_iUnion₂.2 ⟨t, ht, C.pull_mem_simplex f x.2⟩
  let r : simplex (t.image (C.ιV f)) → closedBall (0 : ℂ) 1 := fun x =>
    (Fan.discHomeo h3).symm ⟨C.pull f x, hmem x⟩
  have hr : Continuous r :=
    (Fan.discHomeo h3).symm.continuous.comp (Continuous.subtype_mk
      ((continuous_pi fun o => continuous_apply _).comp continuous_subtype_val) _)
  have hψ : ∀ x, Fan.ψ (C.m f) (r x : ℂ) = C.pull f x := fun x => by
    rw [← Fan.discHomeo_apply h3, Homeomorph.apply_symm_apply]
  rw [continuousOn_iff_continuous_domRestrict]
  have heq : (simplex (t.image (C.ιV f))).domRestrict C.G = fun x => C.Φ f (r x : ℂ) := by
    funext x
    have hrx : ‖(r x : ℂ)‖ ≤ 1 := mem_closedBall_zero_iff.1 (r x).2
    simp only [domRestrict_apply]
    rw [← C.G_push f hrx, hψ, C.push_pull f x.2]
  rw [heq]
  exact (C.Φ_cont f).comp_continuous (continuous_subtype_val.comp hr) fun x => (r x).2

end CellStructure

end MathlibExt.Rado
