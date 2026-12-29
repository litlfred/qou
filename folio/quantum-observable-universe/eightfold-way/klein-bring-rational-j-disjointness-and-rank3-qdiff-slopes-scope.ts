import { remark } from "../../schema/builders";

export default remark({
  label: "rem:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope",
  title:
    "Refutation of rational modular $j$-pinning at local patch benchmark $q_0$ and scope of the rank-$3$ $q$-difference Stokes filtration",
  interprets: "prop:split-tate-colour-curve-negative-j-disjointness",
  uses: [
    "thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes",
    "prop:split-tate-colour-curve-negative-j-disjointness",
    "prop:palindromic-companion-slope-realizations",
    "prop:unipotent-stokes-commutant-dichotomy",
    "thm:bring-genus-adams-cabling-three-generations",
  ],
  cites: [
    "bring1786",
    "klein1884ikosaeder",
    "tate1974",
    "ramis-sauloy-zhang2013",
    "garoufalidis-le-2005",
  ],
  tags: [
    "eightfold-way",
    "brings-surface",
    "klein-quartic",
    "q-difference",
    "stokes-phenomenon",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned scope note (`computations/eightfold_way/sm-wall6-klein-rational-j-rank3-qdiff.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes`, keeping `ModularCurveJInvariantPinPremise` and `RankThreeQDiffStokesSlopePremise` uninstantiated.",
    },
  ],
});
