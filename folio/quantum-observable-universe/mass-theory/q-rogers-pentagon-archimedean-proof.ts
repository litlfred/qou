import { proof } from "../../schema/builders";

export default proof({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Proof completed for the restored proposition (owner card tap 2026-12-11, \"All 9 (Recommended)\"): explicit assembly of the constant $5r/(1-r) + 3S(r)^2$, the Rogers–Abel identity marked as cited, and the compactness step written out." },
  ],
  label: "prf:q-rogers-pentagon-archimedean",
  title: "Proof: Post-τ pentagon = pre-τ pentagon + q-log² Rogers correction",
  uses: ["prop:q-rogers-pentagon-archimedean"],
});
