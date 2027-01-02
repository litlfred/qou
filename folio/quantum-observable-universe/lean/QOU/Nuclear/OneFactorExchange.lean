import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# One exchange factor for every antisymmetric pair, and the braid relation

Thread "Derive the 12 in the proton mass formula", 2027-01-02. Audit:
`docs/audits/2027-01-02-one-factor-exchange.md`.

The reason the paper gives for N71 (`def:nuclear-isospin`) and for one `q` in S0 (`rem:sm-axioms-account`) is
that a pair antisymmetric as a whole picks up one factor in an exchange. With the product of the label crossings,
`SpinCrossingRatio.three_labels` shows that for colour, isospin and spin this fails unless `q⁴ = 1`. Here the
product is dropped. An exchange that commutes with the quantum symmetry of each label separately acts on a pair of
strands by one number on each of the eight sectors (antisymmetric `A` or symmetric `S` in each label), because those
sectors are simple and pairwise distinct. The rule fixes the number on the four sectors antisymmetric as a whole
(`AAA, ASS, SAS, SSA`), normalised to `1`. It leaves the numbers `bSSS, bAAS, bASA, bSAA` on the other four free.

Three strands decompose, for each label, into the irreducible modules of `H₃`: trivial (the generator acts by the
antisymmetric factor), sign, and the two-dimensional reduced Burau module. A block is a product of one module per
label. The sector projectors are cleared of their denominators `1 + q^{±2}`, and spin's generator is scaled by `q²`.
The braid relation is homogeneous, so scaling does not affect it. Colour and isospin have ratio `q²`, spin `q⁻²`.

* `b1_values` … `b4_values`: on a block with one two-dimensional label, each free number is `1`, `-q²` or `-q⁻²`.
* `p1_*` … `p4_*`: on blocks with two two-dimensional labels, two free numbers cannot be `1` and not `1`, nor
  both `-q²`, nor both `-q⁻²`.
* `only_scalar`: so all four are `1` and the exchange is the identity, when `q`, `q² + 1`, `q⁴ + q² + 1` and `q² - 1`
  are not zero in a domain, for example for real `q > 0`, `q ≠ 1`. No exchange that keeps each label's symmetry
  gives one factor to every pair antisymmetric as a whole and satisfies the braid relation, other than a scalar.

With two labels the same question has the product crossing as an answer, with spin of the inverse ratio
(`SpinCrossingRatio.singlet_pair`). It is the third label that leaves only the scalar.
-/

set_option autoImplicit false

namespace QOU.Nuclear.OneFactorExchange

variable {R : Type*} [CommRing R]

/-- Composition of operators given by their entries. -/
def comp {n : ℕ} (A B : Fin n → Fin n → R) : Fin n → Fin n → R := fun i j => ∑ k, A i k * B k j

/-- Block `b1`, generator one. -/
def b1One (q bAAS : R) : Fin 2 → Fin 2 → R
  | 0, 0 => bAAS*q^6 + 3*bAAS*q^4 + 3*bAAS*q^2 + bAAS
  | 0, 1 => -bAAS*q^6 - 2*bAAS*q^4 - bAAS*q^2 + q^6 + 2*q^4 + q^2
  | 1, 0 => 0
  | 1, 1 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `b1`, generator two. -/
def b1Two (q bAAS : R) : Fin 2 → Fin 2 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => 0
  | 1, 0 => -bAAS*q^4 - 2*bAAS*q^2 - bAAS + q^4 + 2*q^2 + 1
  | 1, 1 => bAAS*q^6 + 3*bAAS*q^4 + 3*bAAS*q^2 + bAAS

/-- Block `b2`, generator one. -/
def b2One (q bASA : R) : Fin 2 → Fin 2 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => bASA*q^6 + 2*bASA*q^4 + bASA*q^2 - q^6 - 2*q^4 - q^2
  | 1, 0 => 0
  | 1, 1 => bASA*q^6 + 3*bASA*q^4 + 3*bASA*q^2 + bASA

/-- Block `b2`, generator two. -/
def b2Two (q bASA : R) : Fin 2 → Fin 2 → R
  | 0, 0 => bASA*q^6 + 3*bASA*q^4 + 3*bASA*q^2 + bASA
  | 0, 1 => 0
  | 1, 0 => bASA*q^4 + 2*bASA*q^2 + bASA - q^4 - 2*q^2 - 1
  | 1, 1 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `b3`, generator one. -/
def b3One (q bSAA : R) : Fin 2 → Fin 2 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => bSAA*q^6 + 2*bSAA*q^4 + bSAA*q^2 - q^6 - 2*q^4 - q^2
  | 1, 0 => 0
  | 1, 1 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA

/-- Block `b3`, generator two. -/
def b3Two (q bSAA : R) : Fin 2 → Fin 2 → R
  | 0, 0 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA
  | 0, 1 => 0
  | 1, 0 => bSAA*q^4 + 2*bSAA*q^2 + bSAA - q^4 - 2*q^2 - 1
  | 1, 1 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `b4`, generator one. -/
def b4One (q bSSS : R) : Fin 2 → Fin 2 → R
  | 0, 0 => bSSS*q^6 + 3*bSSS*q^4 + 3*bSSS*q^2 + bSSS
  | 0, 1 => -bSSS*q^6 - 2*bSSS*q^4 - bSSS*q^2 + q^6 + 2*q^4 + q^2
  | 1, 0 => 0
  | 1, 1 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `b4`, generator two. -/
def b4Two (q bSSS : R) : Fin 2 → Fin 2 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => 0
  | 1, 0 => -bSSS*q^4 - 2*bSSS*q^2 - bSSS + q^4 + 2*q^2 + 1
  | 1, 1 => bSSS*q^6 + 3*bSSS*q^4 + 3*bSSS*q^2 + bSSS

/-- Block `p1`, generator one. -/
def p1One (q bAAS bASA : R) : Fin 4 → Fin 4 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => bASA*q^6 + 2*bASA*q^4 + bASA*q^2 - q^6 - 2*q^4 - q^2
  | 0, 2 => bAAS*q^4 + 2*bAAS*q^2 + bAAS - q^4 - 2*q^2 - 1
  | 0, 3 => -bAAS*q^4 - bAAS*q^2 - bASA*q^4 - bASA*q^2 + 2*q^4 + 2*q^2
  | 1, 0 => 0
  | 1, 1 => bASA*q^6 + 3*bASA*q^4 + 3*bASA*q^2 + bASA
  | 1, 2 => 0
  | 1, 3 => -bASA*q^4 - 2*bASA*q^2 - bASA + q^4 + 2*q^2 + 1
  | 2, 0 => 0
  | 2, 1 => 0
  | 2, 2 => bAAS*q^6 + 3*bAAS*q^4 + 3*bAAS*q^2 + bAAS
  | 2, 3 => -bAAS*q^6 - 2*bAAS*q^4 - bAAS*q^2 + q^6 + 2*q^4 + q^2
  | 3, 0 => 0
  | 3, 1 => 0
  | 3, 2 => 0
  | 3, 3 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `p1`, generator two. -/
def p1Two (q bAAS bASA : R) : Fin 4 → Fin 4 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => 0
  | 0, 2 => 0
  | 0, 3 => 0
  | 1, 0 => -bAAS*q^4 - 2*bAAS*q^2 - bAAS + q^4 + 2*q^2 + 1
  | 1, 1 => bAAS*q^6 + 3*bAAS*q^4 + 3*bAAS*q^2 + bAAS
  | 1, 2 => 0
  | 1, 3 => 0
  | 2, 0 => -bASA*q^6 - 2*bASA*q^4 - bASA*q^2 + q^6 + 2*q^4 + q^2
  | 2, 1 => 0
  | 2, 2 => bASA*q^6 + 3*bASA*q^4 + 3*bASA*q^2 + bASA
  | 2, 3 => 0
  | 3, 0 => -bAAS*q^4 - bAAS*q^2 - bASA*q^4 - bASA*q^2 + 2*q^4 + 2*q^2
  | 3, 1 => bAAS*q^6 + 2*bAAS*q^4 + bAAS*q^2 - q^6 - 2*q^4 - q^2
  | 3, 2 => bASA*q^4 + 2*bASA*q^2 + bASA - q^4 - 2*q^2 - 1
  | 3, 3 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `p2`, generator one. -/
def p2One (q bAAS bSAA : R) : Fin 4 → Fin 4 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => bSAA*q^6 + 2*bSAA*q^4 + bSAA*q^2 - q^6 - 2*q^4 - q^2
  | 0, 2 => bAAS*q^4 + 2*bAAS*q^2 + bAAS - q^4 - 2*q^2 - 1
  | 0, 3 => -bAAS*q^4 - bAAS*q^2 - bSAA*q^4 - bSAA*q^2 + 2*q^4 + 2*q^2
  | 1, 0 => 0
  | 1, 1 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA
  | 1, 2 => 0
  | 1, 3 => -bSAA*q^4 - 2*bSAA*q^2 - bSAA + q^4 + 2*q^2 + 1
  | 2, 0 => 0
  | 2, 1 => 0
  | 2, 2 => bAAS*q^6 + 3*bAAS*q^4 + 3*bAAS*q^2 + bAAS
  | 2, 3 => -bAAS*q^6 - 2*bAAS*q^4 - bAAS*q^2 + q^6 + 2*q^4 + q^2
  | 3, 0 => 0
  | 3, 1 => 0
  | 3, 2 => 0
  | 3, 3 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `p2`, generator two. -/
def p2Two (q bAAS bSAA : R) : Fin 4 → Fin 4 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => 0
  | 0, 2 => 0
  | 0, 3 => 0
  | 1, 0 => -bAAS*q^4 - 2*bAAS*q^2 - bAAS + q^4 + 2*q^2 + 1
  | 1, 1 => bAAS*q^6 + 3*bAAS*q^4 + 3*bAAS*q^2 + bAAS
  | 1, 2 => 0
  | 1, 3 => 0
  | 2, 0 => -bSAA*q^6 - 2*bSAA*q^4 - bSAA*q^2 + q^6 + 2*q^4 + q^2
  | 2, 1 => 0
  | 2, 2 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA
  | 2, 3 => 0
  | 3, 0 => -bAAS*q^4 - bAAS*q^2 - bSAA*q^4 - bSAA*q^2 + 2*q^4 + 2*q^2
  | 3, 1 => bAAS*q^6 + 2*bAAS*q^4 + bAAS*q^2 - q^6 - 2*q^4 - q^2
  | 3, 2 => bSAA*q^4 + 2*bSAA*q^2 + bSAA - q^4 - 2*q^2 - 1
  | 3, 3 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `p3`, generator one. -/
def p3One (q bASA bSAA : R) : Fin 4 → Fin 4 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => bSAA*q^4 + 2*bSAA*q^2 + bSAA - q^4 - 2*q^2 - 1
  | 0, 2 => bASA*q^4 + 2*bASA*q^2 + bASA - q^4 - 2*q^2 - 1
  | 0, 3 => -bASA*q^2 - bASA - bSAA*q^2 - bSAA + 2*q^2 + 2
  | 1, 0 => 0
  | 1, 1 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA
  | 1, 2 => 0
  | 1, 3 => -bSAA*q^4 - 2*bSAA*q^2 - bSAA + q^4 + 2*q^2 + 1
  | 2, 0 => 0
  | 2, 1 => 0
  | 2, 2 => bASA*q^6 + 3*bASA*q^4 + 3*bASA*q^2 + bASA
  | 2, 3 => -bASA*q^4 - 2*bASA*q^2 - bASA + q^4 + 2*q^2 + 1
  | 3, 0 => 0
  | 3, 1 => 0
  | 3, 2 => 0
  | 3, 3 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `p3`, generator two. -/
def p3Two (q bASA bSAA : R) : Fin 4 → Fin 4 → R
  | 0, 0 => q^6 + 3*q^4 + 3*q^2 + 1
  | 0, 1 => 0
  | 0, 2 => 0
  | 0, 3 => 0
  | 1, 0 => -bASA*q^6 - 2*bASA*q^4 - bASA*q^2 + q^6 + 2*q^4 + q^2
  | 1, 1 => bASA*q^6 + 3*bASA*q^4 + 3*bASA*q^2 + bASA
  | 1, 2 => 0
  | 1, 3 => 0
  | 2, 0 => -bSAA*q^6 - 2*bSAA*q^4 - bSAA*q^2 + q^6 + 2*q^4 + q^2
  | 2, 1 => 0
  | 2, 2 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA
  | 2, 3 => 0
  | 3, 0 => -bASA*q^6 - bASA*q^4 - bSAA*q^6 - bSAA*q^4 + 2*q^6 + 2*q^4
  | 3, 1 => bASA*q^6 + 2*bASA*q^4 + bASA*q^2 - q^6 - 2*q^4 - q^2
  | 3, 2 => bSAA*q^6 + 2*bSAA*q^4 + bSAA*q^2 - q^6 - 2*q^4 - q^2
  | 3, 3 => q^6 + 3*q^4 + 3*q^2 + 1

/-- Block `p4`, generator one. -/
def p4One (q bSAA bSSS : R) : Fin 4 → Fin 4 → R
  | 0, 0 => bSSS*q^6 + 3*bSSS*q^4 + 3*bSSS*q^2 + bSSS
  | 0, 1 => -bSSS*q^6 - 2*bSSS*q^4 - bSSS*q^2 + q^6 + 2*q^4 + q^2
  | 0, 2 => -bSSS*q^4 - 2*bSSS*q^2 - bSSS + q^4 + 2*q^2 + 1
  | 0, 3 => bSAA*q^4 + bSAA*q^2 + bSSS*q^4 + bSSS*q^2 - 2*q^4 - 2*q^2
  | 1, 0 => 0
  | 1, 1 => q^6 + 3*q^4 + 3*q^2 + 1
  | 1, 2 => 0
  | 1, 3 => bSAA*q^4 + 2*bSAA*q^2 + bSAA - q^4 - 2*q^2 - 1
  | 2, 0 => 0
  | 2, 1 => 0
  | 2, 2 => q^6 + 3*q^4 + 3*q^2 + 1
  | 2, 3 => bSAA*q^6 + 2*bSAA*q^4 + bSAA*q^2 - q^6 - 2*q^4 - q^2
  | 3, 0 => 0
  | 3, 1 => 0
  | 3, 2 => 0
  | 3, 3 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA

/-- Block `p4`, generator two. -/
def p4Two (q bSAA bSSS : R) : Fin 4 → Fin 4 → R
  | 0, 0 => bSAA*q^6 + 3*bSAA*q^4 + 3*bSAA*q^2 + bSAA
  | 0, 1 => 0
  | 0, 2 => 0
  | 0, 3 => 0
  | 1, 0 => bSAA*q^4 + 2*bSAA*q^2 + bSAA - q^4 - 2*q^2 - 1
  | 1, 1 => q^6 + 3*q^4 + 3*q^2 + 1
  | 1, 2 => 0
  | 1, 3 => 0
  | 2, 0 => bSAA*q^6 + 2*bSAA*q^4 + bSAA*q^2 - q^6 - 2*q^4 - q^2
  | 2, 1 => 0
  | 2, 2 => q^6 + 3*q^4 + 3*q^2 + 1
  | 2, 3 => 0
  | 3, 0 => bSAA*q^4 + bSAA*q^2 + bSSS*q^4 + bSSS*q^2 - 2*q^4 - 2*q^2
  | 3, 1 => -bSSS*q^6 - 2*bSSS*q^4 - bSSS*q^2 + q^6 + 2*q^4 + q^2
  | 3, 2 => -bSSS*q^4 - 2*bSSS*q^2 - bSSS + q^4 + 2*q^2 + 1
  | 3, 3 => bSSS*q^6 + 3*bSSS*q^4 + 3*bSSS*q^2 + bSSS

theorem b1_values {q bAAS : R} (h : comp (comp (b1One q bAAS) (b1Two q bAAS)) (b1One q bAAS) = comp (comp (b1Two q bAAS) (b1One q bAAS)) (b1Two q bAAS)) :
    (bAAS - 1) * (bAAS + q ^ 2) * (q ^ 2 * bAAS + 1) * (q ^ 2 + 1) ^ 7 = 0 := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_two, b1One, b1Two] at e
  linear_combination (1) * e

theorem b2_values {q bASA : R} (h : comp (comp (b2One q bASA) (b2Two q bASA)) (b2One q bASA) = comp (comp (b2Two q bASA) (b2One q bASA)) (b2Two q bASA)) :
    (bASA - 1) * (bASA + q ^ 2) * (q ^ 2 * bASA + 1) * (q ^ 2 + 1) ^ 7 = 0 := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_two, b2One, b2Two] at e
  linear_combination (-1) * e

theorem b3_values {q bSAA : R} (h : comp (comp (b3One q bSAA) (b3Two q bSAA)) (b3One q bSAA) = comp (comp (b3Two q bSAA) (b3One q bSAA)) (b3Two q bSAA)) :
    (bSAA - 1) * (bSAA + q ^ 2) * (q ^ 2 * bSAA + 1) * (q ^ 2 + 1) ^ 7 = 0 := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_two, b3One, b3Two] at e
  linear_combination (-1) * e

theorem b4_values {q bSSS : R} (h : comp (comp (b4One q bSSS) (b4Two q bSSS)) (b4One q bSSS) = comp (comp (b4Two q bSSS) (b4One q bSSS)) (b4Two q bSSS)) :
    (bSSS - 1) * (bSSS + q ^ 2) * (q ^ 2 * bSSS + 1) * (q ^ 2 + 1) ^ 7 = 0 := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_two, b4One, b4Two] at e
  linear_combination (1) * e

theorem p1_one_up {q bAAS bASA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p1One q bAAS bASA) (p1Two q bAAS bASA)) (p1One q bAAS bASA) = comp (comp (p1Two q bAAS bASA) (p1One q bAAS bASA)) (p1Two q bAAS bASA)) (hx : bAAS - 1 = 0) (hy : bASA + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p1One, p1Two] at e
  have r : (1 : R) * (q ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bAAS*bASA*q^16 - 5*bAAS*bASA*q^14 - 11*bAAS*bASA*q^12 - 14*bAAS*bASA*q^10 - 11*bAAS*bASA*q^8 - 5*bAAS*bASA*q^6 - bAAS*bASA*q^4 + bAAS*q^16 + 5*bAAS*q^14 + 11*bAAS*q^12 + 14*bAAS*q^10 + 11*bAAS*q^8 + 5*bAAS*q^6 + bAAS*q^4 + bASA^2*q^18 + 5*bASA^2*q^16 + 12*bASA^2*q^14 + 19*bASA^2*q^12 + 22*bASA^2*q^10 + 19*bASA^2*q^8 + 12*bASA^2*q^6 + 5*bASA^2*q^4 + bASA^2*q^2 - 2*bASA*q^18 - 9*bASA*q^16 - 19*bASA*q^14 - 27*bASA*q^12 - 30*bASA*q^10 - 27*bASA*q^8 - 19*bASA*q^6 - 9*bASA*q^4 - 2*bASA*q^2 + q^18 + 4*q^16 + 7*q^14 + 8*q^12 + 8*q^10 + 8*q^8 + 7*q^6 + 4*q^4 + q^2)) * hx - (bASA^2*q^14 + 4*bASA^2*q^12 + 6*bASA^2*q^10 + 4*bASA^2*q^8 + bASA^2*q^6 + bASA*q^18 + 7*bASA*q^16 + 21*bASA*q^14 + 38*bASA*q^12 + 48*bASA*q^10 + 43*bASA*q^8 + 25*bASA*q^6 + 8*bASA*q^4 + bASA*q^2 - q^20 - 8*q^18 - 29*q^16 - 63*q^14 - 92*q^12 - 95*q^10 - 69*q^8 - 33*q^6 - 9*q^4 - q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p1_one_dn {q bAAS bASA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p1One q bAAS bASA) (p1Two q bAAS bASA)) (p1One q bAAS bASA) = comp (comp (p1Two q bAAS bASA) (p1One q bAAS bASA)) (p1Two q bAAS bASA)) (hx : bAAS - 1 = 0) (hy : q ^ 2 * bASA + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p1One, p1Two] at e
  have r : (1 : R) * (q ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 6 * (-bAAS*bASA*q^16 - 5*bAAS*bASA*q^14 - 11*bAAS*bASA*q^12 - 14*bAAS*bASA*q^10 - 11*bAAS*bASA*q^8 - 5*bAAS*bASA*q^6 - bAAS*bASA*q^4 + bAAS*q^16 + 5*bAAS*q^14 + 11*bAAS*q^12 + 14*bAAS*q^10 + 11*bAAS*q^8 + 5*bAAS*q^6 + bAAS*q^4 + bASA^2*q^18 + 5*bASA^2*q^16 + 12*bASA^2*q^14 + 19*bASA^2*q^12 + 22*bASA^2*q^10 + 19*bASA^2*q^8 + 12*bASA^2*q^6 + 5*bASA^2*q^4 + bASA^2*q^2 - 2*bASA*q^18 - 9*bASA*q^16 - 19*bASA*q^14 - 27*bASA*q^12 - 30*bASA*q^10 - 27*bASA*q^8 - 19*bASA*q^6 - 9*bASA*q^4 - 2*bASA*q^2 + q^18 + 4*q^16 + 7*q^14 + 8*q^12 + 8*q^10 + 8*q^8 + 7*q^6 + 4*q^4 + q^2)) * hx - (bASA^2*q^18 + 4*bASA^2*q^16 + 6*bASA^2*q^14 + 4*bASA^2*q^12 + bASA^2*q^10 + bASA*q^22 + 8*bASA*q^20 + 25*bASA*q^18 + 43*bASA*q^16 + 48*bASA*q^14 + 38*bASA*q^12 + 21*bASA*q^10 + 7*bASA*q^8 + bASA*q^6 - q^22 - 9*q^20 - 33*q^18 - 69*q^16 - 95*q^14 - 92*q^12 - 63*q^10 - 29*q^8 - 8*q^6 - q^4) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p1_up_one {q bAAS bASA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p1One q bAAS bASA) (p1Two q bAAS bASA)) (p1One q bAAS bASA) = comp (comp (p1Two q bAAS bASA) (p1One q bAAS bASA)) (p1Two q bAAS bASA)) (hx : bAAS + q ^ 2 = 0) (hy : bASA - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 2
  simp only [comp, Fin.sum_univ_four, p1One, p1Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (bAAS^2*q^12 + 4*bAAS^2*q^10 + 6*bAAS^2*q^8 + 4*bAAS^2*q^6 + bAAS^2*q^4 + bAAS*bASA*q^16 + 5*bAAS*bASA*q^14 + 12*bAAS*bASA*q^12 + 19*bAAS*bASA*q^10 + 22*bAAS*bASA*q^8 + 19*bAAS*bASA*q^6 + 12*bAAS*bASA*q^4 + 5*bAAS*bASA*q^2 + bAAS*bASA + 2*bAAS*q^14 + 9*bAAS*q^12 + 19*bAAS*q^10 + 26*bAAS*q^8 + 24*bAAS*q^6 + 13*bAAS*q^4 + 3*bAAS*q^2 - bASA^2*q^14 - 5*bASA^2*q^12 - 11*bASA^2*q^10 - 14*bASA^2*q^8 - 11*bASA^2*q^6 - 5*bASA^2*q^4 - bASA^2*q^2 - bASA*q^18 - 7*bASA*q^16 - 20*bASA*q^14 - 33*bASA*q^12 - 38*bASA*q^10 - 35*bASA*q^8 - 28*bASA*q^6 - 19*bASA*q^4 - 9*bASA*q^2 - 2*bASA - q^16 - 8*q^14 - 25*q^12 - 43*q^10 - 46*q^8 - 30*q^6 - 9*q^4 + q^2 + 1)) * hx - (bASA*q^16 + 6*bASA*q^14 + 16*bASA*q^12 + 25*bASA*q^10 + 25*bASA*q^8 + 16*bASA*q^6 + 6*bASA*q^4 + bASA*q^2 + q^20 + 7*q^18 + 22*q^16 + 42*q^14 + 56*q^12 + 57*q^10 + 47*q^8 + 32*q^6 + 17*q^4 + 6*q^2 + 1) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p1_dn_one {q bAAS bASA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p1One q bAAS bASA) (p1Two q bAAS bASA)) (p1One q bAAS bASA) = comp (comp (p1Two q bAAS bASA) (p1One q bAAS bASA)) (p1Two q bAAS bASA)) (hx : q ^ 2 * bAAS + 1 = 0) (hy : bASA - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 2
  simp only [comp, Fin.sum_univ_four, p1One, p1Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 0 * (bAAS^2*q^16 + 4*bAAS^2*q^14 + 6*bAAS^2*q^12 + 4*bAAS^2*q^10 + bAAS^2*q^8 + bAAS*bASA*q^20 + 5*bAAS*bASA*q^18 + 12*bAAS*bASA*q^16 + 19*bAAS*bASA*q^14 + 22*bAAS*bASA*q^12 + 19*bAAS*bASA*q^10 + 12*bAAS*bASA*q^8 + 5*bAAS*bASA*q^6 + bAAS*bASA*q^4 + 3*bAAS*q^18 + 13*bAAS*q^16 + 24*bAAS*q^14 + 26*bAAS*q^12 + 19*bAAS*q^10 + 9*bAAS*q^8 + 2*bAAS*q^6 - bASA^2*q^18 - 5*bASA^2*q^16 - 11*bASA^2*q^14 - 14*bASA^2*q^12 - 11*bASA^2*q^10 - 5*bASA^2*q^8 - bASA^2*q^6 - 2*bASA*q^20 - 9*bASA*q^18 - 19*bASA*q^16 - 28*bASA*q^14 - 35*bASA*q^12 - 38*bASA*q^10 - 33*bASA*q^8 - 20*bASA*q^6 - 7*bASA*q^4 - bASA*q^2 + q^20 + q^18 - 9*q^16 - 30*q^14 - 46*q^12 - 43*q^10 - 25*q^8 - 8*q^6 - q^4)) * hx - (bASA*q^20 + 6*bASA*q^18 + 16*bASA*q^16 + 25*bASA*q^14 + 25*bASA*q^12 + 16*bASA*q^10 + 6*bASA*q^8 + bASA*q^6 + q^22 + 6*q^20 + 17*q^18 + 32*q^16 + 47*q^14 + 57*q^12 + 56*q^10 + 42*q^8 + 22*q^6 + 7*q^4 + q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p1_up_up {q bAAS bASA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p1One q bAAS bASA) (p1Two q bAAS bASA)) (p1One q bAAS bASA) = comp (comp (p1Two q bAAS bASA) (p1One q bAAS bASA)) (p1Two q bAAS bASA)) (hx : bAAS + q ^ 2 = 0) (hy : bASA + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p1One, p1Two] at e
  have r : (-1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bAAS*bASA*q^16 - 5*bAAS*bASA*q^14 - 11*bAAS*bASA*q^12 - 14*bAAS*bASA*q^10 - 11*bAAS*bASA*q^8 - 5*bAAS*bASA*q^6 - bAAS*bASA*q^4 + bAAS*q^16 + 5*bAAS*q^14 + 11*bAAS*q^12 + 14*bAAS*q^10 + 11*bAAS*q^8 + 5*bAAS*q^6 + bAAS*q^4 + bASA^2*q^18 + 5*bASA^2*q^16 + 12*bASA^2*q^14 + 19*bASA^2*q^12 + 22*bASA^2*q^10 + 19*bASA^2*q^8 + 12*bASA^2*q^6 + 5*bASA^2*q^4 + bASA^2*q^2 - bASA*q^18 - 3*bASA*q^16 - 3*bASA*q^14 - 2*bASA*q^12 - 5*bASA*q^10 - 11*bASA*q^8 - 13*bASA*q^6 - 8*bASA*q^4 - 2*bASA*q^2 - 2*q^16 - 9*q^14 - 17*q^12 - 17*q^10 - 8*q^8 + q^6 + 3*q^4 + q^2)) * hx - (bASA^2*q^14 + 4*bASA^2*q^12 + 6*bASA^2*q^10 + 4*bASA^2*q^8 + bASA^2*q^6 - bASA*q^20 - 5*bASA*q^18 - 10*bASA*q^16 - 10*bASA*q^14 - 3*bASA*q^12 + 7*bASA*q^10 + 12*bASA*q^8 + 8*bASA*q^6 + 2*bASA*q^4 + q^22 + 6*q^20 + 14*q^18 + 14*q^16 - q^14 - 19*q^12 - 23*q^10 - 12*q^8 + 3*q^4 + q^2) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem p1_dn_dn {q bAAS bASA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p1One q bAAS bASA) (p1Two q bAAS bASA)) (p1One q bAAS bASA) = comp (comp (p1Two q bAAS bASA) (p1One q bAAS bASA)) (p1Two q bAAS bASA)) (hx : q ^ 2 * bAAS + 1 = 0) (hy : q ^ 2 * bASA + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p1One, p1Two] at e
  have r : (-1 : R) * (q ^ 6 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 10) * e - (q ^ 6 * (-bAAS*bASA*q^18 - 5*bAAS*bASA*q^16 - 11*bAAS*bASA*q^14 - 14*bAAS*bASA*q^12 - 11*bAAS*bASA*q^10 - 5*bAAS*bASA*q^8 - bAAS*bASA*q^6 + bAAS*q^18 + 5*bAAS*q^16 + 11*bAAS*q^14 + 14*bAAS*q^12 + 11*bAAS*q^10 + 5*bAAS*q^8 + bAAS*q^6 + bASA^2*q^20 + 5*bASA^2*q^18 + 12*bASA^2*q^16 + 19*bASA^2*q^14 + 22*bASA^2*q^12 + 19*bASA^2*q^10 + 12*bASA^2*q^8 + 5*bASA^2*q^6 + bASA^2*q^4 - 2*bASA*q^20 - 8*bASA*q^18 - 13*bASA*q^16 - 11*bASA*q^14 - 5*bASA*q^12 - 2*bASA*q^10 - 3*bASA*q^8 - 3*bASA*q^6 - bASA*q^4 + q^20 + 3*q^18 + q^16 - 8*q^14 - 17*q^12 - 17*q^10 - 9*q^8 - 2*q^6)) * hx - (bASA^2*q^22 + 4*bASA^2*q^20 + 6*bASA^2*q^18 + 4*bASA^2*q^16 + bASA^2*q^14 + 2*bASA*q^24 + 8*bASA*q^22 + 12*bASA*q^20 + 7*bASA*q^18 - 3*bASA*q^16 - 10*bASA*q^14 - 10*bASA*q^12 - 5*bASA*q^10 - bASA*q^8 + q^26 + 3*q^24 - 12*q^20 - 23*q^18 - 19*q^16 - q^14 + 14*q^12 + 14*q^10 + 6*q^8 + q^6) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem p2_one_up {q bAAS bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p2One q bAAS bSAA) (p2Two q bAAS bSAA)) (p2One q bAAS bSAA) = comp (comp (p2Two q bAAS bSAA) (p2One q bAAS bSAA)) (p2Two q bAAS bSAA)) (hx : bAAS - 1 = 0) (hy : bSAA + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p2One, p2Two] at e
  have r : (1 : R) * (q ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bAAS*bSAA*q^16 - 5*bAAS*bSAA*q^14 - 11*bAAS*bSAA*q^12 - 14*bAAS*bSAA*q^10 - 11*bAAS*bSAA*q^8 - 5*bAAS*bSAA*q^6 - bAAS*bSAA*q^4 + bAAS*q^16 + 5*bAAS*q^14 + 11*bAAS*q^12 + 14*bAAS*q^10 + 11*bAAS*q^8 + 5*bAAS*q^6 + bAAS*q^4 + bSAA^2*q^18 + 5*bSAA^2*q^16 + 12*bSAA^2*q^14 + 19*bSAA^2*q^12 + 22*bSAA^2*q^10 + 19*bSAA^2*q^8 + 12*bSAA^2*q^6 + 5*bSAA^2*q^4 + bSAA^2*q^2 - 2*bSAA*q^18 - 9*bSAA*q^16 - 19*bSAA*q^14 - 27*bSAA*q^12 - 30*bSAA*q^10 - 27*bSAA*q^8 - 19*bSAA*q^6 - 9*bSAA*q^4 - 2*bSAA*q^2 + q^18 + 4*q^16 + 7*q^14 + 8*q^12 + 8*q^10 + 8*q^8 + 7*q^6 + 4*q^4 + q^2)) * hx - (bSAA^2*q^14 + 4*bSAA^2*q^12 + 6*bSAA^2*q^10 + 4*bSAA^2*q^8 + bSAA^2*q^6 + bSAA*q^18 + 7*bSAA*q^16 + 21*bSAA*q^14 + 38*bSAA*q^12 + 48*bSAA*q^10 + 43*bSAA*q^8 + 25*bSAA*q^6 + 8*bSAA*q^4 + bSAA*q^2 - q^20 - 8*q^18 - 29*q^16 - 63*q^14 - 92*q^12 - 95*q^10 - 69*q^8 - 33*q^6 - 9*q^4 - q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p2_one_dn {q bAAS bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p2One q bAAS bSAA) (p2Two q bAAS bSAA)) (p2One q bAAS bSAA) = comp (comp (p2Two q bAAS bSAA) (p2One q bAAS bSAA)) (p2Two q bAAS bSAA)) (hx : bAAS - 1 = 0) (hy : q ^ 2 * bSAA + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p2One, p2Two] at e
  have r : (1 : R) * (q ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 6 * (-bAAS*bSAA*q^16 - 5*bAAS*bSAA*q^14 - 11*bAAS*bSAA*q^12 - 14*bAAS*bSAA*q^10 - 11*bAAS*bSAA*q^8 - 5*bAAS*bSAA*q^6 - bAAS*bSAA*q^4 + bAAS*q^16 + 5*bAAS*q^14 + 11*bAAS*q^12 + 14*bAAS*q^10 + 11*bAAS*q^8 + 5*bAAS*q^6 + bAAS*q^4 + bSAA^2*q^18 + 5*bSAA^2*q^16 + 12*bSAA^2*q^14 + 19*bSAA^2*q^12 + 22*bSAA^2*q^10 + 19*bSAA^2*q^8 + 12*bSAA^2*q^6 + 5*bSAA^2*q^4 + bSAA^2*q^2 - 2*bSAA*q^18 - 9*bSAA*q^16 - 19*bSAA*q^14 - 27*bSAA*q^12 - 30*bSAA*q^10 - 27*bSAA*q^8 - 19*bSAA*q^6 - 9*bSAA*q^4 - 2*bSAA*q^2 + q^18 + 4*q^16 + 7*q^14 + 8*q^12 + 8*q^10 + 8*q^8 + 7*q^6 + 4*q^4 + q^2)) * hx - (bSAA^2*q^18 + 4*bSAA^2*q^16 + 6*bSAA^2*q^14 + 4*bSAA^2*q^12 + bSAA^2*q^10 + bSAA*q^22 + 8*bSAA*q^20 + 25*bSAA*q^18 + 43*bSAA*q^16 + 48*bSAA*q^14 + 38*bSAA*q^12 + 21*bSAA*q^10 + 7*bSAA*q^8 + bSAA*q^6 - q^22 - 9*q^20 - 33*q^18 - 69*q^16 - 95*q^14 - 92*q^12 - 63*q^10 - 29*q^8 - 8*q^6 - q^4) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p2_up_one {q bAAS bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p2One q bAAS bSAA) (p2Two q bAAS bSAA)) (p2One q bAAS bSAA) = comp (comp (p2Two q bAAS bSAA) (p2One q bAAS bSAA)) (p2Two q bAAS bSAA)) (hx : bAAS + q ^ 2 = 0) (hy : bSAA - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 2
  simp only [comp, Fin.sum_univ_four, p2One, p2Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (bAAS^2*q^12 + 4*bAAS^2*q^10 + 6*bAAS^2*q^8 + 4*bAAS^2*q^6 + bAAS^2*q^4 + bAAS*bSAA*q^16 + 5*bAAS*bSAA*q^14 + 12*bAAS*bSAA*q^12 + 19*bAAS*bSAA*q^10 + 22*bAAS*bSAA*q^8 + 19*bAAS*bSAA*q^6 + 12*bAAS*bSAA*q^4 + 5*bAAS*bSAA*q^2 + bAAS*bSAA + 2*bAAS*q^14 + 9*bAAS*q^12 + 19*bAAS*q^10 + 26*bAAS*q^8 + 24*bAAS*q^6 + 13*bAAS*q^4 + 3*bAAS*q^2 - bSAA^2*q^14 - 5*bSAA^2*q^12 - 11*bSAA^2*q^10 - 14*bSAA^2*q^8 - 11*bSAA^2*q^6 - 5*bSAA^2*q^4 - bSAA^2*q^2 - bSAA*q^18 - 7*bSAA*q^16 - 20*bSAA*q^14 - 33*bSAA*q^12 - 38*bSAA*q^10 - 35*bSAA*q^8 - 28*bSAA*q^6 - 19*bSAA*q^4 - 9*bSAA*q^2 - 2*bSAA - q^16 - 8*q^14 - 25*q^12 - 43*q^10 - 46*q^8 - 30*q^6 - 9*q^4 + q^2 + 1)) * hx - (bSAA*q^16 + 6*bSAA*q^14 + 16*bSAA*q^12 + 25*bSAA*q^10 + 25*bSAA*q^8 + 16*bSAA*q^6 + 6*bSAA*q^4 + bSAA*q^2 + q^20 + 7*q^18 + 22*q^16 + 42*q^14 + 56*q^12 + 57*q^10 + 47*q^8 + 32*q^6 + 17*q^4 + 6*q^2 + 1) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p2_dn_one {q bAAS bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p2One q bAAS bSAA) (p2Two q bAAS bSAA)) (p2One q bAAS bSAA) = comp (comp (p2Two q bAAS bSAA) (p2One q bAAS bSAA)) (p2Two q bAAS bSAA)) (hx : q ^ 2 * bAAS + 1 = 0) (hy : bSAA - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 2
  simp only [comp, Fin.sum_univ_four, p2One, p2Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 0 * (bAAS^2*q^16 + 4*bAAS^2*q^14 + 6*bAAS^2*q^12 + 4*bAAS^2*q^10 + bAAS^2*q^8 + bAAS*bSAA*q^20 + 5*bAAS*bSAA*q^18 + 12*bAAS*bSAA*q^16 + 19*bAAS*bSAA*q^14 + 22*bAAS*bSAA*q^12 + 19*bAAS*bSAA*q^10 + 12*bAAS*bSAA*q^8 + 5*bAAS*bSAA*q^6 + bAAS*bSAA*q^4 + 3*bAAS*q^18 + 13*bAAS*q^16 + 24*bAAS*q^14 + 26*bAAS*q^12 + 19*bAAS*q^10 + 9*bAAS*q^8 + 2*bAAS*q^6 - bSAA^2*q^18 - 5*bSAA^2*q^16 - 11*bSAA^2*q^14 - 14*bSAA^2*q^12 - 11*bSAA^2*q^10 - 5*bSAA^2*q^8 - bSAA^2*q^6 - 2*bSAA*q^20 - 9*bSAA*q^18 - 19*bSAA*q^16 - 28*bSAA*q^14 - 35*bSAA*q^12 - 38*bSAA*q^10 - 33*bSAA*q^8 - 20*bSAA*q^6 - 7*bSAA*q^4 - bSAA*q^2 + q^20 + q^18 - 9*q^16 - 30*q^14 - 46*q^12 - 43*q^10 - 25*q^8 - 8*q^6 - q^4)) * hx - (bSAA*q^20 + 6*bSAA*q^18 + 16*bSAA*q^16 + 25*bSAA*q^14 + 25*bSAA*q^12 + 16*bSAA*q^10 + 6*bSAA*q^8 + bSAA*q^6 + q^22 + 6*q^20 + 17*q^18 + 32*q^16 + 47*q^14 + 57*q^12 + 56*q^10 + 42*q^8 + 22*q^6 + 7*q^4 + q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p2_up_up {q bAAS bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p2One q bAAS bSAA) (p2Two q bAAS bSAA)) (p2One q bAAS bSAA) = comp (comp (p2Two q bAAS bSAA) (p2One q bAAS bSAA)) (p2Two q bAAS bSAA)) (hx : bAAS + q ^ 2 = 0) (hy : bSAA + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p2One, p2Two] at e
  have r : (-1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bAAS*bSAA*q^16 - 5*bAAS*bSAA*q^14 - 11*bAAS*bSAA*q^12 - 14*bAAS*bSAA*q^10 - 11*bAAS*bSAA*q^8 - 5*bAAS*bSAA*q^6 - bAAS*bSAA*q^4 + bAAS*q^16 + 5*bAAS*q^14 + 11*bAAS*q^12 + 14*bAAS*q^10 + 11*bAAS*q^8 + 5*bAAS*q^6 + bAAS*q^4 + bSAA^2*q^18 + 5*bSAA^2*q^16 + 12*bSAA^2*q^14 + 19*bSAA^2*q^12 + 22*bSAA^2*q^10 + 19*bSAA^2*q^8 + 12*bSAA^2*q^6 + 5*bSAA^2*q^4 + bSAA^2*q^2 - bSAA*q^18 - 3*bSAA*q^16 - 3*bSAA*q^14 - 2*bSAA*q^12 - 5*bSAA*q^10 - 11*bSAA*q^8 - 13*bSAA*q^6 - 8*bSAA*q^4 - 2*bSAA*q^2 - 2*q^16 - 9*q^14 - 17*q^12 - 17*q^10 - 8*q^8 + q^6 + 3*q^4 + q^2)) * hx - (bSAA^2*q^14 + 4*bSAA^2*q^12 + 6*bSAA^2*q^10 + 4*bSAA^2*q^8 + bSAA^2*q^6 - bSAA*q^20 - 5*bSAA*q^18 - 10*bSAA*q^16 - 10*bSAA*q^14 - 3*bSAA*q^12 + 7*bSAA*q^10 + 12*bSAA*q^8 + 8*bSAA*q^6 + 2*bSAA*q^4 + q^22 + 6*q^20 + 14*q^18 + 14*q^16 - q^14 - 19*q^12 - 23*q^10 - 12*q^8 + 3*q^4 + q^2) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem p2_dn_dn {q bAAS bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p2One q bAAS bSAA) (p2Two q bAAS bSAA)) (p2One q bAAS bSAA) = comp (comp (p2Two q bAAS bSAA) (p2One q bAAS bSAA)) (p2Two q bAAS bSAA)) (hx : q ^ 2 * bAAS + 1 = 0) (hy : q ^ 2 * bSAA + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p2One, p2Two] at e
  have r : (-1 : R) * (q ^ 6 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 10) * e - (q ^ 6 * (-bAAS*bSAA*q^18 - 5*bAAS*bSAA*q^16 - 11*bAAS*bSAA*q^14 - 14*bAAS*bSAA*q^12 - 11*bAAS*bSAA*q^10 - 5*bAAS*bSAA*q^8 - bAAS*bSAA*q^6 + bAAS*q^18 + 5*bAAS*q^16 + 11*bAAS*q^14 + 14*bAAS*q^12 + 11*bAAS*q^10 + 5*bAAS*q^8 + bAAS*q^6 + bSAA^2*q^20 + 5*bSAA^2*q^18 + 12*bSAA^2*q^16 + 19*bSAA^2*q^14 + 22*bSAA^2*q^12 + 19*bSAA^2*q^10 + 12*bSAA^2*q^8 + 5*bSAA^2*q^6 + bSAA^2*q^4 - 2*bSAA*q^20 - 8*bSAA*q^18 - 13*bSAA*q^16 - 11*bSAA*q^14 - 5*bSAA*q^12 - 2*bSAA*q^10 - 3*bSAA*q^8 - 3*bSAA*q^6 - bSAA*q^4 + q^20 + 3*q^18 + q^16 - 8*q^14 - 17*q^12 - 17*q^10 - 9*q^8 - 2*q^6)) * hx - (bSAA^2*q^22 + 4*bSAA^2*q^20 + 6*bSAA^2*q^18 + 4*bSAA^2*q^16 + bSAA^2*q^14 + 2*bSAA*q^24 + 8*bSAA*q^22 + 12*bSAA*q^20 + 7*bSAA*q^18 - 3*bSAA*q^16 - 10*bSAA*q^14 - 10*bSAA*q^12 - 5*bSAA*q^10 - bSAA*q^8 + q^26 + 3*q^24 - 12*q^20 - 23*q^18 - 19*q^16 - q^14 + 14*q^12 + 14*q^10 + 6*q^8 + q^6) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem p3_one_up {q bASA bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p3One q bASA bSAA) (p3Two q bASA bSAA)) (p3One q bASA bSAA) = comp (comp (p3Two q bASA bSAA) (p3One q bASA bSAA)) (p3Two q bASA bSAA)) (hx : bASA - 1 = 0) (hy : bSAA + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p3One, p3Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bASA*bSAA*q^14 - 5*bASA*bSAA*q^12 - 11*bASA*bSAA*q^10 - 14*bASA*bSAA*q^8 - 11*bASA*bSAA*q^6 - 5*bASA*bSAA*q^4 - bASA*bSAA*q^2 + bASA*q^14 + 5*bASA*q^12 + 11*bASA*q^10 + 14*bASA*q^8 + 11*bASA*q^6 + 5*bASA*q^4 + bASA*q^2 + bSAA^2*q^16 + 5*bSAA^2*q^14 + 12*bSAA^2*q^12 + 19*bSAA^2*q^10 + 22*bSAA^2*q^8 + 19*bSAA^2*q^6 + 12*bSAA^2*q^4 + 5*bSAA^2*q^2 + bSAA^2 - 2*bSAA*q^16 - 9*bSAA*q^14 - 19*bSAA*q^12 - 27*bSAA*q^10 - 30*bSAA*q^8 - 27*bSAA*q^6 - 19*bSAA*q^4 - 9*bSAA*q^2 - 2*bSAA + q^16 + 4*q^14 + 7*q^12 + 8*q^10 + 8*q^8 + 8*q^6 + 7*q^4 + 4*q^2 + 1)) * hx - (bSAA^2*q^12 + 4*bSAA^2*q^10 + 6*bSAA^2*q^8 + 4*bSAA^2*q^6 + bSAA^2*q^4 + bSAA*q^16 + 7*bSAA*q^14 + 21*bSAA*q^12 + 38*bSAA*q^10 + 48*bSAA*q^8 + 43*bSAA*q^6 + 25*bSAA*q^4 + 8*bSAA*q^2 + bSAA - q^18 - 8*q^16 - 29*q^14 - 63*q^12 - 92*q^10 - 95*q^8 - 69*q^6 - 33*q^4 - 9*q^2 - 1) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p3_one_dn {q bASA bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p3One q bASA bSAA) (p3Two q bASA bSAA)) (p3One q bASA bSAA) = comp (comp (p3Two q bASA bSAA) (p3One q bASA bSAA)) (p3Two q bASA bSAA)) (hx : bASA - 1 = 0) (hy : q ^ 2 * bSAA + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p3One, p3Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 6 * (-bASA*bSAA*q^14 - 5*bASA*bSAA*q^12 - 11*bASA*bSAA*q^10 - 14*bASA*bSAA*q^8 - 11*bASA*bSAA*q^6 - 5*bASA*bSAA*q^4 - bASA*bSAA*q^2 + bASA*q^14 + 5*bASA*q^12 + 11*bASA*q^10 + 14*bASA*q^8 + 11*bASA*q^6 + 5*bASA*q^4 + bASA*q^2 + bSAA^2*q^16 + 5*bSAA^2*q^14 + 12*bSAA^2*q^12 + 19*bSAA^2*q^10 + 22*bSAA^2*q^8 + 19*bSAA^2*q^6 + 12*bSAA^2*q^4 + 5*bSAA^2*q^2 + bSAA^2 - 2*bSAA*q^16 - 9*bSAA*q^14 - 19*bSAA*q^12 - 27*bSAA*q^10 - 30*bSAA*q^8 - 27*bSAA*q^6 - 19*bSAA*q^4 - 9*bSAA*q^2 - 2*bSAA + q^16 + 4*q^14 + 7*q^12 + 8*q^10 + 8*q^8 + 8*q^6 + 7*q^4 + 4*q^2 + 1)) * hx - (bSAA^2*q^16 + 4*bSAA^2*q^14 + 6*bSAA^2*q^12 + 4*bSAA^2*q^10 + bSAA^2*q^8 + bSAA*q^20 + 8*bSAA*q^18 + 25*bSAA*q^16 + 43*bSAA*q^14 + 48*bSAA*q^12 + 38*bSAA*q^10 + 21*bSAA*q^8 + 7*bSAA*q^6 + bSAA*q^4 - q^20 - 9*q^18 - 33*q^16 - 69*q^14 - 95*q^12 - 92*q^10 - 63*q^8 - 29*q^6 - 8*q^4 - q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p3_up_one {q bASA bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p3One q bASA bSAA) (p3Two q bASA bSAA)) (p3One q bASA bSAA) = comp (comp (p3Two q bASA bSAA) (p3One q bASA bSAA)) (p3Two q bASA bSAA)) (hx : bASA + q ^ 2 = 0) (hy : bSAA - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 2
  simp only [comp, Fin.sum_univ_four, p3One, p3Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (bASA^2*q^12 + 4*bASA^2*q^10 + 6*bASA^2*q^8 + 4*bASA^2*q^6 + bASA^2*q^4 + bASA*bSAA*q^16 + 5*bASA*bSAA*q^14 + 12*bASA*bSAA*q^12 + 19*bASA*bSAA*q^10 + 22*bASA*bSAA*q^8 + 19*bASA*bSAA*q^6 + 12*bASA*bSAA*q^4 + 5*bASA*bSAA*q^2 + bASA*bSAA + 2*bASA*q^14 + 9*bASA*q^12 + 19*bASA*q^10 + 26*bASA*q^8 + 24*bASA*q^6 + 13*bASA*q^4 + 3*bASA*q^2 - bSAA^2*q^14 - 5*bSAA^2*q^12 - 11*bSAA^2*q^10 - 14*bSAA^2*q^8 - 11*bSAA^2*q^6 - 5*bSAA^2*q^4 - bSAA^2*q^2 - bSAA*q^18 - 7*bSAA*q^16 - 20*bSAA*q^14 - 33*bSAA*q^12 - 38*bSAA*q^10 - 35*bSAA*q^8 - 28*bSAA*q^6 - 19*bSAA*q^4 - 9*bSAA*q^2 - 2*bSAA - q^16 - 8*q^14 - 25*q^12 - 43*q^10 - 46*q^8 - 30*q^6 - 9*q^4 + q^2 + 1)) * hx - (bSAA*q^16 + 6*bSAA*q^14 + 16*bSAA*q^12 + 25*bSAA*q^10 + 25*bSAA*q^8 + 16*bSAA*q^6 + 6*bSAA*q^4 + bSAA*q^2 + q^20 + 7*q^18 + 22*q^16 + 42*q^14 + 56*q^12 + 57*q^10 + 47*q^8 + 32*q^6 + 17*q^4 + 6*q^2 + 1) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p3_dn_one {q bASA bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p3One q bASA bSAA) (p3Two q bASA bSAA)) (p3One q bASA bSAA) = comp (comp (p3Two q bASA bSAA) (p3One q bASA bSAA)) (p3Two q bASA bSAA)) (hx : q ^ 2 * bASA + 1 = 0) (hy : bSAA - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 2
  simp only [comp, Fin.sum_univ_four, p3One, p3Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 0 * (bASA^2*q^16 + 4*bASA^2*q^14 + 6*bASA^2*q^12 + 4*bASA^2*q^10 + bASA^2*q^8 + bASA*bSAA*q^20 + 5*bASA*bSAA*q^18 + 12*bASA*bSAA*q^16 + 19*bASA*bSAA*q^14 + 22*bASA*bSAA*q^12 + 19*bASA*bSAA*q^10 + 12*bASA*bSAA*q^8 + 5*bASA*bSAA*q^6 + bASA*bSAA*q^4 + 3*bASA*q^18 + 13*bASA*q^16 + 24*bASA*q^14 + 26*bASA*q^12 + 19*bASA*q^10 + 9*bASA*q^8 + 2*bASA*q^6 - bSAA^2*q^18 - 5*bSAA^2*q^16 - 11*bSAA^2*q^14 - 14*bSAA^2*q^12 - 11*bSAA^2*q^10 - 5*bSAA^2*q^8 - bSAA^2*q^6 - 2*bSAA*q^20 - 9*bSAA*q^18 - 19*bSAA*q^16 - 28*bSAA*q^14 - 35*bSAA*q^12 - 38*bSAA*q^10 - 33*bSAA*q^8 - 20*bSAA*q^6 - 7*bSAA*q^4 - bSAA*q^2 + q^20 + q^18 - 9*q^16 - 30*q^14 - 46*q^12 - 43*q^10 - 25*q^8 - 8*q^6 - q^4)) * hx - (bSAA*q^20 + 6*bSAA*q^18 + 16*bSAA*q^16 + 25*bSAA*q^14 + 25*bSAA*q^12 + 16*bSAA*q^10 + 6*bSAA*q^8 + bSAA*q^6 + q^22 + 6*q^20 + 17*q^18 + 32*q^16 + 47*q^14 + 57*q^12 + 56*q^10 + 42*q^8 + 22*q^6 + 7*q^4 + q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p3_up_up {q bASA bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p3One q bASA bSAA) (p3Two q bASA bSAA)) (p3One q bASA bSAA) = comp (comp (p3Two q bASA bSAA) (p3One q bASA bSAA)) (p3Two q bASA bSAA)) (hx : bASA + q ^ 2 = 0) (hy : bSAA + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p3One, p3Two] at e
  have r : (-1 : R) * (q ^ 0 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bASA*bSAA*q^14 - 5*bASA*bSAA*q^12 - 11*bASA*bSAA*q^10 - 14*bASA*bSAA*q^8 - 11*bASA*bSAA*q^6 - 5*bASA*bSAA*q^4 - bASA*bSAA*q^2 + bASA*q^14 + 5*bASA*q^12 + 11*bASA*q^10 + 14*bASA*q^8 + 11*bASA*q^6 + 5*bASA*q^4 + bASA*q^2 + bSAA^2*q^16 + 5*bSAA^2*q^14 + 12*bSAA^2*q^12 + 19*bSAA^2*q^10 + 22*bSAA^2*q^8 + 19*bSAA^2*q^6 + 12*bSAA^2*q^4 + 5*bSAA^2*q^2 + bSAA^2 - bSAA*q^16 - 3*bSAA*q^14 - 3*bSAA*q^12 - 2*bSAA*q^10 - 5*bSAA*q^8 - 11*bSAA*q^6 - 13*bSAA*q^4 - 8*bSAA*q^2 - 2*bSAA - 2*q^14 - 9*q^12 - 17*q^10 - 17*q^8 - 8*q^6 + q^4 + 3*q^2 + 1)) * hx - (bSAA^2*q^12 + 4*bSAA^2*q^10 + 6*bSAA^2*q^8 + 4*bSAA^2*q^6 + bSAA^2*q^4 - bSAA*q^18 - 5*bSAA*q^16 - 10*bSAA*q^14 - 10*bSAA*q^12 - 3*bSAA*q^10 + 7*bSAA*q^8 + 12*bSAA*q^6 + 8*bSAA*q^4 + 2*bSAA*q^2 + q^20 + 6*q^18 + 14*q^16 + 14*q^14 - q^12 - 19*q^10 - 23*q^8 - 12*q^6 + 3*q^2 + 1) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem p3_dn_dn {q bASA bSAA : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p3One q bASA bSAA) (p3Two q bASA bSAA)) (p3One q bASA bSAA) = comp (comp (p3Two q bASA bSAA) (p3One q bASA bSAA)) (p3Two q bASA bSAA)) (hx : q ^ 2 * bASA + 1 = 0) (hy : q ^ 2 * bSAA + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p3One, p3Two] at e
  have r : (-1 : R) * (q ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 10) * e - (q ^ 6 * (-bASA*bSAA*q^16 - 5*bASA*bSAA*q^14 - 11*bASA*bSAA*q^12 - 14*bASA*bSAA*q^10 - 11*bASA*bSAA*q^8 - 5*bASA*bSAA*q^6 - bASA*bSAA*q^4 + bASA*q^16 + 5*bASA*q^14 + 11*bASA*q^12 + 14*bASA*q^10 + 11*bASA*q^8 + 5*bASA*q^6 + bASA*q^4 + bSAA^2*q^18 + 5*bSAA^2*q^16 + 12*bSAA^2*q^14 + 19*bSAA^2*q^12 + 22*bSAA^2*q^10 + 19*bSAA^2*q^8 + 12*bSAA^2*q^6 + 5*bSAA^2*q^4 + bSAA^2*q^2 - 2*bSAA*q^18 - 8*bSAA*q^16 - 13*bSAA*q^14 - 11*bSAA*q^12 - 5*bSAA*q^10 - 2*bSAA*q^8 - 3*bSAA*q^6 - 3*bSAA*q^4 - bSAA*q^2 + q^18 + 3*q^16 + q^14 - 8*q^12 - 17*q^10 - 17*q^8 - 9*q^6 - 2*q^4)) * hx - (bSAA^2*q^20 + 4*bSAA^2*q^18 + 6*bSAA^2*q^16 + 4*bSAA^2*q^14 + bSAA^2*q^12 + 2*bSAA*q^22 + 8*bSAA*q^20 + 12*bSAA*q^18 + 7*bSAA*q^16 - 3*bSAA*q^14 - 10*bSAA*q^12 - 10*bSAA*q^10 - 5*bSAA*q^8 - bSAA*q^6 + q^24 + 3*q^22 - 12*q^18 - 23*q^16 - 19*q^14 - q^12 + 14*q^10 + 14*q^8 + 6*q^6 + q^4) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem p4_one_up {q bSAA bSSS : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p4One q bSAA bSSS) (p4Two q bSAA bSSS)) (p4One q bSAA bSSS) = comp (comp (p4Two q bSAA bSSS) (p4One q bSAA bSSS)) (p4Two q bSAA bSSS)) (hx : bSAA - 1 = 0) (hy : bSSS + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_four, p4One, p4Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 8) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bSAA^2*q^14 - 5*bSAA^2*q^12 - 10*bSAA^2*q^10 - 10*bSAA^2*q^8 - 5*bSAA^2*q^6 - bSAA^2*q^4 - bSAA*bSSS*q^18 - 7*bSAA*bSSS*q^16 - 23*bSAA*bSSS*q^14 - 47*bSAA*bSSS*q^12 - 66*bSAA*bSSS*q^10 - 66*bSAA*bSSS*q^8 - 47*bSAA*bSSS*q^6 - 23*bSAA*bSSS*q^4 - 7*bSAA*bSSS*q^2 - bSAA*bSSS - 2*bSAA*q^16 - 11*bSAA*q^14 - 27*bSAA*q^12 - 40*bSAA*q^10 - 40*bSAA*q^8 - 27*bSAA*q^6 - 11*bSAA*q^4 - 2*bSAA*q^2 + bSSS^2*q^18 + 7*bSSS^2*q^16 + 23*bSSS^2*q^14 + 47*bSSS^2*q^12 + 66*bSSS^2*q^10 + 66*bSSS^2*q^8 + 47*bSSS^2*q^6 + 23*bSSS^2*q^4 + 7*bSSS^2*q^2 + bSSS^2 - bSSS*q^18 - 7*bSSS*q^16 - 23*bSSS*q^14 - 47*bSSS*q^12 - 66*bSSS*q^10 - 66*bSSS*q^8 - 47*bSSS*q^6 - 23*bSSS*q^4 - 7*bSSS*q^2 - bSSS - q^14 - 5*q^12 - 10*q^10 - 10*q^8 - 5*q^6 - q^4)) * hx - (bSSS^2*q^14 + 5*bSSS^2*q^12 + 10*bSSS^2*q^10 + 10*bSSS^2*q^8 + 5*bSSS^2*q^6 + bSSS^2*q^4 + bSSS*q^18 + 8*bSSS*q^16 + 28*bSSS*q^14 + 59*bSSS*q^12 + 86*bSSS*q^10 + 91*bSSS*q^8 + 68*bSSS*q^6 + 33*bSSS*q^4 + 9*bSSS*q^2 + bSSS - q^20 - 9*q^18 - 37*q^16 - 92*q^14 - 155*q^12 - 187*q^10 - 164*q^8 - 102*q^6 - 42*q^4 - 10*q^2 - 1) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p4_one_dn {q bSAA bSSS : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p4One q bSAA bSSS) (p4Two q bSAA bSSS)) (p4One q bSAA bSSS) = comp (comp (p4Two q bSAA bSSS) (p4One q bSAA bSSS)) (p4Two q bSAA bSSS)) (hx : bSAA - 1 = 0) (hy : q ^ 2 * bSSS + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_four, p4One, p4Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 8) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 6 * (-bSAA^2*q^14 - 5*bSAA^2*q^12 - 10*bSAA^2*q^10 - 10*bSAA^2*q^8 - 5*bSAA^2*q^6 - bSAA^2*q^4 - bSAA*bSSS*q^18 - 7*bSAA*bSSS*q^16 - 23*bSAA*bSSS*q^14 - 47*bSAA*bSSS*q^12 - 66*bSAA*bSSS*q^10 - 66*bSAA*bSSS*q^8 - 47*bSAA*bSSS*q^6 - 23*bSAA*bSSS*q^4 - 7*bSAA*bSSS*q^2 - bSAA*bSSS - 2*bSAA*q^16 - 11*bSAA*q^14 - 27*bSAA*q^12 - 40*bSAA*q^10 - 40*bSAA*q^8 - 27*bSAA*q^6 - 11*bSAA*q^4 - 2*bSAA*q^2 + bSSS^2*q^18 + 7*bSSS^2*q^16 + 23*bSSS^2*q^14 + 47*bSSS^2*q^12 + 66*bSSS^2*q^10 + 66*bSSS^2*q^8 + 47*bSSS^2*q^6 + 23*bSSS^2*q^4 + 7*bSSS^2*q^2 + bSSS^2 - bSSS*q^18 - 7*bSSS*q^16 - 23*bSSS*q^14 - 47*bSSS*q^12 - 66*bSSS*q^10 - 66*bSSS*q^8 - 47*bSSS*q^6 - 23*bSSS*q^4 - 7*bSSS*q^2 - bSSS - q^14 - 5*q^12 - 10*q^10 - 10*q^8 - 5*q^6 - q^4)) * hx - (bSSS^2*q^18 + 5*bSSS^2*q^16 + 10*bSSS^2*q^14 + 10*bSSS^2*q^12 + 5*bSSS^2*q^10 + bSSS^2*q^8 + bSSS*q^22 + 9*bSSS*q^20 + 33*bSSS*q^18 + 68*bSSS*q^16 + 91*bSSS*q^14 + 86*bSSS*q^12 + 59*bSSS*q^10 + 28*bSSS*q^8 + 8*bSSS*q^6 + bSSS*q^4 - q^22 - 10*q^20 - 42*q^18 - 102*q^16 - 164*q^14 - 187*q^12 - 155*q^10 - 92*q^8 - 37*q^6 - 9*q^4 - q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p4_up_one {q bSAA bSSS : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p4One q bSAA bSSS) (p4Two q bSAA bSSS)) (p4One q bSAA bSSS) = comp (comp (p4Two q bSAA bSSS) (p4One q bSAA bSSS)) (p4Two q bSAA bSSS)) (hx : bSAA + q ^ 2 = 0) (hy : bSSS - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_four, p4One, p4Two] at e
  have r : (-1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 8) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (-bSAA^2*q^14 - 5*bSAA^2*q^12 - 10*bSAA^2*q^10 - 10*bSAA^2*q^8 - 5*bSAA^2*q^6 - bSAA^2*q^4 - bSAA*bSSS*q^18 - 7*bSAA*bSSS*q^16 - 23*bSAA*bSSS*q^14 - 47*bSAA*bSSS*q^12 - 66*bSAA*bSSS*q^10 - 66*bSAA*bSSS*q^8 - 47*bSAA*bSSS*q^6 - 23*bSAA*bSSS*q^4 - 7*bSAA*bSSS*q^2 - bSAA*bSSS - bSAA*q^16 - 5*bSAA*q^14 - 12*bSAA*q^12 - 20*bSAA*q^10 - 25*bSAA*q^8 - 21*bSAA*q^6 - 10*bSAA*q^4 - 2*bSAA*q^2 + bSSS^2*q^18 + 7*bSSS^2*q^16 + 23*bSSS^2*q^14 + 47*bSSS^2*q^12 + 66*bSSS^2*q^10 + 66*bSSS^2*q^8 + 47*bSSS^2*q^6 + 23*bSSS^2*q^4 + 7*bSSS^2*q^2 + bSSS^2 + bSSS*q^20 + 7*bSSS*q^18 + 23*bSSS*q^16 + 47*bSSS*q^14 + 66*bSSS*q^12 + 66*bSSS*q^10 + 47*bSSS*q^8 + 23*bSSS*q^6 + 7*bSSS*q^4 + bSSS*q^2 + q^18 + 7*q^16 + 22*q^14 + 42*q^12 + 55*q^10 + 51*q^8 + 32*q^6 + 12*q^4 + 2*q^2)) * hx - (bSSS^2*q^14 + 5*bSSS^2*q^12 + 10*bSSS^2*q^10 + 10*bSSS^2*q^8 + 5*bSSS^2*q^6 + bSSS^2*q^4 - bSSS*q^20 - 7*bSSS*q^18 - 21*bSSS*q^16 - 36*bSSS*q^14 - 39*bSSS*q^12 - 26*bSSS*q^10 - 7*bSSS*q^8 + 4*bSSS*q^6 + 4*bSSS*q^4 + bSSS*q^2 - q^22 - 8*q^20 - 30*q^18 - 70*q^16 - 112*q^14 - 127*q^12 - 103*q^10 - 60*q^8 - 25*q^6 - 7*q^4 - q^2) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p4_dn_one {q bSAA bSSS : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (h : comp (comp (p4One q bSAA bSSS) (p4Two q bSAA bSSS)) (p4One q bSAA bSSS) = comp (comp (p4Two q bSAA bSSS) (p4One q bSAA bSSS)) (p4Two q bSAA bSSS)) (hx : q ^ 2 * bSAA + 1 = 0) (hy : bSSS - 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 0
  simp only [comp, Fin.sum_univ_four, p4One, p4Two] at e
  have r : (-1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 8) = 0 := by
    linear_combination (q ^ 6) * e - (q ^ 0 * (-bSAA^2*q^18 - 5*bSAA^2*q^16 - 10*bSAA^2*q^14 - 10*bSAA^2*q^12 - 5*bSAA^2*q^10 - bSAA^2*q^8 - bSAA*bSSS*q^22 - 7*bSAA*bSSS*q^20 - 23*bSAA*bSSS*q^18 - 47*bSAA*bSSS*q^16 - 66*bSAA*bSSS*q^14 - 66*bSAA*bSSS*q^12 - 47*bSAA*bSSS*q^10 - 23*bSAA*bSSS*q^8 - 7*bSAA*bSSS*q^6 - bSAA*bSSS*q^4 - 2*bSAA*q^20 - 10*bSAA*q^18 - 21*bSAA*q^16 - 25*bSAA*q^14 - 20*bSAA*q^12 - 12*bSAA*q^10 - 5*bSAA*q^8 - bSAA*q^6 + bSSS^2*q^22 + 7*bSSS^2*q^20 + 23*bSSS^2*q^18 + 47*bSSS^2*q^16 + 66*bSSS^2*q^14 + 66*bSSS^2*q^12 + 47*bSSS^2*q^10 + 23*bSSS^2*q^8 + 7*bSSS^2*q^6 + bSSS^2*q^4 + bSSS*q^20 + 7*bSSS*q^18 + 23*bSSS*q^16 + 47*bSSS*q^14 + 66*bSSS*q^12 + 66*bSSS*q^10 + 47*bSSS*q^8 + 23*bSSS*q^6 + 7*bSSS*q^4 + bSSS*q^2 + 2*q^20 + 12*q^18 + 32*q^16 + 51*q^14 + 55*q^12 + 42*q^10 + 22*q^8 + 7*q^6 + q^4)) * hx - (bSSS^2*q^20 + 5*bSSS^2*q^18 + 10*bSSS^2*q^16 + 10*bSSS^2*q^14 + 5*bSSS^2*q^12 + bSSS^2*q^10 + bSSS*q^22 + 4*bSSS*q^20 + 4*bSSS*q^18 - 7*bSSS*q^16 - 26*bSSS*q^14 - 39*bSSS*q^12 - 36*bSSS*q^10 - 21*bSSS*q^8 - 7*bSSS*q^6 - bSSS*q^4 - q^22 - 7*q^20 - 25*q^18 - 60*q^16 - 103*q^14 - 127*q^12 - 112*q^10 - 70*q^8 - 30*q^6 - 8*q^4 - q^2) * hy
  have hc : (-1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) r

theorem p4_up_up {q bSAA bSSS : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p4One q bSAA bSSS) (p4Two q bSAA bSSS)) (p4One q bSAA bSSS) = comp (comp (p4Two q bSAA bSSS) (p4One q bSAA bSSS)) (p4Two q bSAA bSSS)) (hx : bSAA + q ^ 2 = 0) (hy : bSSS + q ^ 2 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p4One, p4Two] at e
  have r : (1 : R) * (q ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 0) * e - (q ^ 0 * (bSAA*bSSS*q^16 + 5*bSAA*bSSS*q^14 + 11*bSAA*bSSS*q^12 + 14*bSAA*bSSS*q^10 + 11*bSAA*bSSS*q^8 + 5*bSAA*bSSS*q^6 + bSAA*bSSS*q^4 - bSAA*q^16 - 5*bSAA*q^14 - 11*bSAA*q^12 - 14*bSAA*q^10 - 11*bSAA*q^8 - 5*bSAA*q^6 - bSAA*q^4 - bSSS^2*q^18 - 5*bSSS^2*q^16 - 12*bSSS^2*q^14 - 19*bSSS^2*q^12 - 22*bSSS^2*q^10 - 19*bSSS^2*q^8 - 12*bSSS^2*q^6 - 5*bSSS^2*q^4 - bSSS^2*q^2 + bSSS*q^18 + 3*bSSS*q^16 + 3*bSSS*q^14 + 2*bSSS*q^12 + 5*bSSS*q^10 + 11*bSSS*q^8 + 13*bSSS*q^6 + 8*bSSS*q^4 + 2*bSSS*q^2 + 2*q^16 + 9*q^14 + 17*q^12 + 17*q^10 + 8*q^8 - q^6 - 3*q^4 - q^2)) * hx - (-bSSS^2*q^14 - 4*bSSS^2*q^12 - 6*bSSS^2*q^10 - 4*bSSS^2*q^8 - bSSS^2*q^6 + bSSS*q^20 + 5*bSSS*q^18 + 10*bSSS*q^16 + 10*bSSS*q^14 + 3*bSSS*q^12 - 7*bSSS*q^10 - 12*bSSS*q^8 - 8*bSSS*q^6 - 2*bSSS*q^4 - q^22 - 6*q^20 - 14*q^18 - 14*q^16 + q^14 + 19*q^12 + 23*q^10 + 12*q^8 - 3*q^4 - q^2) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem p4_dn_dn {q bSAA bSSS : R} [IsDomain R] (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h : comp (comp (p4One q bSAA bSSS) (p4Two q bSAA bSSS)) (p4One q bSAA bSSS) = comp (comp (p4Two q bSAA bSSS) (p4One q bSAA bSSS)) (p4Two q bSAA bSSS)) (hx : q ^ 2 * bSAA + 1 = 0) (hy : q ^ 2 * bSSS + 1 = 0) : False := by
  have e := congrFun (congrFun h 0) 1
  simp only [comp, Fin.sum_univ_four, p4One, p4Two] at e
  have r : (1 : R) * (q ^ 6 * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 7 * (q ^ 2 - 1) ^ 2) = 0 := by
    linear_combination (q ^ 10) * e - (q ^ 6 * (bSAA*bSSS*q^18 + 5*bSAA*bSSS*q^16 + 11*bSAA*bSSS*q^14 + 14*bSAA*bSSS*q^12 + 11*bSAA*bSSS*q^10 + 5*bSAA*bSSS*q^8 + bSAA*bSSS*q^6 - bSAA*q^18 - 5*bSAA*q^16 - 11*bSAA*q^14 - 14*bSAA*q^12 - 11*bSAA*q^10 - 5*bSAA*q^8 - bSAA*q^6 - bSSS^2*q^20 - 5*bSSS^2*q^18 - 12*bSSS^2*q^16 - 19*bSSS^2*q^14 - 22*bSSS^2*q^12 - 19*bSSS^2*q^10 - 12*bSSS^2*q^8 - 5*bSSS^2*q^6 - bSSS^2*q^4 + 2*bSSS*q^20 + 8*bSSS*q^18 + 13*bSSS*q^16 + 11*bSSS*q^14 + 5*bSSS*q^12 + 2*bSSS*q^10 + 3*bSSS*q^8 + 3*bSSS*q^6 + bSSS*q^4 - q^20 - 3*q^18 - q^16 + 8*q^14 + 17*q^12 + 17*q^10 + 9*q^8 + 2*q^6)) * hx - (-bSSS^2*q^22 - 4*bSSS^2*q^20 - 6*bSSS^2*q^18 - 4*bSSS^2*q^16 - bSSS^2*q^14 - 2*bSSS*q^24 - 8*bSSS*q^22 - 12*bSSS*q^20 - 7*bSSS*q^18 + 3*bSSS*q^16 + 10*bSSS*q^14 + 10*bSSS*q^12 + 5*bSSS*q^10 + bSSS*q^8 - q^26 - 3*q^24 + 12*q^20 + 23*q^18 + 19*q^16 + q^14 - 14*q^12 - 14*q^10 - 6*q^8 - q^6) * hy
  have hc : (1 : R) ≠ 0 := by norm_num
  exact mul_ne_zero hc (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) h3) (pow_ne_zero _ h2)) (pow_ne_zero _ h1)) r

theorem tri {q v : R} [IsDomain R] (h2 : q ^ 2 + 1 ≠ 0)
    (h : (v - 1) * (v + q ^ 2) * (q ^ 2 * v + 1) * (q ^ 2 + 1) ^ 7 = 0) :
    v - 1 = 0 ∨ v + q ^ 2 = 0 ∨ q ^ 2 * v + 1 = 0 := by
  rcases mul_eq_zero.1 h with h | h
  · rcases mul_eq_zero.1 h with h | h
    · rcases mul_eq_zero.1 h with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  · exact absurd h (pow_ne_zero _ h2)

/-- **Only the scalar.** Three labels, colour and isospin of ratio `q²` and spin of ratio `q⁻²`. An exchange that acts by
`1` on every sector antisymmetric as a whole, and by any numbers `bSSS, bAAS, bASA, bSAA` on the four symmetric
sectors, satisfies the braid relation on these eight blocks only if all four numbers are `1`, so only if it is the
identity. The hypotheses hold for every real `q > 0` with `q ≠ 1`. -/
theorem only_scalar [IsDomain R] {q bSSS bAAS bASA bSAA : R} (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (hb1 : comp (comp (b1One q bAAS) (b1Two q bAAS)) (b1One q bAAS) = comp (comp (b1Two q bAAS) (b1One q bAAS)) (b1Two q bAAS))
    (hb2 : comp (comp (b2One q bASA) (b2Two q bASA)) (b2One q bASA) = comp (comp (b2Two q bASA) (b2One q bASA)) (b2Two q bASA))
    (hb3 : comp (comp (b3One q bSAA) (b3Two q bSAA)) (b3One q bSAA) = comp (comp (b3Two q bSAA) (b3One q bSAA)) (b3Two q bSAA))
    (hb4 : comp (comp (b4One q bSSS) (b4Two q bSSS)) (b4One q bSSS) = comp (comp (b4Two q bSSS) (b4One q bSSS)) (b4Two q bSSS))
    (hp1 : comp (comp (p1One q bAAS bASA) (p1Two q bAAS bASA)) (p1One q bAAS bASA) = comp (comp (p1Two q bAAS bASA) (p1One q bAAS bASA)) (p1Two q bAAS bASA))
    (hp2 : comp (comp (p2One q bAAS bSAA) (p2Two q bAAS bSAA)) (p2One q bAAS bSAA) = comp (comp (p2Two q bAAS bSAA) (p2One q bAAS bSAA)) (p2Two q bAAS bSAA))
    (hp3 : comp (comp (p3One q bASA bSAA) (p3Two q bASA bSAA)) (p3One q bASA bSAA) = comp (comp (p3Two q bASA bSAA) (p3One q bASA bSAA)) (p3Two q bASA bSAA))
    (hp4 : comp (comp (p4One q bSAA bSSS) (p4Two q bSAA bSSS)) (p4One q bSAA bSSS) = comp (comp (p4Two q bSAA bSSS) (p4One q bSAA bSSS)) (p4Two q bSAA bSSS)) :
    bSSS = 1 ∧ bAAS = 1 ∧ bASA = 1 ∧ bSAA = 1 := by
  rcases tri h2 (b1_values hb1) with a | a | a <;>
  rcases tri h2 (b2_values hb2) with b | b | b <;>
  rcases tri h2 (b3_values hb3) with c | c | c <;>
  rcases tri h2 (b4_values hb4) with d | d | d
  all_goals first
    | exact ⟨by linear_combination d, by linear_combination a, by linear_combination b, by linear_combination c⟩
    | exact (p1_one_up (hq := hq) (h2 := h2) (h3 := h3) (h := hp1) (hx := a) (hy := b)).elim
    | exact (p1_one_dn (hq := hq) (h2 := h2) (h3 := h3) (h := hp1) (hx := a) (hy := b)).elim
    | exact (p1_up_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp1) (hx := a) (hy := b)).elim
    | exact (p1_dn_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp1) (hx := a) (hy := b)).elim
    | exact (p1_up_up (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp1) (hx := a) (hy := b)).elim
    | exact (p1_dn_dn (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp1) (hx := a) (hy := b)).elim
    | exact (p2_one_up (hq := hq) (h2 := h2) (h3 := h3) (h := hp2) (hx := a) (hy := c)).elim
    | exact (p2_one_dn (hq := hq) (h2 := h2) (h3 := h3) (h := hp2) (hx := a) (hy := c)).elim
    | exact (p2_up_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp2) (hx := a) (hy := c)).elim
    | exact (p2_dn_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp2) (hx := a) (hy := c)).elim
    | exact (p2_up_up (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp2) (hx := a) (hy := c)).elim
    | exact (p2_dn_dn (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp2) (hx := a) (hy := c)).elim
    | exact (p3_one_up (hq := hq) (h2 := h2) (h3 := h3) (h := hp3) (hx := b) (hy := c)).elim
    | exact (p3_one_dn (hq := hq) (h2 := h2) (h3 := h3) (h := hp3) (hx := b) (hy := c)).elim
    | exact (p3_up_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp3) (hx := b) (hy := c)).elim
    | exact (p3_dn_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp3) (hx := b) (hy := c)).elim
    | exact (p3_up_up (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp3) (hx := b) (hy := c)).elim
    | exact (p3_dn_dn (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp3) (hx := b) (hy := c)).elim
    | exact (p4_one_up (hq := hq) (h2 := h2) (h3 := h3) (h := hp4) (hx := c) (hy := d)).elim
    | exact (p4_one_dn (hq := hq) (h2 := h2) (h3 := h3) (h := hp4) (hx := c) (hy := d)).elim
    | exact (p4_up_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp4) (hx := c) (hy := d)).elim
    | exact (p4_dn_one (hq := hq) (h2 := h2) (h3 := h3) (h := hp4) (hx := c) (hy := d)).elim
    | exact (p4_up_up (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp4) (hx := c) (hy := d)).elim
    | exact (p4_dn_dn (hq := hq) (h2 := h2) (h3 := h3) (h1 := h1) (h := hp4) (hx := c) (hy := d)).elim

end QOU.Nuclear.OneFactorExchange
