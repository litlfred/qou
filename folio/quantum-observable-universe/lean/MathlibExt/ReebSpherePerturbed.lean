import MathlibExt.ReebSphere
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# Perturbing the standard contact form near a Reeb circle: the formulas

A `Perturbation` is a small smooth function `κ` with support near a Reeb circle of the standard contact form
on the 3-sphere. The file defines the perturbed form `α`, the direction `V` and the field `R = V / α(V)`,
and computes them in the chart `(e, Z) ↦ (Z e, s e)`. That `α` is a contact form with Reeb field `R` is
proved in `QOU/Transcendental/MathlibExt/ReebFlow/Perturbed/`.
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter
open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

/-- Half of the Hamiltonian vector field of `κ(e, Z)` in the variable `Z = x + iy`:
`(∂κ/∂y - i ∂κ/∂x)/2`. -/
def halfField (κ : ℂ × ℂ → ℝ) (x : ℂ × ℂ) : ℂ :=
  ⟨fderiv ℝ κ x (0, I) / 2, -fderiv ℝ κ x (0, 1) / 2⟩

/-- A small time-dependent Hamiltonian `κ(e, Z)`: the time is the point `e` of the unit circle, the
position is `Z`. -/
structure Perturbation where
  /-- the function -/
  κ : ℂ × ℂ → ℝ
  smooth : ContDiff ℝ ∞ κ
  supp : ∀ e Z : ℂ, 1 / 2 < ‖Z‖ → κ (e, Z) = 0
  small : ∀ e Z : ℂ, normSq e = 1 → |κ (e, Z) + (conj Z * halfField κ (e, Z)).im| ≤ 1 / 8

namespace Perturbation

variable (K : Perturbation)

/-- Half of the Hamiltonian vector field. -/
def Y : ℂ × ℂ → ℂ := halfField K.κ

theorem contDiff_Y : ContDiff ℝ ∞ K.Y := by
  have h : ∀ v : ℂ × ℂ, ContDiff ℝ ∞ fun x => fderiv ℝ K.κ x v := fun v =>
    (K.smooth.fderiv_right (m := ∞) le_rfl).clm_apply contDiff_const
  have e : (fun x => (⟨fderiv ℝ K.κ x (0, I) / 2, -fderiv ℝ K.κ x (0, 1) / 2⟩ : ℂ)) =
      fun x => ((fderiv ℝ K.κ x (0, I) / 2 : ℝ) : ℂ) + ((-fderiv ℝ K.κ x (0, 1) / 2 : ℝ) : ℂ) * I := by
    funext x; exact (mk_eq_add_mul_I _ _)
  change ContDiff ℝ ∞ fun x => (⟨_, _⟩ : ℂ)
  rw [e]
  exact ((ofRealCLM.contDiff).comp ((h _).div_const 2)).add
    (((ofRealCLM.contDiff).comp ((h _).neg.div_const 2)).mul contDiff_const)

theorem fderiv_eq (x : ℂ × ℂ) (a : ℂ) : fderiv ℝ K.κ x (0, a) = 2 * (conj (K.Y x) * a).im := by
  have h : ((0 : ℂ), a) = a.re • ((0 : ℂ), (1 : ℂ)) + a.im • ((0 : ℂ), I) := by
    ext <;> simp
  rw [h, map_add, map_smul, map_smul]
  simp only [Y, halfField, mul_im, conj_re, conj_im, smul_eq_mul]
  ring

theorem Y_eq_zero {e Z : ℂ} (h : 1 / 2 < ‖Z‖) : K.Y (e, Z) = 0 := by
  have : K.κ =ᶠ[𝓝 (e, Z)] fun _ => 0 := by
    have ho : IsOpen {x : ℂ × ℂ | 1 / 2 < ‖x.2‖} := isOpen_lt continuous_const continuous_snd.norm
    filter_upwards [ho.mem_nhds (show (e, Z) ∈ {x : ℂ × ℂ | 1 / 2 < ‖x.2‖} from h)] with x hx
    exact K.supp x.1 x.2 hx
  simp only [Y, halfField, this.fderiv_eq]
  apply Complex.ext <;> simp

/-- A cutoff: zero for `t ≤ 1/4`, one for `t ≥ 1/2`. -/
def cut (t : ℝ) : ℝ := Real.smoothTransition (4 * t - 1)

theorem cut_zero {t : ℝ} (h : t ≤ 1 / 4) : cut t = 0 := Real.smoothTransition.zero_of_nonpos (by linarith)
theorem cut_one {t : ℝ} (h : 1 / 2 ≤ t) : cut t = 1 := Real.smoothTransition.one_of_one_le (by linarith)
theorem contDiff_cut : ContDiff ℝ ∞ cut :=
  Real.smoothTransition.contDiff.comp ((contDiff_const.mul contDiff_id).sub contDiff_const)

theorem contDiff_normSq : ContDiff ℝ ∞ fun z : ℂ => normSq z := by
  simp only [normSq_apply]
  exact ((reCLM.contDiff).mul reCLM.contDiff).add ((imCLM.contDiff).mul imCLM.contDiff)

theorem cut_eventually_zero {p : E} (h : p.2 = 0) : ∀ᶠ x : E in 𝓝 p, cut (normSq x.2) = 0 := by
  have ho : IsOpen {x : E | normSq x.2 < 1 / 4} :=
    isOpen_lt (continuous_normSq.comp continuous_snd) continuous_const
  filter_upwards [ho.mem_nhds (show normSq p.2 < 1 / 4 by rw [h]; simp)] with x hx
  exact cut_zero (le_of_lt hx)

/-- A function that is smooth away from `w = 0` becomes smooth after multiplication by the cutoff. -/
theorem contDiff_cut_smul {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E → F}
    (hf : ∀ p : E, p.2 ≠ 0 → ContDiffAt ℝ ∞ f p) : ContDiff ℝ ∞ fun p => cut (normSq p.2) • f p := by
  rw [contDiff_iff_contDiffAt]
  intro p
  by_cases h : p.2 = 0
  · refine (contDiffAt_const (c := (0 : F))).congr_of_eventuallyEq ?_
    filter_upwards [cut_eventually_zero h] with x hx
    simp [hx]
  · exact ((contDiff_cut.comp (contDiff_normSq.comp contDiff_snd)).contDiffAt).smul (hf p h)

/-- The chart: `(ζ, w) ↦ (w/|w|, ζ conj w / |w|)`. -/
def chart (p : E) : ℂ × ℂ := (p.2 * (‖p.2‖⁻¹ : ℝ), p.1 * conj p.2 * (‖p.2‖⁻¹ : ℝ))

theorem contDiffAt_chart {p : E} (h : p.2 ≠ 0) : ContDiffAt ℝ ∞ chart p := by
  have h1 : ContDiffAt ℝ ∞ (fun p : E => ((‖p.2‖⁻¹ : ℝ) : ℂ)) p :=
    ofRealCLM.contDiff.contDiffAt.comp p
      (((contDiffAt_norm ℝ h).comp p contDiffAt_snd).inv (norm_ne_zero_iff.2 h))
  exact (contDiffAt_snd.mul h1).prodMk
    ((contDiffAt_fst.mul (conjCLE.contDiff.contDiffAt.comp p contDiffAt_snd)).mul h1)

theorem chart_apply {e Z : ℂ} (he : normSq e = 1) {s : ℝ} (hs : 0 < s) :
    chart (Z * e, s * e) = (e, Z) := by
  have h : conj e * e = 1 := by rw [mul_comm, mul_conj, he]; simp
  have hn : ‖(s : ℂ) * e‖ = s := by
    rw [norm_mul, norm_real, Real.norm_of_nonneg hs.le, ← one_mul s, ← mul_one (1 * s)]
    congr 1
    · ring
    · have : ‖e‖ ^ 2 = 1 := by rw [← normSq_eq_norm_sq, he]
      nlinarith [norm_nonneg e]
  have hs' : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  unfold chart
  simp only [hn, ofReal_inv, map_mul, conj_ofReal]
  refine Prod.ext ?_ ?_
  · grind
  · grind

theorem exists_chart {p : E} (h : p.2 ≠ 0) :
    ∃ (e Z : ℂ) (s : ℝ), normSq e = 1 ∧ 0 < s ∧ p = (Z * e, s * e) := by
  have hn : (0 : ℝ) < ‖p.2‖ := norm_pos_iff.2 h
  have hn' : ((‖p.2‖ : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  have he : normSq (p.2 / ‖p.2‖) = 1 := by
    rw [normSq_div, normSq_ofReal, normSq_eq_norm_sq, ← pow_two, div_self (by positivity)]
  have h1 : conj (p.2 / (‖p.2‖ : ℂ)) * (p.2 / ‖p.2‖) = 1 := by rw [mul_comm, mul_conj, he]; simp
  refine ⟨p.2 / ‖p.2‖, p.1 * conj (p.2 / ‖p.2‖), ‖p.2‖, he, hn, Prod.ext ?_ ?_⟩
  · simp only; linear_combination (-p.1) * h1
  · simp only; rw [mul_div_cancel₀ _ hn']

/-- The coefficient of the perturbed form. -/
def m (p : E) : ℝ := cut (normSq p.2) • (K.κ (chart p) / normSq p.2)

theorem contDiff_m : ContDiff ℝ ∞ K.m := contDiff_cut_smul fun p h =>
  (K.smooth.contDiffAt.comp p (contDiffAt_chart h)).div
    (contDiff_normSq.comp contDiff_snd).contDiffAt (normSq_pos.2 h).ne'

/-- The contact form. -/
def α : E → E →L[ℝ] ℝ := form K.m

/-- The unnormalised Reeb field. -/
def V (p : E) : E := (I * p.1, I * p.2) + cut (normSq p.2) •
  (K.Y (chart p) * (chart p).1,
    -(((conj (chart p).2 * K.Y (chart p)).re / normSq p.2 : ℝ) : ℂ) * p.2)

theorem contDiff_V : ContDiff ℝ ∞ K.V := by
  refine ((contDiff_const.mul contDiff_fst).prodMk (contDiff_const.mul contDiff_snd)).add
    (contDiff_cut_smul fun p h => ?_)
  have h0 := contDiffAt_chart h
  have h1 : ContDiffAt ℝ ∞ (fun p => K.Y (chart p)) p := K.contDiff_Y.contDiffAt.comp p h0
  have h2 : ContDiffAt ℝ ∞ (fun p => (conj (chart p).2 * K.Y (chart p)).re) p :=
    reCLM.contDiff.contDiffAt.comp p
      ((conjCLE.contDiff.contDiffAt.comp p (contDiffAt_snd.comp p h0)).mul h1)
  exact (h1.mul (contDiffAt_fst.comp p h0)).prodMk
    ((ofRealCLM.contDiff.contDiffAt.comp p (h2.div
      (contDiff_normSq.comp contDiff_snd).contDiffAt (normSq_pos.2 h).ne')).neg.mul contDiffAt_snd)

section Sphere

variable {e Z : ℂ} {s : ℝ}

theorem normSq_mul_unit (he : normSq e = 1) : normSq (s * e) = s ^ 2 := by
  rw [normSq_mul, normSq_ofReal, he]; ring

theorem mem_sphere_iff (he : normSq e = 1) : (Z * e, (s : ℂ) * e) ∈ sphere ↔ normSq Z + s ^ 2 = 1 := by
  simp only [sphere, mem_setOf_eq, normSq_mul_unit he]
  rw [normSq_mul, he, mul_one]

/-- On the sphere, the cutoff is `1` where the perturbation is not zero. -/
theorem half_le (h : normSq Z + s ^ 2 = 1) (hZ : ‖Z‖ ≤ 1 / 2) : 1 / 2 < s ^ 2 := by
  rw [normSq_eq_norm_sq] at h
  nlinarith [norm_nonneg Z]

theorem V_apply (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) :
    K.V (Z * e, s * e) = ((K.Y (e, Z) + I * Z * (1 : ℝ)) * e,
      (((-(conj Z * K.Y (e, Z)).re / s : ℝ) : ℂ) + I * s * (1 : ℝ)) * e) := by
  have hs' : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  simp only [V, chart_apply he hs, normSq_mul_unit he]
  rcases le_or_gt ‖Z‖ (1 / 2) with hZ | hZ
  · rw [cut_one (half_le h hZ).le, one_smul]
    refine Prod.ext ?_ ?_
    · simp only [Prod.fst_add]; push_cast; ring
    · simp only [Prod.snd_add]; push_cast; grind
  · rw [K.Y_eq_zero hZ]
    refine Prod.ext ?_ ?_ <;> simp <;> ring

theorem m_eventually (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) :
    K.m =ᶠ[𝓝 (Z * e, (s : ℂ) * e)] fun p => K.κ (chart p) / normSq p.2 := by
  have h0 : ((Z * e, (s : ℂ) * e) : E).2 ≠ 0 := by
    intro h0
    have := normSq_mul_unit (s := s) he
    simp only at h0
    rw [h0, map_zero] at this
    exact hs.ne (by nlinarith)
  rcases le_or_gt ‖Z‖ (1 / 2) with hZ | hZ
  · have ho : IsOpen {x : E | 1 / 2 < normSq x.2} :=
      isOpen_lt continuous_const (continuous_normSq.comp continuous_snd)
    filter_upwards [ho.mem_nhds (show 1 / 2 < normSq ((s : ℂ) * e) by
      rw [normSq_mul_unit he]; exact half_le h hZ)] with x hx
    simp [m, cut_one (le_of_lt hx)]
  · have hc : ContinuousAt (fun p : E => ‖(chart p).2‖) (Z * e, (s : ℂ) * e) :=
      (contDiffAt_chart h0).continuousAt.snd.norm
    filter_upwards [hc.eventually (lt_mem_nhds (show 1 / 2 < ‖(chart (Z * e, (s : ℂ) * e)).2‖ by
      rw [chart_apply he hs]; exact hZ))] with x hx
    simp [m, K.supp (chart x).1 (chart x).2 hx]

theorem m_apply (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) :
    K.m (Z * e, s * e) = K.κ (e, Z) / s ^ 2 := by
  rw [(K.m_eventually he hs h).eq_of_nhds]
  simp only [chart_apply he hs, normSq_mul_unit he]

theorem α_apply (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) (a : ℂ) (τ σ : ℝ) :
    K.α (Z * e, s * e) ((a + I * Z * τ) * e, (σ + I * s * τ) * e) =
      (conj Z * a).im + (1 + K.κ (e, Z)) * τ := by
  rw [α, form_apply, K.m_apply he hs h]
  simp only [conj_mul_unit he]
  have hs0 := hs.ne'
  rw [normSq_apply] at h
  simp only [mul_im, mul_re, add_re, add_im, conj_re, conj_im, ofReal_re, ofReal_im, I_re, I_im]
  grind

/-- The value of the form on the unnormalised Reeb field. -/
def ρ (x : ℂ × ℂ) : ℝ := 1 + (K.κ x + (conj x.2 * K.Y x).im)

theorem ρ_mem (he : normSq e = 1) : 7 / 8 ≤ K.ρ (e, Z) ∧ K.ρ (e, Z) ≤ 9 / 8 := by
  have := abs_le.1 (K.small e Z he)
  exact ⟨by unfold ρ; change _ ≤ 1 + (K.κ (e, Z) + (conj Z * halfField K.κ (e, Z)).im); linarith,
    by unfold ρ; change 1 + (K.κ (e, Z) + (conj Z * halfField K.κ (e, Z)).im) ≤ _; linarith⟩

theorem α_V (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) :
    K.α (Z * e, s * e) (K.V (Z * e, s * e)) = K.ρ (e, Z) := by
  rw [K.V_apply he hs h, K.α_apply he hs h, ρ]; ring

theorem tangent_V (hs : 0 < s) :
    (conj Z * K.Y (e, Z)).re + s * (-(conj Z * K.Y (e, Z)).re / s) = 0 := by
  grind

end Sphere

theorem exists_chart_sphere {p : E} (hp : p ∈ sphere) (h : p.2 ≠ 0) :
    ∃ (e Z : ℂ) (s : ℝ), normSq e = 1 ∧ 0 < s ∧ normSq Z + s ^ 2 = 1 ∧ p = (Z * e, s * e) := by
  obtain ⟨e, Z, s, he, hs, rfl⟩ := exists_chart h
  exact ⟨e, Z, s, he, hs, (mem_sphere_iff he).1 hp, rfl⟩

theorem dForm_zero {p : E} (h : p.2 = 0) (u v : E) :
    dForm K.α p u v = 2 * (conj u.1 * v.1).im + 2 * (conj u.2 * v.2).im := by
  have h0 : K.m =ᶠ[𝓝 p] fun _ => 0 := by
    filter_upwards [cut_eventually_zero h] with x hx
    simp [m, hx]
  have : HasFDerivAt K.m (0 : E →L[ℝ] ℝ) p := (hasFDerivAt_const 0 p).congr_of_eventuallyEq h0
  rw [α, dForm_form this, h0.eq_of_nhds]
  simp

theorem α_zero {p : E} (h : p.2 = 0) (v : E) : K.α p v = (conj p.1 * v.1).im := by
  rw [α, form_apply, h]; simp

/-! ### The Reeb field -/

/-- A smooth function on `ℝ` that is `1/t` for `t ≥ 1/2`. -/
def recip (t : ℝ) : ℝ := cut t * t⁻¹

theorem contDiff_recip : ContDiff ℝ ∞ recip := by
  rw [contDiff_iff_contDiffAt]
  intro t
  by_cases h : t = 0
  · refine (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds (show t < 1 / 4 by rw [h]; norm_num)] with x hx
    simp [recip, cut_zero (le_of_lt hx)]
  · exact contDiff_cut.contDiffAt.mul (contDiffAt_id.inv h)

theorem recip_eq {t : ℝ} (h : 1 / 2 ≤ t) : recip t = t⁻¹ := by rw [recip, cut_one h, one_mul]

/-- A bump function at `1` for the square of the radius. -/
def bump : ContDiffBump (1 : ℝ) := ⟨1 / 8, 1 / 4, by norm_num, by norm_num⟩

/-- The Reeb field, extended to a smooth vector field with compact support on `ℂ²`. -/
def R (p : E) : E := (bump (normSq p.1 + normSq p.2) * recip (K.α p (K.V p))) • K.V p

theorem contDiff_R : ContDiff ℝ ∞ K.R := by
  have h1 : ContDiff ℝ ∞ fun p : E => bump (normSq p.1 + normSq p.2) :=
    bump.contDiff.comp ((contDiff_normSq.comp contDiff_fst).add (contDiff_normSq.comp contDiff_snd))
  exact (h1.mul (contDiff_recip.comp ((contDiff_form K.contDiff_m).clm_apply K.contDiff_V))).smul
    K.contDiff_V

theorem hasCompactSupport_R : HasCompactSupport K.R := by
  refine HasCompactSupport.intro (isCompact_closedBall (0 : E) 2) fun p hp => ?_
  have hp' : 2 < ‖p‖ := by simpa using hp
  have h : (5 / 4 : ℝ) ≤ normSq p.1 + normSq p.2 := by
    rw [Prod.norm_def, lt_max_iff] at hp'
    have h1 := normSq_nonneg p.1
    have h2 := normSq_nonneg p.2
    rw [normSq_eq_norm_sq] at h1 h2 ⊢
    rw [normSq_eq_norm_sq] 
    rcases hp' with h | h <;> nlinarith
  have : bump (normSq p.1 + normSq p.2) = 0 := bump.zero_of_le_dist (by
    rw [Real.dist_eq, le_abs]; left; change (1 / 4 : ℝ) ≤ _; linarith)
  simp [R, this]

theorem tangent_V_all (p : E) : Tangent p (K.V p) := by
  by_cases h : p.2 = 0
  · have := (cut_eventually_zero h).self_of_nhds
    simp only [Tangent, V, this, zero_smul, add_zero]
    simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im]
    ring
  · obtain ⟨e, Z, s, he, hs, rfl⟩ := exists_chart h
    have hs' : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
    set c := cut (s ^ 2) with hc
    have hV : K.V (Z * e, s * e) = ((c * K.Y (e, Z) + I * Z * (1 : ℝ)) * e,
        (((-c * (conj Z * K.Y (e, Z)).re / s : ℝ) : ℂ) + I * s * (1 : ℝ)) * e) := by
      simp only [V, chart_apply he hs, normSq_mul_unit he, ← hc]
      refine Prod.ext ?_ ?_
      · simp only [Prod.fst_add, Prod.smul_fst, real_smul]; push_cast; ring
      · simp only [Prod.snd_add, Prod.smul_snd, real_smul]; push_cast; grind
    rw [hV, tangent_coords he]
    have := hs.ne'
    simp only [mul_im, mul_re, conj_re, conj_im, ofReal_re, ofReal_im]
    grind

theorem tangent_R (p : E) : Tangent p (K.R p) := by
  have h := K.tangent_V_all p
  have e : ∀ (c : ℝ) (a b : ℂ), (a * (c • b)).re = c * (a * b).re := fun c a b => by
    simp only [real_smul, mul_re, mul_im, ofReal_re, ofReal_im]; ring
  unfold Tangent at h ⊢
  simp only [R, Prod.smul_fst, Prod.smul_snd, e, ← mul_add, h, mul_zero]

theorem half_le_α_V {p : E} (hp : p ∈ sphere) : 1 / 2 ≤ K.α p (K.V p) := by
  by_cases h : p.2 = 0
  · have h1 : normSq p.1 = 1 := by
      have := hp; simp only [sphere, mem_setOf_eq, h] at this; simpa using this
    have := (cut_eventually_zero h).self_of_nhds
    rw [K.α_zero h]
    simp only [V, this, zero_smul, add_zero]
    rw [normSq_apply] at h1
    simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im]
    linarith
  · obtain ⟨e, Z, s, he, hs, h1, rfl⟩ := exists_chart_sphere hp h
    rw [K.α_V he hs h1]; linarith [(K.ρ_mem (Z := Z) he).1]

theorem R_eq {p : E} (hp : p ∈ sphere) : K.R p = (K.α p (K.V p))⁻¹ • K.V p := by
  have h1 : bump (normSq p.1 + normSq p.2) = 1 := by
    rw [show normSq p.1 + normSq p.2 = 1 from hp]
    exact bump.one_of_mem_closedBall (Metric.mem_closedBall_self bump.rIn_pos.le)
  rw [R, h1, one_mul, recip_eq (K.half_le_α_V hp)]

theorem dForm_smul (α : E → E →L[ℝ] ℝ) (p : E) (c : ℝ) (u v : E) :
    dForm α p (c • u) v = c * dForm α p u v := by
  simp only [dForm, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul]; ring

/-! ### Orbits in the chart -/

theorem normSq_exp (θ : ℝ) : normSq (cexp (θ * I)) = 1 := by
  rw [normSq_eq_norm_sq, norm_exp_ofReal_mul_I]; norm_num

theorem pos_of_le {Z : ℂ} (h : ‖Z‖ ≤ 1 / 2) : 0 < 1 - normSq Z := by
  rw [normSq_eq_norm_sq]; nlinarith [norm_nonneg Z]

end Perturbation

end MathlibExt.ReebSphere
