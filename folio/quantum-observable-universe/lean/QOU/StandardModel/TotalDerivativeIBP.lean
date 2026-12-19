/-
Integration by parts and the derivative word (bean qou-wlkl; follows
`QOU.StandardModel.JucysMurphyDeparture` and `QOU.StandardModel.JucysMurphyClassical`).

1. `full_twist_three`: from the braid relation alone, `(T₁T₂)³ = J₂ J₃` with
   `J₂ = T₁T₁`, `J₃ = T₂T₁T₁T₂`. The full twist is the product of the Jucys–Murphy words.
2. `prod_departure`: if every `J_i = 1 + h X_i` with `h` central, then the product departs
   from `1` by `h (Σ X_i) + h² Y`. So a total derivative is `h` times the classical sum, plus
   higher order.
3. `swap_mul_sym`, `swap_mul_antisym`: in the integer group algebra of any symmetric group,
   a transposition fixes the symmetriser and negates the antisymmetriser. So the sum of all
   transpositions acts on the symmetric channel by `+(number of transpositions)` and on the
   antisymmetric channel by its negative: neither is zero, so the order-`h` part of a total
   derivative does not vanish there.

Generic rings and the integer group algebra only. No archimedean input, no measured value.
-/
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.GroupTheory.Perm.Sign

set_option autoImplicit false

namespace QOU.StandardModel.TotalDerivativeIBP

section Hecke

variable {A : Type*} [Ring A]

/-- The full twist on three strands is `J₂ J₃`, using only the braid relation. -/
theorem full_twist_three (T₁ T₂ : A) (hb : T₁ * T₂ * T₁ = T₂ * T₁ * T₂) :
    (T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂) = (T₁ * T₁) * (T₂ * T₁ * T₁ * T₂) := by
  calc (T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂) = T₁ * (T₂ * T₁ * T₂) * T₁ * T₂ := by noncomm_ring
    _ = T₁ * (T₁ * T₂ * T₁) * T₁ * T₂ := by rw [hb]
    _ = (T₁ * T₁) * (T₂ * T₁ * T₁ * T₂) := by noncomm_ring

/-- A product of words each departing from `1` by `h X` departs from `1` by
`h (Σ X) + h² Y`: the order-`h` part is the plain sum. -/
theorem prod_departure (h : A) (hc : ∀ a : A, h * a = a * h) :
    ∀ l : List (A × A), (∀ p ∈ l, p.1 = 1 + h * p.2) →
      ∃ Y : A, (l.map Prod.fst).prod = 1 + h * (l.map Prod.snd).sum + h * h * Y
  | [], _ => ⟨0, by simp⟩
  | p :: l, hl => by
      obtain ⟨Y, hY⟩ := prod_departure h hc l (fun q hq => hl q (List.mem_cons_of_mem p hq))
      have hp := hl p List.mem_cons_self
      refine ⟨p.2 * (l.map Prod.snd).sum + Y + h * p.2 * Y, ?_⟩
      simp only [List.map_cons, List.prod_cons, List.sum_cons]
      rw [hY, hp]
      have e1 : h * p.2 * (h * (l.map Prod.snd).sum) = h * h * (p.2 * (l.map Prod.snd).sum) := by
        rw [← mul_assoc, mul_assoc h p.2 h, ← hc p.2]; noncomm_ring
      have e2 : h * p.2 * (h * h * Y) = h * h * (h * p.2 * Y) := by
        rw [show h * p.2 * (h * h * Y) = h * (p.2 * h) * h * Y by noncomm_ring, ← hc p.2]
        rw [show h * (h * p.2) * h * Y = h * h * (p.2 * h) * Y by noncomm_ring, ← hc p.2]
        noncomm_ring
      calc (1 + h * p.2) * (1 + h * (l.map Prod.snd).sum + h * h * Y)
          = 1 + h * (p.2 + (l.map Prod.snd).sum) + h * h * Y
            + h * p.2 * (h * (l.map Prod.snd).sum) + h * p.2 * (h * h * Y) := by noncomm_ring
        _ = 1 + h * (p.2 + (l.map Prod.snd).sum)
            + h * h * (p.2 * (l.map Prod.snd).sum + Y + h * p.2 * Y) := by
              rw [e1, e2]; noncomm_ring

end Hecke

section Classical

open MonoidAlgebra

variable {n : ℕ}

/-- The symmetriser `Σ_g g` in `ℤ[Sₙ]`. -/
noncomputable def sym (n : ℕ) : MonoidAlgebra ℤ (Equiv.Perm (Fin n)) :=
  ∑ g : Equiv.Perm (Fin n), single g 1

/-- The antisymmetriser `Σ_g sign(g) g` in `ℤ[Sₙ]`. -/
noncomputable def antisym (n : ℕ) : MonoidAlgebra ℤ (Equiv.Perm (Fin n)) :=
  ∑ g : Equiv.Perm (Fin n), single g ((Equiv.Perm.sign g : ℤˣ) : ℤ)

/-- Any permutation fixes the symmetriser: `t · sym = sym`. -/
theorem perm_mul_sym (t : Equiv.Perm (Fin n)) :
    single t (1 : ℤ) * sym n = sym n := by
  unfold sym
  rw [Finset.mul_sum]
  simp only [single_mul_single, one_mul]
  exact Fintype.sum_equiv (Equiv.mulLeft t) _ _ (fun _ => rfl)

/-- A transposition negates the antisymmetriser: `(a b) · antisym = − antisym`. -/
theorem swap_mul_antisym (a b : Fin n) (hab : a ≠ b) :
    single (Equiv.swap a b) (1 : ℤ) * antisym n = -antisym n := by
  unfold antisym
  rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
  simp only [single_mul_single, one_mul]
  refine Fintype.sum_equiv (Equiv.mulLeft (Equiv.swap a b)) _ _ (fun g => ?_)
  simp only [Equiv.coe_mulLeft, Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hab,
    Units.val_neg, neg_one_mul, single_neg, neg_neg]

/-- A sum of `k` transpositions acts on the symmetriser by `k`. -/
theorem sum_swaps_mul_sym (s : Finset (Fin n × Fin n)) :
    (∑ p ∈ s, single (Equiv.swap p.1 p.2) (1 : ℤ)) * sym n = (s.card : ℤ) • sym n := by
  rw [Finset.sum_mul]
  simp only [perm_mul_sym, Finset.sum_const]
  exact (Nat.cast_smul_eq_nsmul ℤ _ _).symm

/-- A sum of `k` transpositions acts on the antisymmetriser by `-k`. -/
theorem sum_swaps_mul_antisym (s : Finset (Fin n × Fin n)) (hs : ∀ p ∈ s, p.1 ≠ p.2) :
    (∑ p ∈ s, single (Equiv.swap p.1 p.2) (1 : ℤ)) * antisym n
      = -((s.card : ℤ) • antisym n) := by
  rw [Finset.sum_mul, Finset.sum_congr rfl (fun p hp => swap_mul_antisym p.1 p.2 (hs p hp)),
    Finset.sum_const, ← Nat.cast_smul_eq_nsmul ℤ, smul_neg]

end Classical

end QOU.StandardModel.TotalDerivativeIBP
