import { prose } from "../../schema/builders";

export default prose({
  label: "prose:flavor-dictionary-open-problems-intro",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-6 integration of PR #21945 (QOU.MassTheory.HQETSpinFlavorSymmetryAndVcbAuditBridge; " +
        "witness hqet-spin-flavor-and-vcb-audit.witness.json): all 6 heavy-meson hyperfine " +
        "invariants within 0.11%-1.59% of PDG 2024 (R_bc^(1L) = 0.86610 explaining the ~13% B/D " +
        "shift to -0.32%), heavy-baryon sextet ratio 0.3015 (+/-1.9%), CommRing Bjorken (1/4) " +
        "and Uraltsev (rho^2 >= 3/4) bounds, and Bring arm6 |V_cb| at -0.006 sigma vs PDG global " +
        "(favoring HFLAV inclusive) with |V_ub| at +0.34/+0.41 sigma.",
    },
  ],
});
