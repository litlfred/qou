import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicSmooth
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives

`stdPath j` is a path of maps from `1` to `exp (-2π xⱼ i)`. The map `x ↦ w i w̄` that it gives has the degree `±1` on the torus of the
coordinates `j` and `2` (`sphMap_stdPath_one`, `sphMap_stdPath_zero`). This one example fixes the sign in the composition law.

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The imaginary unit `i`. -/
noncomputable def ui : ℍ[ℝ] := ⟨0, 1, 0, 0⟩

/-- The imaginary unit `j`. -/
noncomputable def uj : ℍ[ℝ] := ⟨0, 0, 1, 0⟩

/-- The imaginary unit `k`. -/
noncomputable def uk : ℍ[ℝ] := ⟨0, 0, 0, 1⟩

lemma isUI_ui : IsUI ui := ⟨rfl, by
  have := normSq_coord ui
  simp only [ui] at this
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by rw [ui, this]; norm_num)⟩

lemma isUI_uk : IsUI uk := ⟨rfl, by
  have := normSq_coord uk
  simp only [uk] at this
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by rw [uk, this]; norm_num)⟩

/-- The rotation about `i` by the angle `2θ`. -/
noncomputable def rI (θ : ℝ) : ℍ[ℝ] := circ (cos θ) (sin θ) ui

/-- The rotation about `k` by the angle `2θ`. -/
noncomputable def rK (θ : ℝ) : ℍ[ℝ] := circ (cos θ) (sin θ) uk

/-- The path from `1` to `exp (-2π t i)`. -/
noncomputable def stdW (u t : ℝ) : ℍ[ℝ] :=
  rI (π * t) * rK (π / 2 * stepA u) * rI (-(π * t)) * (rI (2 * π * t) * rK (-(π / 2 * stepB u)) * rI (-(2 * π * t)))

lemma norm_rI (θ : ℝ) : ‖rI θ‖ = 1 := norm_circ isUI_ui.im isUI_ui.unit (cos_sq_add_sin_sq _)

lemma norm_rK (θ : ℝ) : ‖rK θ‖ = 1 := norm_circ isUI_uk.im isUI_uk.unit (cos_sq_add_sin_sq _)

lemma norm_stdW (u t : ℝ) : ‖stdW u t‖ = 1 := by simp only [stdW, norm_mul, norm_rI, norm_rK, mul_one]

lemma rI_add (a b : ℝ) : rI a * rI b = rI (a + b) := by rw [rI, rI, circ_mul isUI_ui.sq, rI, cos_add, sin_add]

lemma rK_add (a b : ℝ) : rK a * rK b = rK (a + b) := by rw [rK, rK, circ_mul isUI_uk.sq, rK, cos_add, sin_add]

lemma rI_zero : rI 0 = 1 := by simp [rI, circ]

lemma rK_zero : rK 0 = 1 := by simp [rK, circ]

lemma stdW_zero (t : ℝ) {u : ℝ} (h : u ≤ 1 / 6) : stdW u t = 1 := by
  rw [stdW, stepA_zero h, stepB_zero (h.trans (by norm_num)), mul_zero, neg_zero, rK_zero, mul_one, mul_one, rI_add, rI_add, add_neg_cancel, add_neg_cancel,
    rI_zero, mul_one]

lemma stdW_one (t : ℝ) {u : ℝ} (h : 5 / 6 ≤ u) : stdW u t = rI (-(2 * π * t)) := by
  have hk : rK (π / 2) = uk := by simp [rK, circ]
  have hk' : rK (-(π / 2)) = -uk := by simp [rK, circ]
  have c : rI (-(π * t)) * (rI (2 * π * t) * -uk) = rI (π * t) * -uk := by rw [← mul_assoc, rI_add]; congr 2; ring
  have d : uk * (rI (π * t) * -uk) = rI (-(π * t)) := by
    ext <;> simp [rI, uk, ui, circ]
  rw [stdW, stepA_one ((by norm_num : (1 : ℝ) / 3 ≤ 5 / 6).trans h), stepB_one h, mul_one, hk, hk']
  calc _ = rI (π * t) * (uk * (rI (-(π * t)) * (rI (2 * π * t) * -uk))) * rI (-(2 * π * t)) := by noncomm_ring
    _ = _ := by rw [c, d, rI_add, add_neg_cancel, rI_zero, one_mul]

lemma stdW_add_one (u t : ℝ) : stdW u (t + 1) = stdW u t := by
  have h : ∀ θ, rI (θ + π) = -rI θ := fun θ => by
    simp only [rI, circ, cos_add_pi, sin_add_pi, neg_smul, neg_add]
  have h' : ∀ θ, rI (θ - π) = -rI θ := fun θ => by rw [← neg_eq_iff_eq_neg, ← h, sub_add_cancel]
  rw [stdW, show π * (t + 1) = π * t + π by ring, show -(π * t + π) = -(π * t) - π by ring, show 2 * π * (t + 1) = 2 * π * t + π + π by ring,
    show -(2 * π * t + π + π) = -(2 * π * t) - π - π by ring, h, h', h, h, h', h', stdW]
  simp only [neg_neg, neg_mul, mul_neg]

/-- The point of the sphere with polar angle `A` from `i` and azimuth `φ`. -/
noncomputable def sphPt (A φ : ℝ) : ℍ[ℝ] := ⟨0, cos A, sin A * cos φ, sin A * sin φ⟩

lemma isUI_sphPt (A φ : ℝ) : IsUI (sphPt A φ) := ⟨rfl, by
  have := normSq_coord (sphPt A φ)
  refine (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (this.trans ?_)
  simp only [sphPt]
  linear_combination sin A ^ 2 * cos_sq_add_sin_sq φ + cos_sq_add_sin_sq A⟩

lemma rK_conj (θ : ℝ) : rK θ * ui * star (rK θ) = sphPt (2 * θ) 0 := by
  ext <;> simp [rK, ui, uk, circ, sphPt, cos_two_mul', sin_two_mul] <;> ring

lemma rI_conj (θ A φ : ℝ) : rI θ * sphPt A φ * star (rI θ) = sphPt A (φ + 2 * θ) := by
  ext
  · simp [rI, ui, circ, sphPt]; ring
  · simp [rI, ui, circ, sphPt]; linear_combination cos A * cos_sq_add_sin_sq θ
  · simp [rI, ui, circ, sphPt, cos_add, cos_two_mul', sin_two_mul]; ring
  · simp [rI, ui, circ, sphPt, sin_add, cos_two_mul', sin_two_mul]; ring

lemma rI_ui (θ : ℝ) : rI θ * ui * star (rI θ) = ui := by
  have e : ui = sphPt 0 0 := by simp [ui, sphPt]
  rw [e, rI_conj]; simp [sphPt]

lemma conj_mul (a b c : ℍ[ℝ]) : a * b * c * star (a * b) = a * (b * c * star b) * star a := by rw [star_mul]; noncomm_ring

lemma stdW_conj_left (t : ℝ) {u : ℝ} (h : u ≤ 2 / 3) : stdW u t * ui * star (stdW u t) = sphPt (π * stepA u) (2 * π * t) := by
  rw [stdW, stepB_zero h, mul_zero, neg_zero, rK_zero, mul_one, rI_add, add_neg_cancel, rI_zero, mul_one, conj_mul, rI_ui, conj_mul, rK_conj, rI_conj]
  congr 1 <;> ring

lemma stdW_conj_right (t : ℝ) {u : ℝ} (h : 1 / 3 ≤ u) : stdW u t * ui * star (stdW u t) = sphPt (π * (1 - stepB u)) 0 := by
  have hk : rK (π / 2) = uk := by simp [rK, circ]
  have d : rI (π * t) * uk = uk * rI (-(π * t)) := by ext <;> simp [rI, uk, ui, circ]
  have e : stdW u t = rK (π / 2 + -(π / 2 * stepB u)) * rI (-(2 * π * t)) := by
    rw [stdW, stepA_one h, mul_one, hk, ← rK_add, hk]
    calc _ = rI (π * t) * uk * (rI (-(π * t)) * rI (2 * π * t)) * (rK (-(π / 2 * stepB u)) * rI (-(2 * π * t))) := by noncomm_ring
      _ = uk * (rI (-(π * t)) * (rI (-(π * t)) * rI (2 * π * t))) * (rK (-(π / 2 * stepB u)) * rI (-(2 * π * t))) := by rw [d]; noncomm_ring
      _ = _ := by rw [rI_add, rI_add, show -(π * t) + (-(π * t) + 2 * π * t) = 0 by ring, rI_zero]; noncomm_ring
  rw [e, conj_mul, rI_ui, rK_conj]
  congr 1; ring

/-- The map of the 3-torus into the 2-sphere given by the path `stdW` in the direction of the coordinate `j`. -/
noncomputable def stdMap (j : Fin 3) (x : E3) : ℍ[ℝ] := stdW (Int.fract (x 2)) (x j) * ui * star (stdW (Int.fract (x 2)) (x j))

lemma contDiff_stdW : ContDiff ℝ 1 fun q : ℝ × ℝ => stdW q.1 q.2 := by
  have rI' : ∀ {f : ℝ × ℝ → ℝ}, ContDiff ℝ 1 f → ContDiff ℝ 1 fun q => rI (f q) := fun {f} hf =>
    ((contDiff_cos.comp hf).smul contDiff_const).add ((contDiff_sin.comp hf).smul contDiff_const)
  have rK' : ∀ {f : ℝ × ℝ → ℝ}, ContDiff ℝ 1 f → ContDiff ℝ 1 fun q => rK (f q) := fun hf =>
    ((contDiff_cos.comp hf).smul contDiff_const).add ((contDiff_sin.comp hf).smul contDiff_const)
  have a : ContDiff ℝ 1 fun q : ℝ × ℝ => stepA q.1 := (contDiff_stepA (n := 1)).comp contDiff_fst
  have b : ContDiff ℝ 1 fun q : ℝ × ℝ => stepB q.1 := (contDiff_stepB (n := 1)).comp contDiff_fst
  have t : ∀ c : ℝ, ContDiff ℝ 1 fun q : ℝ × ℝ => c * q.2 := fun c => contDiff_const.mul contDiff_snd
  have c1 := rI' (t π)
  have c2 := rK' ((contDiff_const (c := π / 2)).mul a)
  have c3 := rI' (t π).neg
  have c4 := rI' (t (2 * π))
  have c5 := rK' ((contDiff_const (c := π / 2)).mul b).neg
  have c6 := rI' (t (2 * π)).neg
  have d1 := (c1.mul c2).mul c3
  have d2 := (c4.mul c5).mul c6
  exact d1.mul d2

/-- The map before its periodic extension. -/
noncomputable def stdPre (j : Fin 3) (q : ℝ × E3) : ℍ[ℝ] := stdW q.1 (q.2 j) * ui * star (stdW q.1 (q.2 j))

/-- The product `w g w̄` is smooth. -/
lemma contDiff_conj_const {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {w : E → ℍ[ℝ]} (h : ContDiff ℝ 1 w) (g : ℍ[ℝ]) :
    ContDiff ℝ 1 fun x => w x * g * star (w x) := by
  have cs : ContDiff ℝ 1 fun x => star (w x) := conjL.contDiff.comp h
  exact (h.mul contDiff_const).mul cs

/-- A function of the time and one coordinate. -/
lemma contDiff_comp_coord (j : Fin 3) {f : ℝ × ℝ → ℍ[ℝ]} (h : ContDiff ℝ 1 f) : ContDiff ℝ 1 fun q : ℝ × E3 => f (q.1, q.2 j) := by
  have p2 : ContDiff ℝ 1 fun q : ℝ × E3 => q.2 j := ((ContinuousLinearMap.proj j : E3 →L[ℝ] ℝ).comp (ContinuousLinearMap.snd ℝ ℝ E3)).contDiff
  have p : ContDiff ℝ 1 fun q : ℝ × E3 => ((q.1, q.2 j) : ℝ × ℝ) := contDiff_fst.prodMk p2
  exact h.comp p

lemma contDiff_stdPre (j : Fin 3) : ContDiff ℝ 1 (stdPre j) :=
  contDiff_comp_coord j (f := fun q => stdW q.1 q.2 * ui * star (stdW q.1 q.2)) (contDiff_conj_const contDiff_stdW ui)

lemma stdPre_left (j : Fin 3) {u : ℝ} (hu : u ≤ 1 / 6) (x : E3) : stdPre j (u, x) = ui := by
  rw [stdPre, stdW_zero _ hu, one_mul, star_one, mul_one]

lemma stdPre_right (j : Fin 3) {u : ℝ} (hu : 5 / 6 ≤ u) (x : E3) : stdPre j (u, x) = ui := by rw [stdPre, stdW_one _ hu, rI_ui]

lemma contDiff_stdMap (j : Fin 3) : ContDiff ℝ 1 (stdMap j) :=
  contDiff_fract (contDiff_stdPre j) (contDiff_apply ℝ ℝ (2 : Fin 3)) (δ := 1 / 6) (by norm_num) (by norm_num) (fun _ hu => stdPre_left j hu)
    fun _ hu => stdPre_right j (by linarith)

lemma stdMap_per (j : Fin 3) : IsPer (stdMap j) := fun x i => by
  have a : Int.fract ((x + Pi.single i 1 : E3) 2) = Int.fract (x 2) := by
    rw [Pi.add_apply, Pi.single_apply]; split_ifs
    · exact Int.fract_add_one _
    · rw [add_zero]
  have b : ∀ u, stdW u ((x + Pi.single i 1 : E3) j) = stdW u (x j) := fun u => by
    rw [Pi.add_apply, Pi.single_apply]; split_ifs
    · exact stdW_add_one _ _
    · rw [add_zero]
  simp only [stdMap, a, b]

lemma stdMap_ui (j : Fin 3) (x : E3) : IsUI (stdMap j x) := by
  rcases le_total (Int.fract (x 2)) (1 / 2) with h | h
  · rw [stdMap, stdW_conj_left _ (h.trans (by norm_num))]; exact isUI_sphPt _ _
  · rw [stdMap, stdW_conj_right _ ((by norm_num : (1 : ℝ) / 3 ≤ 1 / 2).trans h)]; exact isUI_sphPt _ _

/-- The derivative of a map given by polar coordinates. -/
lemma hasFDerivAt_sphPt {A φ : E3 → ℝ} {A' φ' : E3 →L[ℝ] ℝ} {x : E3} (hA : HasFDerivAt A A' x) (hφ : HasFDerivAt φ φ' x) (v : E3) :
    fderiv ℝ (fun y => sphPt (A y) (φ y)) x v = ⟨0, -sin (A x) * A' v, cos (A x) * cos (φ x) * A' v - sin (A x) * sin (φ x) * φ' v,
      cos (A x) * sin (φ x) * A' v + sin (A x) * cos (φ x) * φ' v⟩ := by
  have e : (fun y => sphPt (A y) (φ y)) = fun y => cos (A y) • ui + (sin (A y) * cos (φ y)) • uj + (sin (A y) * sin (φ y)) • uk := by
    funext y; ext <;> simp [sphPt, ui, uj, uk]
  have h := ((hA.cos.smul_const ui).add ((hA.sin.mul hφ.cos).smul_const uj)).add ((hA.sin.mul hφ.sin).smul_const uk)
  rw [e]
  refine (congrArg (fun L : E3 →L[ℝ] ℍ[ℝ] => L v) h.fderiv).trans ?_
  ext <;> simp [ui, uj, uk] <;> ring

/-- The pulled back area form. -/
lemma stdMap_vol {j : Fin 3} (hj : j ≠ 2) {x : E3} (h0 : 0 < x 2) (h1 : x 2 < 1) :
    vol3 (stdMap j x) (pDer (stdMap j) j x) (pDer (stdMap j) 2 x) = 2 * π * deriv (fun u => cos (π * stepA u)) (x 2) ∧
      vol3 (stdMap j x) (pDer (stdMap j) 2 x) (pDer (stdMap j) j x) = -(2 * π * deriv (fun u => cos (π * stepA u)) (x 2)) := by
  have fr : ∀ᶠ y : E3 in 𝓝 x, Int.fract (y 2) = y 2 := by
    filter_upwards [(continuous_apply (2 : Fin 3)).continuousAt (Ioo_mem_nhds h0 h1)] with y hy
    exact Int.fract_eq_self.2 ⟨hy.1.le, hy.2⟩
  have dA : HasDerivAt stepA (deriv stepA (x 2)) (x 2) := ((contDiff_stepA (n := 1)).differentiable le_rfl _).hasDerivAt
  have dc : HasDerivAt (fun u => cos (π * stepA u)) (-sin (π * stepA (x 2)) * (π * deriv stepA (x 2))) (x 2) := (dA.const_mul π).cos
  rw [dc.deriv]
  rcases lt_or_ge (x 2) (1 / 2) with h | h
  · have e : stdMap j =ᶠ[𝓝 x] fun y => sphPt (π * stepA (y 2)) (2 * π * y j) := by
      filter_upwards [fr, (continuous_apply (2 : Fin 3)).continuousAt (Iio_mem_nhds h)] with y hy hy'
      rw [stdMap, hy, stdW_conj_left _ ((le_of_lt hy').trans (by norm_num))]
    have d1 : HasFDerivAt (fun y : E3 => π * stepA (y 2)) (π • deriv stepA (x 2) • (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ)) x :=
      (HasDerivAt.comp_hasFDerivAt (h₂ := stepA) (f := fun y : E3 => y 2) x dA (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ).hasFDerivAt).const_mul π
    have d2 : HasFDerivAt (fun y : E3 => 2 * π * y j) ((2 * π) • (ContinuousLinearMap.proj j : E3 →L[ℝ] ℝ)) x :=
      (ContinuousLinearMap.proj j : E3 →L[ℝ] ℝ).hasFDerivAt.const_mul _
    have p := fun i => (congrArg (fun L : E3 →L[ℝ] ℍ[ℝ] => L (Pi.single i 1)) e.fderiv_eq).trans (hasFDerivAt_sphPt d1 d2 (Pi.single i 1))
    rw [pDer, pDer, p, p, e.eq_of_nhds]
    have i1 : ∀ a b c : ℝ, IsIm (⟨0, a, b, c⟩ : ℍ[ℝ]) := fun _ _ _ => rfl
    rw [vol3_eq_det (isUI_sphPt _ _).im (i1 _ _ _) (i1 _ _ _), vol3_eq_det (isUI_sphPt _ _).im (i1 _ _ _) (i1 _ _ _)]
    simp [sphPt, hj, hj.symm]
    generalize deriv stepA (x 2) = a
    have c1 := cos_sq_add_sin_sq (π * stepA (x 2))
    have c2 := cos_sq_add_sin_sq (2 * π * x j)
    set S := sin (π * stepA (x 2))
    set c := cos (2 * π * x j)
    set s := sin (2 * π * x j)
    constructor
    · linear_combination (-2 * π ^ 2 * a * S) * (c ^ 2 + s ^ 2) * c1 + (-2 * π ^ 2 * a * S) * c2
    · linear_combination (2 * π ^ 2 * a * S) * (c ^ 2 + s ^ 2) * c1 + (2 * π ^ 2 * a * S) * c2
  · have e : stdMap j =ᶠ[𝓝 x] fun y => sphPt (π * (1 - stepB (y 2))) 0 := by
      filter_upwards [fr, (continuous_apply (2 : Fin 3)).continuousAt (Ioi_mem_nhds ((by norm_num : (1 : ℝ) / 3 < 1 / 2).trans_le h))] with y hy hy'
      rw [stdMap, hy, stdW_conj_right _ (le_of_lt hy')]
    have z : pDer (stdMap j) j x = 0 := by
      have dB : HasDerivAt stepB (deriv stepB (x 2)) (x 2) := ((contDiff_stepB (n := 1)).differentiable le_rfl _).hasDerivAt
      have d1 : HasFDerivAt (fun y : E3 => π * (1 - stepB (y 2))) (π • -(deriv stepB (x 2) • (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ))) x :=
        ((HasDerivAt.comp_hasFDerivAt (h₂ := stepB) (f := fun y : E3 => y 2) x dB (ContinuousLinearMap.proj 2 : E3 →L[ℝ] ℝ).hasFDerivAt).const_sub 1).const_mul π
      rw [pDer, e.fderiv_eq, hasFDerivAt_sphPt d1 (hasFDerivAt_const (0 : ℝ) x)]
      ext <;> simp [hj.symm]
    have z' : deriv stepA (x 2) = 0 := by
      have : stepA =ᶠ[𝓝 (x 2)] fun _ => 1 := by
        filter_upwards [Ioi_mem_nhds ((by norm_num : (1 : ℝ) / 3 < 1 / 2).trans_le h)] with u hu using stepA_one (le_of_lt hu)
      rw [this.deriv_eq, deriv_const]
    rw [z, z']; constructor <;> simp [vol3]

/-- The integral of the pulled back area form. -/
lemma integral_stdMap : ∫ q in Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1, 2 * π * deriv (fun u => cos (π * stepA u)) q.2 = -(4 * π) := by
  have c : ContDiff ℝ 1 fun u => cos (π * stepA u) := contDiff_cos.comp (contDiff_const.mul (contDiff_stepA (n := 1)))
  have h : ∫ u in (0 : ℝ)..1, deriv (fun u => cos (π * stepA u)) u = -2 := by
    rw [intervalIntegral.integral_deriv_eq_sub (fun u _ => c.differentiable le_rfl u) ((c.continuous_deriv le_rfl).intervalIntegrable _ _)]
    rw [stepA_one (by norm_num), stepA_zero (by norm_num)]
    norm_num
  rw [Measure.volume_eq_prod, integral_const_mul, ← Measure.prod_restrict, integral_fun_snd]
  rw [intervalIntegral.integral_of_le zero_le_one] at h
  rw [h]; simp; ring

lemma pDer_stdMap_ne {i j : Fin 3} (hi : i ≠ 2) (hj : i ≠ j) (x : E3) : pDer (stdMap j) i x = 0 := by
  have e : (fun y => stdMap j (zeroAt i y)) = stdMap j := funext fun y => by
    simp only [stdMap, zeroAt, Function.update_of_ne hi.symm, Function.update_of_ne hj.symm]
  have := pDer_zeroAt (contDiff_stdMap j) i i x
  rwa [e, if_pos rfl] at this

/-- The integral over a slice whose form is the one of `integral_stdMap`. -/
lemma sliceInt_stdMap {i j : Fin 3} {c : ℝ} (s : ℝ) (h2 : ∀ q : ℝ × ℝ, (i.insertNth s ![q.1, q.2] : E3) 2 = q.2)
    (h : ∀ {x : E3}, 0 < x 2 → x 2 < 1 → vol3 (stdMap j x) (pDer (stdMap j) (i + 1) x) (pDer (stdMap j) (i + 2) x) =
      c * (2 * π * deriv (fun u => cos (π * stepA u)) (x 2))) : sliceInt (stdMap j) i s = c * -(4 * π) := by
  rw [sliceInt, integral_square, ← integral_stdMap, ← integral_const_mul]
  have e : (Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1 : Set (ℝ × ℝ)) =ᵐ[volume] Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1 := by
    rw [Measure.volume_eq_prod]
    exact (Measure.set_prod_ae_eq Ioo_ae_eq_Ioc Ioo_ae_eq_Ioc).symm
  rw [setIntegral_congr_set e, setIntegral_congr_set e]
  refine setIntegral_congr_fun (measurableSet_Ioo.prod measurableSet_Ioo) fun q hq => ?_
  have := h (x := i.insertNth s ![q.1, q.2]) (by rw [h2]; exact hq.2.1) (by rw [h2]; exact hq.2.2)
  rw [h2] at this
  exact this

lemma sliceInt_stdMap_zero {i j : Fin 3} (h : (i + 1 ≠ 2 ∧ i + 1 ≠ j) ∨ (i + 2 ≠ 2 ∧ i + 2 ≠ j)) (s : ℝ) : sliceInt (stdMap j) i s = 0 := by
  refine integral_eq_zero_of_ae (Eventually.of_forall fun y => ?_)
  rcases h with h | h
  · simp only [pDer_stdMap_ne h.1 h.2]; simp [vol3]
  · simp only [pDer_stdMap_ne h.1 h.2]; simp [vol3]

/-- The path in the direction `1` gives a map of degree `-1` on the torus of the coordinates `1`, `2`. -/
theorem sphMap_stdMap_one : SphMap (stdMap 1) ![-1, 0, 0] := by
  refine ⟨contDiff_stdMap 1, stdMap_per 1, fun x => (stdMap_ui 1 x).unit, fun x => (stdMap_ui 1 x).im, fun i s => ?_⟩
  fin_cases i
  · refine (sliceInt_stdMap (i := 0) (c := 1) s (fun q => rfl) fun h0 h1 => ?_).trans (by simp)
    rw [one_mul]; exact (stdMap_vol (j := 1) (by decide) h0 h1).1
  · exact (sliceInt_stdMap_zero (i := 1) (Or.inr (by decide)) s).trans (by simp)
  · exact (sliceInt_stdMap_zero (i := 2) (Or.inl (by decide)) s).trans (by simp)

/-- The path in the direction `0` gives a map of degree `1` on the torus of the coordinates `2`, `0`. -/
theorem sphMap_stdMap_zero : SphMap (stdMap 0) ![0, 1, 0] := by
  refine ⟨contDiff_stdMap 0, stdMap_per 0, fun x => (stdMap_ui 0 x).unit, fun x => (stdMap_ui 0 x).im, fun i s => ?_⟩
  fin_cases i
  · exact (sliceInt_stdMap_zero (i := 0) (Or.inl (by decide)) s).trans (by simp)
  · refine (sliceInt_stdMap (i := 1) (c := -1) s (fun q => rfl) fun h0 h1 => ?_).trans (by simp)
    rw [neg_one_mul]; exact (stdMap_vol (j := 0) (by decide) h0 h1).2
  · exact (sliceInt_stdMap_zero (i := 2) (Or.inr (by decide)) s).trans (by simp)

end QOU.TripleLinking
