import QOU.Transcendental.QCalculus.ExtendedBloch.FtplusOfTriangle

/-!
# The five-term relation over the upper half plane, and its lifts: `zeroLift_base`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- **The base points.** Over the upper half plane the points `(xᵢ; 0, 0)` satisfy the linear
relations, and the alternating sum of the Rogers dilogarithm vanishes there. -/
theorem zeroLift_base {x y : ℂ} (h : FTplus x y) :
    defect (zeroLift x y) = 0 ∧ altSum (zeroLift x y) = 0 := by
  obtain ⟨hyi, α, β, hα, hβ, hab, rfl⟩ := h.triangle
  have hb1 : 0 < 1 - β := by linarith
  -- the real end point
  let r : ℝ := α / (1 - β) / 2
  have hr0 : 0 < r := by positivity
  have hr1 : r * (1 - β) < α := by
    have : r * (1 - β) = α / 2 := by simp only [r]; field_simp
    linarith
  have hr2 : r < 1 := by nlinarith
  have hxr1 : r < α + β * r := by linarith
  have hxr2 : α + β * r < 1 := by nlinarith
  let c : ℝ → ℂ := fun s => (1 - s) * y + s * r
  have hc0 : c 0 = y := by simp [c]
  have hc1 : c 1 = r := by simp [c]
  have hcx : ((α : ℂ) + β * (r : ℂ)) = ((α + β * r : ℝ) : ℂ) := by push_cast; rfl
  have hmem : ∀ s ∈ Set.Icc (0 : ℝ) 1, Good (α + β * c s) (c s) ∧
      ∀ i, five (α + β * c s) (c s) i ∈ rogersDomain := by
    intro s hs
    rcases eq_or_lt_of_le hs.2 with rfl | hs1
    · rw [hc1, hcx]
      obtain ⟨t, ht, -⟩ := five_ofReal hr0 hxr1 hxr2
      refine ⟨good_ofReal hr0 hxr1 hxr2, fun i => ?_⟩
      rw [(ht i).1]
      exact ofReal_mem_rogersDomain (ht i).2.1 (ht i).2.2
    · have hcs : 0 < (c s).im := by
        have : (c s).im = (1 - s) * y.im := by simp [c]
        rw [this]
        exact mul_pos (by linarith) hyi
      have hf := ftplus_of_triangle hα hβ hab hcs
      exact ⟨hf.1, fun i => ⟨Or.inr (hf.2 i).ne', Or.inl (hf.2 i).ne'⟩⟩
  let γ : ℝ → Fin 5 → ℂ × ℂ × ℂ := fun s => zeroLift (α + β * c s) (c s)
  have hγ : ContinuousOn γ (Set.Icc 0 1) := by
    intro s hs
    refine ContinuousAt.continuousWithinAt (continuousAt_pi.mpr fun i => ?_)
    obtain ⟨hg, hd⟩ := hmem s hs
    have hcc : ContinuousAt (fun s : ℝ => ((α : ℂ) + β * c s, c s)) s := by
      have : Continuous fun s : ℝ => ((α : ℂ) + β * c s, c s) := by
        simp only [c]; fun_prop
      exact this.continuousAt
    have h1 : ContinuousAt (fun s : ℝ => five (α + β * c s) (c s) i) s :=
      ContinuousAt.comp (f := fun s : ℝ => ((α : ℂ) + β * c s, c s))
        (g := fun e : ℂ × ℂ => five e.1 e.2 i)
        (differentiableAt_five (e := ((α : ℂ) + β * c s, c s)) hg i).continuousAt hcc
    have h2 := h1.clog (hd i).1
    have h3 := (continuousAt_const.sub h1).clog (one_sub_mem_slitPlane_iff.mpr (hd i).2)
    exact h1.prodMk (h2.prodMk h3.neg)
  have hT : IsPreconnected (γ '' Set.Icc 0 1) := isPreconnected_Icc.image γ hγ
  have hO : ∀ W ∈ γ '' Set.Icc 0 1, OverFT W := by
    rintro _ ⟨s, hs, rfl⟩
    exact overFT_zeroLift (hmem s hs).1
  have h1T : γ 1 ∈ γ '' Set.Icc 0 1 := ⟨1, by simp, rfl⟩
  have h0T : γ 0 ∈ γ '' Set.Icc 0 1 := ⟨0, by simp, rfl⟩
  have hγ1 : γ 1 = zeroLift ((α + β * r : ℝ) : ℂ) r := by simp only [γ, hc1, hcx]
  have hγ0 : γ 0 = zeroLift (α + β * y) y := by simp only [γ, hc0]
  have hd1 : defect (γ 1) = 0 := by rw [hγ1]; exact defect_ofReal hr0 hxr1 hxr2
  have := propagate hT hO h1T hd1 h0T
  rw [hγ0] at this
  rw [hγ1, altSum_ofReal hr0 hxr1 hxr2] at this
  exact this

end ExtendedBloch
