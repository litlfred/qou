import QOU.Transcendental.DehnSurgery.FramedLink
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.LinearCombination

/-!
# The local model of a Dehn twist as a surgery

Let `A = Circle × [0, 1]` be the annulus. In `A × [0, 1]` take the solid torus `Circle × P`, where `P` is the round disc of
radius `1/4` around the centre of the square. On its exterior there is the homeomorphism

  `(z, s, t) ↦ (z · u(s, t), s, t)`,

where `u` is a map from the square without the open disc to the circle. It is `1` on the bottom and on the two sides, and
`exp(2πis)` at the point `(s, 1)` of the top. So the homeomorphism is the identity on the bottom and on the sides, and the
Dehn twist of the annulus on the top. On the circle around `P` the map `u` has degree one, and so the homeomorphism is a
surgery map (`twistModel`).

Archimedean step: T3 `twistModel`
-/

set_option autoImplicit false

namespace QOU.Core.DehnSurgery

open Set unitInterval

/-- The point `exp(2πis)`. -/
noncomputable def turn (s : I) : Circle := Circle.exp (2 * Real.pi * s)

theorem continuous_turn : Continuous turn := by unfold turn; fun_prop

theorem turn_zero : turn 0 = 1 := by simp [turn]

theorem turn_one : turn 1 = 1 := by
  ext
  rw [turn, Set.Icc.coe_one, mul_one, Circle.coe_exp]
  push_cast
  exact Complex.exp_two_pi_mul_I

theorem turn_re (s : I) : (turn s : ℂ).re = Real.cos (2 * Real.pi * s) := by
  rw [turn, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]

theorem turn_im (s : I) : (turn s : ℂ).im = Real.sin (2 * Real.pi * s) := by
  rw [turn, Circle.coe_exp, Complex.exp_ofReal_mul_I_im]

/-- The coordinate of the square in which the disc `P` is the unit disc. -/
noncomputable def nu (p : I × I) : ℂ := ⟨4 * (1 / 2 - p.2), 4 * (1 / 2 - p.1)⟩

theorem continuous_nu : Continuous nu := by
  have : nu = fun p => ((4 * (1 / 2 - p.2 : ℝ) : ℝ) : ℂ) + ((4 * (1 / 2 - p.1 : ℝ) : ℝ) : ℂ) * Complex.I := by
    funext p; apply Complex.ext <;> simp [nu]
  rw [this]; fun_prop

/-- The point of the square with the coordinate `w` in the disc. -/
noncomputable def pt (w : Disc) : I × I :=
  (⟨1 / 2 - (w : ℂ).im / 4, by
    have := (Complex.abs_im_le_norm w).trans (Disc.norm_le w); rw [abs_le] at this; constructor <;> linarith⟩,
   ⟨1 / 2 - (w : ℂ).re / 4, by
    have := (Complex.abs_re_le_norm w).trans (Disc.norm_le w); rw [abs_le] at this; constructor <;> linarith⟩)

theorem continuous_pt : Continuous pt := by unfold pt; fun_prop

theorem nu_pt (w : Disc) : nu (pt w) = w := by apply Complex.ext <;> simp [nu, pt] <;> ring

theorem nu_injective : Function.Injective nu := fun p q h => by
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp only [nu] at h1 h2
  exact Prod.ext (Subtype.ext (by linarith)) (Subtype.ext (by linarith))

theorem pt_nu (p : I × I) (h : ‖nu p‖ ≤ 1) : pt ⟨nu p, mem_closedBall_zero_iff.2 h⟩ = p := nu_injective (nu_pt _)

/-- A map to the plane that is not zero outside the open disc `P`. -/
noncomputable def uAux (p : I × I) : ℂ :=
  ((p.1 * (1 - p.1) * (p.2 * (1 - p.2)) : ℝ) : ℂ) * nu p +
    ((‖nu p‖ - 1 : ℝ) : ℂ) * (((1 - p.2 : ℝ) : ℂ) + ((p.2 : ℝ) : ℂ) * turn p.1)

theorem continuous_uAux : Continuous uAux := by
  have := continuous_nu
  have := continuous_turn
  unfold uAux; fun_prop

theorem two_le_norm_nu {p : I × I} (h : p.1 = 0 ∨ p.1 = 1 ∨ p.2 = 0 ∨ p.2 = 1) : 2 ≤ ‖nu p‖ := by
  rcases h with h | h | h | h
  · refine le_trans ?_ (Complex.abs_im_le_norm _); simp only [nu, h]; norm_num
  · refine le_trans ?_ (Complex.abs_im_le_norm _); simp only [nu, h]; norm_num
  · refine le_trans ?_ (Complex.abs_re_le_norm _); simp only [nu, h]; norm_num
  · refine le_trans ?_ (Complex.abs_re_le_norm _); simp only [nu, h]; norm_num

theorem uAux_re (p : I × I) : (uAux p).re = p.1 * (1 - p.1) * (p.2 * (1 - p.2)) * (4 * (1 / 2 - p.2)) +
    (‖nu p‖ - 1) * (1 - p.2 + p.2 * Real.cos (2 * Real.pi * p.1)) := by
  rw [uAux, Complex.add_re, Complex.re_ofReal_mul, Complex.re_ofReal_mul, Complex.add_re, Complex.re_ofReal_mul,
    Complex.ofReal_re, turn_re]; rfl

theorem uAux_im (p : I × I) : (uAux p).im = p.1 * (1 - p.1) * (p.2 * (1 - p.2)) * (4 * (1 / 2 - p.1)) +
    (‖nu p‖ - 1) * (p.2 * Real.sin (2 * Real.pi * p.1)) := by
  rw [uAux, Complex.add_im, Complex.im_ofReal_mul, Complex.im_ofReal_mul, Complex.add_im, Complex.im_ofReal_mul,
    Complex.ofReal_im, turn_im, zero_add]; rfl

theorem uAux_ne_zero {p : I × I} (h : 1 ≤ ‖nu p‖) : uAux p ≠ 0 := by
  obtain ⟨⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩⟩ := p
  intro h0
  have hre := uAux_re (⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩)
  have him := uAux_im (⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩)
  rw [h0] at hre him
  simp only [Complex.zero_re, Complex.zero_im] at hre him
  set β := ‖nu (⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩)‖ - 1 with hβ
  have hβ0 : 0 ≤ β := by linarith
  have hα : 0 ≤ s * (1 - s) * (t * (1 - t)) :=
    mul_nonneg (mul_nonneg hs0 (by linarith)) (mul_nonneg ht0 (by linarith))
  -- on the boundary of the square
  have hbd : (s = 0 ∨ s = 1 ∨ t = 0 ∨ t = 1) → 1 ≤ β := fun h => by
    have := two_le_norm_nu (p := (⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩)) (by simpa [Subtype.ext_iff] using h)
    linarith
  have hpi := Real.pi_pos
  by_cases hb : s = 0 ∨ s = 1 ∨ t = 0 ∨ t = 1
  · have hβ1 := hbd hb
    rcases hb with rfl | rfl | rfl | rfl
    · rw [mul_zero, Real.cos_zero] at hre; linarith
    · rw [mul_one, Real.cos_two_pi] at hre; linarith
    · linarith
    · have h1 : β * Real.cos (2 * Real.pi * s) = 0 := by linear_combination -hre
      have h2 : β * Real.sin (2 * Real.pi * s) = 0 := by linear_combination -him
      have h3 := Real.sin_sq_add_cos_sq (2 * Real.pi * s)
      have : β ≠ 0 := by linarith
      rw [(mul_eq_zero.1 h1).resolve_left this, (mul_eq_zero.1 h2).resolve_left this] at h3
      norm_num at h3
  · push Not at hb
    obtain ⟨b1, b2, b3, b4⟩ := hb
    have hs0' := lt_of_le_of_ne hs0 (Ne.symm b1)
    have hs1' := lt_of_le_of_ne hs1 b2
    have ht0' := lt_of_le_of_ne ht0 (Ne.symm b3)
    have ht1' := lt_of_le_of_ne ht1 b4
    have hα' : 0 < s * (1 - s) * (t * (1 - t)) := by
      have : 0 < 1 - s := by linarith
      have : 0 < 1 - t := by linarith
      positivity
    rcases lt_trichotomy s (1 / 2) with hlt | rfl | hgt
    · have h1 : 0 ≤ Real.sin (2 * Real.pi * s) :=
        Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith)
      have h2 : 0 < s * (1 - s) * (t * (1 - t)) * (4 * (1 / 2 - s)) := mul_pos hα' (by linarith)
      have h3 : 0 ≤ β * (t * Real.sin (2 * Real.pi * s)) := mul_nonneg hβ0 (mul_nonneg ht0 h1)
      linarith
    · have h1 : 2 * Real.pi * (1 / 2) = Real.pi := by ring
      rw [h1, Real.cos_pi] at hre
      have h2 : (1 - 2 * t) * (2 * (1 / 2 * (1 - 1 / 2) * (t * (1 - t))) + β) = 0 := by linear_combination -hre
      rcases mul_eq_zero.1 h2 with h3 | h3
      · have h4 : t = 1 / 2 := by linarith
        subst h4
        have : nu (⟨1 / 2, hs0, hs1⟩, ⟨1 / 2, ht0, ht1⟩) = 0 := by apply Complex.ext <;> simp [nu]
        rw [this, norm_zero] at h
        linarith
      · linarith
    · have h1 : Real.sin (2 * Real.pi * s) ≤ 0 := by
        have h4 : 0 ≤ Real.sin (2 * Real.pi - 2 * Real.pi * s) :=
          Real.sin_nonneg_of_nonneg_of_le_pi (by nlinarith) (by nlinarith)
        rw [Real.sin_two_pi_sub] at h4
        linarith
      have h2 : s * (1 - s) * (t * (1 - t)) * (4 * (1 / 2 - s)) < 0 := mul_neg_of_pos_of_neg hα' (by linarith)
      have h3 : β * (t * Real.sin (2 * Real.pi * s)) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hβ0 (mul_nonpos_of_nonneg_of_nonpos ht0 h1)
      linarith

/-- The normalisation to the circle. -/
noncomputable def normC (x : ℂ) : Circle := if h : x = 0 then 1 else ⟨x / ‖x‖, by
  show x / ‖x‖ ∈ Metric.sphere (0 : ℂ) 1
  rw [mem_sphere_zero_iff_norm, norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 h)]⟩

theorem coe_normC {x : ℂ} (h : x ≠ 0) : (normC x : ℂ) = x / ‖x‖ :=
  congrArg (fun c : Circle => (c : ℂ)) (dite_eq_right h)

theorem continuousOn_normC : ContinuousOn normC {x | x ≠ 0} := by
  refine Topology.IsInducing.subtypeVal.continuousOn_iff.2 (ContinuousOn.congr (f := fun x : ℂ => x / ‖x‖) ?_
    fun x hx => coe_normC hx)
  exact continuousOn_id.div (Complex.continuous_ofReal.comp continuous_norm).continuousOn fun x hx => by
    simpa using hx

/-- The angle of the twist. -/
noncomputable def u (p : I × I) : Circle := normC (uAux p)

theorem continuousOn_u : ContinuousOn u {p | 1 ≤ ‖nu p‖} :=
  continuousOn_normC.comp continuous_uAux.continuousOn fun _ hp => uAux_ne_zero hp

theorem normC_mul {r : ℝ} (hr : 0 < r) (z : Circle) : normC (r * z) = z := by
  have h1 : (r : ℂ) * z ≠ 0 := mul_ne_zero (by exact_mod_cast hr.ne') z.coe_ne_zero
  ext
  rw [coe_normC h1, norm_mul, Circle.norm_coe, mul_one, Complex.norm_real, Real.norm_of_nonneg hr.le,
    mul_div_cancel_left₀ _ (by exact_mod_cast hr.ne')]

theorem u_side {p : I × I} (h : p.1 = 0 ∨ p.1 = 1) : u p = 1 := by
  have h2 := two_le_norm_nu (p := p) (by tauto)
  have : uAux p = ((‖nu p‖ - 1 : ℝ) : ℂ) * ((1 : Circle) : ℂ) := by
    rcases h with h | h <;> simp [uAux, h, turn_zero, turn_one]
  rw [u, this, normC_mul (by linarith)]

theorem u_bot (s : I) : u (s, 0) = 1 := by
  have h2 := two_le_norm_nu (p := (s, 0)) (by tauto)
  have : uAux (s, 0) = ((‖nu (s, 0)‖ - 1 : ℝ) : ℂ) * ((1 : Circle) : ℂ) := by simp [uAux]
  rw [u, this, normC_mul (by linarith)]

theorem u_top (s : I) : u (s, 1) = turn s := by
  have h2 := two_le_norm_nu (p := (s, 1)) (by tauto)
  have : uAux (s, 1) = ((‖nu (s, 1)‖ - 1 : ℝ) : ℂ) * (turn s : ℂ) := by simp [uAux]
  rw [u, this, normC_mul (by linarith)]

theorem u_pt (z : Circle) : u (pt (rim z)) = z := by
  have h1 : nu (pt (rim z)) = z := nu_pt _
  have h3 : ¬ ((pt (rim z)).1 = 0 ∨ (pt (rim z)).1 = 1 ∨ (pt (rim z)).2 = 0 ∨ (pt (rim z)).2 = 1) := fun h => by
    have := two_le_norm_nu h
    rw [h1, Circle.norm_coe] at this
    norm_num at this
  push Not at h3
  have h4 : ∀ x : I, x ≠ 0 → x ≠ 1 → 0 < (x : ℝ) * (1 - x) := fun x hx hx' =>
    mul_pos (unitInterval.pos_iff_ne_zero.2 hx) (sub_pos.2 (show (x : ℝ) < 1 from unitInterval.lt_one_iff_ne_one.2 hx'))
  have h5 : uAux (pt (rim z)) = (((pt (rim z)).1 * (1 - (pt (rim z)).1) * ((pt (rim z)).2 * (1 - (pt (rim z)).2)) : ℝ) : ℂ) *
      (z : ℂ) := by
    rw [uAux, h1, Circle.norm_coe]; simp
  rw [u, h5, normC_mul (mul_pos (h4 _ h3.1 h3.2.1) (h4 _ h3.2.2.1 h3.2.2.2))]

/-- Rotation of the disc. -/
def rot (z : Circle) (w : Disc) : Disc := ⟨z * w, by
  rw [mem_closedBall_zero_iff, norm_mul, Circle.norm_coe, one_mul]; exact Disc.norm_le w⟩

/-- Rotation of the conjugate. -/
def rotConj (z : Circle) (w : Disc) : Disc := ⟨z * (starRingEnd ℂ) w, by
  rw [mem_closedBall_zero_iff, norm_mul, Circle.norm_coe, one_mul, Complex.norm_conj]; exact Disc.norm_le w⟩

theorem continuous_rot : Continuous fun x : Circle × Disc => rot x.1 x.2 := by unfold rot; fun_prop

theorem continuous_rotConj : Continuous fun x : Circle × Disc => rotConj x.1 x.2 := by
  unfold rotConj
  exact ((continuous_subtype_val.comp continuous_fst).mul
    (Complex.continuous_conj.comp (continuous_subtype_val.comp continuous_snd))).subtype_mk _

/-- The solid torus over the annulus, for a family of maps of the disc that preserve the norm. -/
noncomputable def modelLink (r : Circle → Disc → Disc) (hr : Continuous fun x : Circle × Disc => r x.1 x.2)
    (hn : ∀ z w, ‖(r z w : ℂ)‖ = ‖(w : ℂ)‖) (hs : ∀ z, Function.Bijective (r z)) :
    FramedLink Unit ((Circle × I) × I) where
  toFun x := ((x.2.1, (pt (r x.2.1 x.2.2)).1), (pt (r x.2.1 x.2.2)).2)
  cont := by
    have h1 : Continuous fun x : Unit × Circle × Disc => pt (r x.2.1 x.2.2) := continuous_pt.comp (hr.comp continuous_snd)
    exact (continuous_snd.fst.prodMk h1.fst).prodMk h1.snd
  inj := by
    rintro ⟨_, z, w⟩ ⟨_, z', w'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨⟨rfl, h1⟩, h2⟩ := h
    have h3 : (r z w : ℂ) = r z w' := by rw [← nu_pt, ← nu_pt, Prod.ext h1 h2]
    rw [(hs z).1 (Subtype.ext h3)]
  isOpen_tube := by
    have : (fun x : Unit × Circle × Disc => ((x.2.1, (pt (r x.2.1 x.2.2)).1), (pt (r x.2.1 x.2.2)).2)) ''
        {x | ‖(x.2.2 : ℂ)‖ < 1} = {q : (Circle × I) × I | ‖nu (q.1.2, q.2)‖ < 1} := by
      ext ⟨⟨z, s⟩, t⟩
      constructor
      · rintro ⟨⟨_, z', w⟩, hw, h⟩
        simp only [Prod.mk.injEq] at h
        obtain ⟨⟨rfl, rfl⟩, rfl⟩ := h
        show ‖nu (pt _)‖ < 1
        rw [nu_pt, hn]; exact hw
      · intro h
        have h : ‖nu (s, t)‖ < 1 := h
        obtain ⟨w, hw⟩ := (hs z).2 ⟨nu (s, t), mem_closedBall_zero_iff.2 h.le⟩
        refine ⟨((), z, w), ?_, ?_⟩
        · show ‖(w : ℂ)‖ < 1
          rw [← hn z, hw]; exact h
        · simp only [hw, pt_nu (s, t) h.le]
    rw [this]
    refine isOpen_lt (continuous_nu.comp ?_).norm continuous_const
    fun_prop

theorem modelLink_ext (r : Circle → Disc → Disc) (hr : Continuous fun x : Circle × Disc => r x.1 x.2)
    (hn : ∀ z w, ‖(r z w : ℂ)‖ = ‖(w : ℂ)‖) (hs : ∀ z, Function.Bijective (r z)) :
    (modelLink r hr hn hs).ext = {q | 1 ≤ ‖nu (q.1.2, q.2)‖} := by
  ext ⟨⟨z, s⟩, t⟩
  rw [mem_ofPred_eq, ← not_lt, FramedLink.ext, mem_compl_iff, not_iff_not]
  constructor
  · rintro ⟨⟨_, z', w⟩, hw, h⟩
    simp only [modelLink, Prod.mk.injEq] at h
    obtain ⟨⟨rfl, rfl⟩, rfl⟩ := h
    show ‖nu (pt _)‖ < 1
    rw [nu_pt, hn]; exact hw
  · intro h
    obtain ⟨w, hw⟩ := (hs z).2 ⟨nu (s, t), mem_closedBall_zero_iff.2 (le_of_lt h)⟩
    refine ⟨((), z, w), ?_, ?_⟩
    · show ‖(w : ℂ)‖ < 1
      rw [← hn z, hw]; exact h
    · simp only [modelLink, hw, pt_nu (s, t) (le_of_lt h)]

theorem norm_rot (z : Circle) (w : Disc) : ‖(rot z w : ℂ)‖ = ‖(w : ℂ)‖ := by
  rw [rot, norm_mul, Circle.norm_coe, one_mul]

theorem norm_rotConj (z : Circle) (w : Disc) : ‖(rotConj z w : ℂ)‖ = ‖(w : ℂ)‖ := by
  rw [rotConj, norm_mul, Circle.norm_coe, one_mul, Complex.norm_conj]

theorem conj_mul_self (z : Circle) : (starRingEnd ℂ) (z : ℂ) * z = 1 := by
  rw [mul_comm, Complex.mul_conj, Circle.normSq_coe]; simp

theorem rot_bijective (z : Circle) : Function.Bijective (rot z) := by
  refine Function.bijective_iff_has_inverse.2 ⟨rot z⁻¹, fun w => ?_, fun w => ?_⟩ <;>
  · apply Subtype.ext
    simp only [rot, Circle.coe_inv]
    have := z.coe_ne_zero
    rw [← mul_assoc]; simp [this]

theorem rotConj_bijective (z : Circle) : Function.Bijective (rotConj z) := by
  have : Function.Involutive (rotConj z) := fun w => by
    apply Subtype.ext
    simp only [rotConj, map_mul, Complex.conj_conj]
    rw [← mul_assoc, mul_comm (z : ℂ), conj_mul_self, one_mul]
  exact this.bijective

/-- The solid torus in `A × [0, 1]`, with the framing for the twist. -/
noncomputable def link₀ : FramedLink Unit ((Circle × I) × I) :=
  modelLink (fun z => rot z⁻¹) (continuous_rot.comp (continuous_fst.inv.prodMk continuous_snd))
    (fun z => norm_rot z⁻¹) fun z => rot_bijective z⁻¹

/-- The solid torus after the surgery. -/
noncomputable def link₁ : FramedLink Unit ((Circle × I) × I) :=
  modelLink rotConj continuous_rotConj norm_rotConj rotConj_bijective

/-- The homeomorphism of the exterior. -/
noncomputable def twistMap (q : (Circle × I) × I) : (Circle × I) × I := ((q.1.1 * u (q.1.2, q.2), q.1.2), q.2)

/-- **The local model**: the twist map is a surgery map. -/
theorem twistModel : SurgeryMap link₀ link₁ twistMap where
  contOn := by
    rw [link₀, modelLink_ext]
    have h1 : ContinuousOn (fun q : (Circle × I) × I => u (q.1.2, q.2)) {q | 1 ≤ ‖nu (q.1.2, q.2)‖} :=
      continuousOn_u.comp (f := fun q : (Circle × I) × I => (q.1.2, q.2)) (by fun_prop) fun _ hq => hq
    unfold twistMap
    exact ((continuous_fst.fst.continuousOn.mul h1).prodMk continuous_fst.snd.continuousOn).prodMk
      continuous_snd.continuousOn
  bij := by
    rw [link₀, link₁, modelLink_ext, modelLink_ext]
    refine ⟨fun q hq => hq, ?_, ?_⟩
    · rintro ⟨⟨z, s⟩, t⟩ - ⟨⟨z', s'⟩, t'⟩ - h
      simp only [twistMap, Prod.mk.injEq] at h
      obtain ⟨⟨h, rfl⟩, rfl⟩ := h
      rw [mul_right_cancel h]
    · rintro ⟨⟨z, s⟩, t⟩ h
      exact ⟨((z * (u (s, t))⁻¹, s), t), h, by simp [twistMap]⟩
  swap := by
    rintro ⟨⟩ z w
    have h1 : rot z⁻¹ (rim w) = rim (z⁻¹ * w) := Subtype.ext (by simp [rot])
    have h2 : rotConj w (rim z) = rim (z⁻¹ * w) := Subtype.ext (by 
    show (w : ℂ) * (starRingEnd ℂ) (z : ℂ) = ((z⁻¹ * w : Circle) : ℂ)
    rw [Circle.coe_mul, Circle.coe_inv_eq_conj, mul_comm])
    simp only [link₀, link₁, modelLink, twistMap, h1, h2, Prod.mk.eta, u_pt, mul_inv_cancel_left]

/-- The tubes do not meet the boundary of the square. -/
theorem modelLink_interior (r : Circle → Disc → Disc) (hr : Continuous fun x : Circle × Disc => r x.1 x.2)
    (hn : ∀ z w, ‖(r z w : ℂ)‖ = ‖(w : ℂ)‖) (hs : ∀ z, Function.Bijective (r z)) (x : Unit × Circle × Disc) :
    ((modelLink r hr hn hs).toFun x).1.2 ∈ Ioo (0 : I) 1 ∧ ((modelLink r hr hn hs).toFun x).2 ∈ Ioo (0 : I) 1 := by
  have h3 : ¬ ((pt (r x.2.1 x.2.2)).1 = 0 ∨ (pt (r x.2.1 x.2.2)).1 = 1 ∨ (pt (r x.2.1 x.2.2)).2 = 0 ∨
      (pt (r x.2.1 x.2.2)).2 = 1) := fun h => by
    have := two_le_norm_nu h
    rw [nu_pt] at this
    linarith [Disc.norm_le (r x.2.1 x.2.2)]
  push Not at h3
  exact ⟨⟨unitInterval.pos_iff_ne_zero.2 h3.1, unitInterval.lt_one_iff_ne_one.2 h3.2.1⟩,
    ⟨unitInterval.pos_iff_ne_zero.2 h3.2.2.1, unitInterval.lt_one_iff_ne_one.2 h3.2.2.2⟩⟩

end QOU.Core.DehnSurgery
