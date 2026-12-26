/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWindow

set_option autoImplicit false

/-!
# The connection through a turning point

The value of the solution at the turning point in terms of the two connection coefficients.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T K : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ} {S S' : ℝ → ℂ} {ω : ℂ}

/-- the first connection coefficient -/
def con₁ (S S' : ℝ → ℂ) (Z : ℝ) : ℂ := (conj (prof' Z) * S Z - conj (prof Z) * S' Z) / (2 * I)

/-- the second connection coefficient -/
def con₂ (S S' : ℝ → ℂ) (Z : ℝ) : ℂ := (prof' Z * S Z - prof Z * S' Z) / (2 * I)

/-- **Passage through a turning point.** -/
theorem Fam.turning_point (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ) (A : Airy S S' ω) (K0 : 0 ≤ K) {u : ι → ℕ → ℝ} {N : ι → ℕ} {σ : ℝ} (hσ : 0 < σ)
    (hN : Tendsto (fun i => N i * e i) l (𝓝 σ)) (hσρ : σ < ρ) (hu : ∀ᶠ i in l, Rec (e i) K (a i) (u i) (N i))
    (h0 : Tendsto (fun i => u i (N i) - ampl (a i) (N i * e i) * Real.cos (Ψ i (N i * e i) - Real.pi / 4)) l (𝓝 0))
    (h1 : Tendsto (fun i => u i (N i + 1) - ampl (a i) ((N i + 1 : ℕ) * e i) * Real.cos (Ψ i ((N i + 1 : ℕ) * e i) - Real.pi / 4)) l (𝓝 0))
    {α : ℂ} (hα : Tendsto (con₁ S S') atTop (𝓝 α)) (hβ : Tendsto (con₂ S S') atTop (𝓝 0)) :
    Tendsto (fun i => ((√(un e t a₁ i) * u i 0 : ℝ) : ℂ)) l
      (𝓝 ((I * exp (-(I * (Real.pi / 4 : ℝ))) * α * conj (S 0) - conj (I * exp (-(I * (Real.pi / 4 : ℝ))) * α) * S 0) / -ω)) := by
  have wr_change : ∀ {x y r : ℝ}, 0 < r → ∀ {P Q s q v₀ v₁ s₁ : ℂ}, r * v₀ = P → r * v₁ = P + r ^ 2 * Q → s₁ = s + r ^ 2 * q → P * conj Q - conj P * Q ≠ 0 →
      wr x y s s₁ / r = wr x y v₀ v₁ * ((conj Q * s - conj P * q) / (P * conj Q - conj P * Q)) -
        conj (wr x y v₀ v₁) * ((Q * s - P * q) / (P * conj Q - conj P * Q)) := fun {x y r} hr {P Q s q v₀ v₁ s₁} h0 h1 h2 hW => by
    have k := MathlibExt.discreteWronskian_change (conj_ofReal x) (conj_ofReal y) (conj_ofReal r) h0 h1 h2
    rw [← mul_div_assoc, ← mul_div_assoc, ← sub_div, div_eq_div_iff (ofReal_ne_zero.2 hr.ne') hW]
    simp only [star_def] at k
    linear_combination k
  have wr_value : ∀ {x y r : ℝ}, 0 < r → ∀ {s q s₁ : ℂ}, s₁ = s + r ^ 2 * q → s * conj q - conj s * q ≠ 0 →
      ((r * x : ℝ) : ℂ) = (wr x y s s₁ / r * conj s - conj (wr x y s s₁ / r) * s) / (s * conj q - conj s * q) := fun {x y r} hr {s q s₁} h2 hW => by
    have k := MathlibExt.discreteWronskian_value (conj_ofReal x) (conj_ofReal y) (conj_ofReal r) h2
    have r0 : (r : ℂ) ≠ 0 := ofReal_ne_zero.2 hr.ne'
    simp only [star_def] at k
    rw [eq_div_iff hW, map_div₀, conj_ofReal]
    push_cast
    field_simp
    linear_combination k
  set c' : ℂ := I * exp (-(I * (Real.pi / 4 : ℝ))) with hc'
  set d : ι → ℂ := fun i => wrs (u i) (fun n => S (un e t a₁ i * (n - t i / e i))) 0 / √(un e t a₁ i) with hd
  have hcN := H.end_lim hσ hN hσρ h0 h1
  -- the Wronskian at zero
  have key : Tendsto d l (𝓝 (c' * α)) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    -- continuity of the combination
    have cont : ContinuousAt (fun p : ℂ × ℂ × ℂ => p.1 * p.2.1 - conj p.1 * p.2.2) (c', α, 0) := by
      have : Continuous (fun p : ℂ × ℂ × ℂ => p.1 * p.2.1 - conj p.1 * p.2.2) :=
        (continuous_fst.mul (continuous_fst.comp continuous_snd)).sub ((continuous_conj.comp continuous_fst).mul (continuous_snd.comp continuous_snd))
      exact this.continuousAt
    obtain ⟨η, η0, hη⟩ := Metric.continuousAt_iff.1 cont (ε / 2) (by linarith)
    have cn : ‖c'‖ = 1 := by
      rw [hc', norm_mul, norm_I, one_mul, show -(I * ((Real.pi / 4 : ℝ) : ℂ)) = ((-(Real.pi / 4) : ℝ) : ℂ) * I by push_cast; ring, norm_exp_ofReal_mul_I]
    have fE : Tendsto (fun Z => farE C c K Z * 2) atTop (𝓝 0) := by
      have q := ((tendsto_rpow_neg_atTop (y := 3 / 2) (by norm_num)).const_mul (farC C c K * √(2 * C))).rexp.sub_const 1 |>.mul_const 2
      simpa [farE] using q
    obtain ⟨Z, z1, z2, z3, z4⟩ := ((hα.eventually (Metric.ball_mem_nhds _ (half_pos η0))).and ((hβ.eventually (Metric.ball_mem_nhds _ (half_pos η0))).and
      ((fE.eventually (gt_mem_nhds (half_pos η0))).and (eventually_gt_atTop 0)))).exists
    have far := H.far K0 hσ hN hσρ hu z4
    obtain ⟨r, r0, win⟩ := H.window A K0 hu z4 (far.mono fun i h => h.1)
    have xl := H.mx_lim z4
    have P := (H.ws_lim z4).comp (tendsto_id.prodMk xl)
    have Q := H.quot_lim z4 xl
    have s0 := (A.d0 Z).continuousAt.tendsto.comp xl
    have q0 := A.quot_lim xl H.un_lim H.un_pos
    have cj : ∀ {f : ι → ℂ} {z : ℂ}, Tendsto f l (𝓝 z) → Tendsto (fun i => conj (f i)) l (𝓝 (conj z)) := fun h => (continuous_conj.tendsto _).comp h
    have W := (P.mul (cj Q)).sub ((cj P).mul Q)
    rw [prof_wr z4] at W
    have I0 : (2 * I : ℂ) ≠ 0 := by simp
    have a1 := (((cj Q).mul s0).sub ((cj P).mul q0)).div W I0
    have b1 := ((Q.mul s0).sub (P.mul q0)).div W I0
    have r1 : Tendsto (fun i => r i * (‖c' * α‖ + ε / 2)) l (𝓝 0) := by simpa using r0.mul_const (‖c' * α‖ + ε / 2)
    filter_upwards [far, win, a1.eventually (Metric.ball_mem_nhds _ (half_pos η0)), b1.eventually (Metric.ball_mem_nhds _ (half_pos η0)),
      W.eventually (isOpen_ne.mem_nhds I0), hcN.eventually (Metric.ball_mem_nhds _ (half_pos (half_pos η0))), hcN.norm.eventually (gt_mem_nhds (by rw [← hc', cn]; norm_num : _ < (3 / 2 : ℝ))),
      H.mx_mem z4, r1.eventually (gt_mem_nhds (half_pos hε)), H.loc, r0.eventually (gt_mem_nhds one_pos)] with i ⟨_, f1⟩ f2 f3 f4 f5 f6 f7 ⟨e0, δ0, _⟩ f8 f9 f10
    have dn : (un e t a₁ i : ℂ) ≠ 0 := ofReal_ne_zero.2 δ0.ne'
    have rr : ((√(un e t a₁ i) : ℝ) : ℂ) ^ 2 = un e t a₁ i := by rw [← ofReal_pow, Real.sq_sqrt δ0.le]
    have xs : un e t a₁ i * ((meet e t a₁ Z i + 1 : ℕ) - t i / e i) = mx e t a₁ Z i + un e t a₁ i := by rw [mx]; push_cast; ring
    have pn_coord : ∀ n : ℕ, pn e t a₁ i (un e t a₁ i * (n - t i / e i)) = n * e i := fun n => by
      show t i + e i / un e t a₁ i * (un e t a₁ i * (n - t i / e i)) = _
      have := e0.ne'
      have := δ0.ne'
      field_simp; ring
    have ch := wr_change (x := u i (meet e t a₁ Z i)) (y := u i (meet e t a₁ Z i + 1)) (Real.sqrt_pos.2 δ0)
      (P := ws e t a a₁ Ψ i (mx e t a₁ Z i)) (Q := (ws e t a a₁ Ψ i (mx e t a₁ Z i + un e t a₁ i) - ws e t a a₁ Ψ i (mx e t a₁ Z i)) / un e t a₁ i)
      (s := S (mx e t a₁ Z i)) (q := (S (mx e t a₁ Z i + un e t a₁ i) - S (mx e t a₁ Z i)) / un e t a₁ i)
      (v₀ := wave (a i) (Ψ i) (meet e t a₁ Z i * e i)) (v₁ := wave (a i) (Ψ i) ((meet e t a₁ Z i + 1 : ℕ) * e i))
      (s₁ := S (un e t a₁ i * ((meet e t a₁ Z i + 1 : ℕ) - t i / e i)))
      (by rw [ws, mx, pn_coord]) (by rw [rr, mul_div_cancel₀ _ dn, add_sub_cancel, ws, ← xs, pn_coord])
      (by rw [rr, mul_div_cancel₀ _ dn, add_sub_cancel, xs]) f5
    set cm := wr (u i (meet e t a₁ Z i)) (u i (meet e t a₁ Z i + 1)) (wave (a i) (Ψ i) (meet e t a₁ Z i * e i)) (wave (a i) (Ψ i) ((meet e t a₁ Z i + 1 : ℕ) * e i)) with hcm
    set cN := wrs (u i) (fun n => wave (a i) (Ψ i) (n * e i)) (N i) with hcNd
    have f1' : ‖cm - cN‖ ≤ farE C c K Z * ‖cN‖ := f1
    have e1 : dist cm c' < η := by
      have t1 : ‖cm - c'‖ ≤ ‖cm - cN‖ + ‖cN - c'‖ := by rw [← sub_add_sub_cancel cm cN c']; exact norm_add_le _ _
      have t2 : ‖cN - c'‖ < η / 2 / 2 := by rw [← dist_eq_norm]; exact f6
      have t3 : farE C c K Z * ‖cN‖ ≤ η / 2 / 2 * (3 / 2) := by
        rcases le_or_gt 0 (farE C c K Z) with p | p
        · exact mul_le_mul (by linarith) f7.le (norm_nonneg _) (by linarith)
        · exact (mul_nonpos_of_nonpos_of_nonneg p.le (norm_nonneg _)).trans (by linarith)
      rw [dist_eq_norm]; linarith
    have e2 := dist_triangle ((conj ((ws e t a a₁ Ψ i (mx e t a₁ Z i + un e t a₁ i) - ws e t a a₁ Ψ i (mx e t a₁ Z i)) / un e t a₁ i) * S (mx e t a₁ Z i) -
      conj (ws e t a a₁ Ψ i (mx e t a₁ Z i)) * ((S (mx e t a₁ Z i + un e t a₁ i) - S (mx e t a₁ Z i)) / un e t a₁ i)) /
        (ws e t a a₁ Ψ i (mx e t a₁ Z i) * conj ((ws e t a a₁ Ψ i (mx e t a₁ Z i + un e t a₁ i) - ws e t a a₁ Ψ i (mx e t a₁ Z i)) / un e t a₁ i) -
          conj (ws e t a a₁ Ψ i (mx e t a₁ Z i)) * ((ws e t a a₁ Ψ i (mx e t a₁ Z i + un e t a₁ i) - ws e t a a₁ Ψ i (mx e t a₁ Z i)) / un e t a₁ i))) (con₁ S S' Z) α
    have e3 := dist_triangle ((((ws e t a a₁ Ψ i (mx e t a₁ Z i + un e t a₁ i) - ws e t a a₁ Ψ i (mx e t a₁ Z i)) / un e t a₁ i) * S (mx e t a₁ Z i) -
      ws e t a a₁ Ψ i (mx e t a₁ Z i) * ((S (mx e t a₁ Z i + un e t a₁ i) - S (mx e t a₁ Z i)) / un e t a₁ i)) /
        (ws e t a a₁ Ψ i (mx e t a₁ Z i) * conj ((ws e t a a₁ Ψ i (mx e t a₁ Z i + un e t a₁ i) - ws e t a a₁ Ψ i (mx e t a₁ Z i)) / un e t a₁ i) -
          conj (ws e t a a₁ Ψ i (mx e t a₁ Z i)) * ((ws e t a a₁ Ψ i (mx e t a₁ Z i + un e t a₁ i) - ws e t a a₁ Ψ i (mx e t a₁ Z i)) / un e t a₁ i))) (con₂ S S' Z) 0
    have f3' := Metric.mem_ball.1 f3
    have f4' := Metric.mem_ball.1 f4
    have z1' := Metric.mem_ball.1 z1
    have z2' := Metric.mem_ball.1 z2
    have near := hη (x := (cm, _, _)) (max_lt e1 (max_lt (e2.trans_lt (add_halves η ▸ add_lt_add f3' z1')) (e3.trans_lt (add_halves η ▸ add_lt_add f4' z2'))))
    simp only [mul_zero, sub_zero] at near
    rw [← ch] at near
    set dm := wr (u i (meet e t a₁ Z i)) (u i (meet e t a₁ Z i + 1)) (S (mx e t a₁ Z i)) (S (un e t a₁ i * ((meet e t a₁ Z i + 1 : ℕ) - t i / e i))) / √(un e t a₁ i) with hdm
    have g1 : ‖d i - dm‖ ≤ r i * ‖dm‖ := by
      have k : d i - dm = (wrs (u i) (fun n => S (un e t a₁ i * (n - t i / e i))) 0 - wrs (u i) (fun n => S (un e t a₁ i * (n - t i / e i))) (meet e t a₁ Z i)) / √(un e t a₁ i) := by
        rw [sub_div]; rfl
      have k2 : dm = wrs (u i) (fun n => S (un e t a₁ i * (n - t i / e i))) (meet e t a₁ Z i) / √(un e t a₁ i) := rfl
      rw [k, k2, norm_div, norm_div, ← mul_div_assoc]
      exact div_le_div_of_nonneg_right f2 (norm_nonneg _)
    have g2 : ‖dm‖ ≤ ‖c' * α‖ + ε / 2 := by
      rw [dist_eq_norm] at near
      have := norm_add_le (dm - c' * α) (c' * α)
      rw [sub_add_cancel] at this
      linarith
    have g3 : ‖d i - dm‖ < ε / 2 := by
      rcases le_or_gt 0 (r i) with p | p
      · exact (g1.trans (mul_le_mul_of_nonneg_left g2 p)).trans_lt f8
      · exact (g1.trans (mul_nonpos_of_nonpos_of_nonneg p.le (norm_nonneg _))).trans_lt (by linarith)
    have := dist_triangle (d i) dm (c' * α)
    rw [dist_eq_norm (d i) dm] at this
    linarith
  have x0 : Tendsto (fun i => un e t a₁ i * ((0 : ℕ) - t i / e i)) l (𝓝 0) := by
    refine squeeze_zero_norm' (a := fun i => un e t a₁ i * T) ?_ (by simpa using H.un_lim.mul_const T)
    filter_upwards [H.mx_mem one_pos] with i ⟨e0, δ0, _, _, τ⟩
    rw [Nat.cast_zero, zero_sub, norm_mul, norm_neg, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos δ0]
    exact mul_le_mul_of_nonneg_left τ δ0.le
  have s0 := (A.d0 0).continuousAt.tendsto.comp x0
  have q0 := A.quot_lim x0 H.un_lim H.un_pos
  have cj : ∀ {f : ι → ℂ} {z : ℂ}, Tendsto f l (𝓝 z) → Tendsto (fun i => conj (f i)) l (𝓝 (conj z)) := fun h => (continuous_conj.tendsto _).comp h
  have W := (s0.mul (cj q0)).sub ((cj s0).mul q0)
  have w0 : S 0 * conj (S' 0) - conj (S 0) * S' 0 = -ω := by rw [← A.w 0]; ring
  rw [w0] at W
  have hW : -ω ≠ 0 := neg_ne_zero.2 A.hω
  refine (((key.mul (cj s0)).sub ((cj key).mul s0)).div W hW).congr' ?_
  filter_upwards [H.un_pos, W.eventually (isOpen_ne.mem_nhds hW)] with i δ0 hw
  have d0 : (un e t a₁ i : ℂ) ≠ 0 := ofReal_ne_zero.2 δ0.ne'
  have rr : ((√(un e t a₁ i) : ℝ) : ℂ) ^ 2 = un e t a₁ i := by rw [← ofReal_pow, Real.sq_sqrt δ0.le]
  refine (wr_value (Real.sqrt_pos.2 δ0) (y := u i (0 + 1)) ?_ hw).symm
  rw [rr, mul_div_cancel₀ _ d0, Function.comp_apply, add_sub_cancel]
  exact congrArg S (by push_cast; ring)

end

end QOU.TaylorWoodward.TurningPoint
