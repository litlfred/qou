import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry.LinkSymmChart

/-!
# The linking number is symmetric: `Link.eq_zero_of_far`

One step towards `Link.symm`; see `LinkSymmetry.lean`.

Archimedean step: T2 Link.eq_zero_of_far
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- A loop in a chart whose domain does not meet the other loop. -/
lemma Link.eq_zero_of_far {μ : ThreeForm I M} {k k' : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (hk' : SmoothChart I k')
    {σ : SignType} (hσ0 : σ ≠ 0) (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ)
    {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source)
    (hak : ∀ t ∈ Icc (0 : ℝ) 1, a t ∈ k'.source) (hbk' : ∀ t ∈ Icc (0 : ℝ) 1, b t ∉ k'.source)
    {n : ℤ} (hn : Link μ a b n) : n = 0 := by
  obtain ⟨cb, h1⟩ := hn.eq_windingNo hk hσ0 hσ hb hbk
  have hac := continuousOn_of_piecewise ha.piecewise
  let F : ℝ → ℝ → M := fun τ s => k'.symm ((1 - τ) • k' (a s))
  have h2 : windingNo k 1 (fun t => k (b t)) (F 0) 1 = windingNo k 1 (fun t => k (b t)) (F 1)
      1 := by
    refine windingNo_deform hk.target cb zero_le_one ?_ (fun τ _ => ?_) fun τ _ s _ t ht => ?_
    · refine hk'.smooth_symm.continuous.comp_continuousOn ?_
      exact ((continuous_const.sub continuous_fst).continuousOn).smul
        ((k'.continuousOn.comp hac hak).comp continuousOn_snd fun p hp => hp.2)
    · simp only [F, ha.closed]
    · rw [k.left_inv (hbk t ht)]
      exact fun h => hbk' t ht (h ▸ hk'.symm_mem _)
  have h3 : F 1 = fun _ => k'.symm 0 := funext fun s => by simp only [F, sub_self, zero_smul]
  rw [h3, windingNo_const_curve] at h2
  have h4 : windingNo k 1 (fun t => k (b t)) (F 0) 1 = windingNo k 1 (fun t => k (b t)) a 1 :=
    windingNo_congr hk.target cb hac (fun s hs t ht => by
      rw [k.left_inv (hbk t ht)]; exact hn.1 s hs t ht) fun s hs => by
        simp only [F, sub_zero, one_smul, k'.left_inv (hak s hs)]
  rw [← h4, h2, mul_zero] at h1
  exact_mod_cast h1

end MathlibExt.KhesinClosed
