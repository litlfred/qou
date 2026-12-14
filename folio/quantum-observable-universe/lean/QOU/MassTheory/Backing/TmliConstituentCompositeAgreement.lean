import HeckeTemperleyLieb.OcneanuChainFactorisation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Constituent product versus composite trace (`lem:tmli-constituent-composite-agreement`)

For a genuine Markov (Ocneanu) trace `T` on a tower `H 0 ⊆ H 1 ⊆ ⋯`
(`QOU.MathlibExt.OcneanuTrace.MarkovTrace`), over an arbitrary commutative
ring `R`:

* **Monotone words.** If the braid word is generator-monotone, its letters at
  generator `σ_{n+i}` reduce to `a_{n+i} σ_{n+i} + b_{n+i}`, and the Markov
  trace of the word is the constituent product `∏ᵢ (z aᵢ + bᵢ)`
  (`monotone_agreement`). The same holds for every cyclic rotation of the word
  (`rotated_agreement`).
* **Counterexample.** If the generators satisfy the Hecke quadratic relation
  `σ² = h σ + 1` and the braid relation, then for `β = σ₀σ₁σ₀σ₁` the composite
  trace minus the grouped constituent product `(h z + 1)²` is `z² - h z - 1`
  (`nonmonotone_defect`), and at `z = q³/(q²+1)`, `h = q - q⁻¹` this is
  `-(q⁴+q²+1)/(q²+1)²` (`nonmonotone_defect_canonical`, stated with the
  denominator cleared so that no field is needed).

Ring-first (§7c): generic `[CommRing R]`; the only invertibility used is
`q * qi = 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tmli-constituent-composite-agreement.md
-/

namespace QOU.MassTheory.Backing.TmliConstituentCompositeAgreement

open QOU.MathlibExt.OcneanuTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **Monotone case** (`lem:tmli-constituent-composite-agreement`): the Markov
trace of a generator-monotone word with reduced letters `a σ + b` equals the
constituent product `∏ᵢ (z aᵢ + bᵢ)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tmli-constituent-composite-agreement.md
theorem monotone_agreement (T : MarkovTrace R A) (a b : ℕ → R) (n k : ℕ) :
    ∏ i ∈ Finset.range k, (T.z * a (n + i) + b (n + i))
      = T.tr (T.chainWord a b n k) := by
  rw [T.tr_chainWord]
  exact Finset.prod_congr rfl (fun i _ => by ring)

/-- **Cyclic rotations** (`lem:tmli-constituent-composite-agreement`): rotating
a monotone word `w₀ ⋯ w_{j+k-1}` to `w_j ⋯ w_{j+k-1} w₀ ⋯ w_{j-1}` does not
change the agreement. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tmli-constituent-composite-agreement.md
theorem rotated_agreement (T : MarkovTrace R A) (a b : ℕ → R) (n j k : ℕ) :
    ∏ i ∈ Finset.range (j + k), (T.z * a (n + i) + b (n + i))
      = T.tr (stabWord (fun m => T.chainLetter (a m) (b m) m) (n + j) k
          * stabWord (fun m => T.chainLetter (a m) (b m) m) n j) := by
  rw [T.tr_mul_comm, ← stabWord_add, monotone_agreement]
  rfl

/-- The composite trace of `σ₀σ₁σ₀σ₁` under the Hecke quadratic and braid
relations: `h (h z² + z) + z²`. -/
theorem tr_s0s1s0s1 (T : MarkovTrace R A) (h : R)
    (hq0 : T.g 0 * T.g 0 = h • T.g 0 + 1) (hq1 : T.g 1 * T.g 1 = h • T.g 1 + 1)
    (hbr : T.g 0 * T.g 1 * T.g 0 = T.g 1 * T.g 0 * T.g 1) :
    T.tr (T.g 0 * T.g 1 * T.g 0 * T.g 1) = h * (h * T.z ^ 2 + T.z) + T.z ^ 2 := by
  have hg0 : T.g 0 ∈ T.H 1 := T.g_mem 0
  -- β = h σ₀σ₁σ₀ + σ₁σ₀
  have hw : T.g 0 * T.g 1 * T.g 0 * T.g 1
      = h • (T.g 0 * T.g 1 * T.g 0) + T.g 1 * T.g 0 := by
    calc T.g 0 * T.g 1 * T.g 0 * T.g 1 = T.g 1 * T.g 0 * (T.g 1 * T.g 1) := by
            rw [hbr]; simp only [mul_assoc]
      _ = h • (T.g 1 * T.g 0 * T.g 1) + T.g 1 * T.g 0 := by
            rw [hq1, mul_add, mul_smul_comm, mul_one]
      _ = h • (T.g 0 * T.g 1 * T.g 0) + T.g 1 * T.g 0 := by rw [hbr]
  -- tr(σ₀σ₁) = z², tr(σ₀σ₁σ₀) = z (h z + 1)
  have h01 : T.tr (T.g 0 * T.g 1) = T.z ^ 2 := by
    rw [T.markov 1 (T.g 0) hg0, T.tr_gen, pow_two]
  have h010 : T.tr (T.g 0 * T.g 1 * T.g 0) = T.z * (h * T.z + 1) := by
    have hmem : h • T.g 0 + 1 ∈ T.H 1 :=
      (T.H 1).add_mem ((T.H 1).smul_mem hg0 h) (T.H 1).one_mem
    rw [T.tr_mul_comm, ← mul_assoc, hq0, T.markov 1 _ hmem, map_add, map_smul,
      T.tr_gen, T.tr_one, smul_eq_mul]
  rw [hw, map_add, map_smul, h010, T.tr_mul_comm, h01, smul_eq_mul]
  ring

/-- **Non-monotone defect** (`lem:tmli-constituent-composite-agreement`): for
`β = σ₀σ₁σ₀σ₁` the letters at `σ₀` and at `σ₁` each reduce to `σ² = h σ + 1`,
so the grouped constituent product is `(h z + 1)²`, and the composite trace
exceeds it by `z² - h z - 1`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tmli-constituent-composite-agreement.md
theorem nonmonotone_defect (T : MarkovTrace R A) (h : R)
    (hq0 : T.g 0 * T.g 0 = h • T.g 0 + 1) (hq1 : T.g 1 * T.g 1 = h • T.g 1 + 1)
    (hbr : T.g 0 * T.g 1 * T.g 0 = T.g 1 * T.g 0 * T.g 1) :
    T.tr (T.g 0 * T.g 1 * T.g 0 * T.g 1) - (T.z * h + 1) * (T.z * h + 1)
      = T.z ^ 2 - h * T.z - 1 := by
  rw [tr_s0s1s0s1 T h hq0 hq1 hbr]
  ring

/-- **The defect at the canonical parameter** (`lem:tmli-constituent-composite-agreement`):
at `(q²+1) z = q³` and `h = q - q⁻¹`, the defect is `-(q⁴+q²+1)/(q²+1)²`,
stated with the denominator cleared. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tmli-constituent-composite-agreement.md
theorem nonmonotone_defect_canonical (T : MarkovTrace R A) (q qi : R) (hq : q * qi = 1)
    (hz : (q ^ 2 + 1) * T.z = q ^ 3)
    (hq0 : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1)
    (hq1 : T.g 1 * T.g 1 = (q - qi) • T.g 1 + 1)
    (hbr : T.g 0 * T.g 1 * T.g 0 = T.g 1 * T.g 0 * T.g 1) :
    (q ^ 2 + 1) ^ 2 * (T.tr (T.g 0 * T.g 1 * T.g 0 * T.g 1)
        - (T.z * (q - qi) + 1) * (T.z * (q - qi) + 1))
      = -(q ^ 4 + q ^ 2 + 1) := by
  rw [nonmonotone_defect T (q - qi) hq0 hq1 hbr]
  linear_combination ((q ^ 2 + 1) * T.z + q ^ 3 - (q ^ 2 + 1) * (q - qi)) * hz
    + ((q ^ 2 + 1) * q ^ 2) * hq

/-- **Constituent/composite agreement** (`lem:tmli-constituent-composite-agreement`),
all parts: agreement on monotone words and on their cyclic rotations, and the
defect `-(q⁴+q²+1)/(q²+1)²` (denominator cleared) for `σ₀σ₁σ₀σ₁`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tmli-constituent-composite-agreement.md
theorem tmli_constituent_composite_agreement (T : MarkovTrace R A) (a b : ℕ → R)
    (n j k : ℕ) (q qi : R) (hq : q * qi = 1)
    (hz : (q ^ 2 + 1) * T.z = q ^ 3)
    (hq0 : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1)
    (hq1 : T.g 1 * T.g 1 = (q - qi) • T.g 1 + 1)
    (hbr : T.g 0 * T.g 1 * T.g 0 = T.g 1 * T.g 0 * T.g 1) :
    (∏ i ∈ Finset.range (j + k), (T.z * a (n + i) + b (n + i))
      = T.tr (T.chainWord a b n (j + k))) ∧
    (∏ i ∈ Finset.range (j + k), (T.z * a (n + i) + b (n + i))
      = T.tr (stabWord (fun m => T.chainLetter (a m) (b m) m) (n + j) k
          * stabWord (fun m => T.chainLetter (a m) (b m) m) n j)) ∧
    (q ^ 2 + 1) ^ 2 * (T.tr (T.g 0 * T.g 1 * T.g 0 * T.g 1)
        - (T.z * (q - qi) + 1) * (T.z * (q - qi) + 1))
      = -(q ^ 4 + q ^ 2 + 1) :=
  ⟨monotone_agreement T a b n (j + k), rotated_agreement T a b n j k,
    nonmonotone_defect_canonical T q qi hq hz hq0 hq1 hbr⟩

end QOU.MassTheory.Backing.TmliConstituentCompositeAgreement

