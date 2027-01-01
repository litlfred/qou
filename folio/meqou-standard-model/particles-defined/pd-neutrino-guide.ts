import { prose } from "../../schema/builders";

/** Expository paragraph for Volume II's opening chapter (owner card tap 2026-12-18). */
export default prose({
  label: "prose:pd-neutrino-guide",
  title: "Neutrinos in plain words",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-13 F3 and F10 neutrino-sector closure (#22047): added exact 5-term alternating O(h^4) Koszul sandwich (R_nu = 0.029568, -0.29 sigma / +0.09 sigma NuFIT 6.0), Hodge-dual PMNS lower-octant lock and 2-3 skew-Cayley octant flip with J_CP invariance, and Type-I seesaw 2x2 determinant plus M_R scale invariance linking F3 to F10 while keeping absolute M_R and 2-3 octant bit explicitly open. Backed by QOU.StandardModel.F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge and 160/150/120-dps dual-engine witness f3-f10-neutrino-doublet-mean-pmns-and-seesaw-closure.witness.json (max_rel_err 3.70e-146, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave13-d4-oklo-ghz-ftable-closures.md",
    },
  ],
});
