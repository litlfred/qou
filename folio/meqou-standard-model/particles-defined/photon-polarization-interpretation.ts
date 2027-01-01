import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-polarization-interpretation",
  title: "Reading the eigenlines as polarisation",
  interprets: "prop:photon-polarization",
  uses: ["prop:photon-polarization"],
  tags: ["photon", "polarisation", "interpretation"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Interpretation only (owner card 2026-12-24, \"Prove it and add it\": the match with physical polarisation is a model reading). Replaces the undetermined dictionary [φ₁ : λφ₀] of `QOU/StandardModel/ChiralityPolarizationHopf.lean` as the rule for a photon's polarisation points (bean qou-tvrx)." },
  ],
});
