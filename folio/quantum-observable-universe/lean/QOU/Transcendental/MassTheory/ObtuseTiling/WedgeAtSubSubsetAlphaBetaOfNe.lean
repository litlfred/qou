import QOU.Transcendental.MassTheory.ObtuseTiling.InscribedTriangleSubsetObtuseWedgesOfNe

/-!
# `ObtuseTiling`, step 8 of 20: `wedgeAt_sub_subset_alphaBeta_of_ne`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 wedgeAt_sub_subset_alphaBeta_of_ne
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **The subtracted wedge sits inside the union it is subtracted from** — off
the same single edge line.

Without this the set difference `(W_α ∪ W_β) \ W_sub` would be arithmetically
smaller than Milnor's signed sum `W_α + W_β − W_sub`: subtracting a set removes
only the part that was there.  With it, the two agree, and the volume identity
can be read off by additivity rather than by a signed-measure argument.

The proof is the two certificates read BACKWARDS.  `W_sub` is an *acute* wedge —
its half-angle is `π − γ ∈ (0, π/2)` precisely because `γ` is obtuse — so
`wedgeAt_lower` / `_upper` give it the same two cone bounds the triangle has,
`perp_{t+2γ} > 0` and `perp_t < 0`.  What it has instead of the triangle's
`γ`-chord is the OPPOSITE inequality `⟨w,u_{t+γ}⟩ > R cos γ`, and feeding that
sign into

    cos γ·(α-chord slack) = cos α·(γ-chord slack) − perp_{t+2γ}·sin β
    cos γ·(β-chord slack) = perp_t·sin α + cos β·(γ-chord slack)

makes both left sides negative, hence — `cos γ` being negative — both chord
slacks positive.  So a point of `W_sub` satisfies the `α`- and `β`-chords even
though it fails the `γ`-chord, which is exactly the geometry of a circumcentre
that has left the triangle across one edge. -/
theorem wedgeAt_sub_subset_alphaBeta_of_ne {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π)
    {w : ℝ × ℝ} (hw : w ∈ wedgeAt R (t + γ + π) (π - γ))
    (hz : -(w.1 * Real.sin (t + (2 * γ + 2 * α)))
            + w.2 * Real.cos (t + (2 * γ + 2 * α)) ≠ 0) :
    w ∈ wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β := by
  obtain ⟨hα, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  have hπ : 0 < π := Real.pi_pos
  have hsα : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi hα0 (by linarith)
  have hsβ : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi hβ0 (by linarith)
  have hcα : 0 < Real.cos α := Real.cos_pos_of_mem_Ioo ⟨by linarith, hα⟩
  have hcβ : 0 < Real.cos β := Real.cos_pos_of_mem_Ioo ⟨by linarith, hβ⟩
  have hcγ : Real.cos γ < 0 := Real.cos_neg_of_pi_div_two_lt_of_lt hγ (by linarith)
  -- `W_sub` is acute: its half-angle is `π − γ`, and `γ` obtuse puts it under `π/2`
  have hψ0 : 0 < π - γ := by linarith
  have hψ : π - γ < π / 2 := by linarith
  -- the two cone bounds, from `W_sub`'s own edges
  have hy : 0 < -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) := by
    have h := wedgeAt_lower hψ0 hψ w hw
    rwa [show t + γ + π - (π - γ) = t + 2 * γ by ring] at h
  have hx : -(w.1 * Real.sin t) + w.2 * Real.cos t < 0 := by
    have h := wedgeAt_upper hψ0 hψ w hw
    rwa [show t + γ + π + (π - γ) = t + 2 * π by ring,
      Real.sin_add_two_pi, Real.cos_add_two_pi] at h
  -- and the REVERSED γ-chord, which is `W_sub`'s own chord condition
  have hA : R * Real.cos γ
      - (w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ)) < 0 := by
    have hs := hw.1
    rw [show Real.cos (t + γ + π) = -Real.cos (t + γ) by simp [Real.cos_add],
      show Real.sin (t + γ + π) = -Real.sin (t + γ) by simp [Real.sin_add],
      show Real.cos (π - γ) = -Real.cos γ by simp [Real.cos_pi_sub]] at hs
    linarith
  -- the α-chord, from the second certificate
  have hB : 0 < R * Real.cos α
      - (w.1 * Real.cos (t + 2 * γ + α) + w.2 * Real.sin (t + 2 * γ + α)) := by
    have hcert := perp_second_certificate (R := R) (t := t) hsum w
    nlinarith [mul_neg_of_pos_of_neg hcα hA, mul_pos hy hsβ]
  -- the β-chord, from the first
  have hC : 0 < R * Real.cos β
      - (w.1 * Real.cos (t + 2 * γ + 2 * α + β)
          + w.2 * Real.sin (t + 2 * γ + 2 * α + β)) := by
    have hcert := perp_start_certificate (R := R) (t := t) hsum w
    nlinarith [mul_neg_of_neg_of_pos hx hsα, mul_neg_of_pos_of_neg hcβ hA]
  rcases hz.lt_or_gt with hzs | hzs
  · refine Or.inl (mem_wedgeAt_of_halfplanes hα0 hα (by linarith) ?_ ?_)
    · rw [show t + 2 * γ + α + α = t + (2 * γ + 2 * α) by ring]; exact hzs
    · rw [show t + 2 * γ + α - α = t + 2 * γ by ring]; exact hy
  · refine Or.inr (mem_wedgeAt_of_halfplanes hβ0 hβ (by linarith) ?_ ?_)
    · rw [show t + 2 * γ + 2 * α + β + β = t + 2 * π by linarith,
        Real.sin_add_two_pi, Real.cos_add_two_pi]
      exact hx
    · rw [show t + 2 * γ + 2 * α + β - β = t + (2 * γ + 2 * α) by ring]; exact hzs

end QOU.Archimedean.HyperbolicVolume
