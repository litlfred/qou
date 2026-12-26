import HeckeTemperleyLieb.HomflyMFW
import BraidKnotOctonion.MortonFranksWilliams

/-!
# The MFW witness of an actual braid word

Bean `qou-e6db` (step 4).  `QOU.Knot.MortonFranksWilliams.MFWWitness` carries the two
Morton–Franks–Williams inequalities as hypotheses.  `HomflyMFW.homfly_window` proves them for
the HOMFLY polynomial of the closure of any signed braid word, so here they are discharged: for
`P(w) ≠ 0`, `mfwWitness` builds the witness with `dmin`, `dmax` the least and greatest
`v`-exponents of `P(w)`, and `braid_index_bound` is the MFW braid-index bound for that word.

-- Ref: [franks-williams1987] https://doi.org/10.1090/S0002-9947-1987-0896009-2
-/

namespace QOU.SchurWeyl.HomflyMFW

open LaurentPolynomial QOU.Knot.MortonFranksWilliams

variable {K : Type*} [CommRing K] (zinv q qi : K)

/-- **MFW for an actual braid word**: the witness, with both inequalities proved. -/
noncomputable def mfwWitness (n : ℕ) (w : List (Letter n)) (h : homfly zinv q qi n w ≠ 0) :
    MFWWitness :=
  have hs : (homfly zinv q qi n w).coeff.support.Nonempty := Finsupp.support_nonempty_iff.mpr (mt AddMonoidAlgebra.coeff_eq_zero.1 h)
  have hW := homfly_window zinv q qi n w
  { n := n + 1
    e := expSum w
    dmin := (homfly zinv q qi n w).coeff.support.min' hs
    dmax := (homfly zinv q qi n w).coeff.support.max' hs
    one_le_n := by omega
    mfw_lower := by
      have := (hW _ (Finset.min'_mem _ hs)).1
      push_cast; linarith
    mfw_upper := by
      have := (hW _ (Finset.max'_mem _ hs)).2
      push_cast; linarith
    dmin_le_dmax := Finset.min'_le_max' _ hs }

/-- **The MFW braid-index bound for an actual braid word**: the `v`-spread of the HOMFLY
polynomial of its closure is at most `2 · (strands − 1)`. -/
theorem braid_index_bound (n : ℕ) (w : List (Letter n)) (h : homfly zinv q qi n w ≠ 0) :
    (mfwWitness zinv q qi n w h).dmax - (mfwWitness zinv q qi n w h).dmin + 2
      ≤ 2 * ((n : ℤ) + 1) :=
  (mfwWitness zinv q qi n w h).braid_bound

end QOU.SchurWeyl.HomflyMFW
