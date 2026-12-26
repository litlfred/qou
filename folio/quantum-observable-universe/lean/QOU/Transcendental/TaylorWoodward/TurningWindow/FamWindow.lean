/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWindow.FamFar

set_option autoImplicit false

/-!
# Passage from the far range to the Airy window: `Fam.window`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T K : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ} {S S' : ℝ → ℂ} {ω : ℂ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

/-- the window -/
theorem Fam.window (A : Airy S S' ω) (K0 : 0 ≤ K) {u : ι → ℕ → ℝ} {N : ι → ℕ} (hu : ∀ᶠ i in l, Rec (e i) K (a i) (u i) (N i))
    {Z : ℝ} (hZ : 0 < Z) (hm : ∀ᶠ i in l, meet e t a₁ Z i ≤ N i) :
    ∃ r : ι → ℝ, Tendsto r l (𝓝 0) ∧ ∀ᶠ i in l,
      ‖wrs (u i) (fun n => S (un e t a₁ i * (n - t i / e i))) 0 - wrs (u i) (fun n => S (un e t a₁ i * (n - t i / e i))) (meet e t a₁ Z i)‖ ≤
        r i * ‖wrs (u i) (fun n => S (un e t a₁ i * (n - t i / e i))) (meet e t a₁ Z i)‖ := by
  have hc := H.hc
  have hC := H.hC
  have hT := H.hT
  set R := Z + T + 2 with hR
  obtain ⟨M, M1, bd⟩ := A.bounded R
  set B := winC (C / c ^ 2) c K M R ‖ω‖ with hB
  refine ⟨fun i => Real.exp (B * un e t a₁ i ^ 2 * meet e t a₁ Z i) - 1, ?_, ?_⟩
  · have s : Tendsto (fun i => un e t a₁ i * meet e t a₁ Z i * un e t a₁ i) l (𝓝 0) := by
      refine squeeze_zero' (g := fun i => R * un e t a₁ i) ?_ ?_ (by simpa using H.un_lim.const_mul R)
      · filter_upwards [H.un_pos] with i h; positivity
      · filter_upwards [H.mx_mem hZ, H.un_lim.eventually (gt_mem_nhds one_pos)] with i ⟨e0, δ0, x1, x2, τ⟩ h
        refine mul_le_mul_of_nonneg_right ?_ δ0.le
        have e1 : un e t a₁ i * meet e t a₁ Z i = mx e t a₁ Z i + un e t a₁ i * (t i / e i) := by rw [mx]; ring
        have b : un e t a₁ i * (t i / e i) ≤ un e t a₁ i * T := mul_le_mul_of_nonneg_left ((le_abs_self _).trans τ) δ0.le
        have b' : un e t a₁ i * T ≤ 1 * T := mul_le_mul_of_nonneg_right h.le hT
        rw [e1]; linarith
    have := (s.const_mul B).rexp.sub_const 1
    simp only [mul_zero, Real.exp_zero, sub_self] at this
    refine this.congr fun i => ?_
    ring_nf
  · have pm : Tendsto (fun i => pn e t a₁ i (mx e t a₁ Z i)) l (𝓝 0) := H.pn_lim tendsto_id (H.mx_lim hZ)
    have k1 : Tendsto (fun i => K * e i ^ 2) l (𝓝 0) := by simpa using (H.lim.pow 2).const_mul K
    have k2 : Tendsto (fun i => 8 * M ^ 2 * R * un e t a₁ i) l (𝓝 0) := by simpa using H.un_lim.const_mul (8 * M ^ 2 * R)
    have k3 : Tendsto (fun i => un e t a₁ i ^ 2 * R / 2 + C / c ^ 2 * (un e t a₁ i ^ 2 * R) ^ 2) l (𝓝 0) := by
      have := (H.un_lim.pow 2).mul_const R
      simpa using (this.div_const 2).add ((this.pow 2).const_mul (C / c ^ 2))
    filter_upwards [H.loc, H.t_le, hu, hm, H.mx_mem hZ, H.un_lim.eventually (gt_mem_nhds one_pos), pm.eventually (gt_mem_nhds H.hρ),
      k1.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2)), k2.eventually (gt_mem_nhds (norm_pos_iff.2 A.hω)), k3.eventually (gt_mem_nhds one_pos)]
      with i h1 h2 h3 h4 ⟨e0, δ0, x1, x2, τ⟩ h5 h6 h7 h8 h9
    have w := h1.slp_mem h2
    have w0 : 0 < slp (t i) (a₁ i) := by linarith
    have cube : un e t a₁ i ^ 3 = slp (t i) (a₁ i) * e i := h1.unit_cube h2
    have rat : e i / un e t a₁ i = un e t a₁ i ^ 2 / slp (t i) (a₁ i) := h1.ratio h2
    set δ := un e t a₁ i with hδ
    have pe : pn e t a₁ i (mx e t a₁ Z i) = meet e t a₁ Z i * e i := by
      show t i + e i / δ * (δ * (meet e t a₁ Z i - t i / e i)) = meet e t a₁ Z i * e i
      have := e0.ne'
      have := δ0.ne'
      field_simp; ring
    rw [pe] at h6
    have bX : ∀ n : ℕ, n ≤ meet e t a₁ Z i → |δ * (n - t i / e i)| ≤ Z + T + 1 := fun n hn => by
      have n1 : δ * (n - t i / e i) ≤ mx e t a₁ Z i := mul_le_mul_of_nonneg_left (sub_le_sub_right (Nat.cast_le.2 hn) _) δ0.le
      have n2 : δ * (t i / e i) ≤ δ * T := mul_le_mul_of_nonneg_left ((le_abs_self _).trans τ) δ0.le
      have n3 : δ * T ≤ 1 * T := mul_le_mul_of_nonneg_right h5.le hT
      have n4 : 0 ≤ δ * n := by positivity
      rw [abs_le]; constructor <;> linarith
    have hb : ∀ n : ℕ, n ≤ meet e t a₁ Z i → |a i (n * e i) - (1 - δ ^ 2 * (δ * (n - t i / e i)) / 2)| ≤ C / c ^ 2 * (δ ^ 2 * (δ * (n - t i / e i))) ^ 2 := fun n hn => by
      have q := h1.quad (n * e i) (by positivity) ((mul_le_mul_of_nonneg_right (Nat.cast_le.2 hn) e0.le).trans h6.le)
      have pX : (n : ℝ) * e i - t i = δ ^ 2 / slp (t i) (a₁ i) * (δ * (n - t i / e i)) := by
        rw [← rat]; field_simp
      set X := δ * (n - t i / e i) with hX
      have a1 : a₁ i (t i) = -(slp (t i) (a₁ i) / 2) := by rw [slp]; ring
      rw [pX, a1] at q
      have e1 : a i (n * e i) - 1 - -(slp (t i) (a₁ i) / 2) * (δ ^ 2 / slp (t i) (a₁ i) * X) = a i (n * e i) - (1 - δ ^ 2 * X / 2) := by field_simp; ring
      rw [e1] at q
      refine q.trans ?_
      have c2 : c ^ 2 ≤ slp (t i) (a₁ i) ^ 2 := pow_le_pow_left₀ hc.le (by linarith) 2
      calc C * (δ ^ 2 / slp (t i) (a₁ i) * X) ^ 2 = C * (δ ^ 2 * X) ^ 2 / slp (t i) (a₁ i) ^ 2 := by field_simp
        _ ≤ C * (δ ^ 2 * X) ^ 2 / c ^ 2 := div_le_div_of_nonneg_left (by positivity) (by positivity) c2
        _ = _ := by ring
    have ha : ∀ n : ℕ, n ≤ meet e t a₁ Z i → |a i (n * e i)| ≤ 2 := fun n hn => by
      have b1 := hb n hn
      have b2 := bX n hn
      set X := δ * (n - t i / e i) with hX
      have b3 : |δ ^ 2 * X| ≤ δ ^ 2 * R := by
        rw [abs_mul, abs_of_nonneg (sq_nonneg δ)]; exact mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg δ)
      have b4 : (δ ^ 2 * X) ^ 2 ≤ (δ ^ 2 * R) ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) b3 2
      have b5 := mul_le_mul_of_nonneg_left b4 (by positivity : 0 ≤ C / c ^ 2)
      have b6 := abs_le.1 b3
      have b7 := abs_le.1 b1
      rw [abs_le]; constructor <;> linarith
    have key := A.window (C := C / c ^ 2) (by linarith) (by linarith : 1 ≤ R) bd δ0 h5.le h8.le e0 hc
      (by rw [cube]; exact mul_le_mul_of_nonneg_right (by linarith) e0.le) K0 h7.le (by positivity) (fun n hn => h3 n (hn.trans_le h4))
      (fun n hn => by have := bX n hn; linarith) ha hb
    exact key

end

end QOU.TaylorWoodward.TurningPoint
