/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.BaryLtOne

/-!
# A face of a triangulation with its corners removed: `segment_mem_punctured`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `segment_mem_punctured`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- **The segment from a corner toward the barycentre lies in the face minus its corners**,
except for the corner itself. -/
theorem segment_mem_punctured [Fintype V] (s : Finset V) (hs : 2 ≤ s.card) {v : V} (hv : v ∈ s)
    {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1) :
    (1 - ε) • vertexVec v + ε • bary s ∈ punctured s := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  refine ⟨(convex_convexHull ℝ _) (subset_convexHull ℝ _ (Set.mem_image_of_mem _ hv)) (bary_mem s hne)
    (by linarith) h0.le (by ring), ?_⟩
  rintro ⟨u, -, hpu⟩
  have h := congrFun hpu v
  have hb := bary_lt_one s hs v
  have hbp := bary_pos s hv
  by_cases huv : u = v
  · subst huv
    simp [vertexVec] at h
    nlinarith
  · simp [vertexVec, huv] at h
    nlinarith

end MathlibExt.Rado
