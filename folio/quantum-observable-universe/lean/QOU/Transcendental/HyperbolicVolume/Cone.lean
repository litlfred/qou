import QOU.Transcendental.HyperbolicVolume.Inversion
import QOU.Transcendental.HyperbolicVolume.Milnor

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The point `p = (z, t)` of `H³` as the vector `(|z|² + t², z, 1)`: the Hermitian matrix
`[[|z|² + t², z], [z̄, 1]]`, on which `PSL₂(ℂ)` acts linearly. -/
noncomputable def liftH (p : H3) : ℝ × ℂ × ℝ := (‖p.z‖ ^ 2 + p.t ^ 2, p.z, 1)

/-- An ideal point (`none` is `∞`) as a null vector: `w ↦ (|w|², w, 1)`, `∞ ↦ (1, 0, 0)`. -/
noncomputable def liftB : Option ℂ → ℝ × ℂ × ℝ
  | none => (1, 0, 0)
  | some w => (‖w‖ ^ 2, w, 1)

/-- **The ideal tetrahedron with vertices `v₀, …, v₃`**: the points of `H³` whose vector is a
nonnegative combination of the vertices' null vectors (the hyperbolic convex hull). -/
def idealTet (v : Fin 4 → Option ℂ) : Set H3 :=
  {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ liftH p = ∑ i, μ i • liftB (v i)}

/-- The tetrahedron does not depend on the order of its vertices. -/
theorem idealTet_perm (v : Fin 4 → Option ℂ) (σ : Equiv.Perm (Fin 4)) :
    idealTet (v ∘ σ) = idealTet v := by
  ext p; constructor
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ σ.symm, fun i => hμ _, ?_⟩
    rw [h]
    exact Fintype.sum_equiv σ _ _ (fun i => by simp)
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ σ, fun i => hμ _, ?_⟩
    rw [h]
    exact (Fintype.sum_equiv σ _ _ (fun i => by simp)).symm

theorem mem_idealTet_infty (p : H3) (v1 v2 v3 : ℂ) :
    p ∈ idealTet ![none, some v1, some v2, some v3] ↔
      ∃ μ0, 0 ≤ μ0 ∧ ∃ μ1, 0 ≤ μ1 ∧ ∃ μ2, 0 ≤ μ2 ∧ ∃ μ3, 0 ≤ μ3 ∧
        ‖p.z‖ ^ 2 + p.t ^ 2 = μ0 + μ1 * ‖v1‖ ^ 2 + μ2 * ‖v2‖ ^ 2 + μ3 * ‖v3‖ ^ 2 ∧
        p.z = (μ1 : ℂ) * v1 + (μ2 : ℂ) * v2 + (μ3 : ℂ) * v3 ∧ 1 = μ1 + μ2 + μ3 := by
  simp only [idealTet, liftH, liftB, Fin.sum_univ_four, Prod.ext_iff]
  simp
  constructor
  · rintro ⟨μ, hμ, h1, h2, h3⟩
    exact ⟨μ 0, hμ 0, μ 1, hμ 1, μ 2, hμ 2, μ 3, hμ 3, h1, h2, h3⟩
  · rintro ⟨a, ha, b, hb, c, hc, d, hd, h1, h2, h3⟩
    refine ⟨![a, b, c, d], ?_, ?_⟩
    · intro i; fin_cases i <;> simpa
    · simpa using ⟨h1, h2, h3⟩

theorem sq_norm_eq (w : ℂ) : ‖w‖ ^ 2 = w.re ^ 2 + w.im ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_apply]; ring

/-- Barycentric coordinates of a point of a triangle inscribed in a circle, and the height
identity, in real coordinates. -/
theorem cone_aux (x1 y1 x2 y2 x3 y3 zx zy t ox oy R : ℝ)
    (e1 : (x1 - ox) ^ 2 + (y1 - oy) ^ 2 = R ^ 2) (e2 : (x2 - ox) ^ 2 + (y2 - oy) ^ 2 = R ^ 2)
    (e3 : (x3 - ox) ^ 2 + (y3 - oy) ^ 2 = R ^ 2)
    (hC : (x2 - x1) * (y3 - y1) - (y2 - y1) * (x3 - x1) ≠ 0) :
    let C := (x2 - x1) * (y3 - y1) - (y2 - y1) * (x3 - x1)
    let E12 := (x2 - x1) * (zy - y1) - (y2 - y1) * (zx - x1)
    let E23 := (x3 - x2) * (zy - y2) - (y3 - y2) * (zx - x2)
    let E31 := (x1 - x3) * (zy - y3) - (y1 - y3) * (zx - x3)
    1 = E23 / C + E31 / C + E12 / C ∧
    zx = E23 / C * x1 + E31 / C * x2 + E12 / C * x3 ∧
    zy = E23 / C * y1 + E31 / C * y2 + E12 / C * y3 ∧
    zx ^ 2 + zy ^ 2 + t ^ 2 = ((zx - ox) ^ 2 + (zy - oy) ^ 2 + t ^ 2 - R ^ 2)
      + E23 / C * (x1 ^ 2 + y1 ^ 2) + E31 / C * (x2 ^ 2 + y2 ^ 2) + E12 / C * (x3 ^ 2 + y3 ^ 2) := by
  intro C E12 E23 E31
  have hsum : E23 + E31 + E12 = C := by simp only [C, E12, E23, E31]; ring
  have hre : E23 * x1 + E31 * x2 + E12 * x3 = C * zx := by simp only [C, E12, E23, E31]; ring
  have him : E23 * y1 + E31 * y2 + E12 * y3 = C * zy := by simp only [C, E12, E23, E31]; ring
  have hkey : E23 * (x1 ^ 2 + y1 ^ 2) + E31 * (x2 ^ 2 + y2 ^ 2) + E12 * (x3 ^ 2 + y3 ^ 2)
      = C * (zx ^ 2 + zy ^ 2 - ((zx - ox) ^ 2 + (zy - oy) ^ 2) + R ^ 2) := by
    linear_combination E23 * e1 + E31 * e2 + E12 * e3 + (2 * ox) * hre + (2 * oy) * him
      + (R ^ 2 - ox ^ 2 - oy ^ 2) * hsum
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← add_div, ← add_div, hsum, div_self hC]
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, hre,
      mul_div_cancel_left₀ _ hC]
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, him,
      mul_div_cancel_left₀ _ hC]
  · have h' : E23 / C * (x1 ^ 2 + y1 ^ 2) + E31 / C * (x2 ^ 2 + y2 ^ 2)
        + E12 / C * (x3 ^ 2 + y3 ^ 2)
        = C * (zx ^ 2 + zy ^ 2 - ((zx - ox) ^ 2 + (zy - oy) ^ 2) + R ^ 2) / C := by
      rw [← hkey]; ring
    rw [mul_div_cancel_left₀ _ hC] at h'
    linarith

/-- **The tetrahedron with a vertex at `∞`** is the region above the hemisphere through the other
three vertices, over the triangle they span (positively oriented). -/
theorem idealTet_infty_eq {o : ℂ} {R : ℝ} {v1 v2 v3 : ℂ} (h1 : ‖v1 - o‖ = R) (h2 : ‖v2 - o‖ = R)
    (h3 : ‖v3 - o‖ = R) (hor : 0 < cross (v2 - v1) (v3 - v1)) :
    idealTet ![none, some v1, some v2, some v3] = above o R (triangle v1 v2 v3) := by
  have e1 : (v1.re - o.re) ^ 2 + (v1.im - o.im) ^ 2 = R ^ 2 := by
    rw [← h1, sq_norm_eq]; simp
  have e2 : (v2.re - o.re) ^ 2 + (v2.im - o.im) ^ 2 = R ^ 2 := by
    rw [← h2, sq_norm_eq]; simp
  have e3 : (v3.re - o.re) ^ 2 + (v3.im - o.im) ^ 2 = R ^ 2 := by
    rw [← h3, sq_norm_eq]; simp
  have hC : cross (v2 - v1) (v3 - v1) = (v2.re - v1.re) * (v3.im - v1.im)
      - (v2.im - v1.im) * (v3.re - v1.re) := by rw [cross_eq]; simp
  ext p
  rw [mem_idealTet_infty]
  simp only [above, triangle, mem_setOf_eq, cross_eq, sub_re, sub_im, sq_norm_eq]
  rw [hC] at hor
  constructor
  · rintro ⟨μ0, h0, a, ha, b, hb, c, hc, hρ, hz, hs⟩
    have hzr : p.z.re = a * v1.re + b * v2.re + c * v3.re := by rw [hz]; simp
    have hzi : p.z.im = a * v1.im + b * v2.im + c * v3.im := by rw [hz]; simp
    obtain rfl : a = 1 - b - c := by linarith
    rw [hzr, hzi] at hρ ⊢
    refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
    · nlinarith [mul_nonneg hc hor.le]
    · nlinarith [mul_nonneg ha hor.le]
    · nlinarith [mul_nonneg hb hor.le]
    · have key : (b * v2.re + c * v3.re + (1 - b - c) * v1.re - o.re) ^ 2
          + (b * v2.im + c * v3.im + (1 - b - c) * v1.im - o.im) ^ 2 + p.t ^ 2 - R ^ 2 = μ0 := by
        linear_combination hρ + (1 - b - c) * e1 + b * e2 + c * e3
      linarith
  · rintro ⟨⟨t1, t2, t3⟩, hab⟩
    obtain ⟨hs, hre, him, hρ⟩ := cone_aux v1.re v1.im v2.re v2.im v3.re v3.im p.z.re p.z.im p.t
      o.re o.im R e1 e2 e3 hor.ne'
    refine ⟨_, by linarith, _, div_nonneg t2 hor.le, _, div_nonneg t3 hor.le, _,
      div_nonneg t1 hor.le, hρ, ?_, hs⟩
    apply Complex.ext
    · simp only [Complex.add_re, Complex.re_ofReal_mul]; exact hre
    · simp only [Complex.add_im, Complex.im_ofReal_mul]; exact him

/-- The inversion `w ↦ 1/w̄` on ideal points, with `0 ↔ ∞`. -/
noncomputable def bInv : Option ℂ → Option ℂ
  | none => some 0
  | some w => if w = 0 then none else some ((‖w‖ ^ 2)⁻¹ • w)

/-- The swap `(a, w, c) ↦ (c, w, a)`, the linear action of the inversion. -/
def swapL : (ℝ × ℂ × ℝ) →ₗ[ℝ] (ℝ × ℂ × ℝ) where
  toFun x := (x.2.2, x.2.1, x.1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem rho_pos (p : H3) : 0 < ‖p.z‖ ^ 2 + p.t ^ 2 := by nlinarith [p.pos, sq_nonneg ‖p.z‖]

theorem liftH_invH (p : H3) :
    liftH (invH p) = (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ • swapL (liftH p) := by
  have h := rho_inv3 (H3.coords p) p.pos
  simp only [H3.coords] at h
  simp only [liftH, swapL, LinearMap.coe_mk, AddHom.coe_mk, Prod.smul_mk, smul_eq_mul]
  refine Prod.ext ?_ (Prod.ext rfl ?_)
  · show ‖(inv3 (p.z, p.t)).1‖ ^ 2 + (inv3 (p.z, p.t)).2 ^ 2 = _
    rw [h, mul_one]
  · show (1 : ℝ) = (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ * (‖p.z‖ ^ 2 + p.t ^ 2)
    rw [inv_mul_cancel₀ (rho_pos p).ne']

theorem swapL_liftB (v : Option ℂ) :
    ∃ c : ℝ, 0 < c ∧ swapL (liftB v) = c • liftB (bInv v) := by
  rcases v with _ | w
  · exact ⟨1, one_pos, by simp [swapL, liftB, bInv]⟩
  · by_cases hw : w = 0
    · subst hw; exact ⟨1, one_pos, by simp [swapL, liftB, bInv]⟩
    · have hn : 0 < ‖w‖ := norm_pos_iff.2 hw
      refine ⟨‖w‖ ^ 2, by positivity, ?_⟩
      simp only [swapL, liftB, bInv, if_neg hw, LinearMap.coe_mk, AddHom.coe_mk, Prod.smul_mk,
        smul_eq_mul, mul_one]
      refine Prod.ext ?_ (Prod.ext ?_ rfl)
      · show (1 : ℝ) = ‖w‖ ^ 2 * ‖(‖w‖ ^ 2)⁻¹ • w‖ ^ 2
        rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]; field_simp
      · show w = ‖w‖ ^ 2 • ((‖w‖ ^ 2)⁻¹ • w)
        rw [smul_smul, mul_inv_cancel₀ (by positivity), one_smul]

theorem invH_mem_idealTet {v : Fin 4 → Option ℂ} {p : H3} (hp : p ∈ idealTet v) :
    invH p ∈ idealTet (bInv ∘ v) := by
  obtain ⟨μ, hμ, h⟩ := hp
  choose c hc hsw using fun i => swapL_liftB (v i)
  refine ⟨fun i => (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ * (μ i * c i),
    fun i => mul_nonneg (inv_nonneg.2 (rho_pos p).le) (mul_nonneg (hμ i) (hc i).le), ?_⟩
  rw [liftH_invH, h, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [map_smul, hsw i, smul_smul, smul_smul, Function.comp_apply, mul_assoc]

theorem bInv_bInv (v : Option ℂ) : bInv (bInv v) = v := by
  rcases v with _ | w
  · simp [bInv]
  · by_cases hw : w = 0
    · subst hw; simp [bInv]
    · have hn : 0 < ‖w‖ := norm_pos_iff.2 hw
      have h1 : (‖w‖ ^ 2)⁻¹ • w ≠ 0 := smul_ne_zero (by positivity) hw
      simp only [bInv, if_neg hw, if_neg h1]
      congr 1
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity), smul_smul]
      have : ((‖w‖ ^ 2)⁻¹ * ‖w‖) ^ 2 = (‖w‖ ^ 2)⁻¹ := by field_simp
      rw [this, inv_inv, mul_inv_cancel₀ (by positivity), one_smul]

theorem invH_invH (p : H3) : invH (invH p) = p := by
  apply H3.coords_injective
  rw [coords_invH, coords_invH, inv3_inv3 _ p.pos]

theorem invH_image_idealTet (v : Fin 4 → Option ℂ) : invH '' idealTet v = idealTet (bInv ∘ v) := by
  ext q; constructor
  · rintro ⟨p, hp, rfl⟩; exact invH_mem_idealTet hp
  · intro hq
    refine ⟨invH q, ?_, invH_invH q⟩
    have := invH_mem_idealTet hq
    rwa [← Function.comp_assoc, show bInv ∘ bInv = id from funext bInv_bInv,
      Function.id_comp] at this

/-- A map of `H³` with a measurable inverse, which preserves the volume of measurable sets,
preserves the (outer) volume of every set. -/
theorem vol_image_of_inverse {f g : H3 → H3} (hfg : Function.LeftInverse g f)
    (hgf : Function.RightInverse g f) (hf : Measurable f) (hg : Measurable g)
    (h : ∀ S, MeasurableSet S → H3.vol (f '' S) = H3.vol S) (S : Set H3) :
    H3.vol (f '' S) = H3.vol S := by
  let e : H3 ≃ᵐ H3 := ⟨⟨g, f, hgf, hfg⟩, hg, hf⟩
  have hmap : Measure.map e H3.vol = H3.vol := by
    ext T hT
    rw [e.map_apply]
    show H3.vol (g ⁻¹' T) = _
    rw [← image_eq_preimage_of_inverse hfg hgf, h T hT]
  rw [image_eq_preimage_of_inverse hfg hgf]
  have := e.map_apply (μ := H3.vol) S
  rw [hmap] at this
  exact this.symm

theorem measurable_invH : Measurable invH := by
  refine H3.measurableEmbedding_coords.measurable_comp_iff.1 ?_
  show Measurable (fun p => inv3 (H3.coords p))
  exact measurable_inv3.comp H3.measurableEmbedding_coords.measurable

/-- **The inversion preserves the volume of every ideal tetrahedron.** -/
theorem vol_idealTet_bInv (v : Fin 4 → Option ℂ) :
    H3.vol (idealTet (bInv ∘ v)) = H3.vol (idealTet v) := by
  rw [← invH_image_idealTet]
  exact vol_image_of_inverse invH_invH invH_invH measurable_invH measurable_invH
    (fun S hS => vol_image_invH hS) _

/-- The translation `z ↦ z + b` of `H³`. -/
def transH (b : ℂ) (p : H3) : H3 := ⟨p.z + b, p.t, p.pos⟩

theorem transH_transH (b : ℂ) (p : H3) : transH (-b) (transH b p) = p := by
  ext <;> simp [transH]

theorem transH_transH' (b : ℂ) (p : H3) : transH b (transH (-b) p) = p := by
  ext <;> simp [transH]

theorem coords_transH (b : ℂ) (p : H3) : H3.coords (transH b p) = H3.coords p + (b, 0) := by
  simp [transH, H3.coords]

theorem measurable_transH (b : ℂ) : Measurable (transH b) := by
  refine H3.measurableEmbedding_coords.measurable_comp_iff.1 ?_
  rw [show H3.coords ∘ transH b = (fun x : ℂ × ℝ => x + (b, 0)) ∘ H3.coords from
    funext (coords_transH b)]
  exact (measurable_add_const _).comp H3.measurableEmbedding_coords.measurable

/-- Translations preserve hyperbolic volume. -/
theorem vol_image_transH (b : ℂ) {S : Set H3} (hS : MeasurableSet S) :
    H3.vol (transH b '' S) = H3.vol S := by
  set A := H3.coords '' S
  have hAm : MeasurableSet A := H3.measurableEmbedding_coords.measurableSet_image.2 hS
  have himg : H3.coords '' (transH b '' S) = (fun x : ℂ × ℝ => x + (b, 0)) '' A := by
    rw [image_image, image_image]; congr 1; funext p; exact coords_transH b p
  have hBm : MeasurableSet ((fun x : ℂ × ℝ => x + (b, 0)) '' A) := by
    rw [image_add_right]; exact measurable_add_const _ hAm
  rw [H3.vol, H3.measurableEmbedding_coords.comap_apply, H3.measurableEmbedding_coords.comap_apply,
    himg, H3.coordVol, withDensity_apply _ hBm, withDensity_apply _ hAm,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul (volume.prod volume) hAm
      (f := fun x : ℂ × ℝ => x + (b, 0)) (f' := fun _ => ContinuousLinearMap.id ℝ (ℂ × ℝ))
      (fun x _ => ((ContinuousLinearMap.id ℝ (ℂ × ℝ)).hasFDerivAt.add_const (b, 0)).hasFDerivWithinAt)
      (fun x _ y _ h => add_right_cancel h)]
  refine setLIntegral_congr_fun hAm (fun x _ => ?_)
  simp [ContinuousLinearMap.det]

/-- The linear action of the translation by `b` on the vectors `(a, w, c)`. -/
noncomputable def transL (b : ℂ) : (ℝ × ℂ × ℝ) →ₗ[ℝ] (ℝ × ℂ × ℝ) where
  toFun x := (x.1 + 2 * ((starRingEnd ℂ) b * x.2.1).re + ‖b‖ ^ 2 * x.2.2, x.2.1 + x.2.2 • b, x.2.2)
  map_add' x y := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [mul_add, add_smul] <;> ring
  map_smul' r x := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [smul_add, mul_smul] <;> ring

theorem liftH_transH (b : ℂ) (p : H3) : liftH (transH b p) = transL b (liftH p) := by
  simp only [liftH, transH, transL, LinearMap.coe_mk, AddHom.coe_mk, one_smul, mul_one]
  refine Prod.ext ?_ rfl
  show ‖p.z + b‖ ^ 2 + p.t ^ 2 = _
  simp only [sq_norm_eq, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.conj_re,
    Complex.conj_im]
  ring

theorem liftB_map (b : ℂ) (v : Option ℂ) : liftB (v.map (· + b)) = transL b (liftB v) := by
  rcases v with _ | w
  · simp [liftB, transL]
  · simp only [liftB, Option.map_some, transL, LinearMap.coe_mk, AddHom.coe_mk, one_smul, mul_one]
    refine Prod.ext ?_ rfl
    show ‖w + b‖ ^ 2 = _
    simp only [sq_norm_eq, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.conj_re,
      Complex.conj_im]
    ring

theorem transH_mem_idealTet (b : ℂ) {v : Fin 4 → Option ℂ} {p : H3} (hp : p ∈ idealTet v) :
    transH b p ∈ idealTet (fun i => (v i).map (· + b)) := by
  obtain ⟨μ, hμ, h⟩ := hp
  refine ⟨μ, hμ, ?_⟩
  rw [liftH_transH, h, map_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [map_smul, liftB_map]

theorem transH_image_idealTet (b : ℂ) (v : Fin 4 → Option ℂ) :
    transH b '' idealTet v = idealTet (fun i => (v i).map (· + b)) := by
  ext q; constructor
  · rintro ⟨p, hp, rfl⟩; exact transH_mem_idealTet b hp
  · intro hq
    refine ⟨transH (-b) q, ?_, transH_transH' b q⟩
    have := transH_mem_idealTet (-b) hq
    simpa [Option.map_map, Function.comp_def] using this

/-- **Translations preserve the volume of every ideal tetrahedron.** -/
theorem vol_idealTet_map_add (b : ℂ) (v : Fin 4 → Option ℂ) :
    H3.vol (idealTet (fun i => (v i).map (· + b))) = H3.vol (idealTet v) := by
  rw [← transH_image_idealTet]
  exact vol_image_of_inverse (transH_transH b) (transH_transH' b) (measurable_transH b)
    (measurable_transH (-b)) (fun S hS => vol_image_transH b hS) _

end QOU.HyperbolicVolume
