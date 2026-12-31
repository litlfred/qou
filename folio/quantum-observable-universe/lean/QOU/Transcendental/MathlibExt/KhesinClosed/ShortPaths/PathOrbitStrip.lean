import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.FlowStrip

/-!
# The strip where a short path meets a long orbit

The closed orbit of `x` for the time `T₁` runs along the flow for `s ≤ T₁` and then along the short
path `c (g_{T₁} x) x`. The part of the absolute linking integral where this path meets the orbit of
`y` for the time `T₂` is bounded in the mean by a constant times `T₂` (`strip_path_orbit_le`).
The constant does not depend on `T₁`.

The bound needs four things: the kernel is at most `C · |v| · |w| · F (x, y)` off the diagonal,
`F (z, ·)` has integral at most `D` for every `z`, the flow preserves `ν`, and both curves have
bounded speed. Almost every orbit misses the path, so the diagonal plays no part. The flow average
`lintegral_strip_le` then gives the factor `T₂`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M}
  [SFinite ν] {G : Metric2 I M}

omit [TopologicalSpace M] [ChartedSpace H M] [SFinite ν] in
/-- A closed orbit is measurable in the pair (start point, time). -/
lemma measurable_closedOrbit {g : ℝ → M → M} (hgm : Measurable fun z : M × ℝ => g z.2 z.1)
    {c : M → M → ℝ → M} (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2) (T : ℝ) :
    Measurable fun z : M × ℝ => closedOrbit g c T z.1 z.2 := by
  have hg1 : Measurable (g T) := hgm.comp (measurable_id.prodMk measurable_const)
  show Measurable fun z : M × ℝ => if z.2 ≤ T then g z.2 z.1 else c (g T z.1) z.1 (z.2 - T)
  refine Measurable.ite (measurableSet_le measurable_snd measurable_const) hgm ?_
  exact hcm.comp (((hg1.comp measurable_fst).prodMk measurable_fst).prodMk
    (measurable_snd.sub_const T))

/-- **The strip where the short path of `x` meets the orbit of `y`** has mean at most a constant
times `T₂`. -/
theorem strip_path_orbit_le {K : Kernel I M} {F : M × M → ℝ≥0∞} (hF : Measurable F) {C : ℝ}
    (hC : 0 ≤ C)
    (hKF : ∀ x y : M, x ≠ y → ∀ (v : TangentSpace I x) (w : TangentSpace I y),
      ‖K x y v w‖ₑ ≤ ENNReal.ofReal (C * (len G x v * len G y w)) * F (x, y))
    {D : ℝ≥0∞} (hD : ∀ z, ∫⁻ y, F (z, y) ∂ν ≤ D) {g : ℝ → M → M}
    (hg : ∀ t, MeasurePreserving (g t) ν ν) (hgm : Measurable fun z : M × ℝ => g z.2 z.1)
    {c : M → M → ℝ → M} (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2)
    (hmiss : ∀ z x, ∀ᵐ y ∂ν, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t, g t y ≠ c z x s) {Cp Cg : ℝ}
    (hCp : 0 ≤ Cp)
    (hsp : ∀ T x, ∀ᵐ s : ℝ, s ∈ Ioc T (T + 1) →
      len G (closedOrbit g c T x s) (vel (closedOrbit g c T x) s) ≤ Cp)
    (hsg : ∀ T y, ∀ᵐ t : ℝ, t ∈ Icc 0 T →
      len G (closedOrbit g c T y t) (vel (closedOrbit g c T y) t) ≤ Cg)
    (T₁ T₂ : ℝ) :
    ∫⁻ p, absInt K (closedOrbit g c T₁ p.1) (closedOrbit g c T₂ p.2)
        (Ioc T₁ (T₁ + 1) ×ˢ Icc 0 T₂) ∂(ν.prod ν) ≤
      ENNReal.ofReal (C * (Cp * Cg)) *
        (ν univ * (volume (Ioc T₁ (T₁ + 1)) * ENNReal.ofReal T₂ * D)) := by
  set S : Set (ℝ × ℝ) := Ioc T₁ (T₁ + 1) ×ˢ Icc 0 T₂
  calc ∫⁻ p, absInt K (closedOrbit g c T₁ p.1) (closedOrbit g c T₂ p.2) S ∂(ν.prod ν)
      ≤ ∫⁻ x, ∫⁻ y, absInt K (closedOrbit g c T₁ x) (closedOrbit g c T₂ y) S ∂ν ∂ν :=
        lintegral_prod_le _
    _ ≤ ∫⁻ x, ∫⁻ y, ENNReal.ofReal (C * (Cp * Cg)) *
          (∫⁻ q in S, F (closedOrbit g c T₁ x q.1, g q.2 y)) ∂ν ∂ν := by
        refine lintegral_mono fun x => lintegral_mono_ae ?_
        filter_upwards [hmiss (g T₁ x) x] with y hy
        rw [absInt, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        refine lintegral_mono_ae ?_
        rw [ae_restrict_iff' (measurableSet_Ioc.prod measurableSet_Icc)]
        filter_upwards [Measure.quasiMeasurePreserving_fst.ae (hsp T₁ x),
          Measure.quasiMeasurePreserving_snd.ae (hsg T₂ y)] with q h1 h2 hq
        have c1 : closedOrbit g c T₂ y q.2 = g q.2 y := if_pos hq.2.2
        have c0 : closedOrbit g c T₁ x q.1 = c (g T₁ x) x (q.1 - T₁) :=
          if_neg (not_le.2 hq.1.1)
        have hne : closedOrbit g c T₁ x q.1 ≠ closedOrbit g c T₂ y q.2 := by
          rw [c0, c1]
          exact (hy _ ⟨by linarith [hq.1.1], by linarith [hq.1.2]⟩ q.2).symm
        refine (hKF _ _ hne _ _).trans (mul_le_mul' (ENNReal.ofReal_le_ofReal ?_)
          (le_of_eq (by rw [c1])))
        refine mul_le_mul_of_nonneg_left (mul_le_mul (h1 hq.1) (h2 hq.2) ?_ hCp) hC
        exact Real.sqrt_nonneg _
    _ = ENNReal.ofReal (C * (Cp * Cg)) *
          ∫⁻ x, ∫⁻ y, (∫⁻ q in S, F (closedOrbit g c T₁ x q.1, g q.2 y)) ∂ν ∂ν := by
        simp_rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    _ ≤ _ := by
        gcongr
        exact lintegral_strip_le (a := closedOrbit g c T₁) hF hg hgm
          (measurable_closedOrbit hgm hcm T₁) hD T₂

/-- **The strip where the orbit of `x` meets the short path of `y`** has mean at most a constant
times `T₁`. -/
theorem strip_orbit_path_le {K : Kernel I M} {F : M × M → ℝ≥0∞} (hF : Measurable F) {C : ℝ}
    (hC : 0 ≤ C)
    (hKF : ∀ x y : M, x ≠ y → ∀ (v : TangentSpace I x) (w : TangentSpace I y),
      ‖K x y v w‖ₑ ≤ ENNReal.ofReal (C * (len G x v * len G y w)) * F (x, y))
    {D : ℝ≥0∞} (hD : ∀ z, ∫⁻ x, F (x, z) ∂ν ≤ D) {g : ℝ → M → M}
    (hg : ∀ t, MeasurePreserving (g t) ν ν) (hgm : Measurable fun z : M × ℝ => g z.2 z.1)
    {c : M → M → ℝ → M} (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2)
    (hmiss : ∀ z x, ∀ᵐ y ∂ν, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t, g t y ≠ c z x s) {Cp Cg : ℝ}
    (hCg : 0 ≤ Cg)
    (hsp : ∀ T x, ∀ᵐ s : ℝ, s ∈ Ioc T (T + 1) →
      len G (closedOrbit g c T x s) (vel (closedOrbit g c T x) s) ≤ Cp)
    (hsg : ∀ T y, ∀ᵐ t : ℝ, t ∈ Icc 0 T →
      len G (closedOrbit g c T y t) (vel (closedOrbit g c T y) t) ≤ Cg)
    (T₁ T₂ : ℝ) :
    ∫⁻ p, absInt K (closedOrbit g c T₁ p.1) (closedOrbit g c T₂ p.2)
        (Icc 0 T₁ ×ˢ Ioc T₂ (T₂ + 1)) ∂(ν.prod ν) ≤
      ENNReal.ofReal (C * (Cg * Cp)) *
        (ν univ * (ENNReal.ofReal T₁ * volume (Ioc T₂ (T₂ + 1)) * D)) := by
  set S : Set (ℝ × ℝ) := Icc 0 T₁ ×ˢ Ioc T₂ (T₂ + 1)
  set f : M × M → ℝ≥0∞ := fun p => absInt K (closedOrbit g c T₁ p.1) (closedOrbit g c T₂ p.2) S
  calc ∫⁻ p, f p ∂(ν.prod ν) = ∫⁻ p, f p.swap ∂(ν.prod ν) := (lintegral_prod_swap f).symm
    _ ≤ ∫⁻ y, ∫⁻ x, f (x, y) ∂ν ∂ν := lintegral_prod_le _
    _ ≤ ∫⁻ y, ∫⁻ x, ENNReal.ofReal (C * (Cg * Cp)) *
          (∫⁻ q in S, F (g q.1 x, closedOrbit g c T₂ y q.2)) ∂ν ∂ν := by
        refine lintegral_mono fun y => lintegral_mono_ae ?_
        filter_upwards [hmiss (g T₂ y) y] with x hx
        rw [show f (x, y) = absInt K (closedOrbit g c T₁ x) (closedOrbit g c T₂ y) S from rfl,
          absInt, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        refine lintegral_mono_ae ?_
        rw [ae_restrict_iff' (measurableSet_Icc.prod measurableSet_Ioc)]
        filter_upwards [Measure.quasiMeasurePreserving_fst.ae (hsg T₁ x),
          Measure.quasiMeasurePreserving_snd.ae (hsp T₂ y)] with q h1 h2 hq
        have c1 : closedOrbit g c T₁ x q.1 = g q.1 x := if_pos hq.1.2
        have c0 : closedOrbit g c T₂ y q.2 = c (g T₂ y) y (q.2 - T₂) :=
          if_neg (not_le.2 hq.2.1)
        have hne : closedOrbit g c T₁ x q.1 ≠ closedOrbit g c T₂ y q.2 := by
          rw [c0, c1]
          exact hx _ ⟨by linarith [hq.2.1], by linarith [hq.2.2]⟩ q.1
        refine (hKF _ _ hne _ _).trans (mul_le_mul' (ENNReal.ofReal_le_ofReal ?_)
          (le_of_eq (by rw [c1])))
        refine mul_le_mul_of_nonneg_left (mul_le_mul (h1 hq.1) (h2 hq.2) ?_ hCg) hC
        exact Real.sqrt_nonneg _
    _ = ENNReal.ofReal (C * (Cg * Cp)) *
          ∫⁻ y, ∫⁻ x, (∫⁻ q in S, F (g q.1 x, closedOrbit g c T₂ y q.2)) ∂ν ∂ν := by
        simp_rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    _ ≤ _ := by
        gcongr
        exact lintegral_strip_le' (a := closedOrbit g c T₂) hF hg hgm
          (measurable_closedOrbit hgm hcm T₂) hD T₁ _

end

end MathlibExt.KhesinClosed
