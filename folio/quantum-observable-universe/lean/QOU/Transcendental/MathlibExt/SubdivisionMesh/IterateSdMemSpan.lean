import QOU.Transcendental.MathlibExt.SubdivisionMesh.SdMemSpan

/-!
# SubdivisionMesh: `iterate_sd_mem_span`

* `iterate_sd_mem_span`

Archimedean step: T3 `iterate_sd_mem_span`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

theorem iterate_sd_mem_span (N : ℕ) (v : Fin (m + 1) → simplex.{u} n) (δ : ℝ)
    (h : ∀ a b i, coord (v a) i - coord (v b) i ≤ δ) :
    (SSet.indiscrete.sd k (centre n) m)^[N] (SSet.single v) ∈ Submodule.span k
      (SSet.single '' setOf fun w : Fin (m + 1) → simplex.{u} n =>
        ∀ a b i, coord (w a) i - coord (w b) i ≤ (m / (m + 1)) ^ N * δ) := by
  induction N with
  | zero => exact Submodule.subset_span ⟨v, fun a b i => by simpa using h a b i, rfl⟩
  | succ N ih =>
    rw [Function.iterate_succ_apply']
    have := Submodule.mem_map_of_mem (f := SSet.indiscrete.sd k (centre n) m) ih
    rw [Submodule.map_span] at this
    refine Submodule.span_le.mpr ?_ this
    rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
    refine Submodule.span_mono (Set.image_mono ?_) (sd_mem_span w _ hw)
    intro x hx a b i
    refine (hx.1 a b i).trans_eq ?_
    rw [pow_succ', mul_assoc]

end TopCat
