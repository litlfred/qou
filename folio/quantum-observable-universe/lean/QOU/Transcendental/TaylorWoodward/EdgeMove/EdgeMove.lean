/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeMove.RecDom

set_option autoImplicit false

/-!
# Moving the first label: `edge_move`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

/-- the error at the first edge -/
def gerr (Φ : EdgeSpace → ℝ) (h : ℝ) (N : Lab) : ℝ := √(gg (pos h N)) * labValue h N - osc Φ h (pos h N)

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {M : ι → ℕ × ℕ × ℕ × ℕ × ℕ} {x v : ι → ℕ}
  {p₀ p₁ : ℝ} {q : ℝ × ℝ × ℝ × ℝ × ℝ}

/-- **Moving the first label.** -/
theorem edge_move (hΦ : ∀ y ∈ edgeDom, HasDerivAt (fun s => Φ (shift y s)) (edgeAngle y) 0) (h0 : ∀ᶠ i in l, 0 < h i)
    (hl : Tendsto h l (𝓝 0)) (adm : ∀ᶠ i in l, Adm (x i, M i)) (par : ∀ᶠ i in l, Even (x i + v i))
    (px : Tendsto (fun i => pos (h i) (x i, M i)) l (𝓝 (p₁, q))) (pv : Tendsto (fun i => pos (h i) (v i, M i)) l (𝓝 (p₀, q)))
    (seg : ∀ t ∈ uIcc p₀ p₁, (t, q) ∈ edgeDom) (g0 : Tendsto (fun i => gerr Φ (h i) (v i, M i)) l (𝓝 0))
    (g1 : Tendsto (fun i => gerr Φ (h i) (v i + 2, M i)) l (𝓝 0)) :
    Tendsto (fun i => gerr Φ (h i) (x i, M i)) l (𝓝 0) := by
  set K : Set EdgeSpace := (fun t : ℝ => ((t, q) : EdgeSpace)) '' uIcc p₀ p₁ with hKd
  have cK : IsCompact K := isCompact_uIcc.image (by fun_prop)
  have KU : K ⊆ edgeDom := by rintro _ ⟨t, ht, rfl⟩; exact seg t ht
  obtain ⟨W, hWo, hKW, C, hC, δ, hδ, tr⟩ := transport cK KU hΦ (|p₁ - p₀| + 3)
  obtain ⟨ρ, hρ, hthick⟩ := cK.exists_thickening_subset_open (hWo.inter isOpen_dom) (subset_inter hKW KU)
  have p0 : 0 < p₁ := (seg p₁ right_mem_uIcc).1
  rw [Metric.tendsto_nhds] at g0 g1 px pv hl ⊢
  intro ε hε
  have hε' : 0 < ε / (4 * C) := by positivity
  have hσ : 0 < min (min (ε / (4 * C)) δ) (min (min (ρ / 8) (p₁ / 8)) 1) := by positivity
  filter_upwards [h0, hl _ hσ, adm, par, px _ (show 0 < min (min (ρ / 4) (p₁ / 4)) 1 by positivity),
    pv _ (show 0 < min (ρ / 4) 1 by positivity), g0 _ hε', g1 _ hε'] with i i0 il ia ip ix iv e0 e1
  simp only [Real.dist_eq, sub_zero] at il e0 e1 ⊢
  rw [abs_of_pos i0] at il
  simp only [lt_min_iff] at il ix iv
  obtain ⟨⟨il1, il2⟩, ⟨il3, il4⟩, il5⟩ := il
  obtain ⟨⟨ix1, ix2⟩, ix3⟩ := ix
  obtain ⟨iv1, iv2⟩ := iv
  have dx : |len (h i) (x i) - p₁| ≤ dist (pos (h i) (x i, M i)) (p₁, q) := le_max_left _ _
  have dv : |len (h i) (v i) - p₀| ≤ dist (pos (h i) (v i, M i)) (p₀, q) := le_max_left _ _
  have dM : dist (pos (h i) (x i, M i)).2 q ≤ dist (pos (h i) (x i, M i)) (p₁, q) := le_max_right _ _
  -- membership
  have mem : ∀ r : ℝ, min (len (h i) (x i)) (len (h i) (v i)) - 2 * h i ≤ r →
      r ≤ max (len (h i) (x i)) (len (h i) (v i)) + 2 * h i → ((r, (pos (h i) (x i, M i)).2) : EdgeSpace) ∈ W ∩ edgeDom := by
    intro r r1 r2
    have a1 := abs_lt.1 (dx.trans_lt ix1)
    have a2 := abs_lt.1 (dv.trans_lt iv1)
    obtain ⟨t, ht, d⟩ := clamp (p := p₀) (q := p₁) (r := r) (s := ρ / 2)
      (by
        have : min p₀ p₁ ≤ min (len (h i) (x i)) (len (h i) (v i)) + ρ / 4 := by
          rw [← min_add_add_right, min_comm p₀]; exact min_le_min (by linarith) (by linarith)
        linarith)
      (by
        have : max (len (h i) (x i)) (len (h i) (v i)) ≤ max p₀ p₁ + ρ / 4 := by
          rw [← max_add_add_right, max_comm (p₀ + _)]; exact max_le_max (by linarith) (by linarith)
        linarith) (by linarith)
    refine hthick (Metric.mem_thickening_iff.2 ⟨(t, q), ⟨t, ht, rfl⟩, ?_⟩)
    exact max_lt (by dsimp only; rw [Real.dist_eq]; linarith) (dM.trans_lt (by linarith))
  -- one direction at a time
  have main : ∀ (N : ℕ) (σ : ℝ) (u : ℕ → ℕ), (σ = 1 ∨ σ = -1) → (∀ n ≤ N + 1, (u n : ℝ) = u 0 + σ * (2 * n)) →
      (∀ n ≤ N + 1, min (len (h i) (x i)) (len (h i) (v i)) - 2 * h i ≤ len (h i) (u n) ∧
        len (h i) (u n) ≤ max (len (h i) (x i)) (len (h i) (v i)) + 2 * h i) → (∀ n ≤ N + 1, Even (x i + u n)) → u N = x i →
      N * h i ≤ |p₁ - p₀| + 3 → |gerr Φ (h i) (u 0, M i)| ≤ max |gerr Φ (h i) (v i, M i)| |gerr Φ (h i) (v i + 2, M i)| →
      |gerr Φ (h i) (u 1, M i)| ≤ max |gerr Φ (h i) (v i, M i)| |gerr Φ (h i) (v i + 2, M i)| → |gerr Φ (h i) (x i, M i)| < ε := by
    intro N σ u hσ hu hb hev huN hN k0 k1
    have mm : ∀ n ≤ N + 1, pos (h i) (u n, M i) ∈ W ∩ edgeDom := fun n hn => mem _ (hb n hn).1 (hb n hn).2
    set y : ℕ → EdgeSpace := fun n => (len (h i) (u 0) + σ * (2 * h i) * n, (pos (h i) (x i, M i)).2) with hy
    have yp : ∀ n ≤ N + 1, y n = pos (h i) (u n, M i) := fun n hn => by
      refine Prod.ext ?_ rfl
      simp only [hy, pos, len]
      rw [hu n hn]; ring
    have := tr (h i) (max |gerr Φ (h i) (v i, M i)| |gerr Φ (h i) (v i + 2, M i)|) N σ y (fun n => labValue (h i) (u n, M i)) i0 il2
      (le_max_of_le_left (abs_nonneg _)) hN hσ
      (fun n => by simp only [hy, shift, Prod.mk.injEq, and_true]; push_cast; ring)
      (fun n hn => by rw [yp n hn]; exact (mm n hn).1)
      (fun n hn => by
        rw [yp _ (by omega)]
        have m0 := (mm n (by omega)).2
        have m2 := (mm (n + 2) (by omega)).2
        have a0 := adm_add ia (hev n (by omega))
        have a2 := adm_add ia (hev (n + 2) (by omega))
        have c1 := hu n (by omega)
        have c2 := hu (n + 1) (by omega)
        have c3 := hu (n + 2) (by omega)
        push_cast at c2 c3
        rcases hσ with rfl | rfl
        · have d1 : u (n + 1) = u n + 2 := by
            have : (u (n + 1) : ℝ) = (u n + 2 : ℕ) := by push_cast; linarith
            exact_mod_cast this
          have d2 : u (n + 2) = u n + 4 := by
            have : (u (n + 2) : ℝ) = (u n + 4 : ℕ) := by push_cast; linarith
            exact_mod_cast this
          rw [if_pos rfl, if_pos rfl]
          rw [d2] at m2
          rw [d1, d2]
          exact rec_dom i0 a0 m0 m2
        · have d1 : u (n + 1) = u (n + 2) + 2 := by
            have : (u (n + 1) : ℝ) = (u (n + 2) + 2 : ℕ) := by push_cast; linarith
            exact_mod_cast this
          have d2 : u n = u (n + 2) + 4 := by
            have : (u n : ℝ) = (u (n + 2) + 4 : ℕ) := by push_cast; linarith
            exact_mod_cast this
          rw [if_neg (by norm_num), if_neg (by norm_num)]
          rw [d2] at m0
          rw [d1, d2]
          exact rec_dom i0 a2 m2 m0)
      (by rw [yp 0 (by omega)]; exact k0) (by rw [yp 1 (by omega)]; exact k1) N le_rfl
    rw [yp N (by omega)] at this
    refine (show |gerr Φ (h i) (x i, M i)| ≤
      C * (max |gerr Φ (h i) (v i, M i)| |gerr Φ (h i) (v i + 2, M i)| + h i) by rw [← huN]; exact this).trans_lt ?_
    have : max |gerr Φ (h i) (v i, M i)| |gerr Φ (h i) (v i + 2, M i)| < ε / (4 * C) := max_lt e0 e1
    calc C * (_ + h i) < C * (ε / (4 * C) + ε / (4 * C)) := by gcongr
      _ = ε / 2 := by field_simp; ring
      _ < ε := by linarith
  have bx := abs_lt.1 (dx.trans_lt ix3)
  have bx' := abs_lt.1 (dx.trans_lt ix2)
  have bv := abs_lt.1 (dv.trans_lt iv2)
  obtain ⟨ap1, ap2⟩ := abs_le.1 (le_refl |p₁ - p₀|)
  obtain ⟨m, hm⟩ := ip
  have x2 : 2 ≤ x i := by
    by_contra q
    have : (x i : ℝ) ≤ 1 := by exact_mod_cast (by omega : x i ≤ 1)
    have : len (h i) (x i) ≤ 2 * h i := by unfold len; nlinarith
    linarith
  obtain ⟨N, σ, u, hσ, hu, hb, hev, huN, hN, k⟩ := path i0 x2 ⟨m, hm⟩
  refine main N σ u hσ hu hb hev huN (hN.trans ?_) ?_ ?_
  · have : |len (h i) (x i) - len (h i) (v i)| ≤ |p₁ - p₀| + 2 := by
      rw [abs_le]; constructor <;> linarith [neg_abs_le (p₁ - p₀), le_abs_self (p₁ - p₀)]
    linarith
  · rcases k with ⟨k0, _⟩ | ⟨k0, _⟩ <;> rw [k0]
    · exact le_max_left _ _
    · exact le_max_right _ _
  · rcases k with ⟨_, k1⟩ | ⟨_, k1⟩ <;> rw [k1]
    · exact le_max_right _ _
    · exact le_max_left _ _

end Lab

end

end QOU.TaylorWoodward
