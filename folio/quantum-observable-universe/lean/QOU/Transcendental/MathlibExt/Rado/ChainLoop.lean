/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.CisMemClosedBall
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# The boundary loop of a cycle of arcs

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S6b.

A cycle of `k` directed arcs is run as a loop on `[0, 1]` that spends time `1/k` on each arc.
The loop is continuous, closes, and is injective before it closes, and its image is the union of
the cycle. Comparing it with the unit circle run at constant speed gives a homeomorphism of the
unit circle onto the cycle that sends the `i`-th sector of angle `2π/k` onto the `i`-th arc; by
the Schoenflies theorem it extends to the closed disc.

No axiom, no `sorry`.

The earlier results, one per module, are in `ChainLoop/`.

Archimedean step: T3 `IsCycle.exists_disc`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)

include hs

/-- **The disc of a cycle.** The closed region of a cycle of arcs is the image of the closed unit
disc, with the `i`-th sector of the circle running along the `i`-th arc. -/
theorem IsCycle.exists_disc {ds : List (E × Bool)} (hc : IsCycle p ds) :
    ∃ Ψ : closedBall (0 : ℂ) 1 ≃ₜ ↥(pset p ds ∪ inside (pset p ds)),
      ∀ (i : ℕ) (hi : i < ds.length) (s : ℝ), s ∈ Icc (0 : ℝ) 1 →
        (Ψ ⟨cis ((i + s) * Fan.α ds.length), cis_mem_closedBall _⟩ : Plane) =
          orient p ds[i] s := by
  have hk : (0 : ℝ) < ds.length := by exact_mod_cast hc.length_pos
  obtain ⟨h, hh⟩ := isLoop_circleLoop.exists_homeomorph (isLoop_loop hs hc)
  let φ : sphere (0 : ℂ) 1 ≃ₜ ↥(pset p ds) :=
    sphereHomeo.trans (h.trans (Homeomorph.setCongr (image_loop hs hc)))
  refine ⟨discRegionHomeo (hc.jordan hs) φ, fun i hi s hs01 => ?_⟩
  rw [discRegionHomeo_sphere (hc.jordan hs) φ _ (cis_mem_sphere _)]
  have ht : (i + s) / (ds.length : ℝ) ∈ I := by
    refine ⟨div_nonneg (by have := hs01.1; positivity) hk.le, ?_⟩
    rw [div_le_one hk]
    have : ((i + 1 : ℕ) : ℝ) ≤ ds.length := by exact_mod_cast hi
    push_cast at this; linarith [hs01.2]
  have hcis : cis ((i + s) * Fan.α ds.length) =
      cis (2 * Real.pi * ((i + s) / ds.length)) := by
    congr 1; unfold Fan.α; field_simp
  have hsph : sphereHomeo ⟨cis ((i + s) * Fan.α ds.length), cis_mem_sphere _⟩ =
      ⟨circleLoop ((i + s) / ds.length), mem_image_of_mem _ ht⟩ := by
    apply Subtype.ext
    simp only [sphereHomeo, circleLoop, hcis]
    rfl
  simp only [φ, Homeomorph.trans_apply, hsph]
  exact (hh _ ht).trans (loop_sector hs hc hi hs01.1 hs01.2)

end Chain

end MathlibExt.Rado
