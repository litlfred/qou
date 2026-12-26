import Mathlib.Analysis.Normed.Module.FiniteDimension
import QOU.Transcendental.HyperbolicVolume.Neumann.BoostDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.LocalInverse
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame

/-!
# A chart along a curve around which a section turns

Let `w` be a transverse coordinate of a curve, and let the section be the smooth frame `β`, turned by the argument of `w`. Then the parameter of the
curve and `w` are the coordinates of a chart.

Archimedean step: T3 exists_turnChart
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The derivatives of the motions of `g` and `-g` agree. -/
theorem SameFrame.fderiv_smul {g g' : SL2C} (h : SameFrame g g') {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    fderiv ℝ (fun q : Fin 3 → ℝ => g • q) p = fderiv ℝ (fun q : Fin 3 → ℝ => g' • q) p := by
  rcases h with rfl | rfl
  · rfl
  · refine Filter.EventuallyEq.fderiv_eq ?_
    filter_upwards [(isOpen_lt continuous_const (continuous_apply 2) : IsOpen upperHalfSpace).mem_nhds hp] with q hq
    have h1 := pointFrame_smul_origin hq
    calc (-g') • q = (-g' * pointFrame q) • origin := by rw [mul_smul, h1]
      _ = (-(g' * pointFrame q)) • origin := by rw [neg_mul]
      _ = g' • q := by rw [neg_smul_origin, mul_smul, h1]

/-- The differential of the coordinates `(ξ, w)` along the curve has a positive determinant. -/
theorem det_pos_of_transverse {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) {x₀ : ℝ} (ht : 0 < (formH (F x₀) (pathDeriv F x₀)).re)
    (ht' : formE (F x₀) (pathDeriv F x₀) + star (formF (F x₀) (pathDeriv F x₀)) = 0) {g : SL2C} (hg : SameFrame g (F x₀)) {w : (Fin 3 → ℝ) → ℂ}
    (hw : DifferentiableAt ℝ w (F x₀ • origin)) (hwc : ∀ᶠ x in 𝓝 x₀, w (F x • origin) = 0)
    (hor : 0 < (star (deriv (fun t => w ((g * boost₂ t) • origin)) 0) * deriv (fun t => w ((g * boost₃ t) • origin)) 0).im)
    {N : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)} (hN0 : ∀ v, HasDerivAt (fun x => F x • origin) v x₀ → N v 0 = 1)
    (hN1 : ∀ v, N v 1 = (fderiv ℝ w (F x₀ • origin) v).re) (hN2 : ∀ v, N v 2 = (fderiv ℝ w (F x₀ • origin) v).im) : 0 < N.det := by
  let L := fderiv ℝ (fun q : Fin 3 → ℝ => g • q) origin
  have hgo : g • origin = F x₀ • origin := by
    rcases hg with rfl | rfl
    exacts [rfl, neg_smul_origin _]
  have hLd : HasFDerivAt (fun q : Fin 3 → ℝ => g • q) L origin := by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt g origin origin_mem
    exact ((hM.congr_of_eventuallyEq (by
      filter_upwards [(isOpen_lt continuous_const (continuous_apply 2) : IsOpen upperHalfSpace).mem_nhds origin_mem] with q hq
        using mobiusSMul_of_mem hq)).differentiableAt).hasFDerivAt
  have hL : 0 < L.det := det_fderiv_smul_pos g origin_mem
  set a := 2 * (formH (F x₀) (pathDeriv F x₀)).re with ha
  have ha0 : 0 < a := by positivity
  have hc : HasDerivAt (fun x => F x • origin) (a • L (Pi.single 2 1)) x₀ := by
    have h1 := hasDerivAt_smul_origin (G := F) (G' := pathDeriv F x₀) (t := x₀) fun i j => ((hF i j).differentiable (by norm_num) x₀).hasDerivAt
    rw [← hg.fderiv_smul origin_mem] at h1
    refine h1.congr_deriv ?_
    rw [← map_smul]
    refine congrArg L ?_
    have e1 := congrArg Complex.re ht'
    have e2 := congrArg Complex.im ht'
    simp at e1 e2
    funext m
    fin_cases m
    · simpa using e1
    · simpa using by linarith
    · simp [ha]
  set M := fderiv ℝ w (F x₀ • origin) with hM
  have hboost : ∀ {B : ℝ → SL2C} {v : Fin 3 → ℝ}, HasDerivAt (fun t => B t • origin) v 0 → B 0 • origin = origin →
      deriv (fun t => w ((g * B t) • origin)) 0 = M (L v) := fun {B v} hB h0 => by
    have h1 : HasDerivAt (fun t => g • (B t • origin)) (L v) 0 := by
      have h2 : HasFDerivAt (fun q : Fin 3 → ℝ => g • q) L (B 0 • origin) := by rw [h0]; exact hLd
      exact h2.comp_hasDerivAt (0 : ℝ) hB
    have h3 : HasFDerivAt w M (g • (B 0 • origin)) := by rw [h0, hgo]; exact hw.hasFDerivAt
    simp only [mul_smul]
    exact (h3.comp_hasDerivAt (0 : ℝ) h1).deriv
  have hb0 : boost₂ 0 • origin = origin ∧ boost₃ 0 • origin = origin := by
    constructor <;> rw [smul_origin] <;> funext m <;> fin_cases m <;>
      simp [boost₂, boost₃, QOU.Core.PoincareOrigin.rowNorm, QOU.Core.PoincareOrigin.originNum, slMk_entries, origin]
  rw [hboost hasDerivAt_boost.1 hb0.1, hboost hasDerivAt_boost.2 hb0.2] at hor
  have hk : a * N (L (Pi.single 2 1)) 0 = 1 := by
    have := hN0 _ hc
    rwa [map_smul] at this
  have hz : M (L (Pi.single 2 1)) = 0 := by
    have h1 : HasDerivAt (fun x => w (F x • origin)) (M (a • L (Pi.single 2 1))) x₀ := hw.hasFDerivAt.comp_hasDerivAt x₀ hc
    have h2 := h1.unique ((hasDerivAt_const x₀ (0 : ℂ)).congr_of_eventuallyEq hwc)
    rw [map_smul] at h2
    exact (smul_eq_zero.1 h2).resolve_left ha0.ne'
  have hk0 : 0 < N (L (Pi.single 2 1)) 0 := by
    by_contra h0
    push_neg at h0
    nlinarith [mul_nonneg ha0.le (neg_nonneg.2 h0)]
  have hdet : (N.comp L).det = N.det * L.det := LinearMap.det_comp _ _
  have hpos : 0 < (N.comp L).det := by
    rw [det_fin_three_apply]
    simp only [ContinuousLinearMap.comp_apply, hN1, hN2, hz, Complex.zero_re, Complex.zero_im]
    have h1 : (star (M (L (Pi.single 0 1))) * M (L (Pi.single 1 1))).im = (M (L (Pi.single 0 1))).re * (M (L (Pi.single 1 1))).im -
        (M (L (Pi.single 1 1))).re * (M (L (Pi.single 0 1))).im := by simp; ring
    rw [h1] at hor
    have := mul_pos hk0 hor
    linarith
  rw [hdet] at hpos
  exact pos_of_mul_pos_left hpos hL.le

/-- **A chart along the curve.** -/
theorem exists_turnChart {s : (Fin 3 → ℝ) → SL2C} {Λ : Set (Fin 3 → ℝ)} {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) {x₀ : ℝ}
    (hFΛ : ∀ x, F x • origin ∈ Λ) (ht : 0 < (formH (F x₀) (pathDeriv F x₀)).re)
    (ht' : formE (F x₀) (pathDeriv F x₀) + star (formF (F x₀) (pathDeriv F x₀)) = 0) {U : Set (Fin 3 → ℝ)} (hU : IsOpen U)
    (hxU : F x₀ • origin ∈ U) {β : (Fin 3 → ℝ) → SL2C} (hβ : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U) {w : (Fin 3 → ℝ) → ℂ}
    (hw : ContDiffOn ℝ 2 w U) (hb : ∀ q ∈ U, β q • origin = q) (hw0 : ∀ q ∈ U, w q = 0 ↔ q ∈ Λ)
    (hcurve : ∀ y, F y • origin ∈ U → SameFrame (β (F y • origin)) (F y))
    (hor : 0 < (star (deriv (fun t => w ((β (F x₀ • origin) * boost₂ t) • origin)) 0) *
      deriv (fun t => w ((β (F x₀ • origin) * boost₃ t) • origin)) 0).im)
    (hturn : ∀ q ∈ U \ Λ, ∃ u : Circle, (u : ℂ) ^ 2 * ‖w q‖ = w q ∧ SameFrame (s q) (β q * rotation u)) : Nonempty (TurnChart s Λ F x₀) := by
  have hUo : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  let c : ℝ → Fin 3 → ℝ := fun x => F x • origin
  have hc : ContDiff ℝ 2 c := contDiff_smul_origin hF
  have hcd : HasDerivAt c (deriv c x₀) x₀ := (hc.differentiable (by norm_num) x₀).hasDerivAt
  have hwU : ∀ q ∈ U, ContDiffAt ℝ 2 w q := fun q hq => hw.contDiffAt (hU.mem_nhds hq)
  have hcU : ∀ᶠ x in 𝓝 x₀, c x ∈ U := hc.continuous.continuousAt.eventually (hU.mem_nhds hxU)
  have hwc : ∀ᶠ x in 𝓝 x₀, w (c x) = 0 := hcU.mono fun x hx => (hw0 _ hx).2 (hFΛ x)
  -- a coordinate that is a parameter of the curve
  have hv : deriv c x₀ ≠ 0 := fun h0 => by
    have h1 := hasDerivAt_smul_origin (G := F) (G' := pathDeriv F x₀) (t := x₀) fun i j => ((hF i j).differentiable (by norm_num) x₀).hasDerivAt
    have h2 := h1.unique hcd
    rw [h0] at h2
    have h3 : (fderiv ℝ (fun p : Fin 3 → ℝ => F x₀ • p) origin).det ≠ 0 := (det_fderiv_smul_pos (F x₀) origin_mem).ne'
    have h4 := congrFun ((ContinuousLinearMap.toContinuousLinearEquivOfDetNeZero _ h3).map_eq_zero_iff.1 h2) 2
    have h5 : 2 * (formH (F x₀) (pathDeriv F x₀)).re = 0 := h4
    linarith
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hv
  obtain ⟨g, hg, hgc⟩ := exists_local_inverse (φ := fun x => c x i) ((contDiff_pi.1 hc i).contDiffAt) (hasDerivAt_pi.1 hcd i) hi
  let Θ : (Fin 3 → ℝ) → Fin 3 → ℝ := fun q => ![g (q i), (w q).re, (w q).im]
  have hΘ : ContDiffAt ℝ 2 Θ (c x₀) := by
    refine contDiffAt_pi.2 fun m => ?_
    fin_cases m
    · exact ContDiffAt.comp (g := g) (c x₀) hg (contDiff_apply ℝ ℝ i).contDiffAt
    · exact Complex.reCLM.contDiff.contDiffAt.comp (c x₀) (hwU _ hxU)
    · exact Complex.imCLM.contDiff.contDiffAt.comp (c x₀) (hwU _ hxU)
  have hΘc : ∀ᶠ x in 𝓝 x₀, Θ (c x) = ![x, 0, 0] := by
    filter_upwards [hgc, hwc] with x h1 h2
    show ![g (c x i), (w (c x)).re, (w (c x)).im] = _
    rw [h1, h2]; rfl
  have hΘd := (hΘ.differentiableAt (by norm_num)).hasFDerivAt
  have hwd := ((hwU _ hxU).differentiableAt (by norm_num)).hasFDerivAt
  have hdet : 0 < (fderiv ℝ Θ (c x₀)).det := by
    refine det_pos_of_transverse hF ht ht' (hcurve x₀ hxU) ((hwU _ hxU).differentiableAt (by norm_num)) hwc hor (fun v hv => ?_) (fun v => ?_) fun v => ?_
    · have h1 : HasDerivAt (fun x => Θ (c x) 0) (fderiv ℝ Θ (c x₀) v 0) x₀ := hasDerivAt_pi.1 (hΘd.comp_hasDerivAt x₀ hv) 0
      exact h1.unique ((hasDerivAt_id x₀).congr_of_eventuallyEq (hΘc.mono fun x hx => congrFun hx 0))
    · exact congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T v) ((hasFDerivAt_pi'.1 hΘd 1).unique (Complex.reCLM.hasFDerivAt.comp (c x₀) hwd))
    · exact congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T v) ((hasFDerivAt_pi'.1 hΘd 2).unique (Complex.imCLM.hasFDerivAt.comp (c x₀) hwd))
  -- the inverse function theorem
  have hstrict := hΘ.hasStrictFDerivAt' (f' := (fderiv ℝ Θ (c x₀)).toContinuousLinearEquivOfDetNeZero hdet.ne') (by simpa using hΘd) (by norm_num)
  have hgood : ∀ᶠ q in 𝓝 (c x₀), (q ∈ U ∧ q ∈ upperHalfSpace) ∧ ContDiffAt ℝ 2 Θ q ∧ 0 < (fderiv ℝ Θ q).det := by
    have h1 : ContinuousAt (fderiv ℝ Θ) (c x₀) := (hΘ.fderiv_right (m := 1) (by norm_num)).continuousAt
    filter_upwards [hU.mem_nhds hxU, hUo.mem_nhds ((mobiusSMul_mem_iff (F x₀) _).2 origin_mem), hΘ.eventually (by norm_num),
      (ContinuousLinearMap.continuous_det.continuousAt.comp h1).eventually (lt_mem_nhds hdet)] with q a b c d using ⟨⟨a, b⟩, c, d⟩
  obtain ⟨O, hOsub, hO, hcO⟩ := mem_nhds_iff.1 hgood
  let T := (hstrict.toOpenPartialHomeomorph Θ).restrOpen O hO
  have hTc : c x₀ ∈ T.source := ⟨hstrict.mem_toOpenPartialHomeomorph_source, hcO⟩
  have hTO : ∀ q ∈ T.source, q ∈ O := fun q hq => hq.2
  have hTe : ∀ q, T q = Θ q := fun q => rfl
  obtain ⟨ε, hε, hεs⟩ := Metric.eventually_nhds_iff.1 (hΘc.and (hc.continuous.continuousAt.eventually (T.open_source.mem_nhds hTc)))
  let V : Set (Fin 3 → ℝ) := {y | |y 0 - x₀| < ε}
  have hV : IsOpen V := isOpen_lt ((continuous_apply 0).sub continuous_const).abs continuous_const
  let Ψ := T.symm.restrOpen V hV
  have hsrc : ∀ y ∈ Ψ.source, y ∈ T.target := fun y hy => hy.1
  have hΨO : ∀ y ∈ Ψ.source, Ψ y ∈ O := fun y hy => hTO _ (T.map_target (hsrc y hy))
  have hΘΨ : ∀ y ∈ Ψ.source, Θ (Ψ y) = y := fun y hy => T.right_inv (hsrc y hy)
  have hΨs : ∀ y ∈ Ψ.source, ContDiffAt ℝ 2 Ψ y := fun y hy => by
    have h1 := (hOsub (hΨO y hy)).2
    exact T.contDiffAt_symm (f₀' := (fderiv ℝ Θ (Ψ y)).toContinuousLinearEquivOfDetNeZero h1.2.ne') (hsrc y hy)
      (by simpa using (h1.1.differentiableAt (by norm_num)).hasFDerivAt) h1.1
  have hax : ∀ y ∈ Ψ.source, w (Ψ y) = axisCoord y := fun y hy => by
    have h1 := congrFun (hΘΨ y hy) 1
    have h2 := congrFun (hΘΨ y hy) 2
    have h1' : (w (Ψ y)).re = y 1 := h1
    have h2' : (w (Ψ y)).im = y 2 := h2
    rw [axisCoord_apply, ← h1', ← h2', mul_comm]
    exact (Complex.re_add_im _).symm
  have hcs : ∀ x, |x - x₀| < ε → T.symm ![x, 0, 0] = c x := fun x hx => by
    obtain ⟨h1, h2⟩ := hεs (y := x) hx
    rw [← h1, ← hTe]
    exact T.left_inv h2
  refine ⟨{ Ψ := Ψ
            mem := ⟨?_, ?_⟩
            smooth := fun y hy => (hΨs y hy).contDiffWithinAt
            det_pos := fun y hy => ?_
            target := fun q hq => ?_
            axis := fun y hy => ?_
            b := fun y => β (Ψ y)
            b_smooth := fun i j y hy => ?_
            base := fun y hy => hb _ (hOsub (hΨO y hy)).1.1
            curve := fun x hx => ?_
            turn := fun y hy h0 => ?_ }⟩
  · show ![x₀, 0, 0] ∈ T.target
    rw [← (hεs (y := x₀) (by simpa using hε)).1]
    exact T.map_source hTc
  · show |x₀ - x₀| < ε
    simpa using hε
  · have h1 := (hOsub (hΨO y hy)).2
    have h2 := (h1.1.differentiableAt (by norm_num)).hasFDerivAt.comp y ((hΨs y hy).differentiableAt (by norm_num)).hasFDerivAt
    have h3 : HasFDerivAt (fun y => Θ (Ψ y)) (ContinuousLinearMap.id ℝ _) y := (hasFDerivAt_id y).congr_of_eventuallyEq (by
      filter_upwards [Ψ.open_source.mem_nhds hy] with z hz using hΘΨ z hz)
    have h4 := congrArg ContinuousLinearMap.det (h2.unique h3)
    have h5 : ((fderiv ℝ Θ (Ψ y)).comp (fderiv ℝ Ψ y)).det = (fderiv ℝ Θ (Ψ y)).det * (fderiv ℝ Ψ y).det := LinearMap.det_comp _ _
    have h6 : (ContinuousLinearMap.id ℝ (Fin 3 → ℝ)).det = 1 := LinearMap.det_id
    rw [h5, h6] at h4
    exact pos_of_mul_pos_right (h4 ▸ one_pos) h1.2.le
  · have h1 := hΨO _ (Ψ.map_target hq)
    rw [Ψ.right_inv hq] at h1
    exact (hOsub h1).1.2
  · rw [← hw0 _ (hOsub (hΨO y hy)).1.1, hax y hy, axisCoord_apply, axisSq]
    constructor
    · intro h
      have h1 := congrArg Complex.re h
      have h2 := congrArg Complex.im h
      simp at h1 h2
      rw [h1, h2]; ring
    · intro h
      have h1 : y 1 = 0 := by nlinarith [sq_nonneg (y 1), sq_nonneg (y 2)]
      have h2 : y 2 = 0 := by nlinarith [sq_nonneg (y 1), sq_nonneg (y 2)]
      rw [h1, h2]; simp
  · exact (((hβ i j).contDiffAt (hU.mem_nhds (hOsub (hΨO y hy)).1.1)).comp y (hΨs y hy)).contDiffWithinAt
  · have h1 : Ψ ![x, 0, 0] = c x := hcs x hx.2
    have h2 := (hOsub (hΨO _ hx)).1.1
    rw [h1] at h2 ⊢
    exact hcurve x h2
  · have h1 := (hOsub (hΨO y hy)).1.1
    have h2 : Ψ y ∉ Λ := fun h => h0 (by
      have h3 := (hw0 _ h1).2 h
      rw [hax y hy, axisCoord_apply] at h3
      have h1 := congrArg Complex.re h3
      have h2 := congrArg Complex.im h3
      simp at h1 h2
      rw [axisSq, h1, h2]; ring)
    obtain ⟨u, hu, h3⟩ := hturn _ ⟨h1, h2⟩
    rw [hax y hy] at hu
    exact ⟨u, hu, h3⟩

end QOU.HyperbolicVolume.Neumann
