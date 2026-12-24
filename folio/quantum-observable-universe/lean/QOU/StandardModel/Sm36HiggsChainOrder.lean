import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# SM-36 rows 22-23: Higgs monomials as h-order entries (chain Reading)

Issue #14066. A degree-`k` Higgs monomial `H^k` is read as the chain of `k` Higgs leg words `σ⁸`
on consecutive crossings (PR #14095; chain placement approved as an N-table row by the owner
2026-12-13). This is a **Reading**: the class `HiggsChainReading` carries it as a premise, no
instance. Only the **h-order** is derived: the connected part (product of the leg departures
`σ⁸ − 1`) of `k` legs starts at `h^k` with leading coefficient `4^k · σ₀σ₁⋯σ_{k-1}`.
Coefficients and couplings are NOT derived here; they stay on the Higgs class (premises of
PR #14095). Row 21 (`higgsSym 0`) is wired Conditionally via the covariant-derivative Reading below. No measured value is used.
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

/-! ## Row 21: the covariant kinetic term `|DH|²` (Conditional on a covariant-derivative Reading)

`CovariantHiggsReading` mirrors the part of `YukawaCovariantReading` (PR #14082) that is used here:
Hecke generators and the covariant derivative `D = J₂ − 1` (`J₂ = s₁ s₀ s₀ s₁`). The word of `D·H`
is `D` composed with the Higgs leg `s₀⁸ − 1` (choice of the crossing carrying the leg: `s₀`, as in
`H4D2` of #14082), and `|DH|²` is `(D·H)(D·H)`. Reading only; no instance. The coupling in front of
`D` is not carried (a scalar factor does not change divisibility). -/

class CovariantHiggsReading (S A : Type*) [CommRing S] [Ring A] [Algebra S A] where
  h : S
  s₀ : A
  s₁ : A
  rel₀ : s₀ * s₀ = 1 + h • s₀
  rel₁ : s₁ * s₁ = 1 + h • s₁
  covD : A
  covD_eq : covD = s₁ * s₀ * s₀ * s₁ - 1

/-- The word of `D·H`. -/
def dhWord [R : CovariantHiggsReading S A] : A := R.covD * (R.s₀ ^ 8 - 1)

/-- The word of `|DH|²`. -/
def dhSquaredWord [R : CovariantHiggsReading S A] : A := dhWord (R := R) * dhWord (R := R)

theorem dhWord_dvd [R : CovariantHiggsReading S A] :
    ∃ x : A, dhWord (R := R) = R.h ^ 2 • x := by
  have hD : R.covD = R.h • (R.s₁ + R.s₁ * R.s₀ * R.s₁) := by
    rw [R.covD_eq]
    calc R.s₁ * R.s₀ * R.s₀ * R.s₁ - 1
        = R.s₁ * (R.s₀ * R.s₀) * R.s₁ - 1 := by noncomm_ring
      _ = R.s₁ * (1 + R.h • R.s₀) * R.s₁ - 1 := by rw [R.rel₀]
      _ = R.h • (R.s₁ * R.s₀ * R.s₁) + (R.s₁ * R.s₁ - 1) := by
          simp only [mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc]; abel
      _ = R.h • (R.s₁ + R.s₁ * R.s₀ * R.s₁) := by
          rw [R.rel₁, smul_add]; abel
  obtain ⟨c, hc⟩ := leg_departure R.h R.s₀ R.rel₀
  refine ⟨(R.s₁ + R.s₁ * R.s₀ * R.s₁) * ((4 : S) • R.s₀ + R.h • c), ?_⟩
  unfold dhWord
  rw [hD, hc]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, pow_two]

/-- `|DH|²` is divisible by `h⁴`: lower bound on the h-order of row 21. -/
theorem dhSquared_dvd [R : CovariantHiggsReading S A] :
    ∃ x : A, dhSquaredWord (R := R) = R.h ^ 4 • x := by
  obtain ⟨x, hx⟩ := dhWord_dvd (R := R)
  refine ⟨x * x, ?_⟩
  unfold dhSquaredWord
  rw [hx]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1; ring

def row21Word [R : CovariantHiggsReading S A] (c : QouOperatorClass) : Option A :=
  match operatorMultiIndex c with
  | .higgsSym 0 => some (dhSquaredWord (R := R))
  | _ => none

theorem row21_word [R : CovariantHiggsReading S A] :
    row21Word (R := R) .higgsCovariantKinetic = some (dhSquaredWord (R := R)) := rfl

end QOU.StandardModel.Sm36HiggsChainOrder
