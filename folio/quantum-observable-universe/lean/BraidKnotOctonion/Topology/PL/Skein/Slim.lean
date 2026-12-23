/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.FromOrder

set_option autoImplicit false

/-!
# Half-planes close to half-plane `0`

The data with one more half-plane on each side of half-plane `0`, at the parameter `τ` (`slim`): their
formulas, their vertices, and that they are data of a closed braid whose crossing on half-plane `0` is the
same (`AngData.slimmed`, `Thin.slimmed`, `Meets.slimmed`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead

variable {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)} {τ : ℝ}

/-- **The data with half-planes added next to half-plane `0`.** -/
noncomputable def slim (M : ℕ) (τ : ℝ) (σ : Equiv.Perm (Fin (n + 1))) (D : Fin (n + 1) → ℕ → ℝ × ℝ)
    (p : Fin (n + 1)) (k : ℕ) : ℝ × ℝ :=
  if k = 0 then D p 0
  else if k = 1 then (1 - τ) • D p 0 + τ • D p 1
  else if k ≤ M then D p (k - 1)
  else (1 - τ) • D (σ p) 0 + τ • D p (M - 1)

/-- The directions of the half-planes. -/
noncomputable def slimDir (M : ℕ) (τ : ℝ) (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ × ℝ :=
  slim M τ (1 : Equiv.Perm (Fin (0 + 1))) (fun _ => d) 0 k

lemma slim_zero (p : Fin (n + 1)) : slim M τ σ D p 0 = D p 0 := if_pos rfl

lemma slim_one (p : Fin (n + 1)) : slim M τ σ D p 1 = (1 - τ) • D p 0 + τ • D p 1 := rfl

lemma slim_mid (p : Fin (n + 1)) {k : ℕ} (h1 : 1 ≤ k) (h2 : k < M) : slim M τ σ D p (k + 1) = D p k := by
  unfold slim; rw [if_neg (by omega), if_neg (by omega), if_pos (by omega), Nat.add_sub_cancel]

lemma slim_last (hM : 1 ≤ M) (p : Fin (n + 1)) :
    slim M τ σ D p (M + 1) = (1 - τ) • D (σ p) 0 + τ • D p (M - 1) := by
  unfold slim; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]

lemma ins_slim (hM : 3 ≤ M) (p : Fin (n + 1)) {k : ℕ} (hk : k < M + 2) :
    slim M τ σ D p k = insD (M + 1) 0 τ σ (insD M (M - 1) (1 - τ) σ D) p k := by
  rcases Nat.eq_zero_or_pos k with rfl | h0
  · rw [slim_zero, ins_le p le_rfl, ins_le p (Nat.zero_le _)]
  rcases Nat.lt_or_ge 1 k with h1 | h1
  · rw [ins_gt p (by omega)]
    rcases Nat.lt_or_ge M k with h2 | h2
    · obtain rfl : k = M + 1 := by omega
      rw [slim_last (by omega), Nat.add_sub_cancel, show insD M (M - 1) (1 - τ) σ D p M =
        midD M (M - 1) (1 - τ) σ D p by
          have := ins_mid (M := M) (k₀ := M - 1) (t := 1 - τ) (σ := σ) (D := D) p
          rwa [Nat.sub_add_cancel (by omega)] at this]
      unfold midD angDataNext
      rw [if_neg (by omega)]; module
    · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      rw [slim_mid p (by omega) (by omega), Nat.add_sub_cancel, ins_le p (by omega)]
  · obtain rfl : k = 1 := by omega
    have : angDataNext (M + 1) σ (insD M (M - 1) (1 - τ) σ D) p 0 = D p 1 := by
      unfold angDataNext; rw [if_pos (by omega), zero_add, ins_le p (by omega)]
    rw [slim_one, show (1 : ℕ) = 0 + 1 from rfl, ins_mid, midD, this, ins_le p (Nat.zero_le _)]

/-- **The data with the added half-planes are data of a closed braid.** -/
theorem AngData.slimmed (A : AngData M σ d D) (h0 : 0 < τ) (h1 : τ < 1) :
    AngData (M + 2) σ (slimDir M τ d) (slim M τ σ D) := by
  have hM := A.three
  have A₂ := (A.insert (show M - 1 < M by omega) (sub_pos.2 h1) (sub_lt_self 1 h0)).insert
    (Nat.succ_pos M) h0 h1
  exact angData_congr A₂ (fun k hk => ins_slim hM 0 hk) fun p k hk => ins_slim hM p hk

lemma slim_fst_one (p : Fin (n + 1)) :
    (slim M τ σ D p 1).1 = (1 - τ) * (D p 0).1 + τ * (D p 1).1 := by rw [slim_one]; simp

lemma slim_fst_last (hM : 1 ≤ M) (p : Fin (n + 1)) :
    (slim M τ σ D p (M + 2 - 1)).1 = (1 - τ) * (D (σ p) 0).1 + τ * (D p (M - 1)).1 := by
  rw [show M + 2 - 1 = M + 1 by omega, slim_last hM]; simp

lemma Thin.slimmed (hM : 3 ≤ M) (h : Thin M σ D s t) (h0 : 0 < τ) (h1 : τ < 1) :
    Thin (M + 2) σ (slim M τ σ D) s t := by
  refine ⟨fun p q e => h.inj p q (by rwa [slim_zero, slim_zero] at e), fun p q e => ?_, fun p q e => ?_⟩
  · rw [slim_zero, slim_zero] at e
    rw [slim_fst_one, slim_fst_one]
    nlinarith [mul_pos h0 (sub_pos.2 (h.next p q e)), mul_pos (sub_pos.2 h1) (sub_pos.2 e)]
  · rw [slim_zero, slim_zero] at e
    rw [slim_fst_last (by omega), slim_fst_last (by omega)]
    nlinarith [mul_pos h0 (sub_pos.2 (h.prev p q e)), mul_pos (sub_pos.2 h1) (sub_pos.2 e)]

lemma Meets.slimmed (hM : 3 ≤ M) (h : Meets M σ D s t) (h0 : 0 < τ) :
    Meets (M + 2) σ (slim M τ σ D) s t := by
  refine ⟨by rw [slim_zero, slim_zero]; exact h.tie, ?_, ?_, by rw [slim_zero, slim_zero]; exact h.up⟩
  · rw [slim_fst_one, slim_fst_one, h.tie]
    nlinarith [mul_pos h0 (sub_pos.2 h.out)]
  · rw [slim_fst_last (by omega), slim_fst_last (by omega), Equiv.apply_symm_apply,
      Equiv.apply_symm_apply, h.tie]
    nlinarith [mul_pos h0 (sub_pos.2 h.inn)]

/-! ## Vertices -/

/-- **A point between two half-planes** lies on the segment of the two vertices. -/
lemma mix_vert {x y d₀ d₁ : ℝ × ℝ} (hx : 0 < x.1) (hy : 0 < y.1) (h0 : 0 ≤ τ) (h1 : τ ≤ 1) :
    angVert (fun _ => (1 - τ) • d₀ + τ • d₁) (fun (_ : Fin 1) _ => (1 - τ) • x + τ • y) 0 0 =
      pt (angVert (fun _ => d₀) (fun (_ : Fin 1) _ => x) 0 0) (angVert (fun _ => d₁) (fun (_ : Fin 1) _ => y) 0 0)
        (τ * y.1 / ((1 - τ) * x.1 + τ * y.1)) := by
  have hY : 0 < (1 - τ) * x.1 + τ * y.1 := by
    rcases h1.eq_or_lt with rfl | h1
    · simpa using hy
    · have := mul_pos (sub_pos.2 h1) hx; have := mul_nonneg h0 hy.le; linarith
  have key : ∀ u v : ℝ, ((1 - τ) * x.1 + τ * y.1)⁻¹ * ((1 - τ) * u + τ * v) = x.1⁻¹ * u +
      τ * y.1 / ((1 - τ) * x.1 + τ * y.1) * (y.1⁻¹ * v - x.1⁻¹ * u) := by
    intro u v
    have e : τ * y.1 / ((1 - τ) * x.1 + τ * y.1) = 1 - (1 - τ) * x.1 * ((1 - τ) * x.1 + τ * y.1)⁻¹ := by
      rw [div_eq_mul_inv]
      linear_combination mul_inv_cancel₀ hY.ne'
    have e1 : τ * y.1 / ((1 - τ) * x.1 + τ * y.1) * (y.1⁻¹ * v) =
        ((1 - τ) * x.1 + τ * y.1)⁻¹ * (τ * v) := by
      rw [div_eq_mul_inv]; linear_combination (τ * ((1 - τ) * x.1 + τ * y.1)⁻¹ * v) * mul_inv_cancel₀ hy.ne'
    rw [mul_sub, e1, e]
    linear_combination (-((1 - τ) * ((1 - τ) * x.1 + τ * y.1)⁻¹ * u)) * mul_inv_cancel₀ hx.ne'
  refine ext_hor ?_ ?_ ?_ <;> exact key _ _

/-- The parameter of the vertex on an added half-plane. -/
noncomputable def cutAt (τ : ℝ) (x y : ℝ × ℝ) : ℝ := τ * y.1 / ((1 - τ) * x.1 + τ * y.1)

lemma cutAt_mem {x y : ℝ × ℝ} (hx : 0 < x.1) (hy : 0 < y.1) (h0 : 0 < τ) (h1 : τ < 1) :
    0 < cutAt τ x y ∧ cutAt τ x y < 1 := by
  have e1 := mul_pos (sub_pos.2 h1) hx
  have e2 := mul_pos h0 hy
  exact ⟨div_pos e2 (by linarith), (div_lt_one (by linarith)).2 (by linarith)⟩

lemma slim_vert_zero (p : Fin (n + 1)) :
    angVert (slimDir M τ d) (slim M τ σ D) p 0 = angVert d D p 0 := by
  unfold angVert slimDir; rw [slim_zero, slim_zero]

lemma slim_vert_mid (p : Fin (n + 1)) {k : ℕ} (h1 : 1 ≤ k) (h2 : k < M) :
    angVert (slimDir M τ d) (slim M τ σ D) p (k + 1) = angVert d D p k := by
  unfold angVert slimDir; rw [slim_mid _ h1 h2, slim_mid _ h1 h2]

lemma slim_vert_one (hM : 3 ≤ M) (hY : ∀ p k, k < M → 0 < (D p k).1) (h0 : 0 ≤ τ) (h1 : τ ≤ 1)
    (p : Fin (n + 1)) : angVert (slimDir M τ d) (slim M τ σ D) p 1 =
      pt (angVert d D p 0) (angVert d D p 1) (cutAt τ (D p 0) (D p 1)) :=
  mix_vert (hY p 0 (by omega)) (hY p 1 (by omega)) h0 h1

lemma slim_vert_last (hM : 3 ≤ M) (hY : ∀ p k, k < M → 0 < (D p k).1) (h0 : 0 ≤ τ) (h1 : τ ≤ 1)
    (p : Fin (n + 1)) : angVert (slimDir M τ d) (slim M τ σ D) p (M + 1) =
      pt (angVert d D (σ p) 0) (angVert d D p (M - 1)) (cutAt τ (D (σ p) 0) (D p (M - 1))) := by
  have := mix_vert (d₀ := d 0) (d₁ := d (M - 1)) (hY (σ p) 0 (by omega)) (hY p (M - 1) (by omega)) h0 h1
  refine Eq.trans ?_ this
  unfold angVert slimDir
  rw [slim_last (by omega), slim_last (by omega)]

end QOU.MathlibExt.PL
