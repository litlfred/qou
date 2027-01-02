import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnSymm

/-!
# BoxIsotopy, step 9 of 16: `exists_cutoff`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 exists_cutoff
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- A smooth Hamiltonian can be cut off: it is unchanged near the compact set `C` and zero near the closed
set `F`. -/
theorem exists_cutoff {C F : Set (ℝ × ℝ)} (hC : IsCompact C) (hF : IsClosed F) (hd : Disjoint C F)
    {g : ℝ × ℝ → ℝ} (hg : ContDiff ℝ ∞ g) :
    ∃ h, Good h ∧ (∀ p ∈ C, field h p = field g p) ∧ ∀ p ∈ F, field h p = 0 := by
  obtain ⟨K, hK, hCK, hKF⟩ := exists_compact_between hC hF.isOpen_compl hd.subset_compl_right
  obtain ⟨f, hf1, hf0, -⟩ := exists_contMDiffMap_one_nhds_of_subset_interior (n := (⊤ : ℕ∞)) (𝓘(ℝ, ℝ × ℝ)) hC.isClosed hCK
  have hfs : ContDiff ℝ ∞ f := f.contMDiff.contDiff
  have hsupp : HasCompactSupport fun p => f p * g p :=
    HasCompactSupport.intro hK fun p hp => by simp [hf0 p hp]
  refine ⟨fun p => f p * g p, ⟨hfs.mul hg, hsupp⟩, fun p hp => ?_, fun p hp => ?_⟩
  · have : (fun p => f p * g p) =ᶠ[𝓝 p] g := by
      filter_upwards [hf1.filter_mono (nhds_le_nhdsSet hp)] with x hx
      simp [hx]
    simp only [field, this.fderiv_eq]
  · have : (fun p => f p * g p) =ᶠ[𝓝 p] fun _ => 0 := by
      filter_upwards [hK.isClosed.isOpen_compl.mem_nhds fun h => hKF h hp] with x hx
      simp [hf0 x hx]
    simp [field, this.fderiv_eq]

end MathlibExt.BoxIsotopy

end
