import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FaceDerivative
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# Turning in a moving plane

Let `P` be a unit vector, so that `Bf P · = 0` is a plane of `H³`, and `nu P z` the unit normal of
its boundary circle at the point `z`. When the plane and the points `a`, `b` of its circle move, the
segment from `b` to `a` turns at half the sum of the rates of the normals at `a` and at `b`.

Archimedean step: T3 turn_eq_of_plane
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

/-- The normal at `z` of the circle of `P`. -/
noncomputable def nu (P : ℝ × ℂ × ℝ) (z : ℂ) : ℂ := P.2.2 * z - P.2.1

theorem Bf_liftB_some (P : ℝ × ℂ × ℝ) (z : ℂ) : 2 * Bf P (liftB (some z)) =
    P.1 + P.2.2 * (z.re ^ 2 + z.im ^ 2) - 2 * (P.2.1.re * z.re + P.2.1.im * z.im) := by
  simp only [Bf, liftB, Complex.sq_norm, Complex.normSq_apply]; ring

/-- The scalar product of two normals at a common point of the circles. -/
theorem nu_mul_conj_re {P Q : ℝ × ℂ × ℝ} {z : ℂ} (hP : Bf P (liftB (some z)) = 0)
    (hQ : Bf Q (liftB (some z)) = 0) : (nu P z * conj (nu Q z)).re = -Bf P Q := by
  have h1 := Bf_liftB_some P z
  have h2 := Bf_liftB_some Q z
  rw [hP] at h1
  rw [hQ] at h2
  simp only [nu, Bf, Complex.mul_re, Complex.sub_re, Complex.sub_im, Complex.conj_re,
    Complex.conj_im, Complex.im_ofReal_mul, Complex.ofReal_re, Complex.ofReal_im]
  linear_combination (-Q.2.2 / 2) * h1 - P.2.2 / 2 * h2

theorem nu_mul_conj_self {P : ℝ × ℂ × ℝ} (h1 : Bf P P = -1) {z : ℂ}
    (hP : Bf P (liftB (some z)) = 0) : nu P z * conj (nu P z) = 1 := by
  apply Complex.ext
  · rw [nu_mul_conj_re hP hP, h1]; simp
  · simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im, Complex.one_im]; ring

/-- **The direction of a chord** is given by the normals at its ends. -/
theorem conj_sub_mul_nu {P : ℝ × ℂ × ℝ} (h1 : Bf P P = -1) {a b : ℂ}
    (ha : Bf P (liftB (some a)) = 0) (hb : Bf P (liftB (some b)) = 0) :
    conj (a - b) * (nu P a * nu P b) = -(a - b) := by
  have na := nu_mul_conj_self h1 ha
  have nb := nu_mul_conj_self h1 hb
  by_cases hA : P.2.2 = 0
  · have ha' := Bf_liftB_some P a
    have hb' := Bf_liftB_some P b
    rw [ha, hA] at ha'
    rw [hb, hA] at hb'
    have e : ∀ z, nu P z = -P.2.1 := fun z => by simp [nu, hA]
    rw [e] at na
    rw [e, e]
    have h3 : conj (a - b) * P.2.1 = -((a - b) * conj P.2.1) := by
      apply Complex.ext
      · simp only [Complex.mul_re, Complex.neg_re, Complex.conj_re, Complex.conj_im,
          Complex.sub_re, Complex.sub_im]
        linarith
      · simp only [Complex.mul_im, Complex.neg_im, Complex.conj_re, Complex.conj_im,
          Complex.sub_re, Complex.sub_im]
        ring
    rw [map_neg] at na
    linear_combination P.2.1 * h3 - (a - b) * na
  · have hA' : (P.2.2 : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hA
    have e1 : (P.2.2 : ℂ) * (a - b) = nu P a - nu P b := by simp only [nu]; ring
    have e2 : (P.2.2 : ℂ) * conj (a - b) = conj (nu P a) - conj (nu P b) := by
      rw [← map_sub, ← e1, map_mul, Complex.conj_ofReal]
    refine mul_left_cancel₀ hA' ?_
    linear_combination nu P a * nu P b * e2 + nu P b * na - nu P a * nb + e1

theorem nu_ne_zero {P : ℝ × ℂ × ℝ} (h1 : Bf P P = -1) {z : ℂ}
    (hP : Bf P (liftB (some z)) = 0) : nu P z ≠ 0 := fun h => by
  have := nu_mul_conj_self h1 hP
  rw [h, zero_mul] at this
  exact zero_ne_one this

theorem hasDerivAt_conj {f : ℝ → ℂ} {f' : ℂ} {t : ℝ} (h : HasDerivAt f f' t) :
    HasDerivAt (fun s => conj (f s)) (conj f') t :=
  Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t h

/-- **Turning in a moving plane.** -/
theorem turn_eq_of_plane {P : ℝ → ℝ × ℂ × ℝ} {a b : ℝ → ℂ} {t : ℝ} {a' b' n m : ℂ}
    (ha : HasDerivAt a a' t) (hb : HasDerivAt b b' t)
    (hna : HasDerivAt (fun s => nu (P s) (a s)) n t) (hnb : HasDerivAt (fun s => nu (P s) (b s)) m t)
    (h1 : ∀ᶠ s in 𝓝 t, Bf (P s) (P s) = -1) (hPa : ∀ᶠ s in 𝓝 t, Bf (P s) (liftB (some (a s))) = 0)
    (hPb : ∀ᶠ s in 𝓝 t, Bf (P s) (liftB (some (b s))) = 0) (hab : a t ≠ b t) :
    turn (a t) (b t) a' b' = (n / nu (P t) (a t)).im / 2 + (m / nu (P t) (b t)).im / 2 := by
  have hd := ha.sub hb
  have hc : HasDerivAt (fun s => conj (a s - b s)) (conj (a' - b')) t :=
    hasDerivAt_conj hd
  have hl := hc.mul (hna.mul hnb)
  have hr := hd.neg
  have he : (fun s => conj (a s - b s) * (nu (P s) (a s) * nu (P s) (b s))) =ᶠ[𝓝 t]
      fun s => -(a s - b s) := by
    filter_upwards [h1, hPa, hPb] with s h ha hb using conj_sub_mul_nu h ha hb
  have h := (hl.congr_of_eventuallyEq he.symm).unique hr
  have h0 := conj_sub_mul_nu h1.self_of_nhds hPa.self_of_nhds hPb.self_of_nhds
  have na := nu_ne_zero h1.self_of_nhds hPa.self_of_nhds
  have nb := nu_ne_zero h1.self_of_nhds hPb.self_of_nhds
  have hδ : a t - b t ≠ 0 := sub_ne_zero.2 hab
  have hδ' : conj (a t - b t) ≠ 0 := (map_ne_zero _).2 hδ
  have key : (a' - b') / (a t - b t) = conj ((a' - b') / (a t - b t)) + n / nu (P t) (a t) +
      m / nu (P t) (b t) := by
    rw [map_div₀, div_add_div _ _ hδ' na, div_add_div _ _ (mul_ne_zero hδ' na) nb,
      div_eq_div_iff hδ (mul_ne_zero (mul_ne_zero hδ' na) nb)]
    have h' : conj (a' - b') * (nu (P t) (a t) * nu (P t) (b t)) +
        conj (a t - b t) * (n * nu (P t) (b t) + nu (P t) (a t) * m) = -(a' - b') := h
    linear_combination (a' - b') * h0 - (a t - b t) * h'
  have := congrArg Complex.im key
  rw [Complex.add_im, Complex.add_im, Complex.conj_im] at this
  unfold turn
  linarith

/-- The angle of two moving planes at a common moving point changes with the angle of the normals. -/
theorem im_div_sub_im_div {f h : ℝ → ℂ} {f' h' : ℂ} {α : ℝ → ℝ} {α' ε t : ℝ} (hf : HasDerivAt f f' t)
    (hh : HasDerivAt h h' t) (hα : HasDerivAt α α' t) (hε : ε ^ 2 = 1)
    (h1 : h t * conj (h t) = 1) (e : ∀ᶠ s in 𝓝 t, f s * conj (h s) =
      -(Real.cos (α s) : ℂ) + Complex.I * (ε * Real.sin (α s) : ℝ)) :
    (h' / h t).im - (f' / f t).im = ε * α' := by
  have hl := hf.mul (hasDerivAt_conj hh)
  have hr := (((Real.hasDerivAt_cos _).comp t hα).ofReal_comp.neg).add
    ((((Real.hasDerivAt_sin _).comp t hα).const_mul ε).ofReal_comp.const_mul Complex.I)
  have h2 := (hl.congr_of_eventuallyEq (EventuallyEq.symm e)).unique hr
  have e0 := e.self_of_nhds
  have hsc := Real.sin_sq_add_cos_sq (α t)
  have hεC : (ε : ℂ) ^ 2 = 1 := by exact_mod_cast hε
  have hscC : (Real.sin (α t) : ℂ) ^ 2 + (Real.cos (α t) : ℂ) ^ 2 = 1 := by exact_mod_cast hsc
  have hh0 : h t ≠ 0 := fun h0 => by rw [h0, zero_mul] at h1; exact zero_ne_one h1
  have hh1 : conj (h t) ≠ 0 := (map_ne_zero _).2 hh0
  have hw : f t * conj (h t) ≠ 0 := by
    rw [e0]; intro h0
    have r := congrArg Complex.re h0
    have i := congrArg Complex.im h0
    simp only [Complex.add_re, Complex.add_im, Complex.neg_re, Complex.neg_im, Complex.I_mul_re,
      Complex.I_mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.zero_re,
      Complex.zero_im] at r i
    have r' : Real.cos (α t) = 0 := by linarith
    have i' : ε * Real.sin (α t) = 0 := by linarith
    have : (ε * Real.sin (α t)) ^ 2 = 1 := by
      rw [mul_pow, hε, one_mul]; rw [r'] at hsc; linarith
    rw [i'] at this
    norm_num at this
  have hf0 : f t ≠ 0 := left_ne_zero_of_mul hw
  have key : f' / f t + conj (h' / h t) = Complex.I * ((-(ε * α') : ℝ) : ℂ) := by
    rw [map_div₀, div_add_div _ _ hf0 hh1, div_eq_iff hw, e0]
    have h3 : f' * conj (h t) + f t * conj h' = _ := h2
    rw [h3]
    simp only [Complex.ofReal_mul, Complex.ofReal_neg]
    linear_combination (-(Real.sin (α t) : ℂ) * α') * hεC +
      ((ε : ℂ) ^ 2 * α' * Real.sin (α t)) * Complex.I_sq
  have := congrArg Complex.im key
  rw [Complex.add_im, Complex.conj_im, Complex.I_mul_im, Complex.ofReal_re] at this
  linarith

end QOU.HyperbolicVolume.IdealSchlafli
