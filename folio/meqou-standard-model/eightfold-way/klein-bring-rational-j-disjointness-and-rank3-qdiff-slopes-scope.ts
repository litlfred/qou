import { remark } from "../../schema/builders";

export default remark({
  label: "rem:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope",
  title:
    "Refutation of rational modular $j$-pinning at local patch benchmark $q_0$ and scope of the rank-$3$ $q$-difference Stokes filtration",
  interprets: "prop:split-tate-colour-curve-negative-j-disjointness",
  uses: [
    "meqou-geometry-and-mass:thm:klein-and-bring-elliptic-quotient-j-invariants",
    "prop:split-tate-colour-curve-negative-j-disjointness",
    "prop:palindromic-companion-slope-realizations",
    "prop:unipotent-stokes-commutant-dichotomy",
    "thm:bring-genus-adams-cabling-three-generations",
  ],
  cites: ["tate1974", "ramis-sauloy-zhang2013", "garoufalidis-le-2005", "klein1879", "riera-rodriguez-1992", "elkies1999"],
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
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21851 (QOU.StandardModel.BringSectorChartTransitionAndKoideIsogenyBridge; witness computations/standard_model/bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json): Bring (V -> W) chart-transition Jacobian cuts 13-observable CKM chi2 by 170.4x (452.40 -> 2.66, max |z| = 1.03 sigma; pure rank-3 volume 103.6x to 1.11 sigma; exact (1 - q^-1)(J_V^-2 - v_0) = ln(q) - (v_0 - v_0^-1) matching to -0.0453%) with 0 fitted parameters.",
    },
  ],
});
