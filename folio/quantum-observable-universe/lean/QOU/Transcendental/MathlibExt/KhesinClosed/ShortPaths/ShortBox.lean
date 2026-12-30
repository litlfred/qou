import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.BoxOrbitMean
import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.IsLoopUnitOrbit

/-!
# The linking number of two closed orbits is the orbit box plus the path strips

Close the orbits of `x` and `y` for the times `T₁` and `T₂` by paths. If they have a linking
number `n`, a linking form computes it as an integral over `[0, T₁ + 1] × [0, T₂ + 1]`. On
`[0, T₁] × [0, T₂]` both curves follow the flow, so that part is the orbit box. What is left is
the strip where a path takes part, so `|n − box| ≤ absInt` over that strip (`enorm_sub_boxInt_le`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- A curve piecewise `C¹` on `[0, 1]` after the time is scaled by `L` is piecewise `C¹` on
`[0, L]`. -/
lemma piecewiseC1_unscale {a : ℝ → M} {L : ℝ} (hL : 0 < L)
    (h : PiecewiseC1 I (fun s => a (L * s)) 1) : PiecewiseC1 I a L := by
  obtain ⟨S, hS⟩ := h
  refine ⟨S.image (L * ·), fun s t hs hst htL hd => ?_⟩
  have hd' : Disjoint (Ioo (s / L) (t / L)) (S : Set ℝ) := by
    refine Set.disjoint_left.2 fun v hv hvS => Set.disjoint_left.1 hd
      ⟨?_, ?_⟩ (Finset.mem_coe.2 (Finset.mem_image_of_mem _ hvS))
    · have := (div_lt_iff₀ hL).1 hv.1; linarith
    · have := (lt_div_iff₀ hL).1 hv.2; linarith
  have h1 := hS (s / L) (t / L) (div_nonneg hs hL.le) (div_lt_div_of_pos_right hst hL)
    ((div_le_one hL).2 htL) hd'
  have hm : ContMDiff 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) 1 fun u : ℝ => u / L := by
    rw [contMDiff_iff_contDiff]; fun_prop
  have h2 := h1.comp hm.contMDiffOn (fun u (hu : u ∈ Icc s t) =>
    ⟨div_le_div_of_nonneg_right hu.1 hL.le, div_le_div_of_nonneg_right hu.2 hL.le⟩)
  refine h2.congr fun u _ => ?_
  simp only [Function.comp_apply]
  rw [mul_div_cancel₀ _ hL.ne']

/-- The linking integrand only sees the curves near the two times. -/
lemma kint_congr (K : Kernel I M) {a a' b b' : ℝ → M} {q : ℝ × ℝ} (ha : a =ᶠ[𝓝 q.1] a')
    (hb : b =ᶠ[𝓝 q.2] b') : kint K a b q = kint K a' b' q := by
  unfold kint vel
  rw [ha.mfderiv_eq, hb.mfderiv_eq, ha.eq_of_nhds, hb.eq_of_nhds]
  rfl

variable [MeasurableSpace M] {μ : ThreeForm I M} {ν : Measure M} {K : Kernel I M}
  {ξ : Field I M} {g : ℝ → M → M} {c : M → M → ℝ → M}

omit [MeasurableSpace M] in
lemma kint_closedOrbit (hf : IsFlow ξ g) (T : ℝ × ℝ) (x y : M) {q : ℝ × ℝ} (h1 : q.1 < T.1)
    (h2 : q.2 < T.2) :
    kint K (closedOrbit g c T.1 x) (closedOrbit g c T.2 y) q = kbox K ξ g x y q := by
  have e : ∀ (S s : ℝ) (z : M), s < S → closedOrbit g c S z =ᶠ[𝓝 s] fun r => g r z :=
    fun S s z hs => by
      filter_upwards [Iio_mem_nhds hs] with r hr using if_pos (le_of_lt hr)
  rw [kint_congr K (e _ _ x h1) (e _ _ y h2), ← orb_one, ← orb_one, kint_orb K hf]
  rfl

/-- **The linking number minus the orbit box is at most the integral of `|K|` over the path
strips.** -/
theorem enorm_sub_boxInt_le [IsManifold I ∞ M] (hK : IsLinkingForm μ ν K) (hf : IsFlow ξ g)
    {T : ℝ × ℝ} (h₁ : 0 < T.1) (h₂ : 0 < T.2) {x y : M}
    (lx : IsLoop I (unitOrbit g c T.1 x)) (ly : IsLoop I (unitOrbit g c T.2 y)) {n : ℤ}
    (hn : OrbitLinking μ g c T (x, y) n) :
    ‖(n : ℝ) - boxInt K ξ g T (x, y)‖ₑ ≤ absInt K (closedOrbit g c T.1 x) (closedOrbit g c T.2 y)
      ((Icc 0 (T.1 + 1) ×ˢ Icc 0 (T.2 + 1)) \ (Icc 0 T.1 ×ˢ Icc 0 T.2)) := by
  set a := closedOrbit g c T.1 x
  set b := closedOrbit g c T.2 y
  have ca : a (T.1 + 1) = a 0 := by simpa [unitOrbit, a] using lx.closed
  have cb : b (T.2 + 1) = b 0 := by simpa [unitOrbit, b] using ly.closed
  obtain ⟨hi, he⟩ := hK.linking a b (T.1 + 1) (T.2 + 1) n (by linarith) (by linarith) ca cb
    (piecewiseC1_unscale (by linarith) lx.piecewise)
    (piecewiseC1_unscale (by linarith) ly.piecewise) hn
  set B := Icc 0 (T.1 + 1) ×ˢ Icc 0 (T.2 + 1)
  set S := Icc (0 : ℝ) T.1 ×ˢ Icc (0 : ℝ) T.2
  have hSB : S ⊆ B := prod_mono (Icc_subset_Icc le_rfl (by linarith))
    (Icc_subset_Icc le_rfl (by linarith))
  have hS : MeasurableSet S := measurableSet_Icc.prod measurableSet_Icc
  have hsplit := integral_inter_add_diff hS hi
  rw [inter_eq_right.2 hSB] at hsplit
  have hbox : ∫ q in S, kint K a b q = boxInt K ξ g T (x, y) := by
    have hae : (Ico (0 : ℝ) T.1 ×ˢ Ico (0 : ℝ) T.2 : Set (ℝ × ℝ)) =ᵐ[volume] S :=
      Measure.set_prod_ae_eq (μ := volume) (ν := volume) Ico_ae_eq_Icc Ico_ae_eq_Icc
    rw [boxInt, ← setIntegral_congr_set hae, ← setIntegral_congr_set hae]
    refine setIntegral_congr_fun (measurableSet_Ico.prod measurableSet_Ico) fun q hq => ?_
    exact kint_closedOrbit hf T x y hq.1.2 hq.2.2
  have hd : (n : ℝ) - boxInt K ξ g T (x, y) = ∫ q in B \ S, kint K a b q := by
    rw [← he, ← hbox, ← hsplit]; exact add_sub_cancel_left _ _
  rw [hd]
  exact enorm_integral_le_lintegral_enorm _

end

end MathlibExt.KhesinClosed
