import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.MeasCrv

/-!
# Almost all pairs of closed orbits do not meet

The orbit of `x`, the paths to a point of the chart, and the path through a middle point are
finitely many curves (`crv`). For almost all pairs `(x, y)` the curves of `x` and of `y` do not meet
(`ae_apart_crv`).

Archimedean step: T2 ae_apart_crv curve meets the orbits of a null set of points
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
variable [BorelSpace M] [CompactSpace M] [IsFiniteMeasure ν]
variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
  {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
include hI hμ hν hk hρ h hg

/-- **The curves of almost all pairs of points do not meet.** -/
theorem ae_apart_crv {A B z₁ z₂ : R3} (hz : z₁ ≠ z₂) {T₁ T₂ : ℝ}
    (b₁ : ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1,
      chord (tip k ρ (g T₁ x)) (mid A B (tip k ρ x)) (tip k ρ x) t ≠ z₂)
    (b₂ : ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1,
      chord (tip k ρ (g T₂ x)) (mid A B (tip k ρ x)) (tip k ρ x) t ≠ z₁)
    (bb : ∀ᵐ p ∂(ν.prod ν), ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        chord (tip k ρ (g T₁ p.1)) (mid A B (tip k ρ p.1)) (tip k ρ p.1) s ≠
          chord (tip k ρ (g T₂ p.2)) (mid A B (tip k ρ p.2)) (tip k ρ p.2) t) (N₁ N₂ : ℕ) :
    ∀ᵐ p ∂(ν.prod ν), ∀ i j,
        Apart (crv g k ρ A B z₁ T₁ N₁ i p.1) (crv g k ρ A B z₂ T₂ N₂ j p.2) := by
  have hinj : ∀ p q : R3, p ≠ q → k.symm p ≠ k.symm q := fun p q hpq e => hpq (by
    rw [← k.right_inv (x := p) (by rw [hk.target]; trivial), e,
      k.right_inv (by rw [hk.target]; trivial)])
  have hm := hinj _ _ hz
  have hp := flow_pres h hν hg
  have mc : ∀ z s, Misses I ν (k.symm z) fun x => cone k ρ z (g s x) := fun z s =>
    Misses.comp (fun e he hm => (fam_cone_leg hI hμ hν hk hρ z).misses () e he hm) (hp s)
  have mρ : ∀ m s, Misses I ν m fun x => ρ (g s x) := fun m s =>
    Misses.comp (fun e he hm => (hρ.fam m).misses () e he hm) (hp s)
  have mρ0 : ∀ m, Misses I ν m ρ := fun m e he hm => (hρ.fam m).misses () e he hm
  have av : ∀ z z' T, z ≠ z' → (∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1,
      chord (tip k ρ (g T x)) (mid A B (tip k ρ x)) (tip k ρ x) t ≠ z) → ∀ N i,
        ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, crv g k ρ A B z' T N i x t ≠ k.symm z := by
    intro z z' T hzz hb N i
    have hzz' := hinj _ _ hzz
    rcases i with j | i
    · exact (mc z' _).avoid hzz'
    · fin_cases i
      · exact (misses_orb hν h hg (k.symm z') T).avoid hzz'
      · exact (mc z' _).avoid hzz'
      · filter_upwards [hb, (mρ (k.symm z') T).avoid hzz', (mρ0 (k.symm z')).avoid hzz']
          with x h1 h2 h3 t ht
        exact apart_midPath (e := fun _ => k.symm z) (fun s hs _ _ => h2 s hs)
          (fun s hs _ _ => by rw [brk_eq]; exact hinj _ _ (h1 s hs)) (fun s hs _ _ => h3 s hs)
            t ht 0 ⟨le_rfl, zero_le_one⟩
  have sm : ∀ z T N i x, PiecewiseC1 I (crv g k ρ A B z T N i x) 1 := fun z T N i x =>
    smooth_crv hk hρ h hg A B z T N i x
  have ms : ∀ z T N i, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => crv g k ρ A B z T N i x t :=
    fun z T N i t ht => meas_crv hI hμ hν hk hρ h hg A B z T N i t ht
  have cc : ∀ z T N i x, ContinuousOn (crv g k ρ A B z T N i x) (Icc 0 1) := fun z T N i x =>
    continuousOn_of_piecewise (sm z T N i x)
  -- the first curve misses
  have key1 : ∀ c : M → ℝ → M, Misses I ν (k.symm z₁) c → (∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x =>
      c x t) → (∀ x, ContinuousOn (c x) (Icc 0 1)) → ∀ j, ∀ᵐ p ∂(ν.prod ν),
        Apart (c p.1) (crv g k ρ A B z₂ T₂ N₂ j p.2) := fun c hc h1 h2 j =>
    (ae_apart_prod h1 (ms z₂ T₂ N₂ j) h2 (cc z₂ T₂ N₂ j)).2 (by
      filter_upwards [av z₁ z₂ T₂ hz b₂ N₂ j] with y hy using hc _ (sm z₂ T₂ N₂ j y) hy)
  have key2 : ∀ c : M → ℝ → M, Misses I ν (k.symm z₂) c → (∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x =>
      c x t) → (∀ x, ContinuousOn (c x) (Icc 0 1)) → ∀ i, ∀ᵐ p ∂(ν.prod ν),
        Apart (crv g k ρ A B z₁ T₁ N₁ i p.1) (c p.2) := fun c hc h1 h2 i =>
    (ae_apart_prod (ms z₁ T₁ N₁ i) h1 (cc z₁ T₁ N₁ i) h2).1 (by
      filter_upwards [av z₂ z₁ T₁ hz.symm b₁ N₁ i] with x hx
      filter_upwards [hc _ (sm z₁ T₁ N₁ i x) hx] with y hy using hy.symm)
  have rm : ∀ s, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => ρ (g s x) t := fun s t ht =>
    ((hρ.fam (k.symm z₁)).meas () t ht).comp (hp s).measurable
  have rm0 := (hρ.fam (k.symm z₁)).meas ()
  have rc : ∀ x, ContinuousOn (ρ x) (Icc 0 1) := fun x => continuousOn_of_piecewise (hρ.piecewise x)
  refine ae_all_iff.2 fun i => ae_all_iff.2 fun j => ?_
  have g1 : ∀ i, i ≠ Sum.inr 2 → Misses I ν (k.symm z₁) (crv g k ρ A B z₁ T₁ N₁ i) := by
    rintro (i | i) hi
    · exact mc z₁ _
    · fin_cases i
      exacts [misses_orb hν h hg _ T₁, mc z₁ _, absurd rfl hi]
  have g2 : ∀ j, j ≠ Sum.inr 2 → Misses I ν (k.symm z₂) (crv g k ρ A B z₂ T₂ N₂ j) := by
    rintro (i | i) hi
    · exact mc z₂ _
    · fin_cases i
      exacts [misses_orb hν h hg _ T₂, mc z₂ _, absurd rfl hi]
  by_cases hi : i = Sum.inr 2
  · by_cases hj : j = Sum.inr 2
    · subst hi hj
      filter_upwards [bb, key1 _ (mρ _ T₁) (rm T₁) (fun x => rc _) (Sum.inr 2),
        key1 _ (mρ0 _) rm0 rc (Sum.inr 2), key2 _ (mρ _ T₂) (rm T₂) (fun x => rc _) (Sum.inr 2),
        key2 _ (mρ0 _) rm0 rc (Sum.inr 2)] with p h0 h1 h2 h3 h4
      have left : ∀ {e : ℝ → M}, Apart (midPath k ρ A B (g T₁ p.1) p.1) e →
          Apart (brk k ρ A B (g T₁ p.1) p.1) e := fun h s hs t ht => by
        have e1 : midPath k ρ A B (g T₁ p.1) p.1 ((s / 2 + 1) / 2) =
            brk k ρ A B (g T₁ p.1) p.1 s := by
          have j2 : ρ (g T₁ p.1) 1 = jn (brk k ρ A B (g T₁ p.1) p.1) (rev 1 (ρ p.1)) 0 := by
            rw [jn_left _ _ (by norm_num), mul_zero, brk_zero, hρ.symm_tip]
          rw [midPath, jn_right j2 (by linarith [hs.1]), mul_div_cancel₀ _ two_ne_zero,
            add_sub_cancel_right, jn_left _ _ (by linarith [hs.2]), mul_div_cancel₀ _ two_ne_zero]
        rw [← e1]
        exact h _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ t ht
      refine apart_midPath h1 ?_ h2
      refine (apart_midPath (left h3).symm (fun t ht s hs => ?_) (left h4).symm).symm
      rw [brk_eq, brk_eq]
      exact hinj _ _ (h0 s hs t ht).symm
    · exact key2 _ (g2 j hj) (ms z₂ T₂ N₂ j) (cc z₂ T₂ N₂ j) i
  · exact key1 _ (g1 i hi) (ms z₁ T₁ N₁ i) (cc z₁ T₁ N₁ i) j

end

end MathlibExt.KhesinClosed
