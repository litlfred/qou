import QOU.Transcendental.MathlibExt.KhesinClosed.FiniteCrossings
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# Almost every chord from a point crosses a disc transversally

Let `G` be a disc in `M` and `p` a point in a chart that does not lie on `G`. For almost every `m`
the segment from `p` to `m` misses the boundary of `G` and crosses the inside transversally, and
`m` does not lie on `G` (`ae_chord`). The bad points `m` are the critical values of the map
`(w, l) ↦ p + l (G w - p)`, and the cone over the boundary.

Archimedean step: T2 critical values of a map of `ℝ³` form a null set
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-! ### Critical values -/

/-- `ℝ³` as `ℂ × ℝ`. -/
noncomputable def splitR3 : R3 ≃L[ℝ] ℂ × ℝ :=
  LinearEquiv.toContinuousLinearEquiv
    { toFun := fun v => (⟨v 0, v 1⟩, v 2)
      invFun := fun p => ![p.1.re, p.1.im, p.2]
      map_add' := fun u v => rfl
      map_smul' := fun c v => Prod.ext (Complex.ext (by simp) (by simp)) rfl
      left_inv := fun v => by funext i; fin_cases i <;> rfl
      right_inv := fun p => rfl }

lemma splitR3_single :
    splitR3 (Pi.single 0 1) = ((1 : ℂ), (0 : ℝ)) ∧ splitR3 (Pi.single 1 1) = (Complex.I, 0) ∧
      splitR3 (Pi.single 2 1) = (0, 1) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · change ((⟨_, _⟩ : ℂ), _) = _
    refine Prod.ext (Complex.ext ?_ ?_) ?_ <;> simp

/-- The critical values of a map of `ℂ × ℝ` to `ℝ³` form a null set. -/
theorem volume_critical {f : ℂ × ℝ → R3} {f' : ℂ × ℝ → ℂ × ℝ →L[ℝ] R3} {S : Set (ℂ × ℝ)}
    (hf : ∀ x ∈ S, HasFDerivWithinAt f (f' x) S x)
    (h0 : ∀ x ∈ S, det3 (f' x (1, 0)) (f' x (Complex.I, 0)) (f' x (0, 1)) = 0) :
    volume (f '' S) = 0 := by
  have e : f '' S = (fun v => f (splitR3 v)) '' (splitR3 ⁻¹' S) := by
    rw [← image_image f splitR3, image_preimage_eq S splitR3.surjective]
  rw [e]
  refine addHaar_image_eq_zero_of_det_fderivWithin_eq_zero volume
    (f' := fun v => (f' (splitR3 v)).comp (splitR3 : R3 →L[ℝ] ℂ × ℝ)) (fun v hv => ?_)
    fun v hv => ?_
  · exact (hf _ hv).comp v splitR3.hasFDerivAt.hasFDerivWithinAt (mapsTo_preimage _ _)
  · have h1 := h0 _ hv
    obtain ⟨s0, s1, s2⟩ := splitR3_single
    let A : R3 →L[ℝ] R3 := (f' (splitR3 v)).comp (splitR3 : R3 →L[ℝ] ℂ × ℝ)
    have h2 : LinearMap.det (A : R3 →ₗ[ℝ] R3) = det3 (A (Pi.single 0 1)) (A (Pi.single 1 1))
        (A (Pi.single 2 1)) := by
      rw [← LinearMap.det_toMatrix', ← Matrix.det_transpose, det3_expand, Matrix.det_fin_three]
      simp only [Matrix.transpose_apply, LinearMap.toMatrix'_apply]
      have h3 : ∀ i j : Fin 3, (A : R3 →ₗ[ℝ] R3) (fun j' => if j' = j then 1 else 0) i =
          A (Pi.single j 1) i := fun i j => by
        have h4 : (fun j' => if j' = j then (1 : ℝ) else 0) = Pi.single j 1 := by
          funext j'; simp [Pi.single_apply]
        rw [h4]; rfl
      simp only [h3]
      ring
    change LinearMap.det (A : R3 →ₗ[ℝ] R3) = 0
    rw [h2]
    change det3 (f' (splitR3 v) (splitR3 (Pi.single 0 1)))
        (f' (splitR3 v) (splitR3 (Pi.single 1 1)))
      (f' (splitR3 v) (splitR3 (Pi.single 2 1))) = 0
    rw [s0, s1, s2]; exact h1

lemma det3_zero_right (p q : R3) : det3 p q 0 = 0 := by simp [det3_expand]

/-- The image of a set of the plane is a null set of `ℝ³`. -/
lemma volume_plane {g : ℂ → R3} {S : Set ℂ} (hg : DifferentiableOn ℝ g S) :
    volume (g '' S) = 0 := by
  have e : g '' S = (fun p : ℂ × ℝ => g p.1) '' (S ×ˢ univ) := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩; exact ⟨(z, 0), ⟨hz, mem_univ _⟩, rfl⟩
    · rintro ⟨p, hp, rfl⟩; exact ⟨p.1, hp.1, rfl⟩
  rw [e]
  refine volume_critical (f' := fun p => (fderivWithin ℝ g S p.1).comp
    (ContinuousLinearMap.fst ℝ ℂ ℝ)) (fun p hp => ?_) fun p hp => ?_
  · exact (hg _ hp.1).hasFDerivWithinAt.comp p hasFDerivAt_fst.hasFDerivWithinAt fun q hq => hq.1
  · have : (fderivWithin ℝ g S p.1).comp (ContinuousLinearMap.fst ℝ ℂ ℝ) ((0 : ℂ), (1 : ℝ)) =
      0 := by
      simp
    rw [this, det3_zero_right]

/-- The cone over a curve that is differentiable off a countable set is a null set. -/
lemma volume_cone (p : R3) {γ : ℝ → R3} {S C : Set ℝ} (hC : C.Countable)
    (hγ : ∀ s ∈ S \ C, DifferentiableAt ℝ γ s) :
    volume {m | ∃ s ∈ S, ∃ l : ℝ, m = p + l • (γ s - p)} = 0 := by
  have h1 : volume ((fun z : ℂ => p + z.im • (γ z.re - p)) '' {z | z.re ∈ S \ C}) = 0 := by
    refine volume_plane fun z hz => DifferentiableAt.differentiableWithinAt ?_
    have h2 : DifferentiableAt ℝ (fun z : ℂ => γ z.re) z :=
      (hγ _ hz).comp z Complex.reCLM.differentiableAt
    exact (differentiableAt_const p).add
      (Complex.imCLM.differentiableAt.smul (h2.sub (differentiableAt_const p)))
  have h3 : ∀ s, volume ((fun z : ℂ => p + z.im • (γ s - p)) '' univ) = 0 := fun s => by
    refine volume_plane fun z _ => DifferentiableAt.differentiableWithinAt ?_
    exact (differentiableAt_const p).add
      (Complex.imCLM.differentiableAt.smul (differentiableAt_const _))
  have h4 := (measure_biUnion_null_iff hC).2 fun s _ => h3 s
  refine measure_mono_null ?_ (measure_union_null h1 h4)
  rintro m ⟨s, hs, l, rfl⟩
  by_cases hsC : s ∈ C
  · exact Or.inr (mem_iUnion₂.2 ⟨s, hsC, ⟨⟨0, l⟩, mem_univ _, rfl⟩⟩)
  · exact Or.inl ⟨⟨s, l⟩, ⟨hs, hsC⟩, rfl⟩

/-! ### Discs -/

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- A disc: continuous on the closed unit disc, `C¹` inside, and with a boundary curve that is
differentiable off a countable set. -/
structure IsDisc (G : ℂ → M) : Prop where
  cont : ContinuousOn G (Metric.closedBall 0 1)
  smooth : ContMDiffOn 𝓘(ℝ, ℂ) I 1 G (Metric.ball 0 1)
  bdry : ∃ C : Set ℝ, C.Countable ∧ ∀ s ∈ Icc (0 : ℝ) 1 \ C,
    MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => G (ring 0 1 s)) s

lemma IsDisc.mdiff {G : ℂ → M} (hG : IsDisc I G) {w : ℂ} (hw : w ∈ Metric.ball (0 : ℂ) 1) :
    MDifferentiableAt 𝓘(ℝ, ℂ) I G w :=
  (hG.smooth.contMDiffAt (Metric.isOpen_ball.mem_nhds hw)).mdifferentiableAt le_rfl

/-- A point of the unit circle. -/
lemma exists_ring {w : ℂ} (hw : ‖w‖ = 1) : ∃ s ∈ Icc (0 : ℝ) 1, w = ring 0 1 s := by
  let s := Int.fract (Complex.arg w / (2 * Real.pi))
  refine ⟨s, ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, ?_⟩
  have h1 : 2 * Real.pi * s = Complex.arg w - ⌊Complex.arg w / (2 * Real.pi)⌋ * (2 * Real.pi) := by
    change 2 * Real.pi * (Complex.arg w / (2 * Real.pi) - ⌊Complex.arg w / (2 * Real.pi)⌋) = _
    have := Real.pi_ne_zero
    field_simp
  have h2 : Circle.exp (2 * Real.pi * s) = Circle.exp (Complex.arg w) := by
    refine Circle.exp_eq_exp.2 ⟨-⌊Complex.arg w / (2 * Real.pi)⌋, ?_⟩
    rw [h1]; push_cast; ring
  rw [ring, h2, Circle.coe_exp, Complex.ofReal_one, one_mul, zero_add]
  have h3 := Complex.norm_mul_exp_arg_mul_I w
  rw [hw, Complex.ofReal_one, one_mul] at h3
  exact h3.symm

/-- **Almost every chord from a point crosses a disc transversally.** -/
theorem ae_chord {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {G : ℂ → M}
    (hG : IsDisc I G) {p : R3} (hp : k.symm p ∉ G '' Metric.closedBall 0 1) :
    ∀ᵐ m : R3, k.symm m ∉ G '' Metric.closedBall 0 1 ∧
      ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t : ℝ, G w = k.symm (p + t • (m - p)) →
        w ∈ Metric.ball (0 : ℂ) 1 ∧
          det3 (fderiv ℝ (fun z => k (G z)) w 1) (fderiv ℝ (fun z => k (G z)) w Complex.I)
            (m - p) ≠ 0 := by
  obtain ⟨C, hC, hCd⟩ := hG.bdry
  let g : ℂ → R3 := fun z => k (G z)
  let O : Set ℂ := Metric.ball 0 1 ∩ G ⁻¹' k.source
  have hO : IsOpen O := (hG.cont.mono Metric.ball_subset_closedBall).isOpen_inter_preimage
    Metric.isOpen_ball k.open_source
  have hgd : ∀ w ∈ O, DifferentiableAt ℝ g w := fun w hw =>
    mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hw.2).comp w (hG.mdiff hw.1))
  -- the boundary
  let S : Set ℝ := {s | s ∈ Icc (0 : ℝ) 1 ∧ G (ring 0 1 s) ∈ k.source}
  have h1 : volume {m | ∃ s ∈ S, ∃ l : ℝ, m = p + l • (g (ring 0 1 s) - p)} = 0 :=
    volume_cone p (γ := fun s => g (ring 0 1 s)) hC fun s hs =>
      mdifferentiableAt_iff_differentiableAt.1
        ((hk.mdiff hs.1.2).comp s (hCd s ⟨hs.1.1, hs.2⟩))
  -- the inner points
  have h2 : volume (g '' O) = 0 :=
    volume_plane fun w hw => (hgd w hw).differentiableWithinAt
  -- the critical values
  let S' : Set (ℂ × ℝ) := {x | x.1 ∈ O ∧
    det3 (fderiv ℝ g x.1 1) (fderiv ℝ g x.1 Complex.I) (g x.1 - p) = 0}
  have h3 : volume ((fun x : ℂ × ℝ => p + x.2 • (g x.1 - p)) '' S') = 0 := by
    have hd : ∀ x ∈ S', HasFDerivAt (fun x : ℂ × ℝ => p + x.2 • (g x.1 - p))
        (x.2 • (fderiv ℝ g x.1).comp (ContinuousLinearMap.fst ℝ ℂ ℝ) +
          (ContinuousLinearMap.snd ℝ ℂ ℝ).smulRight (g x.1 - p)) x := fun x hx => by
      have h4 : HasFDerivAt (fun x : ℂ × ℝ => g x.1) _ x :=
        HasFDerivAt.comp (g := g) (f := Prod.fst) x (hgd x.1 hx.1).hasFDerivAt hasFDerivAt_fst
      exact (hasFDerivAt_snd.smul (h4.sub_const p)).const_add p
    refine volume_critical (fun x hx => (hd x hx).hasFDerivWithinAt) fun x hx => ?_
    have h5 := hx.2
    rw [det3_expand] at h5 ⊢
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_fst',
      ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.coe_snd', zero_smul, add_zero,
          map_zero, smul_zero, zero_add, one_smul,
      Pi.smul_apply, smul_eq_mul]
    linear_combination x.2 ^ 2 * h5
  have hmt : ∀ z, k.symm z ∈ k.source := hk.symm_mem
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h1, measure_eq_zero_iff_ae_notMem.1 h2,
    measure_eq_zero_iff_ae_notMem.1 h3] with m n1 n2 n3
  have key : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t : ℝ, t ≠ 0 → G w = k.symm (p + t • (m - p)) →
      w ∈ O ∧ g w = p + t • (m - p) ∧ m = p + t⁻¹ • (g w - p) := fun w hw t ht h => by
    have h4 : G w ∈ k.source := by rw [h]; exact hmt _
    have h5 : g w = p + t • (m - p) := by change k (G w) = _; rw [h, hk.right_inv]
    have h6 : m = p + t⁻¹ • (g w - p) := by
      rw [h5, add_sub_cancel_left, inv_smul_smul₀ ht, add_sub_cancel]
    refine ⟨⟨?_, h4⟩, h5, h6⟩
    rw [mem_ball_zero_iff]
    refine lt_of_le_of_ne (mem_closedBall_zero_iff.1 hw) fun h7 => ?_
    obtain ⟨s, hs, rfl⟩ := exists_ring h7
    exact n1 ⟨s, ⟨hs, h4⟩, t⁻¹, h6⟩
  refine ⟨?_, fun w hw t h => ?_⟩
  · rintro ⟨w, hw, h⟩
    obtain ⟨h4, h5, -⟩ := key w hw 1 one_ne_zero (by rw [h, one_smul, add_sub_cancel])
    rw [one_smul, add_sub_cancel] at h5
    exact n2 ⟨w, h4, h5⟩
  · have ht : t ≠ 0 := by
      rintro rfl
      exact hp ⟨w, hw, by rw [h, zero_smul, add_zero]⟩
    obtain ⟨h4, h5, h6⟩ := key w hw t ht h
    refine ⟨h4.1, fun h7 => n3 ⟨(w, t⁻¹), ⟨h4, ?_⟩, h6.symm⟩⟩
    have h8 : g w - p = t • (m - p) := by rw [h5, add_sub_cancel_left]
    change det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (g w - p) = 0
    rw [h8]
    have h9 : det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (t • (m - p)) =
        t * det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (m - p) := by
      simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
    rw [h9, h7, mul_zero]

end MathlibExt.KhesinClosed
