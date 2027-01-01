/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.PeriodLattice
import QOU.Core.GaroufalidisWheeler.ExchangedParameters

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: the regular points for `τ` and `-τ`

The regular points are the same for `τ` and `-τ`: `RegularStrip.neg`, `PrefactorRegular.neg`.

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice)

variable {n : ℕ}

theorem shiftB_neg (τ : ℂ) (p : Param n) (i : Fin (n + 1)) :
    shiftB (-τ) p i = shiftB τ p i + ((if i = 0 then -2 else 0 : ℤ) : ℂ) * τ := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [shiftB, Fin.cons_zero, if_true]; push_cast; ring
  · simp [shiftB, Fin.succ_ne_zero]

theorem OffLattice.neg' {x y τ : ℂ} (h : OffLattice x τ) (k : ℤ) (hy : y = x + k * τ) :
    OffLattice y (-τ) := h.pd 0 k (by rw [hy]; push_cast; ring)

/-- The regular points are the same for `τ` and `-τ`. -/
theorem RegularStrip.neg {z τ : ℂ} {p : Param n} (h : RegularStrip z p τ) :
    RegularStrip z p (-τ) := by
  refine ⟨⟨fun i => ?_, fun i => ?_, fun i j => ?_, fun i j hij => ?_⟩, ?_, ?_⟩
  · exact OffLattice.neg' (h.nr.al i) 0 (by simp)
  · exact OffLattice.neg' (h.nr.bl i) 0 (by simp)
  · exact OffLattice.neg' (h.nr.ab i j) (-(if j = 0 then -2 else 0 : ℤ)) (by
      rw [shiftB_neg]; push_cast; ring)
  · exact OffLattice.neg' (h.nr.bb i j hij)
      ((if i = 0 then -2 else 0 : ℤ) - (if j = 0 then -2 else 0 : ℤ)) (by
        rw [shiftB_neg, shiftB_neg τ p j]; push_cast; ring)
  · exact OffLattice.neg' h.zl 0 (by simp)
  · refine OffLattice.neg' h.s 2 ?_
    have : ∀ i, shiftA p i - shiftB (-τ) p i = shiftA p i - shiftB τ p i
        + (if i = 0 then 2 * τ else 0) := fun i => by
      rw [shiftB_neg]; split_ifs <;> push_cast <;> ring
    simp only [secondForm, this, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
    push_cast; ring

theorem PrefactorRegular.neg {z τ : ℂ} {p : Param n} (h : PrefactorRegular z p τ) :
    PrefactorRegular z p (-τ) := fun j ⟨m, k, hk⟩ =>
  h j ⟨m, -k, by push_cast; linear_combination hk⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
