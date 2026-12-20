import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Pauli witnesses in characters

The hecke-engine nucleus element is a product of one crossing factor per
ordered pair of strands: `σ` for a proton pair, `σ - h` (that is `σ⁻¹`) for a
neutron pair, and the doubled average `2σ - h` (that is `σ + σ⁻¹`) for a mixed
pair, with `h = q - q⁻¹`. The two one-dimensional characters of `H_A(q)`,
`χ_(A) : σ ↦ q` and `χ_(1^A) : σ ↦ -q⁻¹`, are ring maps, so on the element they
are products of the per-crossing values below.

Each crossing has a fixed alternating-to-symmetric ratio: `-q⁻²` (proton pair),
`-q²` (neutron pair), `-1` (mixed pair). A proton pair and a neutron pair
cancel, so for `Z = N` the Pauli ratio `χ_(1^A)/χ_(A)` of the unprojected
element is `(-1)^(A choose 2)`.

Stated over a commutative ring with `q * qi = 1`; no fractions (the mixed
factor is doubled, and the `2` cancels in the ratio).
Probe: `computations/probes/pauli_witness_characters/probe.py` (preregistered,
`docs/audits/2026-12-19-pauli-witness-characters-prereg.md`).
-/

namespace QOU.MassTheory.PauliWitness

/-- The three crossing types of the nucleus element. -/
inductive CrossingType
  | pp | nn | pn
  deriving DecidableEq

variable {R : Type*} [CommRing R]

/-- Value of `χ_(A)` (`σ ↦ q`) on one crossing factor. -/
def symChar (q qi : R) : CrossingType → R
  | .pp => q
  | .nn => q - (q - qi)
  | .pn => 2 * q - (q - qi)

/-- Value of `χ_(1^A)` (`σ ↦ -q⁻¹`) on one crossing factor. -/
def altChar (q qi : R) : CrossingType → R
  | .pp => -qi
  | .nn => -qi - (q - qi)
  | .pn => 2 * (-qi) - (q - qi)

/-- The per-crossing alternating-to-symmetric ratio. -/
def pauliRatio (q qi : R) : CrossingType → R
  | .pp => -(qi * qi)
  | .nn => -(q * q)
  | .pn => -1

theorem altChar_eq_ratio_mul_symChar (q qi : R) (hq : q * qi = 1)
    (t : CrossingType) : altChar q qi t = pauliRatio q qi t * symChar q qi t := by
  cases t <;> simp only [altChar, pauliRatio, symChar]
  · linear_combination qi * hq
  · linear_combination q * hq
  · ring

/-- On a whole nucleus (a list of crossings) the alternating character is the
product of the per-crossing ratios times the symmetric character. -/
theorem altChar_prod_eq (q qi : R) (hq : q * qi = 1) (l : List CrossingType) :
    (l.map (altChar q qi)).prod
      = (l.map (pauliRatio q qi)).prod * (l.map (symChar q qi)).prod := by
  induction l with
  | nil => simp
  | cons t l ih =>
    simp only [List.map_cons, List.prod_cons, ih, altChar_eq_ratio_mul_symChar q qi hq t]
    ring

/-- A proton pair and a neutron pair cancel in the Pauli ratio. -/
theorem pauliRatio_pp_mul_nn (q qi : R) (hq : q * qi = 1) :
    pauliRatio q qi .pp * pauliRatio q qi .nn = 1 := by
  simp only [pauliRatio]
  linear_combination (q * qi + 1) * hq

/-- With equal numbers of proton and neutron pairs and an even number of mixed
pairs, the two one-dimensional characters agree on the nucleus element: the
Pauli ratio is exactly `1`. -/
theorem altChar_eq_symChar_balanced (q qi : R) (hq : q * qi = 1) (a b : ℕ) :
    ((List.replicate a CrossingType.pp ++ List.replicate a CrossingType.nn ++
        List.replicate (2 * b) CrossingType.pn).map (altChar q qi)).prod
      = ((List.replicate a CrossingType.pp ++ List.replicate a CrossingType.nn ++
        List.replicate (2 * b) CrossingType.pn).map (symChar q qi)).prod := by
  rw [altChar_prod_eq q qi hq]
  have hr : ((List.replicate a CrossingType.pp ++ List.replicate a CrossingType.nn ++
      List.replicate (2 * b) CrossingType.pn).map (pauliRatio q qi)).prod = 1 := by
    simp only [List.map_append, List.map_replicate, List.prod_append,
      List.prod_replicate]
    rw [← mul_pow, pauliRatio_pp_mul_nn q qi hq, one_pow, one_mul, pow_mul]
    simp [pauliRatio]
  rw [hr, one_mul]

end QOU.MassTheory.PauliWitness
