import HeckeTemperleyLieb.MarkovMoveInvariance
import QOU.BraidsAndKnots.GenBraid.LinkTypes
import QOU.BraidsAndKnots.KashaevLinkModel

/-!
# Level independence of the transfer matrix

Let `T` be a Markov trace on a braided tower over a commutative ring `R`, with units `s`, `t` such
that `s² = z` and `t² = z₋`. The trace of a word whose blocks `a σ + b` come in increasing order
of the generators is the product of the factors `z a + b`, also after a cyclic rotation. The trace
normalised by writhe and number of strands, `s^{-(n+e)} t^{-(n-e)} tr(ρ β)`, depends only on the
link type of the closed braid: it is a function on the link types in `ℝ³`.

The first part is `transfer_matrix_level_independence` in
`HeckeTemperleyLieb/MarkovMoveInvariance.lean`. The second part combines it with Markov's theorem
for polygonal links (`markovTheorem_linkTypes`).

LaTeX label: `prop:transfer-matrix-level-independence`
-/

namespace QOU.BraidsAndKnots.LevelIndependence

open QOU.MathlibExt QOU.MathlibExt.Braid QOU.MathlibExt.OcneanuTrace
open QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.MarkovMoveInvariance
open QOU.LinkCarrier QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL.GeomBraid

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) [BraidedTower T] {s t : Rˣ}

/-- Braids whose closures have the same link type have equal normalised traces. -/
theorem normTr_eq_of_linkType (hs : (s : R) ^ 2 = T.z) (ht : (t : R) ^ 2 = T.zinv)
    {a b : AnyBraid} (h : linkTypes.close a = linkTypes.close b) :
    normTr T s t (lib a) = normTr T s t (lib b) :=
  normTr_eq_of_markovEquiv T hs ht (lib_markov ((markovTheorem_linkTypes a b).1 h))

/-- The normalised trace is a function on link types, and only one function restricts to it. -/
theorem existsUnique_linkInvariant (hs : (s : R) ^ 2 = T.z) (ht : (t : R) ^ 2 = T.zinv) :
    ∃! F : linkTypes.carrier → R, ∀ a : AnyBraid, F (linkTypes.close a) = normTr T s t (lib a) := by
  classical
  have hsurj : ∀ K, ∃ a, linkTypes.close a = K := alexanderTheorem_linkTypes
  refine ⟨fun K => normTr T s t (lib (hsurj K).choose), fun a =>
    normTr_eq_of_linkType T hs ht (hsurj (linkTypes.close a)).choose_spec, fun G hG => ?_⟩
  funext K
  obtain ⟨a, rfl⟩ := hsurj K
  rw [hG]
  exact (normTr_eq_of_linkType T hs ht (hsurj (linkTypes.close a)).choose_spec).symm

/-- **Statement of `prop:transfer-matrix-level-independence`.** -/
theorem level_independence (hs : (s : R) ^ 2 = T.z) (ht : (t : R) ^ 2 = T.zinv) :
    (∀ (a b : ℕ → R) (n j k : ℕ),
      T.tr (T.chainWord a b n k) = ∏ i ∈ Finset.range k, (T.z * a (n + i) + b (n + i)) ∧
      T.tr (stabWord (fun m => T.chainLetter (a m) (b m) m) (n + j) k
          * stabWord (fun m => T.chainLetter (a m) (b m) m) n j)
        = ∏ i ∈ Finset.range (j + k), (T.z * a (n + i) + b (n + i))) ∧
    (∀ (n : ℕ) (β β' : BraidGroup n), IsConj β β' →
      T.tr (rep T n β : A) = T.tr (rep T n β' : A)) ∧
    ∃! F : linkTypes.carrier → R,
      ∀ a : AnyBraid, F (linkTypes.close a) = normTr T s t (lib a) := by
  obtain ⟨h1, h2, h3, -⟩ := transfer_matrix_level_independence T hs ht
  exact ⟨fun a b n j k => ⟨(h1 a b n k).symm, (h2 a b n j k).symm⟩, h3,
    existsUnique_linkInvariant T hs ht⟩

end QOU.BraidsAndKnots.LevelIndependence
