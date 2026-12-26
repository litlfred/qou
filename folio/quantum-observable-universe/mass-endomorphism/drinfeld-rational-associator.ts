import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:drinfeld-rational-associator",
  title: "Drinfeld's theorem: there is an associator with rational coefficients",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.RationalAssociator.exists_formal_rational_associator",
    validation: "not_checked",
  },
  uses: ["prop:kz-flat-every-n"],
  cites: ["drinfeld1991"],
  proofs: ["prf:drinfeld-rational-associator"],
  tags: [
    "drinfeld-associator",
    "rational-associator",
    "kz-connection",
    "pentagon",
    "hexagon",
    "grothendieck-teichmuller",
    "classical",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/BraidsAndKnots/RationalAssociator/AllLevels.lean (namespace QOU.BraidsAndKnots.RationalAssociator), no sorry and no axiom " +
        "(lexical scan, comments stripped, of the 284-module import closure; no admit or native_decide either). " +
        "The whole statement is exists_formal_rational_associator : ∃ φ, IsFormalAssociator φ (the lean.ref). Definitions: IsFormalAssociator, seriesTrunc " +
        "(RationalAssociator/FormalSeries.lean), AssocU4 (AssociatorInduction.lean), Inv512 (GRTClosure.lean), Hexagon (HexagonAction.lean), Pentagon and eval " +
        "(DrinfeldKohno.lean), U4 and t (UniversalDK.lean), Fil (TransportedDK4.lean), GL and FF2 (GroupLikeK.lean), cop (Friedrichs.lean), expHalfTrunc (ExpHalfTrunc.lean). " +
        "Proof route: complexTower (KZTowerTarget.KZAssociatorExists.tower, from QOU.Transcendental.BraidsAndKnots.NilAssociatorKZ, the only analytic input), " +
        "assocU4_three and GL_three (1 + [X,Y]/24 at level 3), exists_formal_extension and exists_formal_extension_of_tower, the step exists_lift_expHalfTrunc_of_tower / " +
        "exists_lift_of_tower (FurushoGroupStep.lean), levelStep and LevelInv (AssociatorRealign.lean), and linear descent exists_of_baseChange (Descent.lean). " +
        "Companions in the same file, named in the proof and not stated: exists_formal_extension, exists_rational_associator, exists_lift_next_level; the second hexagon is AssocU4.second_hexagon. " +
        "Core module covered (triage W4): QOU.Core.FuchsianParam (Fuchsian gauge transformations with a parameter, ring level), in the closure through " +
        "Transcendental.BraidsAndKnots.FuchsianParam → KZEdge → KZPentagon → KZShiftPhi → KZGroupLike → NilAssociatorKZ → AllLevels. " +
        "Citation: drinfeld1991 is Drinfeld, Leningrad Math. J. 2 (1991) 829–860, the key the Lean cites; the result is Theorem A″ there, proved in §5 (Proposition 5.3), " +
        "checked against library/drinfeld1991-quasitriangular. The entry drinfeld1991-gal-qbar is the same paper (a duplicate key, cited by no block).",
    },
  ],
});
