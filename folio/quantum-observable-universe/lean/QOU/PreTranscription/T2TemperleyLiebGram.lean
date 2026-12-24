import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation

/-!
# Stage `T2`: the four-strand Gram matrix of a self-dual generator, entries written out

A rank-two self-dual object with cup `∪ = Σ U i j · e_i ⊗ e_j` and cap `∩(e_i ⊗ e_j) = C i j`,
both snake identities with sign `ν` (`C U = ν I` and `U C = ν I`, written out entry by entry),
and loop value `d = ∩ ∘ ∪ = Σ C i j U i j`.  The two planar four-strand states
`u_s = ∪ ⊗ ∪` and `u_t = (id ⊗ ∪ ⊗ id) ∘ ∪`, paired against `∩ ⊗ ∩` and `∩ ∘ (id ⊗ ∩ ⊗ id)`,
have Gram matrix `[[d², ν d], [ν d, d²]]` with determinant `d² (d² - 1)` when `ν² = 1`; when the
determinant is a unit the two states are linearly independent.

Ring-first: entries are eight scalars `u00 … c11` of a commutative ring, no matrices, no
fractions, no `classical`, no `sorry`, no axioms.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2TemperleyLiebGram

variable {R : Type*} [CommRing R]

/-- **The four-strand Gram matrix.**  `Gss, Gst, Gts, Gtt` are the four pairings of the costates
`∩⊗∩`, `∩∘(id⊗∩⊗id)` with the states `∪⊗∪`, `(id⊗∪⊗id)∘∪`, each a sum over the 16 colourings of
the four strands. -/
theorem four_strand_gram
    (u00 u01 u10 u11 c00 c01 c10 c11 ν : R)
    -- snake `(∩ ⊗ id)(id ⊗ ∪) = ν id`, i.e. `C U = ν I`
    (h00 : c00 * u00 + c01 * u10 = ν) (h01 : c00 * u01 + c01 * u11 = 0)
    (h10 : c10 * u00 + c11 * u10 = 0) (h11 : c10 * u01 + c11 * u11 = ν)
    -- snake `(id ⊗ ∩)(∪ ⊗ id) = ν id`, i.e. `U C = ν I`
    (k00 : u00 * c00 + u01 * c10 = ν) (k01 : u00 * c01 + u01 * c11 = 0)
    (k10 : u10 * c00 + u11 * c10 = 0) (k11 : u10 * c01 + u11 * c11 = ν) :
    let U : Fin 2 → Fin 2 → R := ![![u00, u01], ![u10, u11]]
    let C : Fin 2 → Fin 2 → R := ![![c00, c01], ![c10, c11]]
    let d : R := ∑ i, ∑ j, C i j * U i j
    let Gss : R := ∑ a, ∑ b, ∑ c, ∑ e, C a b * C c e * (U a b * U c e)
    let Gst : R := ∑ a, ∑ b, ∑ c, ∑ e, C a b * C c e * (U a e * U b c)
    let Gts : R := ∑ a, ∑ b, ∑ c, ∑ e, C a e * C b c * (U a b * U c e)
    let Gtt : R := ∑ a, ∑ b, ∑ c, ∑ e, C a e * C b c * (U a e * U b c)
    Gss = d ^ 2 ∧ Gst = ν * d ∧ Gts = ν * d ∧ Gtt = d ^ 2 ∧
    (ν ^ 2 = 1 → Gss * Gtt - Gst * Gts = d ^ 2 * (d ^ 2 - 1)) := by
  intro U C d Gss Gst Gts Gtt
  have eSS : Gss = d ^ 2 := by
    simp [Gss, d, U, C, Fin.sum_univ_two]
    ring
  have eTT : Gtt = d ^ 2 := by
    simp [Gtt, d, U, C, Fin.sum_univ_two]
    ring
  have eTS : Gts = ν * d := by
    simp [Gts, d, U, C, Fin.sum_univ_two]
    linear_combination (c00 * u00 + c10 * u10) * h00 + (c01 * u00 + c11 * u10) * h01
      + (c00 * u01 + c10 * u11) * h10 + (c01 * u01 + c11 * u11) * h11
  have eST : Gst = ν * d := by
    simp [Gst, d, U, C, Fin.sum_univ_two]
    linear_combination (c00 * u00 + c10 * u10) * k00 + (c00 * u01 + c10 * u11) * k01
      + (c01 * u00 + c11 * u10) * k10 + (c01 * u01 + c11 * u11) * k11
  refine ⟨eSS, eST, eTS, eTT, fun hν => ?_⟩
  rw [eSS, eST, eTS, eTT]
  linear_combination (-(d ^ 2)) * hν

/-- **Independence from the Gram determinant.**  If `x u_s + y u_t` pairs to zero against both
costates and the Gram determinant is a unit, then `x = y = 0`. -/
theorem independent_of_gram_unit (Gss Gst Gts Gtt x y : R)
    (hdet : IsUnit (Gss * Gtt - Gst * Gts))
    (hs : x * Gss + y * Gst = 0) (ht : x * Gts + y * Gtt = 0) : x = 0 ∧ y = 0 := by
  obtain ⟨w, hw⟩ := hdet.exists_right_inv
  constructor
  · linear_combination (w * Gtt) * hs - (w * Gst) * ht - x * hw
  · linear_combination (w * Gss) * ht - (w * Gts) * hs - y * hw

end QOU.PreTranscription.T2TemperleyLiebGram
