/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.AntiholoComp

set_option autoImplicit false

/-!
# A map that conjugates the coordinates is antiholomorphic

Let `X` and `Y` be Riemann surfaces in projective space, `Y` compact, and let `φ : X → Y` be a map for which the coordinates of
`φ x` are the complex conjugates of the coordinates of `x`, up to a factor. Then `φ` is antiholomorphic.

*Proof.* The map is continuous: along an ultrafilter that converges to `p`, the points `φ x` converge to some `y`, and in the limit
`y` and `φ p` have proportional coordinates, so they are equal. Near `φ p` a quotient of two coordinates is a local coordinate. Its value
at `φ x` is the conjugate of the same quotient at `x`, which is a holomorphic function of `x`. ∎

Archimedean step: T3 `antiholo_of_coords`
-/

open Filter Topology ComplexConjugate

open scoped Manifold

namespace RiemannSurfaceField

theorem antiholo_of_coords {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
    [CompactSpace Y] {n : ℕ} {F : X → X → Fin n → ℂ} {G : Y → Y → Fin n → ℂ} (hF : IsEmbedding F) (hG : IsEmbedding G) {φ : X → Y}
    (h : ∀ x, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, G (φ x) (φ x) i = c * conj (F x x i)) : Antiholo φ := by
  -- near `p` the lift at `p` and the lift at `φ p` are conjugate up to a factor
  have hscale : ∀ (p : X) (y : Y) (l : Filter X), l ≤ 𝓝 p → Tendsto φ l (𝓝 y) →
      ∀ᶠ x in l, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, G y (φ x) i = c * conj (F p x i) := fun p y l hl hy => by
    filter_upwards [hl (hF.scale p), hy.eventually (hG.scale y)] with x ⟨a, ha, h1⟩ ⟨b, hb, h2⟩
    obtain ⟨c, hc, h3⟩ := h x
    refine ⟨b * c * (conj a)⁻¹, by simp [hb, hc, ha], fun i => ?_⟩
    have ha' : conj a ≠ 0 := by simpa using ha
    rw [h2, h1, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, map_mul, h3, mul_assoc _ (conj a)⁻¹, inv_mul_cancel_left₀ ha']
    ring
  have hcont : ∀ p, ContinuousAt φ p := fun p => by
    refine tendsto_iff_ultrafilter _ _ _ |>.2 fun U hU => ?_
    obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds (U.map φ) (by simp)
    have hy' : Tendsto φ U (𝓝 y) := hy
    suffices hyq : y = φ p by rwa [← hyq]
    obtain ⟨-, l, hl, -⟩ := hF.immersion p
    obtain ⟨c, hc, h3⟩ := h p
    have hl' : conj (F p p l) ≠ 0 := by simpa using hl
    have hFc : ∀ i, Tendsto (fun x => conj (F p x i)) U (𝓝 (conj (F p p i))) := fun i =>
      (Complex.continuous_conj.tendsto _).comp ((hF.continuousAt_lift p i).tendsto.mono_left hU)
    have hGc : ∀ i, Tendsto (fun x => G y (φ x) i) U (𝓝 (G y y i)) := fun i => (hG.continuousAt_lift y i).tendsto.comp hy'
    have key : ∀ i, G y y i * conj (F p p l) = G y y l * conj (F p p i) := fun i =>
      tendsto_nhds_unique ((hGc i).mul (hFc l)) (((hGc l).mul (hFc i)).congr' ((hscale p y U hU hy').mono fun x ⟨b, _, hb⟩ => by
        change _ = G y (φ x) i * conj (F p x l)
        rw [hb, hb]; ring))
    refine hG.inj y (φ p) (G y y l * (conj (F p p l))⁻¹ * c⁻¹) (funext fun i => ?_)
    rw [Pi.smul_apply, h3, smul_eq_mul]
    have : G y y i = G y y l * conj (F p p i) * (conj (F p p l))⁻¹ := by rw [← key, mul_inv_cancel_right₀ hl']
    rw [this, mul_assoc _ c⁻¹, inv_mul_cancel_left₀ hc]
    ring
  refine ⟨continuous_iff_continuousAt.2 hcont, fun p => ?_⟩
  obtain ⟨i, l, hl, d, hd, hT⟩ := hG.exists_coordinate (φ p)
  set t : Y → ℂ := fun y => G (φ p) y i / G (φ p) y l
  have hp := mem_chart_source ℂ p
  have hq := mem_chart_source ℂ (φ p)
  have hFl : F p p l ≠ 0 := fun e => by
    obtain ⟨c, -, h3⟩ := h p
    exact hl (by rw [h3, e, map_zero, mul_zero])
  have h1 : ∀ᶠ x in 𝓝 p, coordFun (φ p) t (chartAt ℂ (φ p) (φ x)) = conj (F p x i / F p x l) := by
    filter_upwards [hscale p (φ p) (𝓝 p) le_rfl (hcont p), (hcont p).eventually ((chartAt ℂ (φ p)).open_source.mem_nhds hq)]
      with x ⟨c, hc0, hc⟩ hs
    refine (congrArg t ((chartAt ℂ (φ p)).left_inv hs)).trans ?_
    change G (φ p) (φ x) i / G (φ p) (φ x) l = _
    rw [hc, hc, mul_div_mul_left _ _ hc0, map_div₀]
  have hchart : ContinuousAt (fun x => chartAt ℂ (φ p) (φ x)) p := ((chartAt ℂ (φ p)).continuousAt hq).comp (hcont p)
  have h2 : ∀ᶠ x in 𝓝 p, hT.localInverse _ _ _ hd (conj (F p x i / F p x l)) = chartAt ℂ (φ p) (φ x) := by
    filter_upwards [h1, hchart.eventually (hT.hasStrictFDerivAt_equiv hd).eventually_left_inverse] with x hx hy
    rw [← hx]
    exact hy
  have hsymm : Tendsto (chartAt ℂ p).symm (𝓝 (chartAt ℂ p p)) (𝓝 p) := by
    have := ((chartAt ℂ p).continuousAt_symm (mem_chart_target ℂ p)).tendsto
    rwa [(chartAt ℂ p).left_inv hp] at this
  have hS : DifferentiableAt ℂ (coordFun p fun x => F p x i / F p x l) (chartAt ℂ p p) :=
    (hF.holo p i).differentiableAt.div (hF.holo p l).differentiableAt
      (by change F p ((chartAt ℂ p).symm (chartAt ℂ p p)) l ≠ 0; rwa [(chartAt ℂ p).left_inv hp])
  have h4 : conj (coordFun p (fun x => F p x i / F p x l) (chartAt ℂ p p)) = coordFun (φ p) t (chartAt ℂ (φ p) (φ p)) :=
    (congrArg (fun x => conj (F p x i / F p x l)) ((chartAt ℂ p).left_inv hp)).trans h1.self_of_nhds.symm
  have h5 := (hT.to_localInverse hd).hasDerivAt.differentiableAt
  rw [← h4] at h5
  have h6 : DifferentiableAt ℂ (fun w => conj (hT.localInverse _ _ _ hd (conj w)))
      (coordFun p (fun x => F p x i / F p x l) (chartAt ℂ p p)) := by
    have := _root_.DifferentiableAt.conj_conj h5
    rwa [Complex.conj_conj] at this
  exact (h6.comp _ hS).congr_of_eventuallyEq ((hsymm.eventually h2).mono fun z hz => (congrArg conj hz).symm)

end RiemannSurfaceField
