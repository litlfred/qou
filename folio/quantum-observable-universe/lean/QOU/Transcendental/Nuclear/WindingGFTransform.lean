import QOU.Transcendental.Nuclear.WindingGFTransform.GfThreeTermOfSqDominated
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing

/-!
# QOU.QBeta.WindingGFTransform — the winding generating-function transform
of the 4₁ index annihilator (bean qou-3bp8, route 2b of qou-qnnq)

#4433 established that the winding sum `F_m(w) = Σ_e I₄₁(m,e)(q̃)·wᵉ` has
radius of convergence exactly 1, while the corpus sheet `w = q₀²e^{2iϑ}`
lies outside the annulus: the physical effective Stokes coefficient
requires analytic continuation. The continuation vehicle is the DGG
quantum A-polynomial annihilator (eq C.7 of [dimofte-gaiotto-gukov2013],
glyph-decoded and grid-certified in-corpus by
`qbeta_g3_annihilator_certification.py`, re-certified at the substrate
point by the qou-3bp8 W1 probe), whose expanded scalar form is carried
here as the conditional class `FourOneIndexAnnihilated` (§3b-cond: a
cited literature input, NOT proved here — everything downstream is
conditional on it and says so in its hypotheses).

The theorem `gf_three_term` is the load-bearing derived step: given the
annihilator and `HasSum` hypotheses for the three winding rows at their
respective arguments, the generating functions satisfy an exact
three-term functional equation relating `F_{m−1}(w/s)`, `F_m(w)`, and
`F_{m+1}(s·w)` (with `s = √q̃`). Because `|1/s| = q₀^{1/2} > 1`, solving
for the `F_{m−1}(w/s)` term expresses an OUTER-argument value through
values at smaller radius — the exact outward continuation ladder used by
the W2 stepping probe. The numerical A2 certification of the W1 probe
checks the same relation inside the annulus; this file replaces
"numerically certified algebra" with a machine-checked proof.

Also here:
* `pairedWindowSum_unit_sheet_im_zero` — the unit-sheet bar-even lemma of
  #4433: a real winding family in paired form evaluated at `w = e^{iθ}`
  has vanishing imaginary part (amphichirality ⇒ no bar-odd part without
  radial deformation).
* `SDeformedVolumeChannelWinding` — the bean-qou-awpk schema item: the
  Stokes coefficient carried per winding class, tied to the constant
  `A_ω` of the base channel as its `w = 1` total.

-- Ref: [dimofte-gaiotto-gukov2013] https://doi.org/10.4310/ATMP.2013.v17.n5.a3 (arXiv:1112.5179, eq. C.7)
-- Ref: [garoufalidis-gu-marino2023peacock] https://doi.org/10.1007/s40687-023-00391-1 (arXiv:2012.00062)

This file is split into a chain under `WindingGFTransform/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
