import QOU.BraidsAndKnots.GenBraid.LinkTypes
import QOU.BraidsAndKnots.KashaevLinkModel

/-!
# Theorem 4.9 of Murakami–Murakami for links in `ℝ³`

Links are nonempty polygonal links in `ℝ³` up to Δ-moves (`linkTypes`), where Markov's and Alexander's theorems are proved.

* `colouredJonesR3`: the `N`-dimensional coloured Jones polynomial of a link, for every unit `r` of every commutative ring,
  `s = r²`.
* `murakami_murakami`: for `r` a root of `Φ_{4N}` and `N` invertible, Kashaev's enhanced Yang–Baxter operator defines exactly
  one invariant of links, and it is `colouredJonesR3` at `r` (`murakami_murakami_eq`).

-- Ref: [murakami-murakami2001] Theorem 4.9
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.KashaevJones

open _root_.MathlibExt.KashaevJones QOU.LinkCarrier QOU.MathlibExt.PL.GeomBraid

variable {R : Type*} [CommRing R] (N : ℕ) [NeZero N] (r : Rˣ)

/-- **The coloured Jones polynomial of a link in `ℝ³`.** -/
noncomputable def colouredJonesR3 : linkTypes.carrier → R :=
  colouredJonesLink linkTypes markovTheorem_linkTypes alexanderTheorem_linkTypes N r

variable {N r} [Invertible (N : R)] (hr : (Polynomial.cyclotomic (4 * N) R).IsRoot (r : R))

/-- **Theorem 4.9 of Murakami–Murakami, for links**: exactly one function on links in `ℝ³` gives `T_{S_K,1}(b)` on the
closure of every braid `b`. -/
theorem murakami_murakami : ∃! K : linkTypes.carrier → R,
    ∀ a : AnyBraid, (kashaevEnh hr).openInv a.1 (libraryEquiv a.1 a.2) = K (linkTypes.close a) • 1 :=
  existsUnique_kashaevLink linkTypes markovTheorem_linkTypes alexanderTheorem_linkTypes hr

/-- That function is the `N`-dimensional coloured Jones polynomial at `r`. -/
theorem murakami_murakami_eq (K : linkTypes.carrier → R)
    (hK : ∀ a : AnyBraid, (kashaevEnh hr).openInv a.1 (libraryEquiv a.1 a.2) = K (linkTypes.close a) • 1) :
    K = colouredJonesR3 N r :=
  kashaevLink_eq linkTypes markovTheorem_linkTypes alexanderTheorem_linkTypes hr K hK

end QOU.LinkCarrier.KashaevJones
