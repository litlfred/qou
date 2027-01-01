import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerAnalytic
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerStep
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2CubeMul
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2AddMul

/-!
# The residues satisfy the difference equations of the integral

One step of `PowerStateIntegral.lean`.

The combination of four neighbouring parameters is the same function at the middle parameter, plus a function with a triple zero at `s = 0`.

Archimedean step: T3 coef2_resFun_step
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)

/-- **The difference equations of the residue series.** -/
theorem coef2_resFun_step {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {b β : ℂ} (hb : 0 < b.re)
    (hi : 0 < b.im) (hβ : β = b ∨ β = b⁻¹) (ζ : ℂ) :
    (∀ ξ, AnalyticAt ℂ (resFun A D b ξ) 0) ∧
    coef2 (resFun A D b (ζ - A * β)) - 3 * coef2 (resFun A D b (ζ + (1 - A) * β)) +
      3 * coef2 (resFun A D b (ζ + (2 - A) * β)) - coef2 (resFun A D b (ζ + (3 - A) * β)) =
      (-1) ^ A * e (-(ζ * β)) * coef2 (resFun A D b ζ) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  obtain ⟨hq, hq'⟩ := QOU.QCalculus.GaroufalidisWheelerFigureEight.norm_q_lt hb hi
  have ed : Differentiable ℂ e := by unfold e; fun_prop
  have e0 : e 0 = 1 := by simp [e]
  have pow : ∀ (k : ℕ) x, e x ^ k = e (k * x) := fun k x => by unfold e; rw [← exp_nat_mul]; congr 1; ring
  have inv : ∀ x, e (-x) * e x = 1 := fun x => by rw [← e_add, neg_add_cancel, e0]
  have nat : ∀ k : ℕ, e k = 1 := fun k => by
    unfold e; exact exp_eq_one_iff.2 ⟨k, by push_cast; ring⟩
  have natn : ∀ k : ℕ, e (-k) = 1 := fun k => by have := inv k; rwa [nat, mul_one] at this
  have h1 : AnalyticAt ℂ (regExtension b) 0 :=
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
      (regExtension_analyticAt hb (by simpa using hb) (by simpa using hbi))
      (analyticAt_const.prod analyticAt_id)
  have aN : ∀ ξ, AnalyticAt ℂ (powNumer A D b ξ) 0 := fun ξ =>
    ((h1.pow _).mul (Differentiable.analyticAt (by fun_prop) 0)).mul (Differentiable.analyticAt (by fun_prop) 0)
  have a1 : ∀ X, AnalyticAt ℂ (fun s => resSer D (e (b ^ 2)) X (e (-(s * b)))) 0 := fun X =>
    AnalyticAt.fun_comp (by simpa [e0] using resSer_analyticAt hD hq X)
      ((ed.comp (by fun_prop : Differentiable ℂ fun s : ℂ => -(s * b))).analyticAt 0)
  have a2 : ∀ X, AnalyticAt ℂ (fun s => resSer A (e (-1 / b ^ 2)) X (e (s * b⁻¹))) 0 := fun X =>
    AnalyticAt.fun_comp (by simpa [e0] using resSer_analyticAt hA hq' X)
      ((ed.comp (by fun_prop : Differentiable ℂ fun s : ℂ => s * b⁻¹)).analyticAt 0)
  have an : ∀ ξ, AnalyticAt ℂ (resFun A D b ξ) 0 := fun ξ => ((aN ξ).fun_mul (a1 _)).fun_mul (a2 _)
  refine ⟨an, ?_⟩
  -- the numerators at the four parameters
  have eN : ∀ (k : ℕ) (s : ℂ), powNumer A D b (ζ + (k - A) * β) s = e (s * β) ^ k * powNumer A D b (ζ - A * β) s :=
    fun k s => by
      have : exp (2 * Real.pi * I * (ζ + (k - A) * β) * s) = e (s * β) ^ k * exp (2 * Real.pi * I * (ζ - A * β) * s) := by
        unfold e; rw [← exp_nat_mul, ← exp_add]; congr 1; ring
      unfold powNumer; rw [this]; ring
  have eN1 := eN 1
  have eN2 := eN 2
  have eN3 := eN 3
  have eNA := eN A
  push_cast at eN1 eN2 eN3
  simp only [sub_self, zero_mul, add_zero] at eNA
  -- the function with a triple zero
  obtain ⟨g, ag, hg⟩ : ∃ g, AnalyticAt ℂ g 0 ∧ ∀ᶠ s in 𝓝 0,
      resFun A D b (ζ - A * β) s + -3 * resFun A D b (ζ + (1 - A) * β) s + 3 * resFun A D b (ζ + (2 - A) * β) s +
        -1 * resFun A D b (ζ + (3 - A) * β) s + -((-1) ^ A * e (-(ζ * β))) * resFun A D b ζ s =
        (1 - e (s * β)) ^ 3 * g s := by
    rcases hβ with rfl | rfl
    · obtain ⟨r, r0, st⟩ := resSer_step hD hq
      refine ⟨fun s => powNumer A D β (ζ - A * β) s * resSer A (e (-1 / β ^ 2)) (e (-(ζ * β⁻¹))) (e (s * β⁻¹)),
        (aN _).fun_mul (a2 _), ?_⟩
      have near : ∀ᶠ s in 𝓝 (0 : ℂ), e (-(s * β)) ∈ Metric.ball (1 : ℂ) r := by
        have : ContinuousAt (fun s : ℂ => e (-(s * β))) 0 := (ed.continuous.comp (by fun_prop)).continuousAt
        exact this.eventually (by simp only [zero_mul, neg_zero, e0]; exact Metric.ball_mem_nhds (1 : ℂ) r0)
      filter_upwards [near] with s hs
      have S := st (e (-((ζ + D * β) * β))) _ hs
      have x : ∀ k : ℕ, e (β ^ 2) ^ k * e (-((ζ + D * β) * β)) = e (-((ζ + (D - k) * β) * β)) := fun k => by
        rw [pow, ← e_add]; congr 1; ring
      have x' : ∀ k : ℕ, e (-((ζ + (k - A) * β) * β⁻¹)) = e (-(ζ * β⁻¹)) := fun k => by
        rw [show -((ζ + (k - A) * β) * β⁻¹) = -(ζ * β⁻¹) + (A : ℂ) + -(k : ℂ) by field_simp; ring, e_add, e_add, nat,
          natn, mul_one, mul_one]
      have X0 := x' 0
      have X1 := x' 1
      have X2 := x' 2
      have X3 := x' 3
      have Y1 := x 1
      have Y2 := x 2
      have Y3 := x 3
      have YD := x D
      have hAc : (A : ℂ) = 3 - D := by rw [← Nat.cast_ofNat, ← hAD]; push_cast; ring
      push_cast at X0 X1 X2 X3 Y1 Y2 Y3
      rw [pow_one] at Y1
      rw [sub_self, zero_mul, add_zero] at YD
      rw [show ζ + (0 - A) * β = ζ - A * β by ring] at X0
      rw [Y1, Y2, Y3, YD, mul_right_comm, mul_assoc ((-e (-(s * β))) ^ D), YD] at S
      simp only [resFun]
      rw [eN1, eN2, eN3, eNA, X0, X1, X2, X3]
      rw [show ζ - A * β = ζ + (D - 3) * β by rw [hAc]; ring, show ζ + (1 - A) * β = ζ + (D - 2) * β by rw [hAc]; ring,
        show ζ + (2 - A) * β = ζ + (D - 1) * β by rw [hAc]; ring, show ζ + (3 - A) * β = ζ + D * β by rw [hAc]; ring]
      have i := inv (s * β)
      generalize powNumer A D β (ζ + (D - 3) * β) s = N
      generalize resSer A (e (-1 / β ^ 2)) (e (-(ζ * β⁻¹))) (e (s * β⁻¹)) = T
      generalize resSer D (e (β ^ 2)) (e (-((ζ + D * β) * β))) (e (-(s * β))) = R0 at *
      generalize resSer D (e (β ^ 2)) (e (-((ζ + (D - 1) * β) * β))) (e (-(s * β))) = R1 at *
      generalize resSer D (e (β ^ 2)) (e (-((ζ + (D - 2) * β) * β))) (e (-(s * β))) = R2 at *
      generalize resSer D (e (β ^ 2)) (e (-((ζ + (D - 3) * β) * β))) (e (-(s * β))) = R3 at *
      generalize resSer D (e (β ^ 2)) (e (-(ζ * β))) (e (-(s * β))) = RD at *
      generalize e (-(ζ * β)) = XD at *
      generalize e (s * β) = y at *
      generalize e (-(s * β)) = z at *
      have hz : z = y⁻¹ := eq_inv_of_mul_eq_one_left i
      have y0 : y ≠ 0 := right_ne_zero_of_mul_eq_one i
      subst hz
      obtain ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ : (A = 1 ∧ D = 2) ∨ (A = 2 ∧ D = 1) := by omega
      all_goals
        field_simp at S ⊢
        linear_combination (-(N * T)) * S
    · obtain ⟨r, r0, st⟩ := resSer_step hA hq'
      refine ⟨fun s => powNumer A D b (ζ - A * b⁻¹) s * resSer D (e (b ^ 2)) (e (-(ζ * b))) (e (-(s * b))),
        (aN _).fun_mul (a1 _), ?_⟩
      have near : ∀ᶠ s in 𝓝 (0 : ℂ), e (s * b⁻¹) ∈ Metric.ball (1 : ℂ) r := by
        have : ContinuousAt (fun s : ℂ => e (s * b⁻¹)) 0 := (ed.continuous.comp (by fun_prop)).continuousAt
        exact this.eventually (by simp only [zero_mul, neg_zero, e0]; exact Metric.ball_mem_nhds (1 : ℂ) r0)
      filter_upwards [near] with s hs
      have S := st (e (-((ζ - A * b⁻¹) * b⁻¹))) _ hs
      have x : ∀ k : ℕ, e (-1 / b ^ 2) ^ k * e (-((ζ - A * b⁻¹) * b⁻¹)) = e (-((ζ + (k - A) * b⁻¹) * b⁻¹)) := fun k => by
        rw [pow, ← e_add]; congr 1; field_simp; ring
      have x' : ∀ k : ℕ, e (-((ζ + (k - A) * b⁻¹) * b)) = e (-(ζ * b)) := fun k => by
        rw [show -((ζ + (k - A) * b⁻¹) * b) = -(ζ * b) + (A : ℂ) + -(k : ℂ) by field_simp; ring, e_add, e_add, nat,
          natn, mul_one, mul_one]
      have X0 := x' 0
      have X1 := x' 1
      have X2 := x' 2
      have X3 := x' 3
      have Y1 := x 1
      have Y2 := x 2
      have Y3 := x 3
      have YA := x A
      push_cast at X0 X1 X2 X3 Y1 Y2 Y3
      rw [pow_one] at Y1
      rw [sub_self, zero_mul, add_zero] at YA
      rw [show ζ + (0 - A) * b⁻¹ = ζ - A * b⁻¹ by ring] at X0
      rw [Y1, Y2, Y3, YA, mul_right_comm, mul_assoc ((-e (s * b⁻¹)) ^ A), YA] at S
      simp only [resFun]
      rw [eN1, eN2, eN3, eNA, X0, X1, X2, X3]
      generalize powNumer A D b (ζ - A * b⁻¹) s = N
      generalize resSer D (e (b ^ 2)) (e (-(ζ * b))) (e (-(s * b))) = T
      rw [neg_pow] at S
      linear_combination N * T * S
  have z := coef2_cube_mul (f := fun s => 1 - e (s * β)) (g := g)
    ((analyticAt_const).sub ((ed.comp (by fun_prop : Differentiable ℂ fun s : ℂ => s * β)).analyticAt 0)) ag
    (by simp [e0])
  have c3 : ∀ (c : ℂ) ξ, AnalyticAt ℂ (fun s => c * resFun A D b ξ s) 0 := fun c ξ => analyticAt_const.fun_mul (an ξ)
  have f2 := (an (ζ - A * β)).fun_add (c3 (-3) (ζ + (1 - A) * β))
  have f3 := f2.fun_add (c3 3 (ζ + (2 - A) * β))
  have f4 := f3.fun_add (c3 (-1) (ζ + (3 - A) * β))
  have t := coef2_add_mul (-((-1) ^ A * e (-(ζ * β)))) f4 (an ζ)
  rw [coef2_add_mul (-1) f3 (an _), coef2_add_mul 3 f2 (an _), coef2_add_mul (-3) (an _) (an _)] at t
  have q : coef2 (fun s => (1 - e (s * β)) ^ 3 * g s) = coef2 (fun s =>
      resFun A D b (ζ - A * β) s + -3 * resFun A D b (ζ + (1 - A) * β) s + 3 * resFun A D b (ζ + (2 - A) * β) s +
        -1 * resFun A D b (ζ + (3 - A) * β) s + -((-1) ^ A * e (-(ζ * β))) * resFun A D b ζ s) := by
    unfold coef2; rw [(EventuallyEq.deriv hg).deriv_eq]
  rw [q, t] at z
  linear_combination z

end Complex.Faddeev
