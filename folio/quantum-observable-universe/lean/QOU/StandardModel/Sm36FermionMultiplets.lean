/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Tactic.IntervalCases

/-!
# SM-36 rows 5-10: the multiplet to constructor map and the exterior-algebra dimension

`QouChiralMultiplet` (six Weyl multiplets) and `QouOperatorClass` (rows 5-10 `kinQL ... kinNuR`)
were two unrelated lists. Here they are tied together:

* `multipletOfKin` / `kinOfMultiplet` is a bijection between the six multiplets and rows 5-10;
* the multi-index `fermionKin p r` records `Λ^p W ⊗ Λ^r V ⊂ Λ^{even} K^5` for `K^5 = W ⊕ V`
  with `dim W = 3`, `dim V = 2`, and `multipletDim m = C(3,p) * C(2,r)` for the `(p, r)` of the
  row (a theorem, no longer a coincidence of tables);
* the rows 5-10 are exactly the pairs `(p, r)`, `p ≤ 3`, `r ≤ 2`, with `p + r` even;
* the graded count `∑_{p+r=k} C(3,p) C(2,r) = C(5,k)` (Vandermonde), so the 16 components are
  `Λ^{even} K^5`.

**No kinetic operator is defined here.** A Weyl operator on this module is not constructed:
the plain lattice discretisation doubles the fermion 16-fold (continuum thread, PR 14091), so any
operator would need a premise that removes the doublers, and none is introduced in this file.
Rows 5-10 therefore stay labels as operators; what becomes real is the multiplet content they act on.

`0 sorry`, no axiom, no `Matrix`, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36FermionMultiplets

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Row of the kinetic term of a multiplet. -/
def kinOfMultiplet : QouChiralMultiplet → QouOperatorClass
  | .qL => .kinQL
  | .uRc => .kinUR
  | .dRc => .kinDR
  | .lL => .kinLL
  | .eRc => .kinER
  | .nuRc => .kinNuR

/-- Multiplet of a kinetic row; `none` for the other rows. -/
def multipletOfKin : QouOperatorClass → Option QouChiralMultiplet
  | .kinQL => some .qL
  | .kinUR => some .uRc
  | .kinDR => some .dRc
  | .kinLL => some .lL
  | .kinER => some .eRc
  | .kinNuR => some .nuRc
  | _ => none

theorem multipletOfKin_kinOfMultiplet (m : QouChiralMultiplet) :
    multipletOfKin (kinOfMultiplet m) = some m := by
  cases m <;> rfl

theorem kinOfMultiplet_injective : Function.Injective kinOfMultiplet := by
  intro a b h
  have := congrArg multipletOfKin h
  rw [multipletOfKin_kinOfMultiplet, multipletOfKin_kinOfMultiplet] at this
  exact Option.some.inj this

/-- The `(p, r)` exterior degrees read off the multi-index of a multiplet's row. -/
def degrees (m : QouChiralMultiplet) : ℕ × ℕ :=
  match operatorMultiIndex (kinOfMultiplet m) with
  | .fermionKin p r => (p, r)
  | _ => (0, 0)

/-- The component count of each multiplet is `dim (Λ^p W ⊗ Λ^r V)` with `dim W = 3`, `dim V = 2`. -/
theorem multipletDim_eq_choose (m : QouChiralMultiplet) :
    multipletDim m = Nat.choose 3 (degrees m).1 * Nat.choose 2 (degrees m).2 := by
  cases m <;> decide

/-- Every multiplet sits in even exterior degree. -/
theorem degrees_even (m : QouChiralMultiplet) : ((degrees m).1 + (degrees m).2) % 2 = 0 := by
  cases m <;> decide

/-- The degrees of the six multiplets are exactly the pairs `p ≤ 3`, `r ≤ 2` of even total degree. -/
theorem degrees_exhaust (p r : ℕ) :
    (p ≤ 3 ∧ r ≤ 2 ∧ (p + r) % 2 = 0) ↔ ∃ m, degrees m = (p, r) := by
  constructor
  · rintro ⟨hp, hr, he⟩
    interval_cases p <;> interval_cases r <;>
      first
        | omega
        | exact ⟨.qL, rfl⟩ | exact ⟨.uRc, rfl⟩ | exact ⟨.dRc, rfl⟩
        | exact ⟨.lL, rfl⟩ | exact ⟨.eRc, rfl⟩ | exact ⟨.nuRc, rfl⟩
  · rintro ⟨m, hm⟩
    cases m <;> simp only [degrees, kinOfMultiplet, operatorMultiIndex, Prod.mk.injEq] at hm <;>
      obtain ⟨rfl, rfl⟩ := hm <;> decide

/-- Graded count: `Λ^k K^5 = ⊕_{p+r=k} Λ^p W ⊗ Λ^r V` has dimension `C(5,k)`. -/
theorem graded_count (k : ℕ) :
    ∑ ij ∈ Finset.antidiagonal k, Nat.choose 3 ij.1 * Nat.choose 2 ij.2 = Nat.choose 5 k :=
  (Nat.add_choose_eq 3 2 k).symm

end QOU.StandardModel.Sm36FermionMultiplets
