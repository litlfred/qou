import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-pressure",
  label: "rem:quantum-pressure-interpretation",
  title: "Pressure from Frobenius pairing, not billiard balls",
  tags: [
    "pressure",
    "frobenius",
    "boundary",
    "q-anomaly",
    "classical-comparison",
  ],
  uses: ["meqou-standard-model:prop:site-count-power-law", "def:quantum-pressure"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the quantum ideal gas law](#prop:quantum-ideal-gas-law)" },
  ],
});
