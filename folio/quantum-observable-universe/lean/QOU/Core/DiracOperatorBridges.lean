import QOU.Core.CategoricalDiracOddPair
import QOU.Core.DiracHorizontalVerticalWeights

/-!
# Local Dirac operators restated through the corpus ones

Owner card 2026-12-19 ("D1 + D2", then "All"), audit
`docs/audits/2026-12-19-dirac-operator-usage-audit.md` §3.3. Several files define their own
odd or two-term Dirac operator. Each is proved equal to an instance of the corpus operator, so
results about the corpus operator apply to it. No existing definition changes.

* **Odd pair** (`MathlibExt/CategoryTheory/OddDirac.lean`).
  `MathlibExt.OddDirac.eq_oddDirac_of_offDiagonal`: an endomorphism of a biproduct whose
  diagonal blocks vanish is the odd Dirac operator of its off-diagonal blocks.
* **Cone** (this file). `CategoricalDiracOperator.dirac_eq_cone_extensions`: when the
  connection term splits as `∇_H + ∇_V` with Reeb term `∇_V`, the categorical Dirac morphism
  is the radial restriction of both cone extensions `coneDiracH`, `coneDiracJ`.
* **Dolbeault** (`QOU/Lichnerowicz/DolbeaultDiracSquare.lean`, end):
  `DolbeaultDirac.oddDirac_prodBicone`, `grading_prodBicone`.
* **Podleś** (`QOU/QuantumGroup/PodlesSpinorDirac.lean`, end): `dirac_eq_dolbeault`,
  `oddDirac_podles`, `chirality_eq_grading`, `corpusDirac_eq_twoTerm`.
* **Kähler–Dirac lattice** (`MathlibExt/Electrical/KahlerDiracOddPair.lean`):
  `kd_eq_oddDirac`, `kd_anticomm_grade`.

The module-level bridges sit in files that already work with linear maps, so no new module
crosses the pre-transcription line. Not covered: the 3D Woronowicz spinor operators and
`PodlesSpinorModule.corpusDirac`'s Reeb lift `L`, which wait on the spinor-lift ruling
(2026-12-07); `LagrangianKZ.dirac`, which reweights a single linear map and carries no
odd-pair or Frobenius–Hopf structure to tie. Generic rings throughout (§7c); no measured value.

## References

- [connes1994] Noncommutative Geometry
- [leitner2026] dynamics-of-the-vacuum/odd-dirac-operator
-/

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits

namespace QOU.DiracBridges


section Cone
open QOU.Core.DiracHorizontalVerticalWeights
universe u v
variable {R : Type*} [CommRing R]
    {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] [Preadditive C] [Linear R C]

/-- **Both cone extensions restrict to the categorical Dirac morphism.** If the connection
term is `∇_H + ∇_V` and the Reeb term is `∇_V`, then in `End A` the categorical Dirac morphism
equals `coneDiracH q⁻¹ ∇_H ∇_V 0` and `coneDiracJ q⁻¹ ∇_H ∇_V 0`. -/
theorem CategoricalDiracOperator.dirac_eq_cone_extensions {fh : QOU.FrobeniusHopfData C}
    (D : QOU.CategoricalDiracOperator R C fh) (gH gV : End fh.obj)
    (hN : End.of D.nablaEndo = gH + gV) (hP : End.of D.reeb = gV) :
    End.of D.dirac = coneDiracH D.qinv gH gV 0 ∧ End.of D.dirac = coneDiracJ D.qinv gH gV 0 := by
  obtain ⟨h1, h2⟩ := cone_extensions_restrict D.qinv gH gV
  rw [h1, h2, ← hN, ← hP, D.dirac_formula]
  exact ⟨rfl, rfl⟩

end Cone

end QOU.DiracBridges
