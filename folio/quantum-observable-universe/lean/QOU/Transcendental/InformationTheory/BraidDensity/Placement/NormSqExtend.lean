import QOU.Transcendental.InformationTheory.BraidDensity.Placement.SumExtend

/-!
# norm sq extend

One step of `Placement.lean`.

Archimedean step: T3 `norm_sq_extend`
-/

namespace QOU.InformationTheory

open Finset

variable {ι κ β Y R : Type*} [Fintype ι] [Fintype κ] [Fintype β] [Fintype Y] [Fintype R]

/-- The restriction of a vector along a map of the index sets. -/
def restr (f : κ → ι) (w : EuclideanSpace ℂ ι) : EuclideanSpace ℂ κ := WithLp.toLp 2 (fun u => w (f u))

/-- The extension of a vector by zero along a map of the index sets. -/
noncomputable def extendV (f : κ → ι) (v : EuclideanSpace ℂ κ) : EuclideanSpace ℂ ι :=
  WithLp.toLp 2 (Function.extend f v 0)

theorem norm_sq_extend {f : κ → ι} (hf : Function.Injective f) (v : EuclideanSpace ℂ κ) :
    ‖extendV f v‖ ^ 2 = ‖v‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq, ← sum_extend hf]
  refine sum_congr rfl fun i _ => ?_
  rw [extendV, PiLp.toLp_apply]
  by_cases h : ∃ u, f u = i
  · obtain ⟨u, rfl⟩ := h
    rw [hf.extend_apply, hf.extend_apply]
  · rw [Function.extend_apply' _ _ _ h, Function.extend_apply' _ _ _ h]; simp

end QOU.InformationTheory
