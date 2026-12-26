import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:biane-approximate-factorisation-concentration",
  title:
    "Biane's concentration theorem: approximately factorising characters of symmetric groups concentrate on few irreducible characters",
  lean: {
    ref: "qou:QOU.Observations.BianeConcentration.bianeTheorem2",
    validation: "not_checked",
  },
  cites: ["biane2000"],
  proofs: ["prf:biane-approximate-factorisation-concentration"],
  tags: [
    "symmetric-group",
    "characters",
    "concentration",
    "approximate-factorisation",
    "young-diagrams",
    "classical",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/Transcendental/Observations/BianeConcentration/CharactersConcentrate.lean (namespace QOU.Observations.BianeConcentration), " +
        "statement BianeTheorem2 and the definitions cycleLength, normChar, IsNormalizedCentralPosDef, InF, IsCharExpansion, planchMass in " +
        "lean/QOU/Transcendental/Observations/BianeConcentration.lean; no sorry and no axiom (lexical scan, comments stripped, of the 28-module import closure; " +
        "no admit or native_decide either). The whole statement is bianeTheorem2 : BianeTheorem2 (the lean.ref). The Lean writes q for the degree N of the " +
        "symmetric group and the bounds as q^(−|ρ|/2), (δ + q⁻¹)^(1/4), (δ + q⁻¹)^(1/2); the block writes them through r and e with r²N = 1 and e⁴ = δ + N⁻¹, " +
        "which is how the proof uses them (hrl, hrq, he2, he4). The second-moment identity is MathlibExt.CharacterSecondMoment.sum_normSq_sub; the bound on the " +
        "average is QOU.Observations.BianeConcentration.norm_sum_sub_le (BianeConcentration/SecondMomentBound.lean). " +
        "Core modules covered (triage W3): QOU.Core.BianeTransitionMeasure (contents of addable and removable cells, Kerov's transition weights; in the import closure " +
        "of the lean.ref), and QOU.Core.KerovTransitionFormula, QOU.Core.YoungBoundary, QOU.Core.YoungBoundaryExcess, QOU.Core.YoungContentSecondDifference, which " +
        "reach the companions bianeTheorem1 (BianeConcentration/MomentsConcentrate.lean, Biane's Theorem 1, derived from Theorem 2) and " +
        "equation_iff_eq_transitionMeasure (BianeConcentration/TransitionMeasureUnique.lean, Biane's equation (1.1) characterises the transition measure). " +
        "Both companions are sorry-free and axiom-free (164- and 96-module closures) and are named in the block but not stated. " +
        "Citation: biane2000 is this paper (arXiv math/0006111); its journal version is Int. Math. Res. Not. 2001, which the reference entry does not yet record.",
    },
  ],
});
