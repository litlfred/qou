/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BraidsAndKnots.FuchsianFormal

/-!
# Fuchsian gauge transformations with a parameter: the ring-level part

**Algebraic part, moved out of `QOU.Transcendental.BraidsAndKnots.FuchsianParam`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the continuous inverse of the
indicial operator, the uniform bounds and the holomorphy in the parameter.

* `indicial_ad_comm`, `commute_formalSol`: an element commuting with every coefficient of `M`
  commutes with every coefficient of the normalised formal solution (any ring; unchanged).
* `Mx`, `coeff`, `Mx_zero`, `Mx_of_pos`, `coeff_zero`, `isFormalGauge_coeff`, `commute_coeff`:
  the coefficient sequence `E, M₁(s), M₂(s), …` and the coefficients `H_k(s)` of the normalised
  gauge transformation, for a parameter `s` in any type `S` and coefficients in any ring
  (restated from a complete normed `ℂ`-algebra with `s : ℂ`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.KZ.FuchsianParam

open Finset QOU.KZ.FuchsianFormal

section Commutation

variable {R : Type*} [Ring R]

/-- The indicial operator intertwines `ad_c` whenever `c` commutes with the residue. -/
theorem indicial_ad_comm (c A X : R) (hcA : Commute c A) (k : ℕ) :
    indicial A k (c * X - X * c) = c * indicial A k X - indicial A k X * c := by
  have hk : (k : R) * c = c * k := (Nat.cast_commute k c)
  have e : indicial A k (c * X - X * c) - (c * indicial A k X - indicial A k X * c)
      = ((k : R) * c - c * k) * X + (c * A - A * c) * X + X * (A * c - c * A) := by
    simp only [indicial, ad]; noncomm_ring
  simp only [hk, hcA.eq, sub_self, zero_mul, mul_zero, add_zero] at e
  exact sub_eq_zero.1 e

/-- **Commutation**: an element commuting with every coefficient of `M` commutes with every
coefficient of the normalised formal solution. -/
theorem commute_formalSol (M : ℕ → R) (h : NonResonant (M 0)) (c : R)
    (hc : ∀ j, Commute c (M j)) (k : ℕ) : Commute c (formalSol M h k) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [formalSol_zero]; exact Commute.one_right c
    · have hrec := indicial_formalSol M h k hk
      have hzero : indicial (M 0) k (c * formalSol M h k - formalSol M h k * c) = indicial (M 0) k 0 := by
        rw [indicial_ad_comm _ _ _ (hc 0), hrec, mul_sum, sum_mul, ← sum_sub_distrib]
        have : indicial (M 0) k (0 : R) = 0 := by simp [indicial, ad]
        rw [this]
        refine sum_eq_zero fun j hj => ?_
        rw [← mul_assoc, (hc (k - j)).eq, mul_assoc, (ih j (mem_range.1 hj)).eq, mul_assoc,
          sub_self]
      exact sub_eq_zero.1 ((h k hk).1 hzero)

end Commutation

section Defs

variable {R : Type*} [Ring R] {S : Type*}

/-- The coefficient sequence `E, M_1(s), M_2(s), …` at parameter `s`. -/
def Mx (E : R) (M : ℕ → S → R) (s : S) (j : ℕ) : R := if j = 0 then E else M j s

@[simp] theorem Mx_zero (E : R) (M : ℕ → S → R) (s : S) : Mx E M s 0 = E := if_pos rfl

theorem Mx_of_pos (E : R) (M : ℕ → S → R) (s : S) {j : ℕ} (hj : 0 < j) : Mx E M s j = M j s :=
  if_neg hj.ne'

/-- The `k`-th coefficient `H_k(s)` of the normalised gauge transformation. -/
noncomputable def coeff (E : R) (hE : NonResonant E) (M : ℕ → S → R) (k : ℕ) (s : S) : R :=
  formalSol (Mx E M s) (by simpa [Mx] using hE) k

variable (E : R) (hE : NonResonant E) (M : ℕ → S → R)

theorem coeff_zero (s : S) : coeff E hE M 0 s = 1 := formalSol_zero _ _

theorem isFormalGauge_coeff (s : S) :
    IsFormalGauge (Mx E M s) (fun k => coeff E hE M k s) :=
  formalSol_isFormalGauge _ _

/-- **Commutation with the parameter**: if `c` commutes with `E` and with every `M_j(s)`, it
commutes with every `H_k(s)`. -/
theorem commute_coeff (s : S) (c : R) (hcE : Commute c E)
    (hcM : ∀ j, 0 < j → Commute c (M j s)) (k : ℕ) : Commute c (coeff E hE M k s) := by
  refine commute_formalSol _ _ c (fun j => ?_) k
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · simpa using hcE
  · rw [Mx_of_pos E M s hj]; exact hcM j hj

end Defs

end QOU.KZ.FuchsianParam
