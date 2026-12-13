import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module

/-!
# SM-36 rows 22-23: Higgs monomials as h-order entries (chain Reading)

Issue #14066. A degree-`k` Higgs monomial `H^k` is read as the chain of `k` Higgs leg words `σ⁸`
on consecutive crossings (PR #14095; chain placement approved as an N-table row by the owner
2026-12-13). This is a **Reading**: the class `HiggsChainReading` carries it as a premise, no
instance. Only the **h-order** is derived: the connected part (product of the leg departures
`σ⁸ − 1`) of `k` legs starts at `h^k` with leading coefficient `4^k · σ₀σ₁⋯σ_{k-1}`.
Coefficients and couplings are NOT derived here; they stay on the Higgs class (premises of
PR #14095). Row 21 (`higgsSym 0`, covariant kinetic) is not wired: the `D·H` word is not
computed. No measured value is used.
-/

namespace QOU.StandardModel.Sm36HiggsChainOrder

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Premise (Reading): Hecke generators on consecutive crossings. -/
class HiggsChainReading (S A : Type*) [CommRing S] [Ring A] [Algebra S A] where
  h : S
  s : ℕ → A
  rel : ∀ i, s i * s i = 1 + h • s i

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

theorem even_power_departure (h : S) (x : A) (hx : x * x = 1 + h • x) (k : ℕ) :
    ∃ c : A, (x * x) ^ k = 1 + h • ((k : S) • x + h • c) := by
  induction k with
  | zero => exact ⟨0, by simp⟩
  | succ k ih =>
    obtain ⟨c, hc⟩ := ih
    refine ⟨c + ((k : S) • x + h • c) * x, ?_⟩
    rw [pow_succ, hc, hx]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul, mul_one,
      one_mul, Nat.cast_succ, add_smul, one_smul]
    module

theorem leg_departure (h : S) (x : A) (hx : x * x = 1 + h • x) :
    ∃ c : A, x ^ 8 - 1 = h • ((4 : S) • x + h • c) := by
  obtain ⟨c, hc⟩ := even_power_departure h x hx 4
  refine ⟨c, ?_⟩
  have : x ^ 8 = (x * x) ^ 4 := by rw [← sq, ← pow_mul]
  rw [this, hc]
  simp

/-- Product of leg departures over a list of crossing indices: order `h^length`. -/
theorem chain_order [R : HiggsChainReading S A] (l : List ℕ) :
    ∃ r : A, (l.map (fun i => R.s i ^ 8 - 1)).prod
      = R.h ^ l.length • ((4 : S) ^ l.length • (l.map R.s).prod) + R.h ^ (l.length + 1) • r := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons i l ih =>
    obtain ⟨r, hr⟩ := ih
    obtain ⟨c, hc⟩ := leg_departure R.h (R.s i) (R.rel i)
    refine ⟨((4 : S) ^ l.length) • (c * (l.map R.s).prod) +
      (4 : S) • (R.s i * r) + R.h • (c * r), ?_⟩
    simp only [List.map_cons, List.prod_cons, List.length_cons]
    rw [hc, hr]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
    module

/-- Chain of `d` consecutive Higgs legs. -/
theorem chain_order_range [R : HiggsChainReading S A] (d : ℕ) :
    ∃ r : A, ((List.range d).map (fun i => R.s i ^ 8 - 1)).prod
      = R.h ^ d • ((4 : S) ^ d • ((List.range d).map R.s).prod) + R.h ^ (d + 1) • r := by
  simpa using chain_order (R := R) (List.range d)

/-- Higgs-sector rows wired: degree 2 (quadratic mass) and degree 4 (quartic). -/
def rowDegree (c : QouOperatorClass) : Option ℕ :=
  match operatorMultiIndex c with
  | .higgsSym (d + 1) => some (d + 1)
  | _ => none

theorem row22_degree : rowDegree .higgsQuadraticMass = some 2 := rfl
theorem row23_degree : rowDegree .higgsQuarticPotential = some 4 := rfl
theorem row21_unwired : rowDegree .higgsCovariantKinetic = none := rfl

end QOU.StandardModel.Sm36HiggsChainOrder
