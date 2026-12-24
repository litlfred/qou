/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.ContinuationRelation
import QOU.Transcendental.MathlibExt.FaddeevContour.StateIntegralAnalytic

/-!
# The continued state integral: definition and its finite formula

Archimedean step: T3 `continued_eq`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension stateIntegral

open QCalculus.ContiguityDescent

variable {ι : Type*} [Fintype ι]

/-- **The state integral, continued to every `z`.** -/
noncomputable def continued (b z : ℂ) (A B : ι → ℂ) : ℂ :=
  descendAll (fun l x => numerator b A B l x / denominator b A B x) (next b (Fintype.card ι))
    (base b (∑ j, B j - ∑ i, A i) (Fintype.card ι)) (start b A B) (z, 0, 0)

/-- No denominator vanishes and no poles collide in the first `K` generations. -/
def Clear (K : ℕ) (b z : ℂ) (A B : ι → ℂ) : Prop := ∀ k ≤ K, ∀ N ≤ K,
  denominator b A B (z - k * b⁻¹, N, 0) ≠ 0 ∧ denominator b A B (z - k * b⁻¹, N, 1) ≠ 0 ∧ Apart b A B N

theorem denominator_phase (b : ℂ) (A B : ι → ℂ) (z : ℂ) (N j : ℕ) :
    denominator b A B (z, N, j) = denominator b A B (z, N, if j = 0 then 0 else 1) := by
  by_cases h : j = 0 <;> simp [denominator, h]

theorem next_eq (b z : ℂ) {r : ℕ} (l : Fin r) (k N j : ℕ) : next b r l (z - k * b⁻¹, N, j) =
    (z - (k + l + if j = 0 then 1 else 0 : ℕ) * b⁻¹, if j = 0 then N else N + 1,
      if j < r + 1 then j + 1 else 0) := by
  by_cases h : j = 0
  · subst h; simp only [next, if_true, Nat.succ_pos, Nat.zero_add]; congr 1; push_cast; ring
  · simp only [next, h, if_false]; congr 1; push_cast; ring

theorem Clear.upto {K : ℕ} {b z : ℂ} {A B : ι → ℂ} (h : Clear K b z A B) : ∀ {m k N : ℕ} (j : ℕ),
    k + Fintype.card ι * m ≤ K → N + m + 1 ≤ K →
      Upto (next b (Fintype.card ι)) (Regular b A B) m (z - k * b⁻¹, N, j) := by
  have hr : ∀ {k N : ℕ} (j : ℕ), k ≤ K → N + 1 ≤ K → Regular b A B (z - k * b⁻¹, N, j) := fun {k N} j hk hN => by
    refine ⟨?_, (h k hk N (by omega)).2.2, (h k hk (N + 1) hN).2.2⟩
    rw [denominator_phase]
    split_ifs
    exacts [(h k hk N (by omega)).1, (h k hk N (by omega)).2.1]
  intro m
  induction m with
  | zero => exact fun j hk hN => hr j (by omega) (by omega)
  | succ m ih =>
    intro k N j hk hN
    rw [Nat.mul_succ] at hk
    refine ⟨hr j (by omega) (by omega), fun l => ?_⟩
    have hl := l.2
    rw [next_eq]
    exact ih _ (by split_ifs <;> omega) (by split_ifs <;> omega)

/-- **The finite formula**: enough steps, at a point where none of them divides by zero. -/
theorem continued_eq {b z : ℂ} {A B : ι → ℂ} (hb : 0 < b.re) {M : ℕ} (h1 : z.re < M * b⁻¹.re)
    (h2 : Fintype.card ι * b⁻¹.re < (z - (∑ j, B j - ∑ i, A i)).re + M * b⁻¹.re)
    (hc : Clear ((Fintype.card ι + 1) * ((Fintype.card ι + 2) * M) + 1) b z A B) :
    continued b z A B = descend (fun l x => numerator b A B l x / denominator b A B x) (next b (Fintype.card ι))
      (start b A B) ((Fintype.card ι + 2) * M) (z, 0, 0) := by
  refine descendAll_eq (R := Regular b A B) (fun x hx l => next_mem_base hb hx l) (stateIntegral_rec hb)
    (reach_base hb M h1 (by simpa using h2)) ?_
  have hK : ∀ r m : ℕ, (r + 1) * m + 1 = r * m + m + 1 := fun r m => by ring
  rw [hK] at hc
  have := hc.upto (m := (Fintype.card ι + 2) * M) (k := 0) (N := 0) 0 (by omega) (by omega)
  simpa using this

/-- On the base it is the state integral. -/
theorem continued_of_mem {b z : ℂ} {A B : ι → ℂ} (h0 : z.re < 0)
    (h : Fintype.card ι * b⁻¹.re < (z - (∑ j, B j - ∑ i, A i)).re) : continued b z A B = stateIntegral b z A B := by
  have hx : ((z, 0, 0) : ℂ × ℕ × ℕ) ∈ base b (∑ j, B j - ∑ i, A i) (Fintype.card ι) :=
    ⟨h0, by simpa using h⟩
  rw [continued, descendAll_of_mem hx, start]
  congr 1; funext i; simp [raise]

/-- A property of functions of the parameters that passes to sums and products passes to the finite formula. -/
theorem descend_induction {E : Type*} (Q : (E → ℂ) → Prop) {b z : E → ℂ} {A B : ι → E → ℂ} {y₀ : E} {K : ℕ}
    (hsum : ∀ F : Fin (Fintype.card ι) → E → ℂ, (∀ l, Q (F l)) → Q fun y => ∑ l, F l y)
    (hmul : ∀ F G : E → ℂ, Q F → Q G → Q fun y => F y * G y)
    (hcoef : ∀ l, ∀ k ≤ K, ∀ N ≤ K, ∀ j, Q fun y => numerator (b y) (fun i => A i y) (fun i => B i y) l
      (z y - k * (b y)⁻¹, N, j) / denominator (b y) (fun i => A i y) (fun i => B i y) (z y - k * (b y)⁻¹, N, j))
    (hleaf : ∀ k N : ℕ, N ≤ K → (z y₀ - k * (b y₀)⁻¹).re < 0 → (∑ j, B j y₀ - ∑ i, raise (b y₀) (fun i => A i y₀) N i).re <
      (z y₀ - k * (b y₀)⁻¹).re → Q fun y => stateIntegral (b y) (z y - k * (b y)⁻¹) (raise (b y) (fun i => A i y) N)
        fun i => B i y) (hb : 0 < (b y₀).re) : ∀ {m k N : ℕ} (j : ℕ), k + Fintype.card ι * m ≤ K → N + m ≤ K →
    Reach (next (b y₀) (Fintype.card ι)) (base (b y₀) (∑ j, B j y₀ - ∑ i, A i y₀) (Fintype.card ι)) m
      (z y₀ - k * (b y₀)⁻¹, N, j) →
    Q fun y => descend (fun l x => numerator (b y) (fun i => A i y) (fun i => B i y) l x /
        denominator (b y) (fun i => A i y) (fun i => B i y) x) (next (b y) (Fintype.card ι))
      (start (b y) (fun i => A i y) fun i => B i y) m (z y - k * (b y)⁻¹, N, j) := by
  intro m
  induction m with
  | zero =>
    intro k N j _ hN hx
    refine hleaf k N (by omega) hx.1 ?_
    have hc := inv_re_pos hb
    have h2 := hx.2
    have er : ((Fintype.card ι * N * (b y₀)⁻¹ : ℂ)).re = Fintype.card ι * N * (b y₀)⁻¹.re := by
      rw [show (Fintype.card ι * N * (b y₀)⁻¹ : ℂ) = ((Fintype.card ι * N : ℝ) : ℂ) * (b y₀)⁻¹ by push_cast; ring, re_ofReal_mul]
    have h3 : 0 ≤ (if j = 0 then (Fintype.card ι : ℝ) else j - 1) * (b y₀)⁻¹.re := by
      refine mul_nonneg ?_ hc.le
      split_ifs with hj
      · positivity
      · have : (1 : ℝ) ≤ j := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hj
        linarith
    have h4 := h3.trans_lt h2
    rw [sum_raise]
    simp only [sub_re, add_re, er] at h4 ⊢
    linarith
  | succ m ih =>
    intro k N j hk hN hx
    rw [Nat.mul_succ] at hk
    simp only [descend]
    refine hsum _ fun l => hmul _ _ (hcoef l k (by omega) N (by omega) j) ?_
    have hl := l.2
    have := hx l
    rw [next_eq] at this
    simp only [next_eq]
    exact ih _ (by split_ifs <;> omega) (by split_ifs <;> omega) this

end Complex.Faddeev
