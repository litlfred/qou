import QOU.Transcendental.MathlibExt.AsymptoticLinking.ChordBound
import QOU.Transcendental.MathlibExt.AsymptoticLinking.MeanErgodicFlow
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# Gauss's integral over two closed-up orbits

`g` is a volume-preserving flow of `ξ` that maps a bounded set `D` to itself. `loop S x` is the
orbit `s ↦ g_s x`, `0 ≤ s ≤ S`, followed by the straight chord from `g_S x` back to `x`, run
through in unit time. `linking S T x y` is Gauss's integral
`∬ K(γ s - η t) · (γ' s × η' t) ds dt` over the loops `γ = loop S x` and `η = loop T y`.

The parts with a chord are small on average (`lintegral_mixed_le`, `lintegral_cc_le`): a chord
against an orbit integrates over `D × D` to at most a constant times the length of time of the
orbit, because the flow preserves volume and `∫_D |x - c|⁻² dx` is bounded uniformly in `c`; two
chords contribute at most `1/2` for every `x` and `y`.

Archimedean step: T2 uniform bound of `∫_D |x - c|⁻² dx` and Tonelli's theorem
-/

open MeasureTheory Filter Topology Set Real Matrix
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.AsymptoticLinking

/-- The size `(4π)⁻¹ |z|⁻²` of the kernel. -/
noncomputable def ker (z : E3) : ℝ := (4 * π)⁻¹ * (nrm z)⁻¹ ^ 2

lemma ker_nonneg (z : E3) : 0 ≤ ker z := by
  have := nrm_nonneg z
  unfold ker; positivity

lemma ker_sub_comm (x y : E3) : ker (x - y) = ker (y - x) := by
  rw [ker, ker, ← neg_sub, nrm_neg]

lemma measurable_ker : Measurable ker := by
  have := continuous_nrm.measurable
  unfold ker; fun_prop

lemma abs_gauss_le (x y u v : E3) : |gauss x y u v| ≤ 6 * ker (x - y) * (‖u‖ * ‖v‖) := by
  have hK : ∀ i, |bsK (x - y) i| ≤ ker (x - y) := abs_bsK_le _
  have hu : ∀ i, |u i| ≤ ‖u‖ := fun i => norm_le_pi_norm u i
  have hv : ∀ i, |v i| ≤ ‖v‖ := fun i => norm_le_pi_norm v i
  have h2 : ∀ i j k l, |u i * v j - u k * v l| ≤ 2 * (‖u‖ * ‖v‖) := fun i j k l => by
    refine (abs_sub _ _).trans ?_
    rw [abs_mul, abs_mul]
    have h1 := mul_le_mul (hu i) (hv j) (abs_nonneg _) (norm_nonneg u)
    have h2 := mul_le_mul (hu k) (hv l) (abs_nonneg _) (norm_nonneg u)
    linarith
  have h3 : ∀ m i j k l, |bsK (x - y) m * (u i * v j - u k * v l)| ≤
      ker (x - y) * (2 * (‖u‖ * ‖v‖)) := fun m i j k l => by
    rw [abs_mul]
    exact mul_le_mul (hK m) (h2 i j k l) (abs_nonneg _) (ker_nonneg _)
  simp only [gauss, dotProduct, Fin.sum_univ_three, cross_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val]
  have a1 := h3 0 1 2 2 1
  have a2 := h3 1 2 0 0 2
  have a3 := h3 2 0 1 1 0
  refine (abs_add_three _ _ _).trans ?_
  linarith

/-- **`∫_D (4π)⁻¹ |x - c|⁻² dx ≤ 1 + vol D`** for every `c`. -/
lemma lintegral_ker_le (D : Set E3) (c : E3) :
    ∫⁻ x in D, ENNReal.ofReal (ker (x - c)) ≤ 1 + volume D := by
  let φ : E3 → ℝ≥0∞ := {z | nrm z < 1}.indicator fun z => ENNReal.ofReal (ker z)
  have hS : MeasurableSet {z : E3 | nrm z < 1} :=
    measurableSet_lt continuous_nrm.measurable measurable_const
  have hφ : Measurable φ := (measurable_ker.ennreal_ofReal).indicator hS
  have hle : ∀ z, ENNReal.ofReal (ker z) ≤ φ z + 1 := by
    intro z
    by_cases hz : nrm z < 1
    · simp only [φ]
      rw [indicator_of_mem (by exact hz)]
      exact le_self_add
    · refine le_trans ?_ le_add_self
      rw [← ENNReal.ofReal_one]
      refine ENNReal.ofReal_le_ofReal ?_
      have h1 : 1 ≤ nrm z := not_lt.1 hz
      have h2 : (nrm z)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ h1
      have h3 : (nrm z)⁻¹ ^ 2 ≤ 1 := pow_le_one₀ (by have := nrm_nonneg z; positivity) h2
      have h4 : (4 * π)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by nlinarith [Real.two_le_pi])
      exact mul_le_one₀ h4 (by have := nrm_nonneg z; positivity) h3
  have htot : ∫⁻ z, φ z = 1 := by
    have hmp := PiLp.volume_preserving_ofLp (Fin 3)
    rw [← hmp.lintegral_comp hφ, ← ENNReal.ofReal_one,
      ← QOU.FluidDynamics.DeTurckGluck.lintegral_ball_kernel one_pos,
      ← lintegral_indicator measurableSet_ball]
    refine lintegral_congr fun w => ?_
    have hw : nrm (WithLp.ofLp w) = ‖w‖ := rfl
    by_cases h : ‖w‖ < 1
    · rw [indicator_of_mem (by simpa using h)]
      simp only [φ]
      rw [indicator_of_mem (by exact h)]
      rfl
    · rw [indicator_of_notMem (by simpa using h)]
      simp only [φ]
      rw [indicator_of_notMem (by exact h)]
  calc ∫⁻ x in D, ENNReal.ofReal (ker (x - c)) ≤ ∫⁻ x in D, (φ (x - c) + 1) :=
        lintegral_mono fun x => hle _
    _ = (∫⁻ x in D, φ (x - c)) + volume D := by
        rw [lintegral_add_right _ measurable_const, setLIntegral_const, one_mul]
    _ ≤ (∫⁻ x, φ (x - c)) + volume D := by gcongr; exact Measure.restrict_le_self
    _ = 1 + volume D := by rw [lintegral_sub_right_eq_self φ c, htot]

/-- A volume-preserving flow of `ξ` on `ℝ³` that maps `D` to itself. -/
structure FlowOn (ξ : E3 → E3) (D : Set E3) where
  g : ℝ → E3 → E3
  cont : Continuous (Function.uncurry g)
  zero : ∀ x, g 0 x = x
  add : ∀ s t x, g (s + t) x = g s (g t x)
  deriv : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t
  mem : ∀ t, ∀ x ∈ D, g t x ∈ D
  pres : ∀ t, MeasurePreserving (g t) volume volume

variable {ξ : E3 → E3} {D : Set E3}

namespace FlowOn

variable (G : FlowOn ξ D)

lemma neg_apply (t : ℝ) (x : E3) : G.g (-t) (G.g t x) = x := by
  rw [← G.add, neg_add_cancel, G.zero]

lemma preimage (t : ℝ) : G.g t ⁻¹' D = D := by
  ext x
  refine ⟨fun h => ?_, G.mem t x⟩
  have := G.mem (-t) _ h
  rwa [G.neg_apply] at this

/-- The flow on `D`. -/
noncomputable def toMFlow (hD : MeasurableSet D) : MFlow (volume.restrict D) where
  g := G.g
  meas := G.cont.measurable
  add := G.add
  zero := G.zero
  pres t := by
    have := (G.pres t).restrict_preimage hD
    rwa [G.preimage] at this

/-- The orbit of `x` for `0 ≤ s ≤ S`, then the chord from `g_S x` to `x` for `S ≤ s ≤ S + 1`. -/
noncomputable def loop (S : ℝ) (x : E3) (s : ℝ) : E3 :=
  if s ≤ S then G.g s x else G.g S x + (s - S) • (x - G.g S x)

/-- The velocity of `loop`. -/
noncomputable def loopV (S : ℝ) (x : E3) (s : ℝ) : E3 :=
  if s ≤ S then ξ (G.g s x) else x - G.g S x

lemma continuous_loop (S : ℝ) (x : E3) : Continuous (G.loop S x) := by
  have h1 : Continuous fun s => G.g s x := G.cont.comp (by fun_prop : Continuous fun s => (s, x))
  refine Continuous.if_le h1 (by fun_prop) continuous_id continuous_const ?_
  rintro s rfl; simp

lemma loop_closed {S : ℝ} (hS : 0 ≤ S) (x : E3) : G.loop S x (S + 1) = G.loop S x 0 := by
  simp [loop, hS, G.zero]

lemma hasDerivAt_loop (S : ℝ) (x : E3) {s : ℝ} (hs : s ≠ S) :
    HasDerivAt (G.loop S x) (G.loopV S x s) s := by
  rcases lt_or_gt_of_ne hs with h | h
  · rw [loopV, if_pos h.le]
    refine (G.deriv x s).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds h] with r hr
    rw [loop, if_pos (le_of_lt hr)]
  · rw [loopV, if_neg (not_le.2 h)]
    have h1 : HasDerivAt (fun r : ℝ => G.g S x + (r - S) • (x - G.g S x)) (x - G.g S x) s := by
      simpa using (((hasDerivAt_id s).sub_const S).smul_const (x - G.g S x)).const_add (G.g S x)
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds h] with r hr
    rw [loop, if_neg (not_le.2 hr)]

end FlowOn

/-- Gauss's linking integral of two curves `γ : [0, a] → ℝ³` and `η : [0, b] → ℝ³`. -/
noncomputable def gaussInt (a b : ℝ) (γ η : ℝ → E3) : ℝ :=
  ∫ p in Ioc 0 a ×ˢ Ioc 0 b, gauss (γ p.1) (η p.2) (deriv γ p.1) (deriv η p.2)

namespace FlowOn

variable (G : FlowOn ξ D)

/-- Gauss's integral of the closed-up orbits of `x` (for time `S`) and `y` (for time `T`). -/
noncomputable def linking (S T : ℝ) (p : E3 × E3) : ℝ :=
  gaussInt (S + 1) (T + 1) (G.loop S p.1) (G.loop T p.2)

/-- The density of `linking`, with the velocities written out. -/
noncomputable def dens (S T : ℝ) (p : E3 × E3) (q : ℝ × ℝ) : ℝ :=
  gauss (G.loop S p.1 q.1) (G.loop T p.2 q.2) (G.loopV S p.1 q.1) (G.loopV T p.2 q.2)

lemma linking_eq (S T : ℝ) (p : E3 × E3) :
    G.linking S T p = ∫ q in Ioc 0 (S + 1) ×ˢ Ioc 0 (T + 1), G.dens S T p q := by
  unfold linking gaussInt
  refine integral_congr_ae (ae_restrict_of_ae ?_)
  have h1 : ∀ᵐ q : ℝ × ℝ, q.1 ≠ S := by
    have : ∀ᵐ s : ℝ, s ≠ S := by simp [ae_iff]
    exact Measure.quasiMeasurePreserving_fst.ae this
  have h2 : ∀ᵐ q : ℝ × ℝ, q.2 ≠ T := by
    have : ∀ᵐ s : ℝ, s ≠ T := by simp [ae_iff]
    exact Measure.quasiMeasurePreserving_snd.ae this
  filter_upwards [h1, h2] with q hq1 hq2
  rw [(G.hasDerivAt_loop S p.1 hq1).deriv, (G.hasDerivAt_loop T p.2 hq2).deriv, dens]

lemma measurable_loop (S : ℝ) : Measurable fun q : E3 × ℝ => G.loop S q.1 q.2 := by
  have h1 : Continuous fun q : E3 × ℝ => G.g q.2 q.1 := G.cont.comp continuous_swap
  have h2 : Continuous fun q : E3 × ℝ => G.g S q.1 :=
    G.cont.comp (by fun_prop : Continuous fun q : E3 × ℝ => (S, q.1))
  exact Measurable.ite (measurableSet_le measurable_snd measurable_const) h1.measurable
    (by fun_prop : Continuous fun q : E3 × ℝ =>
      G.g S q.1 + (q.2 - S) • (q.1 - G.g S q.1)).measurable

lemma measurable_loopV (hξ : Continuous ξ) (S : ℝ) :
    Measurable fun q : E3 × ℝ => G.loopV S q.1 q.2 := by
  have h1 : Continuous fun q : E3 × ℝ => G.g q.2 q.1 := G.cont.comp continuous_swap
  have h2 : Continuous fun q : E3 × ℝ => G.g S q.1 :=
    G.cont.comp (by fun_prop : Continuous fun q : E3 × ℝ => (S, q.1))
  exact Measurable.ite (measurableSet_le measurable_snd measurable_const) (hξ.comp h1).measurable
    (by fun_prop : Continuous fun q : E3 × ℝ => q.1 - G.g S q.1).measurable

lemma measurable_dens (hξ : Continuous ξ) (S T : ℝ) :
    Measurable fun r : (E3 × E3) × ℝ × ℝ => G.dens S T r.1 r.2 := by
  have p1 : Measurable fun r : (E3 × E3) × ℝ × ℝ => (r.1.1, r.2.1) := by fun_prop
  have p2 : Measurable fun r : (E3 × E3) × ℝ × ℝ => (r.1.2, r.2.2) := by fun_prop
  have a1 : Measurable fun r : (E3 × E3) × ℝ × ℝ => G.loop S r.1.1 r.2.1 :=
    (G.measurable_loop S).comp p1
  have a2 : Measurable fun r : (E3 × E3) × ℝ × ℝ => G.loop T r.1.2 r.2.2 :=
    (G.measurable_loop T).comp p2
  have a3 : Measurable fun r : (E3 × E3) × ℝ × ℝ => G.loopV S r.1.1 r.2.1 :=
    (G.measurable_loopV hξ S).comp p1
  have a4 : Measurable fun r : (E3 × E3) × ℝ × ℝ => G.loopV T r.1.2 r.2.2 :=
    (G.measurable_loopV hξ T).comp p2
  have a5 : Measurable fun r : (E3 × E3) × ℝ × ℝ => ((G.loop S r.1.1 r.2.1, G.loop T r.1.2 r.2.2),
      G.loopV S r.1.1 r.2.1, G.loopV T r.1.2 r.2.2) := (a1.prodMk a2).prodMk (a3.prodMk a4)
  have h := measurable_gauss.comp a5
  simp only [Function.comp_def] at h
  unfold dens
  exact h

end FlowOn

/-! ### Bounds of the four parts -/

/-- Tonelli: a bound for the integral over `x ∈ D` for every `y ∈ D` and every `q` gives a bound
of the whole integral. -/
lemma lintegral_part_le {h : (E3 × E3) × ℝ × ℝ → ℝ≥0∞} (hh : Measurable h) (hD : MeasurableSet D)
    {R : Set (ℝ × ℝ)} (hR : MeasurableSet R) {B : ℝ≥0∞}
    (hB : ∀ q ∈ R, ∀ y ∈ D, ∫⁻ x in D, h ((x, y), q) ≤ B) :
    ∫⁻ p, (∫⁻ q in R, h (p, q)) ∂((volume.restrict D).prod (volume.restrict D)) ≤
      B * volume D * volume R := by
  rw [lintegral_lintegral_swap (f := fun p q => h (p, q)) hh.aemeasurable]
  calc ∫⁻ q in R, ∫⁻ p, h (p, q) ∂((volume.restrict D).prod (volume.restrict D))
      ≤ ∫⁻ _ in R, B * volume D := by
        refine setLIntegral_mono' hR fun q hq => ?_
        rw [lintegral_prod_symm' (fun p => h (p, q)) (hh.comp measurable_prodMk_right)]
        calc ∫⁻ y in D, ∫⁻ x in D, h ((x, y), q) ≤ ∫⁻ _ in D, B :=
              setLIntegral_mono' hD fun y hy => hB q hq y hy
          _ = _ := by rw [setLIntegral_const]
    _ = _ := by rw [setLIntegral_const]

/-- The same with the two points exchanged. -/
lemma lintegral_part_le' {h : (E3 × E3) × ℝ × ℝ → ℝ≥0∞} (hh : Measurable h) (hD : MeasurableSet D)
    {R : Set (ℝ × ℝ)} (hR : MeasurableSet R) {B : ℝ≥0∞}
    (hB : ∀ q ∈ R, ∀ x ∈ D, ∫⁻ y in D, h ((x, y), q) ≤ B) :
    ∫⁻ p, (∫⁻ q in R, h (p, q)) ∂((volume.restrict D).prod (volume.restrict D)) ≤
      B * volume D * volume R := by
  rw [lintegral_lintegral_swap (f := fun p q => h (p, q)) hh.aemeasurable]
  calc ∫⁻ q in R, ∫⁻ p, h (p, q) ∂((volume.restrict D).prod (volume.restrict D))
      ≤ ∫⁻ _ in R, B * volume D := by
        refine setLIntegral_mono' hR fun q hq => ?_
        rw [lintegral_prod (fun p => h (p, q)) (hh.comp measurable_prodMk_right).aemeasurable]
        calc ∫⁻ x in D, ∫⁻ y in D, h ((x, y), q) ≤ ∫⁻ _ in D, B :=
              setLIntegral_mono' hD fun y hy => hB q hq y hy
          _ = _ := by rw [setLIntegral_const]
    _ = _ := by rw [setLIntegral_const]

namespace FlowOn

variable (G : FlowOn ξ D) (hD : MeasurableSet D)
include hD

/-- The flow moves the kernel without changing the bound. -/
lemma lintegral_ker_flow_le (t : ℝ) (c : E3) :
    ∫⁻ x in D, ENNReal.ofReal (ker (G.g t x - c)) ≤ 1 + volume D := by
  have hmp := (G.toMFlow hD).pres t
  have := hmp.lintegral_comp
    (measurable_ker.comp (measurable_id.sub_const c)).ennreal_ofReal
  exact this.le.trans (lintegral_ker_le D c)

variable {Ξ : ℝ} (hξ : Continuous ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ)
include hξ hΞ

/-- **Orbit of `x` against anything**: if the velocity at `y` is bounded by `V` on the time set `J`,
the part of the double integral with `x` on its orbit is at most a constant times the time. -/
lemma lintegral_orbit_le {S T V : ℝ} {J : Set ℝ} (hJ : MeasurableSet J)
    (hV : ∀ y ∈ D, ∀ t ∈ J, ‖G.loopV T y t‖ ≤ V) :
    ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ J, ‖G.dens S T p q‖ₑ)
        ∂((volume.restrict D).prod (volume.restrict D)) ≤
      ENNReal.ofReal (6 * (Ξ * V)) * (1 + volume D) * volume D * volume (Ioc 0 S ×ˢ J) := by
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  refine lintegral_part_le (h := fun r => ‖G.dens S T r.1 r.2‖ₑ) (G.measurable_dens hξ S T).enorm
    hD (measurableSet_Ioc.prod hJ) fun q hq y hy => ?_
  have hV0 : 0 ≤ V := (norm_nonneg _).trans (hV y hy q.2 hq.2)
  calc ∫⁻ x in D, ‖G.dens S T (x, y) q‖ₑ
      ≤ ∫⁻ x in D, ENNReal.ofReal (6 * (Ξ * V)) *
          ENNReal.ofReal (ker (G.g q.1 x - G.loop T y q.2)) := by
        refine lintegral_mono fun x => ?_
        rw [Real.enorm_eq_ofReal_abs, ← ENNReal.ofReal_mul (by positivity)]
        refine ENNReal.ofReal_le_ofReal ((abs_gauss_le _ _ _ _).trans ?_)
        simp only [loop, loopV, if_pos hq.1.2]
        have h1 : ‖ξ (G.g q.1 x)‖ * ‖G.loopV T y q.2‖ ≤ Ξ * V :=
          mul_le_mul (hΞ _) (hV y hy q.2 hq.2) (norm_nonneg _) hΞ0
        have h2 := ker_nonneg (G.g q.1 x - G.loop T y q.2)
        simp only [loop, loopV] at h1 h2
        nlinarith
    _ ≤ _ := by
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        gcongr
        exact G.lintegral_ker_flow_le hD _ _

/-- **Orbit of `y` against anything.** -/
lemma lintegral_orbit_le' {S T V : ℝ} {J : Set ℝ} (hJ : MeasurableSet J)
    (hV : ∀ x ∈ D, ∀ s ∈ J, ‖G.loopV S x s‖ ≤ V) :
    ∫⁻ p, (∫⁻ q in J ×ˢ Ioc 0 T, ‖G.dens S T p q‖ₑ)
        ∂((volume.restrict D).prod (volume.restrict D)) ≤
      ENNReal.ofReal (6 * (V * Ξ)) * (1 + volume D) * volume D * volume (J ×ˢ Ioc 0 T) := by
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  refine lintegral_part_le' (h := fun r => ‖G.dens S T r.1 r.2‖ₑ) (G.measurable_dens hξ S T).enorm
    hD (hJ.prod measurableSet_Ioc) fun q hq x hx => ?_
  have hV0 : 0 ≤ V := (norm_nonneg _).trans (hV x hx q.1 hq.1)
  calc ∫⁻ y in D, ‖G.dens S T (x, y) q‖ₑ
      ≤ ∫⁻ y in D, ENNReal.ofReal (6 * (V * Ξ)) *
          ENNReal.ofReal (ker (G.g q.2 y - G.loop S x q.1)) := by
        refine lintegral_mono fun y => ?_
        rw [Real.enorm_eq_ofReal_abs, ← ENNReal.ofReal_mul (by positivity), ker_sub_comm]
        refine ENNReal.ofReal_le_ofReal ((abs_gauss_le _ _ _ _).trans ?_)
        simp only [loop, loopV, if_pos hq.2.2]
        have h1 : ‖G.loopV S x q.1‖ * ‖ξ (G.g q.2 y)‖ ≤ V * Ξ :=
          mul_le_mul (hV x hx q.1 hq.1) (hΞ _) (norm_nonneg _) hV0
        have h2 := ker_nonneg (G.loop S x q.1 - G.g q.2 y)
        simp only [loop, loopV] at h1 h2
        nlinarith
    _ ≤ _ := by
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        gcongr
        exact G.lintegral_ker_flow_le hD _ _

omit hD hξ hΞ in
/-- **Chord against chord**: at most `1/2` for every pair of points. -/
lemma lintegral_cc_le (S T : ℝ) (p : E3 × E3) :
    ∫⁻ q in Ioc S (S + 1) ×ˢ Ioc T (T + 1), ‖G.dens S T p q‖ₑ ≤ ENNReal.ofReal (1 / 2) := by
  set u := p.1 - G.g S p.1
  set v := p.2 - G.g T p.2
  have hm : Measurable fun q : ℝ × ℝ => ENNReal.ofReal
      |gauss (G.g S p.1 - S • u + q.1 • u) (G.g T p.2 - T • v + q.2 • v) u v| :=
    (measurable_gauss.comp ((by fun_prop : Measurable fun q : ℝ × ℝ =>
      (G.g S p.1 - S • u + q.1 • u, G.g T p.2 - T • v + q.2 • v)).prodMk
        (measurable_const (a := (u, v))))).norm.ennreal_ofReal
  calc _ = ∫⁻ q in Ioc S (S + 1) ×ˢ Ioc T (T + 1), ENNReal.ofReal
        |gauss (G.g S p.1 - S • u + q.1 • u) (G.g T p.2 - T • v + q.2 • v) u v| := by
        refine setLIntegral_congr_fun (measurableSet_Ioc.prod measurableSet_Ioc) fun q hq => ?_
        rw [Real.enorm_eq_ofReal_abs, dens, loop, loop, loopV, loopV,
          if_neg (not_le.2 hq.1.1), if_neg (not_le.2 hq.2.1), if_neg (not_le.2 hq.1.1),
          if_neg (not_le.2 hq.2.1)]
        congr 3
        · simp only [u]; module
        · simp only [v]; module
    _ ≤ ∫⁻ q : ℝ × ℝ, ENNReal.ofReal
        |gauss (G.g S p.1 - S • u + q.1 • u) (G.g T p.2 - T • v + q.2 • v) u v| :=
        setLIntegral_le_lintegral _ _
    _ ≤ _ := by
        rw [Measure.volume_eq_prod, lintegral_prod_symm' _ hm]
        exact lintegral_lines_le _ _ _ _

end FlowOn

end MathlibExt.AsymptoticLinking
