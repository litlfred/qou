import QOU.Core.TwistFillingQr
import QOU.Core.ImaginaryUnitZpow
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.CrossingBoundOfVolLe
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Real.Pi.Bounds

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

The other archimedean statements of this file are one per module in the `TwistFillingNZ/` chain; import `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.TwistVolLt` for all of them.
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-! ## The chain rule for `D` along a curve in the upper half plane -/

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

/-! ## The filling root, by contraction -/

/-- `φ(x) = ℓ(x) − iπ/2 − ix = i(gd x − x)`, the nonlinear part of the filling equation. -/
noncomputable def phi (x : ℂ) : ℂ := ell x - I * (Real.pi / 2 : ℝ) - I * x

theorem norm_phi_le {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) : ‖phi x‖ ≤ 4 * ‖x‖ ^ 3 := norm_ell_sub_le hx

theorem phi_lipschitz {x y : ℂ} (hx : ‖x‖ ≤ 1 / 4) (hy : ‖y‖ ≤ 1 / 4) :
    ‖phi y - phi x‖ ≤ 1 / 4 * ‖y - x‖ := by
  set S := Metric.closedBall (0 : ℂ) (1 / 4)
  have hmem : ∀ z, ‖z‖ ≤ 1 / 4 → z ∈ S := fun z hz => by simpa [S] using hz
  refine Convex.norm_image_sub_le_of_norm_hasDerivWithin_le (f' := fun z => I * (sch z - 1))
    (fun z hz => ?_) (fun z hz => ?_) (convex_closedBall 0 _) (hmem x hx) (hmem y hy)
  · have hz' : ‖z‖ ≤ 1 / 4 := by simpa [S] using hz
    have h := hasDerivAt_ell (im_abs_lt_of_norm_le hz')
    have h2 : HasDerivAt phi (I * sch z - I * 1) z := by
      have := ((h.sub_const (I * (Real.pi / 2 : ℝ))).sub ((hasDerivAt_id z).const_mul I))
      exact this
    convert h2.hasDerivWithinAt using 1; ring
  · have hz' : ‖z‖ ≤ 1 / 4 := by simpa [S] using hz
    rw [norm_mul, Complex.norm_I, one_mul]
    have := norm_sch_sub_one_le hz'
    nlinarith [norm_nonneg z]

/-- The filling map `T(x) = (2πi − φ(x))/(k + i)`; its fixed points solve
`k x + ℓ(x) − iπ/2 = 2πi`, i.e. the `(1, n)` filling with `k = 4n + 1`. -/
noncomputable def fillT (k : ℤ) (x : ℂ) : ℂ :=
  QOU.Core.FillingContraction.fillGen (2 * Real.pi * I) phi k x

theorem norm_two_pi_I_sub_le {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) :
    ‖2 * Real.pi * I - phi x‖ ≤ 7 := by
  have h1 : ‖(2 * Real.pi * I : ℂ)‖ = 2 * Real.pi := by
    rw [norm_mul, Complex.norm_I, mul_one, norm_mul]; simp [abs_of_pos Real.pi_pos]
  have h2 := norm_phi_le hx
  have h3 : ‖x‖ ^ 3 ≤ (1 / 4) ^ 3 := pow_le_pow_left₀ (norm_nonneg _) hx 3
  have := norm_sub_le (2 * Real.pi * I : ℂ) (phi x)
  have hpi := Real.pi_lt_d2
  nlinarith

/-- Archimedean step: T3 exists_fillGen_fixed (completeness of `ℂ` on a closed ball, Banach).
A fixed point of the filling map in the ball `‖x‖ ≤ 1/4`. -/
theorem exists_fillGen_fixed {c : ℂ} {φ : ℂ → ℂ} (hc : ∀ x : ℂ, ‖x‖ ≤ 1 / 4 → ‖c - φ x‖ ≤ 7)
    (hφ : ∀ x y : ℂ, ‖x‖ ≤ 1 / 4 → ‖y‖ ≤ 1 / 4 → ‖φ y - φ x‖ ≤ 1 / 4 * ‖y - x‖) {k : ℤ}
    (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ∃ x : ℂ, ‖x‖ ≤ 1 / 4 ∧ QOU.Core.FillingContraction.fillGen c φ k x = x := by
  let S : Set ℂ := Metric.closedBall (0 : ℂ) (1 / 4)
  haveI : IsClosed S := Metric.isClosed_closedBall
  haveI : CompleteSpace S := IsClosed.completeSpace_coe
  haveI : Nonempty S := ⟨⟨0, by simp [S]⟩⟩
  have hS : ∀ p : S, ‖(p : ℂ)‖ ≤ 1 / 4 := fun p => by simpa [S] using p.2
  let f : S → S := fun p => ⟨QOU.Core.FillingContraction.fillGen c φ k p, by simpa [S] using QOU.Core.FillingContraction.fillGen_maps hc hk (hS p)⟩
  have hf : ContractingWith (1 / 2 : NNReal) f := by
    refine ⟨by norm_num, ?_⟩
    refine LipschitzWith.of_dist_le_mul fun p q => ?_
    have h := QOU.Core.FillingContraction.fillGen_lipschitz (c := c) hφ hk (hS q) (hS p)
    have e1 : dist (f p) (f q) = ‖QOU.Core.FillingContraction.fillGen c φ k p - QOU.Core.FillingContraction.fillGen c φ k q‖ := by
      rw [Subtype.dist_eq, Complex.dist_eq]
    have e2 : dist p q = ‖(p : ℂ) - q‖ := by rw [Subtype.dist_eq, Complex.dist_eq]
    rw [e1, e2]
    simpa using h
  obtain ⟨p, hp⟩ : ∃ p : S, f p = p :=
    ⟨ContractingWith.fixedPoint f hf, ContractingWith.fixedPoint_isFixedPt hf⟩
  exact ⟨p, hS p, congrArg Subtype.val hp⟩

/-- **Existence of the filling root** in the ball `|x| ≤ 1/4`, for `k² + 1 ≥ 800`: the
contraction lemma `QOU.Core.FillingContraction.exists_fillGen_fixed` applied to `c = 2πi`, `φ = phi`. -/
theorem exists_filling_root {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ∃ x : ℂ, ‖x‖ ≤ 1 / 4 ∧ fillT k x = x :=
  exists_fillGen_fixed (fun _ hx => norm_two_pi_I_sub_le hx)
    (fun _ _ hx hy => phi_lipschitz hx hy) hk

/-- The filling root `x_k` (junk value `0` when `k² + 1 < 800`). -/
noncomputable def fillRoot (k : ℤ) : ℂ :=
  if hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1 then Classical.choose (exists_filling_root hk) else 0

theorem fillRoot_spec {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ‖fillRoot k‖ ≤ 1 / 4 ∧ fillT k (fillRoot k) = fillRoot k := by
  unfold fillRoot; rw [dif_pos hk]; exact Classical.choose_spec (exists_filling_root hk)

/-! ## Discharging the named hypothesis -/

/-- Twist-knot volume from the filling root: `V(n) = V(x_{4n+1})`. -/
noncomputable def twistVol (n : ℤ) : ℝ := Vx (fillRoot (4 * n + 1))

end QOU.Transcendental.TwistFillingNZ
