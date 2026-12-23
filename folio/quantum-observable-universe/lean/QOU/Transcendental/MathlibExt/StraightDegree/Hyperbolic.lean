import QOU.Transcendental.MathlibExt.StraightDegree.Fundamental
import QOU.Transcendental.HyperbolicVolume.Cocycle
import MathlibExt.OrderedConeProjective

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

/-- The coordinates `(|z|² + t², Re z, Im z, 1)`. -/
theorem rowV_liftH (p : H3) :
    rowV (liftH p) = ![‖p.z‖ ^ 2 + p.t ^ 2, p.z.re, p.z.im, 1] := rfl

/-- The point of `H³` with given coordinates in the hyperplane, continuously extended. -/
def back (w : Fin 4 → ℝ) : ℂ × ℝ := (⟨w 1, w 2⟩, Real.sqrt (w 0 - (w 1 ^ 2 + w 2 ^ 2)))

theorem back_rowV (p : H3) : back (rowV (liftH p)) = H3.coords p := by
  have h : ‖p.z‖ ^ 2 = p.z.re ^ 2 + p.z.im ^ 2 := by
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
  refine Prod.ext rfl ?_
  show Real.sqrt (‖p.z‖ ^ 2 + p.t ^ 2 - (p.z.re ^ 2 + p.z.im ^ 2)) = p.t
  rw [h, add_sub_cancel_left, Real.sqrt_sq p.pos.le]

theorem continuous_back : Continuous back := by
  refine Continuous.prodMk ?_ (Real.continuous_sqrt.comp (by fun_prop))
  have : (fun w : Fin 4 → ℝ => (⟨w 1, w 2⟩ : ℂ)) = fun w => (w 1 : ℂ) + (w 2 : ℂ) * Complex.I :=
    funext fun w => (Complex.mk_eq_add_mul_I _ _)
  rw [this]; fun_prop

theorem continuous_rowV_liftH : Continuous fun p : H3 => rowV (liftH p) := by
  have hc := H3.isOpenEmbedding_coords.continuous
  have h1 : Continuous fun p : H3 => p.z := continuous_fst.comp hc
  have h2 : Continuous fun p : H3 => p.t := continuous_snd.comp hc
  refine continuous_pi fun i => ?_
  fin_cases i
  · exact (h1.norm.pow 2).add (h2.pow 2)
  · exact Complex.continuous_re.comp h1
  · exact Complex.continuous_im.comp h1
  · exact continuous_const

/-- **Hyperbolic 3-space as a geometry**: the hyperboloid of Hermitian matrices, seen from the origin
in the hyperplane where the last entry is `1`. Its geodesic simplices are the hyperbolic ones. -/
def geom : Geom 3 H3 where
  L p := rowV (liftH p)
  φ := LinearMap.proj 3
  φ_L _ := rfl
  ind := .of_comp continuous_rowV_liftH continuous_back (by
    rw [show back ∘ (fun p : H3 => rowV (liftH p)) = H3.coords from funext back_rowV]
    exact H3.isOpenEmbedding_coords.isInducing)

theorem full : geom.Full := fun p => by
  have h : 0 < rowV (liftH p) 0 - (rowV (liftH p) 1 ^ 2 + rowV (liftH p) 2 ^ 2) := by
    have h1 := congrArg Prod.snd (back_rowV p)
    by_contra hn
    have h2 : Real.sqrt (rowV (liftH p) 0 - (rowV (liftH p) 1 ^ 2 + rowV (liftH p) 2 ^ 2)) = p.t := h1
    rw [Real.sqrt_eq_zero_of_nonpos (not_lt.1 hn)] at h2
    exact p.pos.ne h2
  have hc : Continuous fun w : Fin 4 → ℝ => w 0 - (w 1 ^ 2 + w 2 ^ 2) := by fun_prop
  filter_upwards [hc.continuousAt.eventually (lt_mem_nhds h)] with w hw hw3
  refine ⟨⟨⟨w 1, w 2⟩, Real.sqrt (w 0 - (w 1 ^ 2 + w 2 ^ 2)), Real.sqrt_pos.2 hw⟩, ?_⟩
  show rowV (liftH _) = w
  rw [rowV_liftH]
  funext i
  fin_cases i
  · show ‖(⟨w 1, w 2⟩ : ℂ)‖ ^ 2 + Real.sqrt (w 0 - (w 1 ^ 2 + w 2 ^ 2)) ^ 2 = w 0
    rw [Real.sq_sqrt hw.le, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
  · rfl
  · rfl
  · exact (show w 3 = 1 from hw3).symm

theorem nullPlanes : geom.NullPlanes H3.vol := fun ψ hψ => by
  refine measure_mono_null (fun p hp => ?_) (vol_lin_null hψ)
  have h : ∑ i : Fin 4, rowV (liftH p) i * ψ i = 0 := hp
  rw [Fin.sum_univ_four] at h
  have h' : (‖p.z‖ ^ 2 + p.t ^ 2) * ψ 0 + p.z.re * ψ 1 + p.z.im * ψ 2 + 1 * ψ 3 = 0 := h
  show ψ 0 * (‖p.z‖ ^ 2 + p.t ^ 2) + ψ 1 * p.z.re + ψ 2 * p.z.im + ψ 3 * 1 = 0
  linear_combination h'

/-- The hulls of this geometry are the geodesic simplices. -/
theorem hull_eq (v : Fin 4 → H3) : geom.hull v = geodSimplex (Sum.inl ∘ v) := by
  ext p
  constructor
  · rintro ⟨r, hr, c, hc, h⟩
    refine ⟨fun i => r⁻¹ * c i, fun i => mul_nonneg (inv_nonneg.2 hr.le) (hc i), ?_⟩
    refine rowV_inj fun s => ?_
    rw [rowV_fsum]
    have h1 := congrFun h s
    simp only [Pi.smul_apply, smul_eq_mul, Finset.sum_apply] at h1
    have h2 : rowV (liftH p) s = r⁻¹ * (r * rowV (liftH p) s) := by
      rw [← mul_assoc, inv_mul_cancel₀ hr.ne', one_mul]
    rw [h2]
    refine (congrArg _ h1).trans ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => (mul_assoc _ _ _).symm
  · rintro ⟨μ, hμ, h⟩
    refine ⟨1, one_pos, μ, hμ, ?_⟩
    rw [one_smul]
    funext s
    show rowV (liftH p) s = _
    rw [h, rowV_fsum, Finset.sum_apply]
    rfl

theorem finHull : geom.FinHull H3.vol := fun v => by
  rw [hull_eq]; exact (vol_geodSimplex_lt_top _).ne

/-- Every simplex has volume at most `v₃ = Cl₂(π/3)`. -/
theorem vol_hull_le (v : Fin 4 → H3) :
    H3.vol (geom.hull v) ≤ ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  rw [hull_eq, ← blochD_ω_eq_Cl_2]; exact vol_geodSimplex_le _

theorem Cl_2_nonneg : 0 ≤ ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [← blochD_ω_eq_Cl_2]; exact blochD_ω_pos.le

/-- The action of `g ∈ SL₂(ℂ)` as a homeomorphism. -/
def act (g : SL2) : H3 ≃ₜ H3 where
  toFun := smulH g
  invFun := smulH g⁻¹
  left_inv p := by rw [← smulH_mul, inv_mul_cancel, smulH_one]
  right_inv p := by rw [← smulH_mul, mul_inv_cancel, smulH_one]
  continuous_toFun := continuous_smulH g
  continuous_invFun := continuous_smulH g⁻¹

/-- **`SL₂(ℂ)` acts by symmetries**: it preserves volume and degree. -/
theorem sym (g : SL2) : geom.Sym H3.vol (act g) := by
  constructor
  · refine ⟨(act g).continuous.measurable, Measure.ext fun s hs => ?_⟩
    rw [Measure.map_apply (act g).continuous.measurable hs, ← (act g).image_symm]
    exact vol_image_smulH g⁻¹ s
  · intro v y
    choose r hr hv using fun i => liftH_smulH g (v i)
    obtain ⟨s, hs, hy⟩ := liftH_smulH g y
    have e : ∀ (r : ℝ) (p : H3), rowV (r • hermAct g (liftH p)) =
        r • Matrix.vecMul (rowV (liftH p)) (lorM g).transpose := fun r p => by
      funext i
      rw [rowV_smul, rowV_hermAct, Pi.smul_apply, smul_eq_mul, Matrix.vecMul, dotProduct]
      simp only [Matrix.transpose_apply, mul_comm]
    have h := deg_smul_vecMul (fun i => rowV (liftH (v i))) (rowV (liftH y))
      (A := (lorM g).transpose) (by rw [Matrix.det_transpose]; exact det_lorM_pos g) hr hs
    refine Eq.trans ?_ h
    show deg (fun i => rowV (liftH (smulH g (v i)))) (rowV (liftH (smulH g y))) = _
    rw [hy, e]
    congr 1
    funext i
    rw [hv, e]

/-- Nonempty open sets of `H³` have positive volume. -/
theorem vol_ne_zero (p : H3) (V : Set H3) (hV : V ∈ 𝓝 p) : H3.vol V ≠ 0 := by
  obtain ⟨R, hR, hb⟩ := Metric.mem_nhds_iff.1 hV
  intro h
  have := measure_mono_null hb h
  rw [H3.vol_ball p hR] at this
  have h1 : R < Real.sinh R := Real.self_lt_sinh_iff.2 hR
  have h2 : 1 ≤ Real.cosh R := Real.one_le_cosh R
  have h3 : 0 < Real.sinh R * Real.cosh R - R := by nlinarith
  exact (ENNReal.ofReal_pos.2 (by positivity)).ne' this

/-! ### Closed hyperbolic 3-manifolds -/

variable {M : Type} [TopologicalSpace M] {p : C(H3, M)}

/-- `M = Γ\H³`: `p` is a surjective covering whose fibres are the orbits of the group `Γ`. -/
theorem quot (hc : IsCoveringMap p) (hs : Function.Surjective p) (Γ : Subgroup SL2)
    (hΓ : ∀ x y, p x = p y ↔ ∃ γ ∈ Γ, smulH γ x = y) : geom.Quot H3.vol p where
  cov := hc
  surj := hs
  deck x y h := by
    obtain ⟨γ, hγ, hxy⟩ := (hΓ x y).1 h
    exact ⟨act γ, sym γ, fun z => ((hΓ z _).2 ⟨γ, hγ, rfl⟩).symm, hxy⟩

variable [T2Space M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]

/-- **Vol(M) ≤ v₃ ‖M‖ for a closed oriented hyperbolic 3-manifold** `M = Γ\H³`, `Γ ⊂ SL₂(ℂ)`, with
`v₃ = Cl₂(π/3)` the volume of the regular ideal tetrahedron and `‖M‖` the simplicial volume. The
measure `μ` on `M` is the hyperbolic volume (`p` is locally volume preserving), and `o` is the
orientation of `M` by small positively oriented straight simplices. -/
theorem volume_le_simplicialVolume (h : geom.Quot H3.vol p) {μ : Measure M}
    (hμ : Descends p H3.vol μ) {o : MathlibExt.FundamentalClass.Orientation ℝ M 2}
    (ho : ∀ (y : M) (τ : C(MathlibExt.LinearSimplices.Δ 3, H3)) (x : H3) (H : geom.Marks p y τ x),
      o.μ y = H.cls) {z : MathlibExt.CycleClass.absCyc (X := M) (k := ℝ) 2}
    (hz : MathlibExt.CycleClass.absCls 2 z = h.fund full o) :
    μ univ ≤ ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) *
      GromovNorm.gromovNorm (TopCat.of M) 3 (GromovSingularChains.toGromov ℝ M 3 z.1)) :=
  h.volume_le_gromovNorm full nullPlanes finHull hμ ho hz vol_hull_le Cl_2_nonneg

end MathlibExt.StraightDegree.Hyperbolic

