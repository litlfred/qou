import QOU.Core.LayeredGluing.Bend
import QOU.Core.LayeredGluing.Squares
import QOU.Transcendental.HyperbolicVolume.Angled.SinAngle

/-!
# Labels of the edges from the equations of a critical point

Let all angles of the layers be positive, and let the volume be critical in the directions of the numbers `W i`. Then the quotients
`r = sin y / sin z * exp (-2 i W)` of the layers satisfy Ptolemy's relations. So `squares` gives labels of the edges that return after one period.
For this the number `1 + r + s` must not be `0` in any layer. If it is `0`, then the quotient of the next layer lies in the upper half plane, but all
quotients lie in the lower half plane.

Archimedean step: T3 `exists_labels`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 6.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.HyperbolicVolume.Angled

/-- **The equations of a critical point give labels** whose differences are the differences of the logarithms of the sines. -/
theorem exists_labels {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {W : Fin m → ℝ}
    (hpos : ∀ i j, 0 < layerAngle σ w Real.pi W i j) {g t : Fin m → ℝ}
    (hg : ∀ i, g i = Real.log (Real.sin (layerAngle σ w Real.pi W i 1)) - Real.log (Real.sin (layerAngle σ w Real.pi W i 2)))
    (ht : ∀ i, t i = Real.log (Real.sin (layerAngle σ w Real.pi W i 0)) - Real.log (Real.sin (layerAngle σ w Real.pi W i 2)))
    (hc : ∀ i, (bif w (σ.symm i) then g (σ.symm i) else g i - g (σ.symm i)) + (bif w i then g (σ i) else g i - g (σ i)) = 2 * t i) :
    ∃ ℓ : Labels σ w ℝ, ∀ x, logSin (layeredAngle σ w Real.pi W) (x.1, x.2 + 1) - logSin (layeredAngle σ w Real.pi W) (x.1, x.2 + 2) =
      ℓ.exponent 0 x := by
  -- the quotients, as exponentials
  let ζ : Fin m → ℂ := fun i => g i - 2 * W i * Complex.I
  let r : Fin m → ℂˣ := fun i => Units.mk0 (Complex.exp (ζ i)) (Complex.exp_ne_zero _)
  let s : Bool → Fin m → Fin m → ℂ := fun q i j => bif q then ζ j else ζ i - ζ j
  have hs : ∀ q i j, ((quot q (r i) (r j) : ℂˣ) : ℂ) = Complex.exp (s q i j) := fun q i j => by
    cases q
    · simp only [quot, s, cond_false, Complex.exp_sub, Units.val_div_eq_div_val]; rfl
    · rfl
  have hsum : ∀ i, layerAngle σ w Real.pi W i 0 + layerAngle σ w Real.pi W i 1 + layerAngle σ w Real.pi W i 2 = Real.pi := fun i => by
    rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
  have h0 : ∀ i, layerAngle σ w Real.pi W i 0 = Real.pi - 2 * W i := fun i => rfl
  have hsin : ∀ i j, 0 < Real.sin (layerAngle σ w Real.pi W i j) := fun i j => by
    refine Real.sin_pos_of_pos_of_lt_pi (hpos i j) ?_
    have h1 := hpos i 0; have h2 := hpos i 1; have h3 := hpos i 2; have h4 := hsum i
    fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;> linarith
  -- a triangle with the angles of the layer
  have h1r : ∀ i, 1 + (r i : ℂ) = Complex.exp (t i - layerAngle σ w Real.pi W i 1 * Complex.I) := fun i => by
    have e2 : layerAngle σ w Real.pi W i 2 = 2 * W i - layerAngle σ w Real.pi W i 1 := by linarith [hsum i, h0 i]
    have hy := hsin i 1; have hz := hsin i 2
    have ez : Real.sin (layerAngle σ w Real.pi W i 2) = Real.sin (2 * W i) * Real.cos (layerAngle σ w Real.pi W i 1) -
        Real.cos (2 * W i) * Real.sin (layerAngle σ w Real.pi W i 1) := by rw [e2, Real.sin_sub]
    have ex : Real.sin (layerAngle σ w Real.pi W i 0) = Real.sin (2 * W i) := by rw [h0, Real.sin_pi_sub]
    have eg : Real.exp (g i) = Real.sin (layerAngle σ w Real.pi W i 1) / Real.sin (layerAngle σ w Real.pi W i 2) := by
      rw [hg, Real.exp_sub, Real.exp_log hy, Real.exp_log hz]
    have et : Real.exp (t i) = Real.sin (2 * W i) / Real.sin (layerAngle σ w Real.pi W i 2) := by
      rw [ht, Real.exp_sub, Real.exp_log (hsin i 0), Real.exp_log hz, ex]
    generalize layerAngle σ w Real.pi W i 1 = y at *
    generalize layerAngle σ w Real.pi W i 2 = z at *
    have e3 : (r i : ℂ) = Complex.exp ⟨g i, -(2 * W i)⟩ := by
      show Complex.exp (ζ i) = _
      congr 1
      apply Complex.ext <;> simp [ζ]
    have e4 : (t i - y * Complex.I : ℂ) = ⟨t i, -y⟩ := by apply Complex.ext <;> simp
    rw [e3, e4]
    apply Complex.ext
    · simp only [Complex.add_re, Complex.one_re, Complex.exp_re, Real.cos_neg, eg, et]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, one_add_div hz.ne', ez]
      congr 1; ring
    · simp only [Complex.add_im, Complex.one_im, Complex.exp_im, Real.sin_neg, eg, et]
      ring
  have hrel : ∀ i, (quot (w (σ.symm i)) (r i) (r (σ.symm i)) * quot (w i) (r i) (r (σ i)) : ℂ) = (1 + r i) ^ 2 := fun i => by
    rw [hs, hs, h1r, ← Complex.exp_add, sq, ← Complex.exp_add]
    congr 1
    have h2 : (layerAngle σ w Real.pi W i 1 : ℝ) = (bif w (σ.symm i) then W (σ.symm i) else W i - W (σ.symm i)) +
        (bif w i then W (σ i) else W i - W (σ i)) := by
      simp only [layerAngle, bendAngle, upBend, lowBend]
      cases w (σ.symm i) <;> cases w i <;> simp <;> ring
    apply Complex.ext
    · have := hc i
      cases h : w (σ.symm i) <;> cases h' : w i <;> simp [s, ζ, h, h'] at this ⊢ <;> linarith
    · rw [h2]
      cases h : w (σ.symm i) <;> cases h' : w i <;> simp [s, ζ] <;> ring
  have him : ∀ i, (r i : ℂ).im < 0 := fun i => by
    have e3 : (r i : ℂ) = Complex.exp ⟨g i, -(2 * W i)⟩ := by
      show Complex.exp (ζ i) = _
      congr 1
      apply Complex.ext <;> simp [ζ]
    rw [e3, Complex.exp_im, Real.sin_neg, mul_neg, neg_lt_zero]
    have := hsin i 0
    rw [h0, Real.sin_pi_sub] at this
    exact mul_pos (Real.exp_pos _) this
  have hne : ∀ i, 1 + (r i : ℂ) + quot (w (σ.symm i)) (r i) (r (σ.symm i)) ≠ 0 := fun i h => by
    have e1 : 1 + (r i : ℂ) ≠ 0 := by rw [h1r]; exact Complex.exp_ne_zero _
    have e2 : ((quot (w i) (r i) (r (σ i)) : ℂˣ) : ℂ) = -(1 + r i) := by
      refine mul_left_cancel₀ e1 ?_
      linear_combination ((quot (w i) (r i) (r (σ i)) : ℂˣ) : ℂ) * h - hrel i
    have h2 := him i; have h3 := him (σ i)
    cases hw : w i
    · -- the letter `L`
      rw [hw, quot, cond_false, Units.val_div_eq_div_val, div_eq_iff (Units.ne_zero _)] at e2
      have e3 := congrArg Complex.re e2; have e4 := congrArg Complex.im e2
      simp only [Complex.mul_re, Complex.mul_im, Complex.neg_re, Complex.neg_im, Complex.add_re, Complex.add_im, Complex.one_re, Complex.one_im,
        zero_add] at e3 e4
      generalize (r i : ℂ).re = x at *; generalize (r i : ℂ).im = y at *
      generalize (r (σ i) : ℂ).re = u at *; generalize (r (σ i) : ℂ).im = v at *
      have e5 : y = -((1 + x) ^ 2 + y ^ 2) * v := by linear_combination (1 + x) * e4 - y * e3
      have : 0 ≤ ((1 + x) ^ 2 + y ^ 2) * -v := mul_nonneg (by positivity) (by linarith)
      linarith
    · -- the letter `R`
      rw [hw, quot, cond_true] at e2
      have := congrArg Complex.im e2
      simp only [Complex.neg_im, Complex.add_im, Complex.one_im, zero_add] at this
      linarith
  let S := squares r (fun i => Units.mk0 _ (hne i)) (fun i => rfl) hrel
  let f : ℂˣ → ℝ := fun z => Real.log ‖(z : ℂ)‖ / 2
  let ℓ : Labels σ w ℝ := ⟨fun i => f (S.a i), fun i => f (S.b i), fun i => f (S.d i), fun i => f (S.e i),
    fun i => by show f (S.a (σ i)) = _; rw [S.a_next]; cases w i <;> rfl, fun i => by show f (S.b (σ i)) = _; rw [S.b_next]; cases w i <;> rfl,
    fun i => by show f (S.d (σ i)) = _; rw [S.d_next]; cases w i <;> rfl⟩
  have hf : ∀ x y : ℂˣ, f (x * y) = f x + f y := fun x y => by
    simp only [f, Units.val_mul, norm_mul]
    rw [Real.log_mul (norm_ne_zero_iff.2 x.ne_zero) (norm_ne_zero_iff.2 y.ne_zero), add_div]
  have hb : ∀ i, ℓ.b i - ℓ.a i = g i / 2 := fun i => by
    have : ℓ.b i = f (r i) + ℓ.a i := hf _ _
    rw [this, add_sub_cancel_right]
    simp [f, r, ζ, Complex.norm_exp]
  have hde : ∀ i, ℓ.d i + ℓ.e i - 2 * ℓ.a i = t i := fun i => by
    have h1 : ℓ.d i = f (quot (w (σ.symm i)) (r i) (r (σ.symm i))) + ℓ.a i := hf _ _
    have h2 : ℓ.e i = f (quot (w i) (r i) (r (σ i))) + ℓ.a i := hf _ _
    have h3 : f (quot (w (σ.symm i)) (r i) (r (σ.symm i))) + f (quot (w i) (r i) (r (σ i))) = t i := by
      rw [← hf]
      simp only [f, Units.val_mul, hrel, h1r, norm_pow, Complex.norm_exp]
      simp
    linarith
  refine ⟨ℓ, ?_⟩
  rintro ⟨x, j⟩
  set i := (finProdFinEquiv.symm x).1 with hi
  have e : ∀ j, logSin (layeredAngle σ w Real.pi W) (x, j) = Real.log (Real.sin (layerAngle σ w Real.pi W i j)) := fun j => rfl
  have h1 := hb i; have h2 := hde i; have h3 := hg i; have h4 := ht i
  simp only [e, Labels.exponent, ← hi]
  fin_cases j
  · simp; linarith
  · simp; linarith
  · simp; linarith

end QOU.Core.LayeredGluing
