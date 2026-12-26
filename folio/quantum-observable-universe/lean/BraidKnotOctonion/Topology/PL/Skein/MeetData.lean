/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.MeetTied
import BraidKnotOctonion.Topology.PL.Skein.Sector

set_option autoImplicit false

/-!
# The half-plane on which two strands cross

Let the last sector of a generic closed braid have a swap of `t` (inside) and `s`, with the inner strand
over. `meetD` are the data that start on the half-plane on which the two strands cross:
`meets_meetD`, `inj_meetD`, `straight_meetD`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead Sec

variable {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ} {R : Fin (n + 1) → ℕ → ℝ × ℝ}
  {s t : Fin (n + 1)} {τ : ℝ}

/-- **The data that start in the last sector**, at the parameter `τ`. -/
noncomputable def meetD (M : ℕ) (τ : ℝ) (σ : Equiv.Perm (Fin (n + 1))) (R : Fin (n + 1) → ℕ → ℝ × ℝ)
    (p : Fin (n + 1)) (k : ℕ) : ℝ × ℝ :=
  if k = 0 then (1 - τ) • R p (M - 1) + τ • R (σ p) 0 else R (σ p) (k - 1)

/-- The directions of the half-planes. -/
noncomputable def meetDir (M : ℕ) (τ : ℝ) (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ × ℝ :=
  meetD M τ (1 : Equiv.Perm (Fin (0 + 1))) (fun _ => d) 0 k

lemma meetD_zero (p : Fin (n + 1)) : meetD M τ σ R p 0 = (1 - τ) • R p (M - 1) + τ • R (σ p) 0 := if_pos rfl

lemma meetD_succ (p : Fin (n + 1)) (k : ℕ) : meetD M τ σ R p (k + 1) = R (σ p) k := by
  unfold meetD; rw [if_neg (by omega), Nat.add_sub_cancel]

lemma rot_meetD (hM : 3 ≤ M) (p : Fin (n + 1)) {k : ℕ} (hk : k < M + 1) :
    meetD M τ σ R p k = Bridge.rotV (M + 1) M σ (insD M (M - 1) τ σ R) p k := by
  rw [rot_data]
  rcases Nat.eq_zero_or_pos k with rfl | h0
  · have e1 : tw (M + 1) M σ 0 = 1 := by unfold tw; rw [if_pos (by omega)]
    have e2 : AngRead.sh (M + 1) M 0 = M - 1 + 1 := by unfold AngRead.sh; rw [if_pos (by omega)]; omega
    rw [e1, e2, ins_mid, meetD_zero]
    unfold midD angDataNext
    rw [if_neg (by omega)]; rfl
  · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    have e1 : tw (M + 1) M σ (j + 1) = σ := by unfold tw; rw [if_neg (by omega)]
    have e2 : AngRead.sh (M + 1) M (j + 1) = j := by unfold AngRead.sh; rw [if_neg (by omega)]; omega
    rw [e1, e2, ins_le _ (by omega), meetD_succ]

/-- **They are data of a closed braid.** -/
theorem AngData.meet (A : AngData M σ d R) (h0 : 0 < τ) (h1 : τ < 1) :
    AngData (M + 1) σ (meetDir M τ d) (meetD M τ σ R) := by
  have hM := A.three
  have A₂ := (A.insert (show M - 1 < M by omega) h0 h1).rot (show M < M + 1 by omega)
  refine angData_congr A₂ (fun k hk => ?_) fun p k hk => rot_meetD hM p hk
  unfold meetDir
  rw [rot_meetD hM _ hk, rot_data]
  rfl

section Swap

variable (hM : 3 ≤ M) (hG : AngRead.Generic M σ R) (hS : Swaps M σ R (M - 1) t s)
include hM hG hS

omit hM hG in
/-- The parameter of the crossing. -/
lemma meet_mem : 0 < mt (hp R (M - 1)) (hpN M σ R (M - 1)) (t, s) ∧
    mt (hp R (M - 1)) (hpN M σ R (M - 1)) (t, s) < 1 :=
  mt_mem ⟨sub_pos.2 hS.1, sub_neg.2 hS.2⟩

variable (hτ : τ = mt (hp R (M - 1)) (hpN M σ R (M - 1)) (t, s))
include hτ

/-- **On half-plane `0` only the two strands have the same distance from the axis.** -/
lemma inj_meetD (p q : Fin (n + 1)) (e : (meetD M τ σ R p 0).1 = (meetD M τ σ R q 0).1) :
    p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t) := by
  have hm := meet_mem hS
  rw [← hτ] at hm
  rw [meetD_zero, meetD_zero] at e
  simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul] at e
  have nx : ∀ r, angDataNext M σ R r (M - 1) = R (σ r) 0 := fun r => by
    unfold angDataNext; rw [if_neg (by omega)]
  have key : ∀ x y, (1 - τ) * (R x (M - 1)).1 + τ * (R (σ x) 0).1 =
      (1 - τ) * (R y (M - 1)).1 + τ * (R (σ y) 0).1 → (R x (M - 1)).1 < (R y (M - 1)).1 → y = t ∧ x = s := by
    intro x y e h
    refine Swaps.unique hG (by omega) ⟨h, ?_⟩ hS
    rw [nx, nx]
    by_contra h'
    nlinarith [mul_pos (sub_pos.2 hm.2) (sub_pos.2 h), mul_nonneg hm.1.le (sub_nonneg.2 (not_lt.1 h'))]
  rcases lt_trichotomy (R p (M - 1)).1 (R q (M - 1)).1 with h | h | h
  · obtain ⟨rfl, rfl⟩ := key p q e h
    exact Or.inr ⟨Or.inl rfl, Or.inr rfl⟩
  · exact Or.inl (hG.inj _ (by omega) _ _ h)
  · obtain ⟨rfl, rfl⟩ := key q p e.symm h
    exact Or.inr ⟨Or.inr rfl, Or.inl rfl⟩

/-- **The neighbours of half-plane `0` have its order.** -/
lemma thin_meetD : Thin (M + 1) σ (meetD M τ σ R) s t := by
  have hm := meet_mem hS
  rw [← hτ] at hm
  have hi := inj_meetD hM hG hS hτ
  have nx : ∀ r, angDataNext M σ R r (M - 1) = R (σ r) 0 := fun r => by
    unfold angDataNext; rw [if_neg (by omega)]
  have e0 : ∀ r, (meetD M τ σ R r 0).1 = (1 - τ) * (R r (M - 1)).1 + τ * (R (σ r) 0).1 := fun r => by
    rw [meetD_zero]; simp
  -- strands that exchange their order meet on half-plane `0`
  have key : ∀ x y, Swaps M σ R (M - 1) x y → (meetD M τ σ R x 0).1 = (meetD M τ σ R y 0).1 := by
    intro x y h
    obtain ⟨rfl, rfl⟩ := Swaps.unique hG (by omega) h hS
    have hd := (show SW (hp R (M - 1)) (hpN M σ R (M - 1)) (x, y) from
      ⟨sub_pos.2 hS.1, sub_neg.2 hS.2⟩).den_pos
    have e1 : τ * (dd (hp R (M - 1)) (x, y) - dd (hpN M σ R (M - 1)) (x, y)) = dd (hp R (M - 1)) (x, y) := by
      rw [hτ]; exact div_mul_cancel₀ _ hd.ne'
    simp only [dd, hp, hpN, nx] at e1
    rw [e0, e0]; linear_combination -e1
  refine ⟨hi, fun p q h => ?_, fun p q h => ?_⟩
  · rw [show (1 : ℕ) = 0 + 1 from rfl, meetD_succ, meetD_succ]
    by_contra h'
    rcases (not_lt.1 h').eq_or_lt with e | e
    · rw [σ.injective (hG.inj 0 (by omega) _ _ e)] at h; exact lt_irrefl _ h
    · have : (R p (M - 1)).1 < (R q (M - 1)).1 := by
        rw [e0, e0] at h
        by_contra h2
        nlinarith [mul_pos hm.1 (sub_pos.2 e), mul_nonneg (sub_pos.2 hm.2).le (sub_nonneg.2 (not_lt.1 h2))]
      exact h.ne' (key q p ⟨this, by rw [nx, nx]; exact e⟩)
  · have e2 : ∀ r, meetD M τ σ R r (M + 1 - 1) = R (σ r) (M - 1) := fun r => by
      conv_lhs => rw [show M + 1 - 1 = M - 1 + 1 by omega, meetD_succ]
    rw [e2, e2]
    by_contra h'
    rcases (not_lt.1 h').eq_or_lt with e | e
    · rw [hG.inj _ (by omega) _ _ e] at h; exact lt_irrefl _ h
    · have : (R (σ (σ p)) 0).1 < (R (σ (σ q)) 0).1 := by
        rw [e0, e0] at h
        by_contra h2
        nlinarith [mul_pos (sub_pos.2 hm.2) (sub_pos.2 e), mul_nonneg hm.1.le (sub_nonneg.2 (not_lt.1 h2))]
      exact h.ne (key (σ p) (σ q) ⟨e, by rw [nx, nx]; exact this⟩)

omit hG in
/-- **The two strands cross on half-plane `0`**, the inner strand above. -/
lemma meets_meetD (hO : innerOver M σ R (M - 1) t s = true) : Meets (M + 1) σ (meetD M τ σ R) s t := by
  have hw : SW (hp R (M - 1)) (hpN M σ R (M - 1)) (t, s) := ⟨sub_pos.2 hS.1, sub_neg.2 hS.2⟩
  have hd := hw.den_pos
  have e0 : τ * (dd (hp R (M - 1)) (t, s) - dd (hpN M σ R (M - 1)) (t, s)) = dd (hp R (M - 1)) (t, s) := by
    rw [hτ]; exact div_mul_cancel₀ _ hd.ne'
  have nx : ∀ r, angDataNext M σ R r (M - 1) = R (σ r) 0 := fun r => by
    unfold angDataNext; rw [if_neg (by omega)]
  have hO := of_decide_eq_true hO
  have hS' := hS
  unfold Swaps at hS'
  simp only [nx, det2] at hO hS'
  simp only [dd, hp, hpN, nx] at hd e0
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [meetD_zero, meetD_zero]
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    linear_combination e0
  · rw [show (1 : ℕ) = 0 + 1 from rfl, meetD_succ, meetD_succ]; exact hS'.2
  · have e : ∀ r, meetD M τ σ R (σ.symm r) (M + 1 - 1) = R r (M - 1) := fun r => by
      conv_lhs => rw [show M + 1 - 1 = M - 1 + 1 by omega, meetD_succ, Equiv.apply_symm_apply]
    rw [e, e]
    exact hS'.1
  · rw [meetD_zero, meetD_zero]
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    refine sub_pos.1 ((pos_iff_pos_of_mul_pos (a := (R t (M - 1)).1 - (R s (M - 1)).1 -
      ((R (σ t) 0).1 - (R (σ s) 0).1)) ?_).1 hd)
    refine lt_of_lt_of_eq hO ?_
    linear_combination (((R t (M - 1)).2 - (R s (M - 1)).2) - ((R (σ t) 0).2 - (R (σ s) 0).2)) * e0

end Swap

/-- **The strands are straight on half-plane `0`.** -/
lemma straight_meetD (A : AngData M σ d R) (h0 : 0 < τ) (h1 : τ < 1) (p : Fin (n + 1)) :
    ∃ μ, 0 < μ ∧ μ < 1 ∧
      pt (angVert (meetDir M τ d) (meetD M τ σ R) (σ.symm p) (M + 1 - 1))
        (angVert (meetDir M τ d) (meetD M τ σ R) p 1) μ = angVert (meetDir M τ d) (meetD M τ σ R) p 0 := by
  have hM := A.three
  have y0 := A.pos p (M - 1) (by omega)
  have y1 := A.pos (σ p) 0 (by omega)
  refine ⟨_, (cutAt_mem y0 y1 h0 h1).1, (cutAt_mem y0 y1 h0 h1).2, ?_⟩
  have := mix_vert (d₀ := d (M - 1)) (d₁ := d 0) y0 y1 h0.le h1.le
  refine Eq.trans ?_ (this.symm.trans ?_)
  · unfold cutAt angVert meetDir
    obtain ⟨j, rfl⟩ : ∃ j, M = j + 1 := ⟨M - 1, by omega⟩
    simp only [Nat.add_sub_cancel, meetD_succ, Equiv.apply_symm_apply]
  · unfold angVert meetDir
    rw [meetD_zero, meetD_zero]

end QOU.MathlibExt.PL
