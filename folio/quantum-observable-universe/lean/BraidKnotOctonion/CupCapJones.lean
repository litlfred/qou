import BraidKnotOctonion.JonesMarkovCommRing
import HeckeTemperleyLieb.CupCapClosure

/-!
# From a cup and a cap to the Jones polynomial

`cup_cap_jones`: let `X` be its own dual in a linear monoidal category over a commutative ring, with
circle value `q + q⁻¹`, a unit. Resolve a crossing as `q - ε ≫ η` and its inverse as `q⁻¹ - ε ≫ η`.
Then the crossings are inverse to each other; closing the strands of a braid word with cups and caps
is `(q + q⁻¹)^{n+1}` times the unique Markov trace at `z = q³/(q²+1)`; and it is
`(q + q⁻¹) q^{2w} V` on the closed braid, `V` the Jones polynomial and `w` the sum of the signs.

Base ring (§7c): any commutative ring; `q - q⁻¹` is not a zero divisor for the last clause.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

set_option autoImplicit false

universe v u

namespace QOU.BraidsAndKnots.CupCapJones

open CategoryTheory MonoidalCategory QOU.SchurWeyl QOU.SchurWeyl.JonesPolynomialClosure
open QOU.SchurWeyl.HeckeCoset (MarkovTraceFamily)
open QOU.HeckeTemperleyLieb.CupCapClosure QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
open QOU.Torsion.MassTraceMarkov (signedLength)
open PLDiagram
open scoped nonZeroDivisors

variable {K : Type*} [CommRing K] {q : Kˣ}
variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear K C] (X : C) [ExactPairing X X]

/-- A letter of a braid word: `q - ε ≫ η` for a positive crossing, `q⁻¹ - ε ≫ η` for a negative
one, on the strands counted from the far end. -/
noncomputable def letter (q : Kˣ) {n : ℕ} (x : Fin n × Bool) : End (strandPow X (n + 1)) :=
  crossing X (if x.2 then (q : K) else ((q⁻¹ : Kˣ) : K)) n x.1.rev

/-- **From a cup and a cap to the Jones polynomial.** -/
theorem cup_cap_jones (h2 : IsUnit ((q : K) + ((q⁻¹ : Kˣ) : K)))
    (hd : η_ X X ≫ ε_ X X = ((q : K) + ((q⁻¹ : Kˣ) : K)) • 𝟙 (𝟙_ C)) :
    (∀ (n : ℕ) (i : Fin n), letter X q (i, true) * letter X q (i, false) = 1 ∧
      letter X q (i, false) * letter X q (i, true) = 1) ∧
    (∃ T : MarkovTraceFamily K (q : K) ((q⁻¹ : Kˣ) : K)
        ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)),
      (∀ (S : MarkovTraceFamily K (q : K) ((q⁻¹ : Kˣ) : K)
          ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1))) (n : ℕ)
          (x : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) n), S.tr n x = T.tr n x) ∧
      ∀ (n : ℕ) (w : List (Fin n × Bool)),
        closure K X (n + 1) (w.map (letter X q)).prod
          = (((q : K) + ((q⁻¹ : Kˣ) : K)) ^ (n + 1)
              * T.tr n (heckeWord (q : K) ((q⁻¹ : Kˣ) : K) w)) • (1 : End (𝟙_ C))) ∧
    ((q : K) - ((q⁻¹ : Kˣ) : K) ∈ K⁰ → ∀ V : Bundled.{0} → K, IsJones q V →
      ∀ (n : ℕ) (w : List (Fin n × Bool)),
        closure K X (n + 1) (w.map (letter X q)).prod
          = (((q : K) + ((q⁻¹ : Kˣ) : K)) * ((q ^ (2 * signedLength w) : Kˣ) : K) * V (bc w))
              • (1 : End (𝟙_ C))) := by
  have hq := q.mul_inv
  have hz : (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) * ((q : K) + ((q⁻¹ : Kˣ) : K))
      = (q : K) ^ 2 := by
    have e1 : (q : K) ^ 2 + 1 = (q : K) * ((q : K) + ((q⁻¹ : Kˣ) : K)) := by
      linear_combination -hq
    have h3 : IsUnit ((q : K) ^ 2 + 1) := e1 ▸ q.isUnit.mul h2
    linear_combination (q : K) ^ 2 * Ring.mul_inverse_cancel _ h3
      - (q : K) ^ 2 * Ring.inverse ((q : K) ^ 2 + 1) * e1
  have hword : ∀ (n : ℕ) (w : List (Fin n × Bool)),
      heckeAct X hq hd n (heckeWord (q : K) ((q⁻¹ : Kˣ) : K) w) = (w.map (letter X q)).prod := by
    intro n w
    rw [heckeWord, map_list_prod, List.map_map]
    congr 1
    refine List.map_congr_left fun x _ => ?_
    rcases x with ⟨i, _ | _⟩
    · simp only [Function.comp, heckeLetter, letter, crossing, Bool.false_eq_true, ite_false,
        map_sub, map_smul, map_one, heckeAct_σ]
      module
    · simp [Function.comp, heckeLetter, letter, heckeAct_σ]
  obtain ⟨T, hT, -, -, -, -, -, -, hV⟩ := JonesMarkovCommRing.jones_markov_trace_commRing h2
  have hcl : ∀ (n : ℕ) (w : List (Fin n × Bool)),
      closure K X (n + 1) (w.map (letter X q)).prod
        = (((q : K) + ((q⁻¹ : Kˣ) : K)) ^ (n + 1)
            * T.tr n (heckeWord (q : K) ((q⁻¹ : Kˣ) : K) w)) • (1 : End (𝟙_ C)) := fun n w => by
    rw [← hword, closure_heckeAct X hq hd hz T]
  refine ⟨fun n i => ?_, ⟨T, hT, hcl⟩, fun hu V hJ n w => ?_⟩
  · have e := cc_sq X hd n i.rev
    constructor <;>
    · simp only [letter, crossing, ite_true, Bool.false_eq_true, ite_false, sub_mul, mul_sub,
        smul_mul_assoc, mul_smul_comm, one_mul, mul_one, e, smul_sub, smul_smul, hq, q.inv_mul]
      module
  · rw [hcl, hV hu V hJ n w]
    congr 1
    have e : ((q ^ (2 * signedLength w) : Kˣ) : K) * ((q ^ (-(2 * signedLength w)) : Kˣ) : K) = 1 := by
      rw [← Units.val_mul, ← zpow_add]; simp
    linear_combination (-((q : K) + ((q⁻¹ : Kˣ) : K)) ^ (n + 1)
      * T.tr n (heckeWord (q : K) ((q⁻¹ : Kˣ) : K) w)) * e

end QOU.BraidsAndKnots.CupCapJones
