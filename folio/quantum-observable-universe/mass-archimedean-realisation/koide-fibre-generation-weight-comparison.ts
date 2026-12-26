import { remark } from "../../schema/builders";

export default remark({
  label: "rem:koide-fibre-generation-weight-comparison",
  interprets: "prop:koide-fibre-generation-weight",
  title: "Comparison of the Koide quotient with the measured lepton masses",
  uses: ["prop:koide-fibre-generation-weight", "rem:koide-fibre-generation-weight-readings"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Comparison with measured values, moved out of the statement of prop:koide-fibre-generation-weight (fix7, 2026-12-26). Measured values stay out of statements and proofs." },
  ],
});
