import { proof } from "../../schema/builders";

export default proof({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Paragraph for the new item (3) added (owner card tap 2026-12-11, \"All 9 (Recommended)\"): the relations of $\\rho$, conjugation invariance, the shared head $(\\sigma_0\\sigma_1^{-1})^3$, the writhes and the $q^{18}$ clearing; the identification with the Jones polynomial is cited to jones1987." },
  ],
  label: "prf:mtower-nucleon-colour-recurrence-and-jtp",
  title:
    "Proof of the symbolic coloured Jones identities, Hahn–Exton contiguity, and $q$-Askey span obstructions",
  uses: ["prop:mtower-nucleon-colour-recurrence-and-jtp"],
  cites: ["jones1987"],
});
