import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner

/-!
# Neumann–Zagier for the twist family, proved: `V = 4G − |x|² + O(|x|⁴)`

Human statement. Put `w = i·eˣ` on the Whitehead deformation curve and
`V(x) = 2D(1 + w) + 2D(w)` (`TwistFillingVolume`). Then, for `|x| ≤ 1/4`,

  `|V(x) − 4G + |x|²| ≤ 16 |x|⁴`         (`volume_quadratic_bound`).

The proof is a Schläfli-type differential identity along the ray `t ↦ t·x`:

  `d/dt V = 2 (Im x · Re ℓ(tx) − t·Re x · Re(x·s(tx)))`,

with `ℓ(y) = log((1 + i eʸ)/(1 − i eʸ))` (so `ℓ' = i·s`, `s(y) = 2eʸ/(1 + e²ʸ) = sech y`)
and `ℓ(y) = iπ/2 + iy + O(|y|³)`, `s(y) = 1 + O(|y|²)`. If `ℓ` and `s` were exactly linear
and constant the identity would integrate to `V = 4G − |x|²`.

The differential identity for `D` itself is the classical
`dD(z) = log|z| d arg(1 − z) − log|1 − z| d arg z`, obtained here from the Kummer form
`D(z) = Im Li₂(z) + log|z| arg(1 − z)` (`KummerRadial.kummer`) and
`Li₂′(z) = −log(1 − z)/z` (`hasDerivAt_cLiTwoExt'`).

-- Ref: [neumann-zagier1985] Neumann, Zagier, Topology 24 (1985) 307–332.
-- Ref: [zagier1986] the Bloch–Wigner dilogarithm.
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingNZ

open Complex QOU.Archimedean QOU.Transcendental.TwistFillingVolume

/-! ## The chain rule for `D` along a curve in the upper half plane -/

theorem one_sub_mem_slitPlane {z : ℂ} (hz : 0 < z.im) : 1 - z ∈ slitPlane := by
  rw [mem_slitPlane_iff]; right; simp; linarith

theorem mem_slitPlane_of_im_pos {z : ℂ} (hz : 0 < z.im) : z ∈ slitPlane := by
  rw [mem_slitPlane_iff]; right; exact ne_of_gt hz

/-- `d/dt D(γ t) = log|γ| · Im(γ′/(γ − 1)) − log|1 − γ| · Im(γ′/γ)` for `Im γ > 0`. -/
theorem hasDerivAt_D_comp {γ : ℝ → ℂ} {γ' : ℂ} {t : ℝ} (hγ : HasDerivAt γ γ' t)
    (him : 0 < (γ t).im) :
    HasDerivAt (fun s => BlochWigner_lob (γ s))
      (Real.log ‖γ t‖ * (γ' / (γ t - 1)).im - Real.log ‖1 - γ t‖ * (γ' / γ t).im) t := by
  have hz0 : γ t ≠ 0 := by intro h; rw [h] at him; simp at him
  have hcont : ContinuousAt (fun s => (γ s).im) t :=
    (Complex.continuous_im.continuousAt).comp hγ.continuousAt
  have hev : ∀ᶠ s in nhds t, 0 < (γ s).im := hcont.eventually (lt_mem_nhds him)
  -- Kummer form, valid near t
  have hK : (fun s => BlochWigner_lob (γ s)) =ᶠ[nhds t]
      fun s => (QOU.MathlibExt.cLiTwoExt (γ s)).im
        + (Complex.log (γ s)).re * (Complex.log (1 - γ s)).im := by
    filter_upwards [hev] with s hs
    rw [QOU.Knot.KummerRadial.kummer hs, Complex.log_re, Complex.log_im]
  refine HasDerivAt.congr_of_eventuallyEq ?_ hK
  have hnot : γ t ∈ QOU.MathlibExt.notCut :=
    QOU.MathlibExt.mem_notCut_iff.mpr (Or.inl (ne_of_gt him))
  have hL := (QOU.MathlibExt.hasDerivAt_cLiTwoExt' hnot hz0).comp t hγ
  have hLim : HasDerivAt (fun s => (QOU.MathlibExt.cLiTwoExt (γ s)).im)
      ((-(Complex.log (1 - γ t) / γ t)) * γ').im t := by
    simpa [Function.comp] using Complex.imCLM.hasFDerivAt.comp_hasDerivAt t hL
  have hlog := hγ.clog_real (mem_slitPlane_of_im_pos him)
  have hlogre : HasDerivAt (fun s => (Complex.log (γ s)).re) (γ' / γ t).re t := by
    simpa using Complex.reCLM.hasFDerivAt.comp_hasDerivAt t hlog
  have h1 : HasDerivAt (fun s => 1 - γ s) (-γ') t := by
    simpa using (hasDerivAt_const t (1 : ℂ)).sub hγ
  have hlog1 := h1.clog_real (one_sub_mem_slitPlane him)
  have hlog1im : HasDerivAt (fun s => (Complex.log (1 - γ s)).im) (-γ' / (1 - γ t)).im t := by
    simpa using Complex.imCLM.hasFDerivAt.comp_hasDerivAt t hlog1
  convert hLim.add (hlogre.mul hlog1im) using 1
  have h1z : (1 : ℂ) - γ t ≠ 0 := by
    intro h; have := congrArg Complex.im h; simp at this; linarith
  have hz1 : γ t - 1 ≠ 0 := by intro h; apply h1z; linear_combination -h
  -- algebra: split log(1-γ) = α + iβ
  set A := Complex.log (1 - γ t) with hA
  have hAre : A.re = Real.log ‖1 - γ t‖ := Complex.log_re _
  have hlz : (Complex.log (γ t)).re = Real.log ‖γ t‖ := Complex.log_re _
  rw [hlz, ← hAre]
  have e1 : -γ' / (1 - γ t) = γ' / (γ t - 1) := by
    field_simp; ring
  rw [e1]
  have e2 : (-(A / γ t)) * γ' = -(A * (γ' / γ t)) := by ring
  rw [e2]
  simp only [Complex.neg_im, Complex.mul_im]
  ring

/-! ## `s = sech` and `ℓ = log((1 + i eʸ)/(1 − i eʸ))` near `0` -/

/-- `s(y) = 2eʸ/(1 + e²ʸ)`, i.e. `sech y`. -/
noncomputable def sch (y : ℂ) : ℂ := 2 * exp y / (1 + exp (2 * y))

/-- `g(y) = (1 + i eʸ)/(1 − i eʸ)`. -/
noncomputable def gq (y : ℂ) : ℂ := (1 + I * exp y) / (1 - I * exp y)

/-- `ℓ(y) = log g(y)`. -/
noncomputable def ell (y : ℂ) : ℂ := Complex.log (gq y)

theorem norm_exp_sub_one_le {y : ℂ} (hy : ‖y‖ ≤ 1) : ‖exp y - 1‖ ≤ 2 * ‖y‖ := by
  have h := Complex.norm_exp_sub_one_sub_id_le hy
  have : ‖exp y - 1‖ ≤ ‖exp y - 1 - y‖ + ‖y‖ := by
    have := norm_add_le (exp y - 1 - y) y
    simpa using this
  nlinarith [norm_nonneg y]

theorem one_le_norm_one_add_exp_two {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) : 1 ≤ ‖1 + exp (2 * y)‖ := by
  have h2 : ‖2 * y‖ ≤ 1 := by rw [norm_mul]; simp; linarith
  have h := norm_exp_sub_one_le h2
  have hn : ‖2 * y‖ = 2 * ‖y‖ := by rw [norm_mul]; simp
  have e : (1 : ℂ) + exp (2 * y) = 2 + (exp (2 * y) - 1) := by ring
  rw [e]
  have := norm_sub_norm_le (2 : ℂ) (-(exp (2 * y) - 1))
  simp only [sub_neg_eq_add, norm_neg] at this
  have h22 : ‖(2 : ℂ)‖ = 2 := by simp
  rw [h22] at this
  linarith

theorem sch_sub_one (y : ℂ) (h : 1 + exp (2 * y) ≠ 0) :
    sch y - 1 = -((exp y - 1) ^ 2) / (1 + exp (2 * y)) := by
  unfold sch
  have e2 : exp (2 * y) = exp y * exp y := by rw [two_mul, Complex.exp_add]
  rw [e2] at h ⊢
  rw [div_sub_one h, neg_div]
  ring

/-- `|sech y − 1| ≤ 4|y|²` for `|y| ≤ 1/4`. -/
theorem norm_sch_sub_one_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) : ‖sch y - 1‖ ≤ 4 * ‖y‖ ^ 2 := by
  have h1 := one_le_norm_one_add_exp_two hy
  have hne : 1 + exp (2 * y) ≠ 0 := by
    intro h; rw [h] at h1; simp at h1; linarith
  rw [sch_sub_one y hne, norm_div, norm_neg, norm_pow]
  have he := norm_exp_sub_one_le (by linarith : ‖y‖ ≤ 1)
  rw [div_le_iff₀ (by linarith)]
  have : ‖exp y - 1‖ ^ 2 ≤ (2 * ‖y‖) ^ 2 := by
    exact pow_le_pow_left₀ (norm_nonneg _) he 2
  nlinarith [sq_nonneg ‖y‖]

theorem exp_re_pos {y : ℂ} (hy : |y.im| < Real.pi / 2) : 0 < (exp y).re := by
  rw [Complex.exp_re]
  apply mul_pos (Real.exp_pos _)
  apply Real.cos_pos_of_mem_Ioo
  constructor <;> [linarith [neg_abs_le y.im]; linarith [le_abs_self y.im]]

theorem one_sub_I_exp_ne {y : ℂ} (hy : |y.im| < Real.pi / 2) : 1 - I * exp y ≠ 0 := by
  intro h
  have := congrArg Complex.im h
  simp [Complex.mul_im] at this
  linarith [exp_re_pos hy]

theorem one_add_I_exp_ne {y : ℂ} (hy : |y.im| < Real.pi / 2) : 1 + I * exp y ≠ 0 := by
  intro h
  have := congrArg Complex.im h
  simp [Complex.mul_im] at this
  linarith [exp_re_pos hy]

/-- `Im g(y) > 0` when `|Im y| < π/2`: `g` lands in the upper half plane. -/
theorem gq_im_pos {y : ℂ} (hy : |y.im| < Real.pi / 2) : 0 < (gq y).im := by
  have hre := exp_re_pos hy
  have hne := one_sub_I_exp_ne hy
  set u := exp y
  unfold gq
  rw [Complex.div_im]
  have hn : 0 < Complex.normSq (1 - I * u) := Complex.normSq_pos.mpr hne
  have : (1 + I * u).im * (1 - I * u).re / Complex.normSq (1 - I * u)
      - (1 + I * u).re * (1 - I * u).im / Complex.normSq (1 - I * u)
      = 2 * u.re / Complex.normSq (1 - I * u) := by
    simp [Complex.mul_re, Complex.mul_im, Complex.normSq_apply]
    field_simp
    ring
  rw [this]
  positivity

theorem hasDerivAt_ell {y : ℂ} (hy : |y.im| < Real.pi / 2) :
    HasDerivAt ell (I * sch y) y := by
  have h1 := one_sub_I_exp_ne hy
  have h2 := one_add_I_exp_ne hy
  have hg : HasDerivAt gq (2 * I * exp y / (1 - I * exp y) ^ 2) y := by
    have hn : HasDerivAt (fun y => 1 + I * exp y) (I * exp y) y := by
      simpa using ((Complex.hasDerivAt_exp y).const_mul I).const_add 1
    have hd : HasDerivAt (fun y => 1 - I * exp y) (-(I * exp y)) y := by
      simpa using ((Complex.hasDerivAt_exp y).const_mul I).const_sub 1
    have := hn.div hd h1
    convert this using 1
    field_simp
    ring_nf
  have hslit : gq y ∈ slitPlane := mem_slitPlane_of_im_pos (gq_im_pos hy)
  have := hg.clog hslit
  convert this using 1
  unfold gq sch
  have e2 : exp (2 * y) = exp y * exp y := by rw [two_mul, Complex.exp_add]
  rw [e2]
  have h3 : 1 + exp y * exp y ≠ 0 := by
    have : (1 : ℂ) + exp y * exp y = (1 + I * exp y) * (1 - I * exp y) := by
      ring_nf; simp [Complex.I_sq]
    rw [this]; exact mul_ne_zero h2 h1
  have e3 : (1 + exp y * exp y) = (1 + I * exp y) * (1 - I * exp y) := by
    ring_nf; simp [Complex.I_sq]
  rw [e3]
  field_simp

theorem ell_zero : ell 0 = I * (Real.pi / 2 : ℝ) := by
  unfold ell gq
  have : (1 + I * exp 0) / (1 - I * exp 0) = I := by
    rw [Complex.exp_zero, mul_one]
    have h : (1 : ℂ) - I ≠ 0 := by
      intro h; have := congrArg Complex.im h; simp at this
    field_simp
    ring_nf; simp [Complex.I_sq]; ring
  rw [this, Complex.log_I]
  push_cast; ring

theorem im_abs_lt_of_norm_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) : |y.im| < Real.pi / 2 := by
  have := Complex.abs_im_le_norm y
  linarith [Real.two_le_pi]

theorem norm_ofReal_mul_le {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) (y : ℂ) :
    ‖(t : ℂ) * y‖ ≤ ‖y‖ := by
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht.1]
  nlinarith [norm_nonneg y, ht.2]

/-- `ℓ(y) = iπ/2 + iy + O(|y|³)`: `|ℓ(y) − iπ/2 − iy| ≤ 4|y|³` for `|y| ≤ 1/4`. -/
theorem norm_ell_sub_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) :
    ‖ell y - I * (Real.pi / 2 : ℝ) - I * y‖ ≤ 4 * ‖y‖ ^ 3 := by
  set ψ : ℝ → ℂ := fun t => ell ((t : ℂ) * y) - I * (Real.pi / 2 : ℝ) - I * ((t : ℂ) * y)
  have hderiv : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      HasDerivWithinAt ψ (I * sch ((t : ℂ) * y) * y - I * y) (Set.Icc 0 1) t := by
    intro t ht
    have hty := norm_ofReal_mul_le ht y
    have hc : HasDerivAt (fun u : ℂ => ell (u * y)) (I * sch ((t : ℂ) * y) * y) (t : ℂ) := by
      have := (hasDerivAt_ell (im_abs_lt_of_norm_le (hty.trans hy))).comp (t : ℂ)
        ((hasDerivAt_id (t : ℂ)).mul_const y)
      simpa using this
    have h1 := hc.comp_ofReal
    have h2 : HasDerivAt (fun s : ℝ => I * ((s : ℂ) * y)) (I * y) t := by
      have := ((hasDerivAt_id (t : ℂ)).mul_const y).const_mul I
      simpa using this.comp_ofReal
    exact ((h1.sub_const _).sub h2).hasDerivWithinAt
  have hbound : ∀ t ∈ Set.Ico (0 : ℝ) 1,
      ‖I * sch ((t : ℂ) * y) * y - I * y‖ ≤ 4 * ‖y‖ ^ 3 := by
    intro t ht
    have hty := norm_ofReal_mul_le (Set.Ico_subset_Icc_self ht) y
    have e : I * sch ((t : ℂ) * y) * y - I * y = I * y * (sch ((t : ℂ) * y) - 1) := by ring
    rw [e, norm_mul, norm_mul, Complex.norm_I, one_mul]
    have hs := norm_sch_sub_one_le (hty.trans hy)
    have : ‖sch ((t : ℂ) * y) - 1‖ ≤ 4 * ‖y‖ ^ 2 :=
      hs.trans (by nlinarith [norm_nonneg ((t : ℂ) * y), norm_nonneg y])
    nlinarith [norm_nonneg y]
  have := norm_image_sub_le_of_norm_deriv_le_segment' hderiv hbound 1 (by simp)
  have hψ0 : ψ 0 = 0 := by
    simp only [ψ, Complex.ofReal_zero, zero_mul, ell_zero, mul_zero, sub_self]
  have hψ1 : ψ 1 = ell y - I * (Real.pi / 2 : ℝ) - I * y := by simp [ψ]
  rw [hψ0, hψ1, sub_zero] at this
  simpa using this

/-! ## The volume along the ray `t ↦ t·x` -/

/-- `V(x) = 2D(1 + i eˣ) + 2D(i eˣ)`. -/
noncomputable def Vx (x : ℂ) : ℝ := twistVolume (I * exp x)

theorem im_I_exp (y : ℂ) : (I * exp y).im = (exp y).re := by simp [Complex.mul_im]

/-- The key algebraic identity: with `w = i eʸ`, `w/(w − 1) − w/(w + 1) = −i·sech y`. -/
theorem w_div_identity {y : ℂ} (hy : |y.im| < Real.pi / 2) :
    I * exp y / (I * exp y - 1) - I * exp y / (1 + I * exp y) = -(I * sch y) := by
  have h1 := one_sub_I_exp_ne hy
  have h2 := one_add_I_exp_ne hy
  have h1' : I * exp y - 1 ≠ 0 := by intro h; apply h1; linear_combination -h
  have e2 : exp (2 * y) = exp y * exp y := by rw [two_mul, Complex.exp_add]
  have h3 : (1 : ℂ) + exp (2 * y) ≠ 0 := by
    rw [e2]
    have : (1 : ℂ) + exp y * exp y = (1 + I * exp y) * (1 - I * exp y) := by
      ring_nf; simp [Complex.I_sq]
    rw [this]; exact mul_ne_zero h2 h1
  unfold sch
  rw [e2] at h3 ⊢
  rw [div_sub_div _ _ h1' h2, eq_neg_iff_add_eq_zero, mul_div_assoc', div_add_div _ _ (mul_ne_zero h1' h2) h3,
    div_eq_zero_iff]
  left
  ring_nf
  rw [show I ^ 3 = -I by rw [pow_succ, Complex.I_sq]; ring]
  ring

theorem re_ell (y : ℂ) (hy : |y.im| < Real.pi / 2) :
    (ell y).re = Real.log ‖1 + I * exp y‖ - Real.log ‖1 - I * exp y‖ := by
  unfold ell gq
  rw [Complex.log_re, norm_div, Real.log_div]
  · exact norm_ne_zero_iff.mpr (one_add_I_exp_ne hy)
  · exact norm_ne_zero_iff.mpr (one_sub_I_exp_ne hy)

theorem log_norm_I_exp (y : ℂ) : Real.log ‖I * exp y‖ = y.re := by
  rw [norm_mul, Complex.norm_I, one_mul, Complex.norm_exp, Real.log_exp]

/-- **Schläfli-type identity on the ray.** For `|x| ≤ 1/4` and `t ∈ [0, 1]`,
`d/dt V(t x) = 2(Im x · Re ℓ(t x) − t Re x · Re(x · sech(t x)))`. -/
theorem hasDerivAt_Vx_ray {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    HasDerivAt (fun s : ℝ => Vx ((s : ℂ) * x))
      (2 * (x.im * (ell ((t : ℂ) * x)).re - t * x.re * (x * sch ((t : ℂ) * x)).re)) t := by
  set y : ℂ := (t : ℂ) * x with hy_def
  have hty := norm_ofReal_mul_le ht x
  have hyim : |y.im| < Real.pi / 2 := im_abs_lt_of_norm_le (hty.trans hx)
  have hre := exp_re_pos hyim
  set w : ℂ := I * exp y with hw
  have hγ : HasDerivAt (fun s : ℝ => I * exp ((s : ℂ) * x)) (w * x) t := by
    have h := (((hasDerivAt_id (t : ℂ)).mul_const x).cexp).const_mul I
    have := h.comp_ofReal
    simpa [hw, hy_def, mul_assoc] using this
  have hγ1 : HasDerivAt (fun s : ℝ => 1 + I * exp ((s : ℂ) * x)) (w * x) t := by
    simpa using hγ.const_add 1
  have him2 : 0 < (I * exp ((t : ℂ) * x)).im := by rw [im_I_exp]; exact hre
  have him1 : 0 < (1 + I * exp ((t : ℂ) * x)).im := by simpa using him2
  have hD1 := hasDerivAt_D_comp hγ1 him1
  have hD2 := hasDerivAt_D_comp hγ him2
  have hsum := (hD1.const_mul 2).add (hD2.const_mul 2)
  have hV : (fun s : ℝ => Vx ((s : ℂ) * x)) = fun s : ℝ =>
      2 * BlochWigner_lob (1 + I * exp ((s : ℂ) * x)) + 2 * BlochWigner_lob (I * exp ((s : ℂ) * x)) := by
    funext s; rfl
  rw [hV]
  convert hsum using 1
  -- algebra
  have him2' : 0 < w.im := him2
  have hw0 : w ≠ 0 := by
    intro h; rw [h] at him2'; simp at him2'
  have h1w : (1 : ℂ) + w ≠ 0 := one_add_I_exp_ne hyim
  have hw1 : w - 1 ≠ 0 := by
    intro h; have := one_sub_I_exp_ne hyim; apply this; linear_combination -h
  rw [← hy_def, ← hw]
  have e1 : w * x / (1 + w - 1) = x := by
    rw [show (1 : ℂ) + w - 1 = w by ring]; exact mul_div_cancel_left₀ x hw0
  have e2 : w * x / w = x := by field_simp
  have e3 : ‖1 - (1 + w)‖ = ‖w‖ := by rw [show (1 : ℂ) - (1 + w) = -w by ring, norm_neg]
  rw [e1, e2, e3]
  have hlw : Real.log ‖w‖ = t * x.re := by
    rw [hw, log_norm_I_exp, hy_def]; simp
  have hrel := re_ell y hyim
  have hid := w_div_identity hyim
  rw [← hw] at hid hrel
  have key : (w * x / (w - 1)).im - (w * x / (1 + w)).im = -(x * sch y).re := by
    have : w * x / (w - 1) - w * x / (1 + w) = x * -(I * sch y) := by
      rw [← hid]; field_simp
    have h' := congrArg Complex.im this
    rw [Complex.sub_im] at h'
    rw [h']
    simp [Complex.mul_im, Complex.mul_re]
    ring
  rw [hlw, hrel]
  have : Real.log ‖1 + w‖ * x.im - t * x.re * (w * x / (1 + w)).im
      + (t * x.re * (w * x / (w - 1)).im - Real.log ‖1 - w‖ * x.im)
      = x.im * (Real.log ‖1 + w‖ - Real.log ‖1 - w‖) - t * x.re * (x * sch y).re := by
    have := key
    linear_combination t * x.re * this
  linear_combination -2 * this

/-- **Quadratic volume law.** For `|x| ≤ 1/4`,
`|V(x) − V(0) + |x|²| ≤ 16|x|⁴`, where `V(0) = 2D(1 + i) + 2D(i) = Vol(W)`. -/
theorem volume_quadratic_bound {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) :
    |Vx x - Vx 0 + ‖x‖ ^ 2| ≤ 16 * ‖x‖ ^ 4 := by
  set E : ℝ → ℝ := fun t => Vx ((t : ℂ) * x) + t ^ 2 * ‖x‖ ^ 2 with hE
  set E' : ℝ → ℝ := fun t =>
    2 * (x.im * (ell ((t : ℂ) * x)).re - t * x.re * (x * sch ((t : ℂ) * x)).re)
      + 2 * t * ‖x‖ ^ 2 with hE'
  have hderiv : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivWithinAt E (E' t) (Set.Icc 0 1) t := by
    intro t ht
    have h1 := hasDerivAt_Vx_ray hx ht
    have h2 : HasDerivAt (fun s : ℝ => s ^ 2 * ‖x‖ ^ 2) (2 * t * ‖x‖ ^ 2) t := by
      simpa using ((hasDerivAt_pow 2 t).mul_const (‖x‖ ^ 2))
    exact (h1.add h2).hasDerivWithinAt
  have hnx := norm_nonneg x
  have hbound : ∀ t ∈ Set.Ico (0 : ℝ) 1, ‖E' t‖ ≤ 16 * ‖x‖ ^ 4 := by
    intro t ht
    have htI := Set.Ico_subset_Icc_self ht
    set y : ℂ := (t : ℂ) * x with hy
    have hty : ‖y‖ ≤ ‖x‖ := norm_ofReal_mul_le htI x
    have hyq : ‖y‖ ≤ 1 / 4 := hty.trans hx
    have hℓ := norm_ell_sub_le hyq
    have hs := norm_sch_sub_one_le hyq
    -- the two error terms
    have hA : |(ell y).re + t * x.im| ≤ 4 * ‖x‖ ^ 3 := by
      have : (ell y).re + t * x.im = (ell y - I * (Real.pi / 2 : ℝ) - I * y).re := by
        simp [hy, Complex.mul_re]
      rw [this]
      refine (Complex.abs_re_le_norm _).trans (hℓ.trans ?_)
      have : ‖y‖ ^ 3 ≤ ‖x‖ ^ 3 := pow_le_pow_left₀ (norm_nonneg _) hty 3
      linarith
    have hB : |(x * sch y).re - x.re| ≤ 4 * ‖x‖ ^ 3 := by
      have : (x * sch y).re - x.re = (x * (sch y - 1)).re := by simp [Complex.mul_re]; ring
      rw [this]
      refine (Complex.abs_re_le_norm _).trans ?_
      rw [norm_mul]
      have : ‖y‖ ^ 2 ≤ ‖x‖ ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hty 2
      nlinarith
    have hsq : ‖x‖ ^ 2 = x.re ^ 2 + x.im ^ 2 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
    have hrewrite : E' t = 2 * (x.im * ((ell y).re + t * x.im)
        - t * x.re * ((x * sch y).re - x.re)) := by
      simp only [hE', ← hy]; rw [hsq]; ring
    rw [Real.norm_eq_abs, hrewrite]
    have hre := Complex.abs_re_le_norm x
    have him := Complex.abs_im_le_norm x
    have ht0 := htI.1
    have ht1 := htI.2
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    have h1 : |x.im * ((ell y).re + t * x.im)| ≤ ‖x‖ * (4 * ‖x‖ ^ 3) := by
      rw [abs_mul]; exact mul_le_mul him hA (abs_nonneg _) hnx
    have h2 : |t * x.re * ((x * sch y).re - x.re)| ≤ ‖x‖ * (4 * ‖x‖ ^ 3) := by
      rw [abs_mul, abs_mul, abs_of_nonneg ht0]
      have : t * |x.re| ≤ ‖x‖ := by nlinarith [abs_nonneg x.re]
      exact mul_le_mul this hB (abs_nonneg _) hnx
    have := abs_sub (x.im * ((ell y).re + t * x.im)) (t * x.re * ((x * sch y).re - x.re))
    nlinarith
  have := norm_image_sub_le_of_norm_deriv_le_segment' hderiv hbound 1 (by simp)
  simp only [hE, Complex.ofReal_one, one_mul, Complex.ofReal_zero, zero_mul, one_pow,
    ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero, Real.norm_eq_abs] at this
  have e : Vx x - Vx 0 + ‖x‖ ^ 2 = Vx x + ‖x‖ ^ 2 - Vx 0 := by ring
  rw [e]
  simpa using this

end QOU.Transcendental.TwistFillingNZ
