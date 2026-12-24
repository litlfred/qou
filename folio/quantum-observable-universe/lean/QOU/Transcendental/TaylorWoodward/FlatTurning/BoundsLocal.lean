/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatTurning.BoundsGramPos

set_option autoImplicit false

/-!
# The turning point near a flat tetrahedron: `Bounds.local`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r σ C c ρ : ℝ}

theorem Bounds.local (B : Bounds y₀ p σ C c ρ) (S : ∀ z ∈ Metric.ball y₀ (2 * ρ), gram z = 0 → Signs z p q r) (hp : p = 1 ∨ p = -1) (hσ : σ = 1 ∨ σ = -1)
    (one : p * edgeCos y₀ = 1) {h M : ℝ} (h0 : 0 < h) (M0 : 0 < M) (hy : dist y y₀ < ρ) (hM : dist y y₀ ≤ M * h) (small : C * M / c * (2 * h) < ρ) :
    ∃ t, Local C c ρ (C * M / c) (2 * h) t (c0 p σ y) (c1 p σ y) (c2 p σ y) (c3 p σ y) (psi p q r σ h y) := by
  have hc := B.hc
  have hC := B.hC
  have hρ := B.hρ
  have ap := (abs_eq zero_le_one).2 hp
  have aσ := (abs_eq zero_le_one).2 hσ
  have mem : ∀ x ∈ Icc (-ρ) ρ, shift y (σ * x) ∈ Metric.ball y₀ (2 * ρ) := fun x hx => shift_mem hσ hy (abs_le.2 hx)
  have mulσ : ∀ {g : EdgeSpace → ℝ} {s : ℝ}, DifferentiableAt ℝ g (shift y (σ * s)) → HasDerivAt (co p σ (fun z => σ * g z) y) (co p σ (fun z => σ * (σ * dx g z)) y s) s := fun {g s} hg => by
    refine (((co_deriv (p := p) hg).const_mul σ).congr_of_eventuallyEq (.of_forall fun u => ?_)).congr_deriv ?_ <;> simp only [co] <;> ring
  obtain ⟨t, t1, t2, t3, -⟩ := exists_turn (ρ := ρ) (a := c0 p σ y) (a₁ := c1 p σ y) (a₂ := c2 p σ y) (a₃ := c3 p σ y) (M := C * M) (e := 2 * h) hc hC (by linarith) (by positivity) small
    (fun x hx => co_deriv (B.smooth _ (mem x hx)).2.1) (fun x hx => mulσ (B.smooth _ (mem x hx)).2.2.1)
    (fun x hx => by
      refine ((mulσ (B.smooth _ (mem x hx)).2.2.2).const_mul σ |>.congr_of_eventuallyEq (.of_forall fun u => ?_)).congr_deriv ?_ <;> simp only [c2, c3, co] <;> ring)
    (fun x hx => by simp only [c1, co, abs_mul, ap, aσ, one_mul]; exact (B.b1 _ (mem x hx)).1)
    (fun x hx => by simp only [c2, co, abs_mul, ap, aσ, one_mul]; exact (B.b1 _ (mem x hx)).2.1)
    (fun x hx => by simp only [c3, co, abs_mul, ap, aσ, one_mul]; exact (B.b1 _ (mem x hx)).2.2)
    (fun x hx => B.pos _ (mem x hx)) (fun x hx => B.slope _ (mem x hx)) (by
      have b := B.lip (shift y (σ * 0)) (mem 0 ⟨by linarith, hρ.le⟩)
      simp only [c0, co]
      rw [mul_zero, shift_zero] at b ⊢
      rw [← one, ← mul_sub, abs_mul, ap, one_mul]
      refine b.trans ((mul_le_mul_of_nonneg_left hM (by linarith)).trans ?_)
      have : 0 ≤ C * M * h := by positivity
      linarith)
  have tρ := abs_le.1 (t1.trans small.le)
  refine ⟨t, t2, by linarith, t1, fun x x1 x2 => ?_, ?_, t3⟩
  · have mx : x ∈ Icc (-ρ) ρ := ⟨by linarith, x2.le⟩
    have z := mem x mx
    have low := t2.lower ⟨x1.le, x2.le⟩
    have g : 0 < gram (shift y (σ * x)) := (B.gram_pos z hp).1 (lt_of_lt_of_le (mul_pos hc (by linarith)) low)
    have F := (B.smooth _ z).1
    have T : shift y (σ * x) ∈ tetDom := ⟨⟨F.x0, F.f0, F.a0, F.b0, F.c0, F.d0⟩, ⟨F.t3, F.t2, F.t1, F.t0⟩, g⟩
    have d := HasDerivAt.comp (h₂ := fun s => phase (shift y s)) x (phase_shift_deriv T) ((hasDerivAt_id x).const_mul σ)
    have d' := (((d.div_const (2 * h)).sub_const (Real.pi * foldSum p q r y / (2 * h))).const_mul (p * σ)).add (((hasDerivAt_id x).const_mul (half p * Real.pi)).div_const (2 * h))
    refine d'.congr_deriv ?_
    have σ2 : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
    have ang : angl (c0 p σ y) x = p * edgeAngle (shift y (σ * x)) + half p * Real.pi := by
      simp only [angl, c0, co, edgeAngle]
      rcases hp with rfl | rfl
      · simp [half]
      · rw [neg_one_mul, Real.arccos_neg, half]; ring
    rw [ang]
    linear_combination (p * edgeAngle (shift y (σ * x)) / (2 * h)) * σ2
  · have mt : t ∈ Icc (-ρ) ρ := ⟨tρ.1, tρ.2⟩
    have z := mem t mt
    have g : gram (shift y (σ * t)) = 0 := (B.gram_pos z hp).2 t2.one
    have F := (B.smooth _ z).1
    have cz : Tendsto (fun s => shift y (σ * s)) (𝓝[>] t) (𝓝 (shift y (σ * t))) := by
      have : Continuous fun s : ℝ => shift y (σ * s) := by unfold shift; fun_prop
      exact (this.tendsto t).mono_left nhdsWithin_le_nhds
    have L := phase_lim cz F g (S _ z g)
    rw [foldSum, foldTwice_shift, show (foldTwice p q r y + σ * t * (1 - p)) / 2 = foldSum p q r y + σ * t * half p by unfold foldSum half; ring] at L
    have I : Tendsto (fun s : ℝ => s) (𝓝[>] t) (𝓝 t) := tendsto_id.mono_left nhdsWithin_le_nhds
    have k := (((L.div_const (2 * h)).sub_const (Real.pi * foldSum p q r y / (2 * h))).const_mul (p * σ)).add ((I.const_mul (half p * Real.pi)).div_const (2 * h))
    refine k.trans (le_of_eq (congrArg 𝓝 ?_))
    have σ2 : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
    have hh : half p * (p + 1) = 0 := by rcases hp with rfl | rfl <;> simp [half]
    linear_combination (Real.pi * p * t * half p / (2 * h)) * σ2 + (Real.pi * t / (2 * h)) * hh

end EdgeSpace

end

end QOU.TaylorWoodward
