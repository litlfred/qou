import { remark } from "../../schema/builders";

export default remark({
  label: "rem:charge-radius-routes-scope",
  title: "Two routes to one second moment",
  interprets: "rem:proton-radius-puzzle",
  lean: { ref: "qou:QOU.EightfoldWay.three_route_charge_radius_second_moment_equivalence" },
  uses: ["rem:proton-radius-puzzle"],
  tags: ["proton-radius", "form-factor", "muonic-hydrogen", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 1 of LightNucleusChargeRadiusShapeAndRProcessIsotopeSensitivity (qou-jogb). The relations M = 6 c2 and shift = kappa M are definitions in Lean, so the theorem is bookkeeping. Sorry-free; CommRing." },
    { kind: "status", date: "2026-12-30", body: "Integrated PR #21923 (QOU.Nuclear.NuclearChargeRadiiAndCa48AnomalyBridge; witness computations/nuclear/nuclear-charge-radii-and-ca48-anomaly.witness.json): 33-nuclide zero-fit charge radii (0.6421% median deformed MSC Coulomb skin across A>=12, 208Pb -0.095%, 133Cs +0.008%, rare-earth/actinide sharpening), 40Ca<->48Ca anomaly pull-down budget, and 4He discrete K_4 vertex diagnostic." },
  ],
});
