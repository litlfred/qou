import QOU.Transcendental.LayeredGluing.SlopeAtMax

/-!
# The bound at a flat layer next to a fan

Let the layer `σ i` be flat, and let the letters before and after the layer `i` be `R R`. Going back from `i`, let the volume be critical in the direction of every
layer between two letters `R`, up to the next letter `L`. Then the angles of `i` satisfy
`sin y / sin z < 1 + (sin x / sin z) ^ 2 * (sin z' / sin y')`, where the prime marks the layer before `i`.

**Why.** Let the bound fail. Write `G = sin y / sin z` and let `W` be the numbers of the layers. The inequality
`sin (W i + W (σ i)) ≤ (G i - κ) sin (W i - W (σ i))` holds at the flat layer, for the number `κ` in the bound. The equation of a critical point carries
it from one layer to the layer before (this is a linear recursion for the square roots of Ptolemy's labels, whose trace has an imaginary part that
is not positive). It also shows that `W` grows. But at the letter `L` the inequality is false, because there `W` must satisfy the condition of a hinge.

The fan may also end at a fold (`P`), where the number is a quarter turn and the last two angles have the same sine. There the inequality is false too.

This replaces the picture of the source, a fan of triangles in the plane.

Archimedean step: T3 `fan_bound`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 7 (a geometrical lemma).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **The bound at a flat layer next to a fan.** -/
theorem fan_bound {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {P : Fin m → Prop} {W : Fin m → ℝ}
    (hP : ∀ i, P i → W i = Real.pi / 2)
    (hn : ∀ i j, 0 ≤ layerAngle σ w Real.pi W i j) (hd : ∀ i, ¬ P i → (∀ j, 0 < layerAngle σ w Real.pi W i j) ∨ W i = 0)
    (hc : ∀ i, ¬ P i → w (σ.symm i) = true → w i = true → W (σ.symm i) ≠ 0 → W i ≠ 0 → W (σ i) ≠ 0 → layerSlope σ w (logSines σ w W) i = 0)
    (hL : ∀ i, ∃ n, w (σ.symm^[n] i) = false) {i : Fin m} (hq : w i = true) (h0 : W (σ i) = 0) (h1 : W i ≠ 0) :
    Real.exp (logSines σ w W i 1 - logSines σ w W i 2) < 1 + Real.exp (2 * (logSines σ w W i 0 - logSines σ w W i 2) -
      (logSines σ w W (σ.symm i) 1 - logSines σ w W (σ.symm i) 2)) := by
  let G : Fin m → ℝ := fun i => Real.exp (logSines σ w W i 1 - logSines σ w W i 2)
  let T : Fin m → ℝ := fun i => Real.exp (logSines σ w W i 0 - logSines σ w W i 2)
  have hsum : ∀ i, layerAngle σ w Real.pi W i 0 + layerAngle σ w Real.pi W i 1 + layerAngle σ w Real.pi W i 2 = Real.pi := fun i => by
    rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
  have hx : ∀ i, layerAngle σ w Real.pi W i 0 = Real.pi - 2 * W i := fun i => rfl
  have hW0 : ∀ i, 0 ≤ W i := fun i => by linarith [hsum i, hx i, hn i 1, hn i 2]
  have hW1 : ∀ i, W i ≤ Real.pi / 2 := fun i => by linarith [hx i, hn i 0]
  -- the triangle with the angles of a layer
  have tri : ∀ i, ¬ P i → W i ≠ 0 → T i * Real.sin (layerAngle σ w Real.pi W i 1) = G i * Real.sin (2 * W i) ∧
      T i * Real.cos (layerAngle σ w Real.pi W i 1) = 1 + G i * Real.cos (2 * W i) := by
    intro i hPi hi
    have h := (hd i hPi).resolve_right hi
    have hs : ∀ j, 0 < Real.sin (layerAngle σ w Real.pi W i j) := fun j => by
      refine Real.sin_pos_of_pos_of_lt_pi (h j) ?_
      have a0 := h 0; have a1 := h 1; have a2 := h 2; have a3 := hsum i
      fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;> linarith
    have hG : G i = Real.sin (layerAngle σ w Real.pi W i 1) / Real.sin (layerAngle σ w Real.pi W i 2) := by
      simp only [G, logSines]; rw [Real.exp_sub, Real.exp_log (hs 1), Real.exp_log (hs 2)]
    have hT : T i = Real.sin (2 * W i) / Real.sin (layerAngle σ w Real.pi W i 2) := by
      simp only [T, logSines]; rw [Real.exp_sub, Real.exp_log (hs 0), Real.exp_log (hs 2), hx, Real.sin_pi_sub]
    have hz : Real.sin (layerAngle σ w Real.pi W i 2) = Real.sin (2 * W i) * Real.cos (layerAngle σ w Real.pi W i 1) -
        Real.cos (2 * W i) * Real.sin (layerAngle σ w Real.pi W i 1) := by
      rw [← Real.sin_sub]; congr 1; linarith [hsum i, hx i]
    have hz0 := (hs 2).ne'
    rw [hG, hT]
    constructor
    · ring
    · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, one_add_div hz0]
      congr 1
      rw [hz]; ring
  have hy : ∀ i, w i = true → layerAngle σ w Real.pi W i 1 = (bif w (σ.symm i) then W (σ.symm i) else W i - W (σ.symm i)) + W (σ i) := fun i hi => by
    rw [(layerAngle_eq _ _ _).2.1, hi]; rfl
  -- one step back in the fan
  have step : ∀ i κ, ¬ P i → w i = true → 0 < κ → W (σ i) < W i → Real.sin (W i + W (σ i)) ≤ (G i - κ) * Real.sin (W i - W (σ i)) →
      w (σ.symm i) = true ∧ W i < W (σ.symm i) := by
    intro i κ hPi hi hκ hlt h
    have hi0 : W i ≠ 0 := (lt_of_le_of_lt (hW0 _) hlt).ne'
    obtain ⟨t1, t2⟩ := tri i hPi hi0
    have hpi := Real.pi_pos
    have hs : 0 < Real.sin (W i - W (σ i)) :=
      Real.sin_pos_of_pos_of_lt_pi (sub_pos.2 hlt) (by linarith [hW1 i, hW0 (σ i)])
    have e : T i * Real.sin (W i + W (σ i) - layerAngle σ w Real.pi W i 1) =
        Real.sin (W i + W (σ i)) - G i * Real.sin (W i - W (σ i)) := by
      rw [Real.sin_sub (W i + W (σ i)), show W i - W (σ i) = 2 * W i - (W i + W (σ i)) by ring, Real.sin_sub (2 * W i)]
      linear_combination Real.sin (W i + W (σ i)) * t2 - Real.cos (W i + W (σ i)) * t1
    have hneg : Real.sin (W i + W (σ i) - layerAngle σ w Real.pi W i 1) < 0 := by
      refine neg_of_mul_neg_right (a := T i) ?_ (Real.exp_pos _).le
      rw [e]
      linarith [mul_pos hκ hs]
    rw [hy i hi] at hneg
    cases hp : w (σ.symm i)
    · rw [hp, cond_false, show W i + W (σ i) - (W i - W (σ.symm i) + W (σ i)) = W (σ.symm i) by ring] at hneg
      exact absurd hneg (not_lt.2 (Real.sin_nonneg_of_nonneg_of_le_pi (hW0 _) (by linarith [hW1 (σ.symm i)])))
    · rw [hp, cond_true, show W i + W (σ i) - (W (σ.symm i) + W (σ i)) = W i - W (σ.symm i) by ring] at hneg
      refine ⟨rfl, lt_of_not_ge fun hle => absurd hneg (not_lt.2 ?_)⟩
      exact Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith [hW1 i, hW0 (σ.symm i)])
  -- the inequality is false at a fold
  have nofold : ∀ i κ, 0 < κ → W (σ i) < W i → Real.sin (W i + W (σ i)) ≤ (G i - κ) * Real.sin (W i - W (σ i)) → ¬ P i := by
    intro i κ hκ hlt h hi
    have e2 : layerAngle σ w Real.pi W i 2 = Real.pi - layerAngle σ w Real.pi W i 1 := by linarith [hsum i, hx i, hP i hi]
    have eG : G i = 1 := by simp only [G, logSines, e2, Real.sin_pi_sub, sub_self, Real.exp_zero]
    rw [hP i hi] at hlt
    rw [eG, hP i hi, add_comm, Real.sin_add_pi_div_two, Real.sin_pi_div_two_sub] at h
    have := mul_pos hκ (Real.cos_pos_of_mem_Ioo ⟨by linarith [hW0 (σ i), Real.pi_pos], hlt⟩)
    linarith
  have key : ∀ n i κ, w i = true → w (σ.symm^[n + 1] i) = false → 0 < κ → W (σ i) < W i →
      (¬ P i → w (σ.symm i) = true → W (σ.symm i) ≠ 0 → κ * G (σ.symm i) = T i ^ 2) →
      Real.sin (W i + W (σ i)) ≤ (G i - κ) * Real.sin (W i - W (σ i)) → False := by
    intro n
    induction n with
    | zero =>
      intro i κ hi hL hκ hlt _ h
      exact Bool.false_ne_true (hL.symm.trans (step i κ (nofold i κ hκ hlt h) hi hκ hlt h).1)
    | succ n ih =>
      intro i κ hi hL hκ hlt hT h
      have hPi := nofold i κ hκ hlt h
      obtain ⟨hp, hlt'⟩ := step i κ hPi hi hκ hlt h
      have hi0 : W i ≠ 0 := (lt_of_le_of_lt (hW0 _) hlt).ne'
      have hi1 : W (σ.symm i) ≠ 0 := (lt_of_le_of_lt (hW0 _) hlt').ne'
      obtain ⟨t1, t2⟩ := tri i hPi hi0
      have hT' := hT hPi hp hi1
      refine ih (σ.symm i) (G i) hp hL (Real.exp_pos _) (by rwa [Equiv.apply_symm_apply]) (fun hP' hp' h' => ?_) ?_
      · have h3 := hc (σ.symm i) hP' hp' hp h' hi1 (by rwa [Equiv.apply_symm_apply])
        simp only [layerSlope, slopeTerm, hp', hp, cond_true, Equiv.apply_symm_apply] at h3
        simp only [G, T]
        rw [← Real.exp_add, ← Real.exp_nat_mul]
        congr 1
        push_cast
        linarith
      · rw [Equiv.apply_symm_apply]
        rw [hy i hi, hp, cond_true] at t1 t2
        generalize W (σ.symm i) = a at *
        generalize W (σ i) = v at *
        generalize W i = u at *
        generalize G (σ.symm i) = G' at *
        have hT0 : 0 < T i := Real.exp_pos _
        have hsq := Real.sin_sq_add_cos_sq (2 * u)
        have hay := Real.sin_sq_add_cos_sq (a + v)
        have eI : T i * Real.sin (a - u) = G i * Real.sin (u - v) - Real.sin (u + v) := by
          rw [show a - u = (a + v) - (u + v) by ring, Real.sin_sub (a + v), show u - v = 2 * u - (u + v) by ring, Real.sin_sub (2 * u)]
          linear_combination Real.cos (u + v) * t1 - Real.sin (u + v) * t2
        have eJ : T i * Real.cos (a - u) = G i * Real.cos (u - v) + Real.cos (u + v) := by
          rw [show a - u = (a + v) - (u + v) by ring, Real.cos_sub (a + v), show u - v = 2 * u - (u + v) by ring, Real.cos_sub (2 * u)]
          linear_combination Real.sin (u + v) * t1 + Real.cos (u + v) * t2
        have eK : T i ^ 2 = 1 + G i ^ 2 + 2 * G i * Real.cos (2 * u) := by
          linear_combination (T i * Real.sin (a + v) + G i * Real.sin (2 * u)) * t1 + (T i * Real.cos (a + v) + 1 + G i * Real.cos (2 * u)) * t2 -
            T i ^ 2 * hay + G i ^ 2 * hsq
        have eS : T i * Real.sin (a + u) = T i * Real.sin (a - u) * Real.cos (2 * u) + T i * Real.cos (a - u) * Real.sin (2 * u) := by
          rw [show a + u = (a - u) + 2 * u by ring, Real.sin_add]; ring
        have e1 : Real.sin (u + v) = Real.sin (2 * u) * Real.cos (u - v) - Real.cos (2 * u) * Real.sin (u - v) := by
          rw [← Real.sin_sub]; congr 1; ring
        have e2 : Real.cos (u + v) = Real.cos (2 * u) * Real.cos (u - v) + Real.sin (2 * u) * Real.sin (u - v) := by
          rw [← Real.cos_sub]; congr 1; ring
        -- the inequality of the next layer is a positive multiple of this one
        have e3 : κ * (Real.sin (a + u) - (G' - G i) * Real.sin (a - u)) = T i * (Real.sin (u + v) - (G i - κ) * Real.sin (u - v)) := by
          refine mul_left_cancel₀ hT0.ne' ?_
          rw [eI, eJ] at eS
          linear_combination κ * eS + (κ * G i - κ * G') * eI - (G i * Real.sin (u - v) - Real.sin (u + v)) * hT' -
            κ * Real.sin (u - v) * eK - κ * (Real.cos (2 * u) + G i) * e1 + κ * Real.sin (2 * u) * e2 + κ * Real.sin (u - v) * hsq
        have e4 : κ * (Real.sin (a + u) - (G' - G i) * Real.sin (a - u)) ≤ 0 := by
          rw [e3]; exact mul_nonpos_of_nonneg_of_nonpos hT0.le (by linarith)
        have := nonpos_of_mul_nonpos_right e4 hκ
        linarith
  by_contra hcon
  rw [not_lt] at hcon
  obtain ⟨n, hL⟩ := hL i
  have hi : 0 < W i := lt_of_le_of_ne (hW0 _) h1.symm
  cases n with
  | zero => exact Bool.false_ne_true (hL.symm.trans hq)
  | succ n =>
    refine key n i (Real.exp (2 * (logSines σ w W i 0 - logSines σ w W i 2) - (logSines σ w W (σ.symm i) 1 - logSines σ w W (σ.symm i) 2)))
      hq hL (Real.exp_pos _) (by rwa [h0]) (fun _ _ _ => ?_) ?_
    · simp only [G, T]
      rw [← Real.exp_add, ← Real.exp_nat_mul]
      congr 1
      push_cast
      ring
    · rw [h0, add_zero, sub_zero]
      have hs : 0 ≤ Real.sin (W i) := Real.sin_nonneg_of_nonneg_of_le_pi hi.le (by linarith [hW1 i, Real.pi_pos])
      exact le_mul_of_one_le_left hs (by simp only [G]; linarith)

end QOU.Core.LayeredGluing
