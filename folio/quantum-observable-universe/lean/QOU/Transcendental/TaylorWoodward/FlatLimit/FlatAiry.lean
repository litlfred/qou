/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatLimit.FlatEndValue

set_option autoImplicit false

/-!
# The limit at a flat tetrahedron: `Flat.airy`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint EdgeSpace

noncomputable section

variable {p q r σ : ℝ} {y y₀ : EdgeSpace}

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {X m n : ι → ℕ} {M : ι → ℕ × ℕ × ℕ × ℕ × ℕ}

theorem Flat.airy (H : Flat l p q r y₀ h X m M) (S : Signs y₀ p q r) (F : Faces4 y₀) (g : gram y₀ = 0) {D : ℝ} (hD : 0 < D)
    (hd : ∀ᶠ i in l, dist (Lab.pos (h i) (X i, M i)) y₀ ≤ D * h i) :
    Tendsto (fun i => √(h i ^ (1 / 3 : ℝ)) * ((-1) ^ m i * Lab.labValue (h i) (X i, M i))) l
      (𝓝 (√3 / 2 * (3 ^ (1 / 3 : ℝ) * Real.Gamma (4 / 3)) / √Real.pi / (√((4 * flatSlope y₀) ^ (1 / 3 : ℝ)) * √(gg y₀)))) := by
  rcases l.eq_or_neBot with rfl | _
  · exact tendsto_bot
  have hσ : -(q * r) = 1 ∨ -(q * r) = -1 := by
    rcases sign_mul S.hq S.hr with e | e <;> rw [e] <;> norm_num
  obtain ⟨K, δ, K0, hδ, hK⟩ := exists_recBounds F
  obtain ⟨R, hR, hball⟩ := Metric.eventually_nhds_iff_ball.1 (hK.and (S.nhds F))
  obtain ⟨C, c, ρ, hρR, B⟩ := exists_bounds F g S (min (R / 2) y₀.1) (lt_min (by linarith) F.x0)
  have ρ1 : ρ < R / 2 := lt_of_lt_of_le hρR (min_le_left _ _)
  have ρ2 : ρ < y₀.1 := lt_of_lt_of_le hρR (min_le_right _ _)
  have hρ := B.hρ
  have hc := B.hc
  have hC := B.hC
  have sub : ∀ z ∈ Metric.ball y₀ (2 * ρ), z ∈ Metric.ball y₀ R := fun z hz => Metric.ball_subset_ball (by linarith) hz
  have RB : RecBounds y₀ K δ ρ := ⟨K0, hδ, fun z hz => (hball z (sub z hz)).1.1, fun z hz => (hball z (sub z hz)).1.2⟩
  have hh0 : Tendsto h l (𝓝 0) := H.hh.mono_right nhdsWithin_le_nhds
  have hpos : ∀ᶠ i in l, 0 < h i := H.hh.eventually self_mem_nhdsWithin
  have he : Tendsto (fun i => 2 * h i) l (𝓝 0) := by simpa using hh0.const_mul 2
  have near : ∀ᶠ i in l, dist (Lab.pos (h i) (X i, M i)) y₀ < ρ := H.lim.eventually (Metric.ball_mem_nhds _ hρ)
  -- the turning points
  have T0 : ∀ᶠ i in l, ∃ t, Local C c ρ (C * D / c) (2 * h i) t (c0 p (-(q * r)) (Lab.pos (h i) (X i, M i))) (c1 p (-(q * r)) (Lab.pos (h i) (X i, M i)))
      (c2 p (-(q * r)) (Lab.pos (h i) (X i, M i))) (c3 p (-(q * r)) (Lab.pos (h i) (X i, M i))) (psi p q r (-(q * r)) (h i) (Lab.pos (h i) (X i, M i))) := by
    have s : ∀ᶠ i in l, C * D / c * (2 * h i) < ρ := by
      have : Tendsto (fun i => C * D / c * (2 * h i)) l (𝓝 0) := by simpa using he.const_mul (C * D / c)
      exact this.eventually (gt_mem_nhds hρ)
    filter_upwards [hpos, near, hd, s] with i a1 a2 a3 a4
    exact B.local (fun z hz => (hball z (sub z hz)).2) S.hp hσ (by rw [S.c01]; rcases S.hp with e | e <;> rw [e] <;> norm_num) a1 hD a2 a3 a4
  obtain ⟨t, ht⟩ := T0.choice
  have Fm : Fam l C c ρ (C * D / c) (fun i => 2 * h i) t _ _ _ _ _ := ⟨ht, he, hρ, hC, hc, by positivity⟩
  -- the last step
  set N : ι → ℕ := fun i => ⌊ρ / 2 / (2 * h i)⌋₊ with hN
  have N1 : Tendsto (fun i => N i * (2 * h i)) l (𝓝 (ρ / 2)) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' (g := fun i => ρ / 2 - 2 * h i) (h := fun _ => ρ / 2) (by simpa using he.const_sub (ρ / 2)) tendsto_const_nhds ?_ ?_
    · filter_upwards [hpos] with i hi
      have := Nat.lt_floor_add_one (ρ / 2 / (2 * h i))
      rw [div_lt_iff₀ (by linarith)] at this
      simp only [hN]; linarith
    · filter_upwards [hpos] with i hi
      have := Nat.floor_le (show 0 ≤ ρ / 2 / (2 * h i) by positivity)
      rwa [le_div_iff₀ (by linarith)] at this
  have N2 : Tendsto (fun i => ((N i + 1 : ℕ) : ℝ) * (2 * h i)) l (𝓝 (ρ / 2)) := by
    have := N1.add he
    rw [add_zero] at this
    exact this.congr fun i => by push_cast; ring
  have x1 : Tendsto (fun i => (Lab.pos (h i) (X i, M i)).1 - h i) l (𝓝 y₀.1) := by
    simpa using ((continuous_fst.tendsto y₀).comp H.lim).sub hh0
  have Nx : ∀ᶠ i in l, 2 * (N i + 1) ≤ X i := by
    filter_upwards [hpos, x1.eventually (lt_mem_nhds ρ2), N2.eventually (gt_mem_nhds (show ρ / 2 < ρ by linarith))] with i a1 a2 a3
    have : (Lab.pos (h i) (X i, M i)).1 - h i = X i * h i := by simp only [Lab.pos, len]; ring
    rw [this] at a2
    have : ((2 * (N i + 1) : ℕ) : ℝ) * h i < X i * h i := by push_cast at a3 ⊢; linarith
    exact_mod_cast (lt_of_mul_lt_mul_right this a1.le).le
  have hrec : ∀ᶠ i in l, TurningPoint.Rec (2 * h i) K (c0 p (-(q * r)) (Lab.pos (h i) (X i, M i))) (vals p (-(q * r)) (m i) (h i) (X i) (M i)) (N i) := by
    filter_upwards [hpos, near, Nx, hh0.eventually (gt_mem_nhds hδ), N2.eventually (gt_mem_nhds (show ρ / 2 < ρ by linarith))] with i a1 a2 a3 a4 a5
    exact vals_rec B RB S.hp hσ a1 a4 (H.adm i) a2 (m i) a5.le a3
  -- the end point has positive volume
  have es : shift y₀ (-(q * r) * (ρ / 2)) ∈ tetDom := by
    have z : shift y₀ (-(q * r) * (ρ / 2)) ∈ Metric.ball y₀ (2 * ρ) := shift_mem hσ (by simpa using hρ) (by rw [abs_of_pos] <;> linarith)
    have F' := (B.smooth _ z).1
    refine ⟨⟨F'.x0, F'.f0, F'.a0, F'.b0, F'.c0, F'.d0⟩, ⟨F'.t3, F'.t2, F'.t1, F'.t0⟩, (B.gram_pos z S.hp).1 ?_⟩
    have mem : ∀ x ∈ Icc (0 : ℝ) (ρ / 2), shift y₀ (-(q * r) * x) ∈ Metric.ball y₀ (2 * ρ) := fun x hx =>
      shift_mem hσ (by simpa using hρ) (by rw [abs_of_nonneg hx.1]; linarith [hx.2])
    have ρ0 : 0 < ρ / 2 := half_pos hρ
    have dv : ∀ x ∈ Icc (0 : ℝ) (ρ / 2), HasDerivAt (c0 p (-(q * r)) y₀) (c1 p (-(q * r)) y₀ x) x := fun x hx => co_deriv (B.smooth _ (mem x hx)).2.1
    obtain ⟨x, hx, ex⟩ := exists_hasDerivAt_eq_slope (c0 p (-(q * r)) y₀) (c1 p (-(q * r)) y₀) ρ0 (fun x hx => (dv x hx).continuousAt.continuousWithinAt)
      (fun x hx => dv x (Ioo_subset_Icc_self hx))
    have mono : c0 p (-(q * r)) y₀ (ρ / 2) - c0 p (-(q * r)) y₀ 0 < 0 := by
      have sl : c1 p (-(q * r)) y₀ x ≤ -c := B.slope _ (mem x (Ioo_subset_Icc_self hx))
      rw [ex, sub_zero, div_le_iff₀ ρ0] at sl
      nlinarith
    have e0 : c0 p (-(q * r)) y₀ 0 = 1 := by
      rw [c0, co, mul_zero, show shift y₀ 0 = y₀ by simp [shift], S.c01]; rcases S.hp with e | e <;> rw [e] <;> norm_num
    have pz := B.pos _ z
    have : p * edgeCos (shift y₀ (-(q * r) * (ρ / 2))) < 1 := by
      have e1 : c0 p (-(q * r)) y₀ (ρ / 2) = p * edgeCos (shift y₀ (-(q * r) * (ρ / 2))) := rfl
      rw [e0, e1] at mono
      linarith
    nlinarith
  have v0 := H.end_value S es N1 (Nx.mono fun i hi => by omega)
  have v1 := H.end_value (n := fun i => N i + 1) S es N2 Nx
  have key := Fm.airy K0 (half_pos hρ) N1 (half_lt_self hρ) hrec v0 v1
  -- the unit of length
  have tl := Fm.t_lim
  have s1 : Tendsto (fun i => slp (t i) (c1 p (-(q * r)) (Lab.pos (h i) (X i, M i)))) l (𝓝 (2 * flatSlope y₀)) := by
    have c : Tendsto (fun i => shift (Lab.pos (h i) (X i, M i)) (-(q * r) * t i)) l (𝓝 y₀) := by
      have c : Continuous fun z : EdgeSpace × ℝ => shift z.1 (-(q * r) * z.2) := by unfold shift; fun_prop
      have := (c.tendsto (y₀, 0)).comp (H.lim.prodMk_nhds tl)
      simpa [shift, Function.comp_def] using this
    have d := (B.smooth y₀ (Metric.mem_ball_self (by linarith))).2.2.1.continuousAt.tendsto.comp c
    have := (((d.const_mul (-(q * r))).const_mul p).const_mul 2).neg
    rw [slope_flat F g S, mul_neg, neg_neg] at this
    exact this
  have fs := flatSlope_pos F
  have un1 : Tendsto (fun i => √((slp (t i) (c1 p (-(q * r)) (Lab.pos (h i) (X i, M i))) * 2) ^ (1 / 3 : ℝ))) l (𝓝 (√((4 * flatSlope y₀) ^ (1 / 3 : ℝ)))) := by
    have := (s1.mul_const 2).rpow_const (p := (1 / 3 : ℝ)) (Or.inr (by norm_num))
    rw [show 2 * flatSlope y₀ * 2 = 4 * flatSlope y₀ by ring] at this
    exact (Real.continuous_sqrt.tendsto _).comp this
  have gl : Tendsto (fun i => √(gg (Lab.pos (h i) (X i, M i)))) l (𝓝 √(gg y₀)) :=
    (Real.continuous_sqrt.tendsto _).comp ((contDiffAt_ggF (n := 0) F.dom).continuousAt.tendsto.comp H.lim)
  have nz : √((4 * flatSlope y₀) ^ (1 / 3 : ℝ)) * √(gg y₀) ≠ 0 :=
    (mul_pos (Real.sqrt_pos.2 (Real.rpow_pos_of_pos (by linarith) _)) (Real.sqrt_pos.2 (gg_posF F.dom))).ne'
  refine (key.div (un1.mul gl) nz).congr' ?_
  filter_upwards [hpos, (un1.mul gl).eventually_ne nz, s1.eventually (lt_mem_nhds (show 0 < 2 * flatSlope y₀ by linarith))] with i a1 a2 a3
  have al : along (-(q * r)) (X i) 0 = X i := by unfold along; split <;> simp
  rw [Pi.div_apply, div_eq_iff a2, vals, al, un, unit, show ∀ s : ℝ, s * (2 * h i) = s * 2 * h i from fun s => by ring, Real.mul_rpow (by linarith) a1.le,
    Real.sqrt_mul (Real.rpow_nonneg (by linarith) _)]
  ring

end

end QOU.TaylorWoodward
