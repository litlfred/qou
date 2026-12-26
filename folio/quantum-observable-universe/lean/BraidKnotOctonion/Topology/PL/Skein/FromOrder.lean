/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Thin

set_option autoImplicit false

/-!
# The second and the third closed braid, from the order of the strands

Let the half-planes next to half-plane `0` be close to it (`Thin`), and let the strands `s`, `t` cross
there (`Meets`). Then the data with the strand `s` moved above `t`, and the data with the two strands
exchanged, are data of closed braids too (`AngData.lift_data`, `AngData.swap_data`): in the two sectors next
to half-plane `0` all other pairs of strands keep their order.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead

variable {m : Fin 3 → ℝ} {n M : ℕ} {σ σ' : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D D' : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

variable (M σ D s t) in
/-- **The strands `s` and `t` cross on half-plane `0`**, `t` above and going outwards. -/
structure Meets : Prop where
  tie : (D s 0).1 = (D t 0).1
  out : (D t 1).1 < (D s 1).1
  inn : (D (σ.symm s) (M - 1)).1 < (D (σ.symm t) (M - 1)).1
  up : (D s 0).2 < (D t 0).2

lemma Meets.ne (h : Meets M σ D s t) : s ≠ t := fun e => by
  have := h.up; rw [e] at this; exact lt_irrefl _ this

/-- Two strands that keep their order do not meet between two half-planes. -/
lemma mix_ne {x y z w : ℝ × ℝ} {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (h1 : x.1 < y.1) (h2 : z.1 < w.1) :
    (1 - u) • x + u • z ≠ (1 - u) • y + u • w := fun e => by
  have e1 := congrArg Prod.fst e
  simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul] at e1
  rcases hu.1.eq_or_lt with rfl | h0
  · linarith
  · nlinarith [mul_pos h0 (sub_pos.2 h2), mul_nonneg (sub_nonneg.2 hu.2) (sub_pos.2 h1).le]

/-- Two strands that part from one half-plane, on which they have different heights, do not meet. -/
lemma mix_ne' {x y z w : ℝ × ℝ} {u : ℝ} (h1 : x.1 = y.1) (h3 : x.2 ≠ y.2)
    (h2 : z.1 < w.1) : (1 - u) • x + u • z ≠ (1 - u) • y + u • w := fun e => by
  have e1 := congrArg Prod.fst e
  have e2 := congrArg Prod.snd e
  simp only [Prod.fst_add, Prod.smul_fst, Prod.snd_add, Prod.smul_snd, smul_eq_mul] at e1 e2
  rw [h1] at e1
  have h4 : u * (w.1 - z.1) = 0 := by linarith
  have h5 := (mul_eq_zero.1 h4).resolve_right (sub_pos.2 h2).ne'
  rw [h5] at e2; exact h3 (by linarith)

/-- **Data that agree with those of a closed braid away from half-plane `0`** and have the same distances
from the axis on it are data of a closed braid, when the heights of the two crossing strands differ. -/
theorem AngData.of_thin (A : AngData M σ d D) (hT : Thin M σ D s t) (hX : Meets M σ D s t)
    (e0 : ∀ p, (D' p 0).1 = (D p 0).1) (e1 : ∀ p k, k ≠ 0 → D' p k = D p k)
    (e2 : ∀ p, (D' (σ' p) 0).1 = (D (σ p) 0).1) (hz : (D' s 0).2 ≠ (D' t 0).2) : AngData M σ' d D' := by
  have hM := A.three
  refine ⟨hM, fun p k hk => ?_, A.det, A.sec, fun k hk u hu p q e => ?_⟩
  · rcases Nat.eq_zero_or_pos k with rfl | h0
    · rw [e0]; exact A.pos p 0 hk
    · rw [e1 p k (by omega)]; exact A.pos p k hk
  by_contra hpq
  rcases Nat.eq_zero_or_pos k with rfl | h0
  · -- the sector behind half-plane `0`
    have nx : ∀ r, angDataNext M σ' D' r 0 = D r 1 := fun r => by
      unfold angDataNext; rw [if_pos (by omega)]; exact e1 r 1 (by omega)
    rw [nx, nx] at e
    rcases lt_trichotomy (D p 0).1 (D q 0).1 with h | h | h
    · exact mix_ne hu (by rw [e0, e0]; exact h) (hT.next p q h) e
    · rcases hT.inj p q h with h1 | ⟨rfl | rfl, rfl | rfl⟩
      · exact hpq h1
      · exact hpq rfl
      · exact mix_ne' (by rw [e0, e0, h]) hz.symm hX.out e.symm
      · exact mix_ne' (by rw [e0, e0, h]) hz.symm hX.out e
      · exact hpq rfl
    · exact mix_ne hu (by rw [e0, e0]; exact h) (hT.next q p h) e.symm
  by_cases hk1 : k + 1 < M
  · have nx : ∀ r, angDataNext M σ' D' r k = angDataNext M σ D r k := fun r => by
      unfold angDataNext; rw [if_pos hk1, if_pos hk1]; exact e1 r _ (by omega)
    rw [nx, nx, e1 p k (by omega), e1 q k (by omega)] at e
    exact hpq (A.slab k hk u hu p q e)
  · -- the sector before half-plane `0`
    obtain rfl : k = M - 1 := by omega
    have nx : ∀ r, angDataNext M σ' D' r (M - 1) = D' (σ' r) 0 := fun r => by
      unfold angDataNext; rw [if_neg (by omega)]
    rw [nx, nx, e1 p _ (by omega), e1 q _ (by omega)] at e
    have hu' : 1 - u ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hu.2], by linarith [hu.1]⟩
    have sw : ∀ x y : ℝ × ℝ, (1 - u) • x + u • y = (1 - (1 - u)) • y + (1 - u) • x := fun x y => by module
    rw [sw, sw (D q _)] at e
    rcases lt_trichotomy (D (σ p) 0).1 (D (σ q) 0).1 with h | h | h
    · exact mix_ne hu' (by rw [e2, e2]; exact h) (hT.prev p q h) e
    · have hne : σ' p ≠ σ' q := σ'.injective.ne hpq
      have h' : ∀ r, σ' r = s ∨ σ' r = t ∨ σ r ≠ s ∧ σ r ≠ t := by
        intro r
        by_cases h1 : σ r = s ∨ σ r = t
        · have h2 : (D (σ' r) 0).1 = (D s 0).1 := by
            rw [← e0, e2]; rcases h1 with h1 | h1 <;> rw [h1]
            exact hX.tie.symm
          rcases hT.inj _ _ h2 with h3 | ⟨h3 | h3, -⟩
          · exact Or.inl h3
          · exact Or.inl h3
          · exact Or.inr (Or.inl h3)
        · exact Or.inr (Or.inr (not_or.1 h1))
      rcases hT.inj _ _ h with h1 | ⟨h1, h2⟩
      · exact hpq (σ.injective h1)
      have hz' : (D' (σ' p) 0).2 ≠ (D' (σ' q) 0).2 := by
        rcases h' p with h3 | h3 | h3
        · rcases h' q with h4 | h4 | h4
          · exact absurd (h3.trans h4.symm) hne
          · rw [h3, h4]; exact hz
          · exact absurd h2 (not_or.2 h4)
        · rcases h' q with h4 | h4 | h4
          · rw [h3, h4]; exact hz.symm
          · exact absurd (h3.trans h4.symm) hne
          · exact absurd h2 (not_or.2 h4)
        · exact absurd h1 (not_or.2 h3)
      have inv : ∀ {r x}, σ r = x → r = σ.symm x := fun h => by rw [← h, Equiv.symm_apply_apply]
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
      · exact hpq (σ.injective (h1.trans h2.symm))
      · refine mix_ne' (by rw [e2, e2, h]) hz' ?_ e
        rw [inv h1, inv h2]; exact hX.inn
      · refine mix_ne' (by rw [e2, e2, h]) hz'.symm ?_ e.symm
        rw [inv h1, inv h2]; exact hX.inn
      · exact hpq (σ.injective (h1.trans h2.symm))
    · exact mix_ne hu' (by rw [e2, e2]; exact h) (hT.prev q p h) e.symm

/-- The strand `s` moved above `t`. -/
theorem AngData.lift_data (A : AngData M σ d D) (hT : Thin M σ D s t) (hX : Meets M σ D s t)
    (hm : (D t 0).2 < (D s 0).1 * m 2) : AngData M σ d (lift D s m) :=
  A.of_thin hT hX (fun _ => lift_fst) (fun _ _ h => lift_of fun e => h e.2) (fun _ => lift_fst) (by
    rw [lift_self, lift_of fun e => hX.ne e.1.symm]; exact hm.ne')

/-- The two strands exchanged. -/
theorem AngData.swap_data (A : AngData M σ d D) (hT : Thin M σ D s t) (hX : Meets M σ D s t) :
    AngData M (Equiv.swap s t * σ) d D :=
  A.of_thin hT hX (fun _ => rfl) (fun _ _ _ => rfl) (fun p => by
    rw [Equiv.Perm.mul_apply]
    rcases eq_or_ne (σ p) s with h | h
    · rw [h, Equiv.swap_apply_left, hX.tie]
    · rcases eq_or_ne (σ p) t with h' | h'
      · rw [h', Equiv.swap_apply_right, hX.tie]
      · rw [Equiv.swap_apply_of_ne_of_ne h h']) hX.up.ne

end QOU.MathlibExt.PL
