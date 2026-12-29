import QOU.Transcendental.MathlibExt.KhesinClosed.ApartPaths.AeCooNe

/-!
# Orbits with random cone points do not meet: `ae_apart_crvP`

One step towards `ae_apart_random`; see `ApartPaths.lean`.

Archimedean step: T2 a `C¹` curve has volume zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M}
variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ)
  (hg : IsFlow ξ g) (hc : ∀ x y, IsPath I (c x y) x y)
  (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2)
include hk hρ hν h hg hc hcm

/-- **The curves of almost all pairs of orbits do not meet**, for cone points off the paths. -/
theorem ae_apart_crvP {z₁ z₂ : R3} (hz : z₁ ≠ z₂) {T₁ T₂ : ℝ}
    (b₁ : ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, c (g T₁ x) x t ≠ k.symm z₂)
    (b₂ : ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, c (g T₂ x) x t ≠ k.symm z₁)
    (bb : ∀ᵐ p ∂(ν.prod ν), Apart (c (g T₁ p.1) p.1) (c (g T₂ p.2) p.2)) (N₁ N₂ : ℕ) :
    ∀ᵐ p ∂(ν.prod ν), ∀ i j,
        Apart (crvP g c (cone k ρ z₁) T₁ N₁ i p.1) (crvP g c (cone k ρ z₂) T₂ N₂ j p.2) := by
  have hI := h.interior
  have hμ := h.volume
  have hinj : ∀ p q : R3, p ≠ q → k.symm p ≠ k.symm q := fun p q hpq e => hpq (by
    rw [← k.right_inv (x := p) (by rw [hk.target]; trivial), e,
      k.right_inv (by rw [hk.target]; trivial)])
  have hp := flow_pres h hν hg
  have mc : ∀ z s, Misses I ν (k.symm z) fun x => cone k ρ z (g s x) := fun z s =>
    Misses.comp (fun e he hm => (fam_cone_leg hI hμ hν hk hρ z).misses () e he hm) (hp s)
  have av : ∀ z z' T, z ≠ z' → (∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, c (g T x) x t ≠ k.symm z) → ∀ N i,
        ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, crvP g c (cone k ρ z') T N i x t ≠ k.symm z := by
    intro z z' T hzz hb N i
    have hzz' := hinj _ _ hzz
    rcases i with j | i
    · exact (mc z' _).avoid hzz'
    · fin_cases i
      · exact (misses_orb hν h hg (k.symm z') T).avoid hzz'
      · exact (mc z' _).avoid hzz'
      · exact hb
  have sm : ∀ z T N i x, PiecewiseC1 I (crvP g c (cone k ρ z) T N i x) 1 := fun z T N i x => by
    rcases i with j | i
    · exact (isPath_cone hk hρ z _).2.2
    · fin_cases i
      · exact piecewise_orb h hg T x
      · exact (isPath_cone hk hρ z _).2.2
      · exact (hc _ _).2.2
  have ms : ∀ z T N i, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x =>
      crvP g c (cone k ρ z) T N i x t := fun z T N i t ht => by
    have hgm : ∀ t, Measurable (g t) := fun t => (hp t).measurable
    have h1 := (fam_cone_leg hI hμ hν hk hρ z).meas () t ht
    rcases i with j | i
    · exact h1.comp (hgm _)
    · fin_cases i
      · exact hgm _
      · exact h1.comp (hgm _)
      · exact hcm.comp (((hgm T).prodMk measurable_id).prodMk measurable_const)
  have cc : ∀ z T N i x, ContinuousOn (crvP g c (cone k ρ z) T N i x) (Icc 0 1) :=
    fun z T N i x => continuousOn_of_piecewise (sm z T N i x)
  have g1 : ∀ z T N i, i ≠ Sum.inr 2 → Misses I ν (k.symm z) (crvP g c (cone k ρ z) T N i) := by
    rintro z T N (i | i) hi
    · exact mc z _
    · fin_cases i
      exacts [misses_orb hν h hg _ T, mc z _, absurd rfl hi]
  refine ae_all_iff.2 fun i => ae_all_iff.2 fun j => ?_
  by_cases hi : i = Sum.inr 2
  · by_cases hj : j = Sum.inr 2
    · subst hi hj; exact bb
    · refine (ae_apart_prod (ms z₁ T₁ N₁ i) (ms z₂ T₂ N₂ j) (cc z₁ T₁ N₁ i) (cc z₂ T₂ N₂ j)).1 ?_
      filter_upwards [av z₂ z₁ T₁ hz.symm b₁ N₁ i] with x hx
      filter_upwards [g1 z₂ T₂ N₂ j hj _ (sm z₁ T₁ N₁ i x) hx] with y hy using hy.symm
  · refine (ae_apart_prod (ms z₁ T₁ N₁ i) (ms z₂ T₂ N₂ j) (cc z₁ T₁ N₁ i) (cc z₂ T₂ N₂ j)).2 ?_
    filter_upwards [av z₁ z₂ T₂ hz b₂ N₂ j] with y hy using g1 z₁ T₁ N₁ i hi _
      (sm z₂ T₂ N₂ j y) hy

end

end MathlibExt.KhesinClosed
