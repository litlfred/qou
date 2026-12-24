import { example } from "../../schema/builders";

export default example({
  label: "ex:terminal-resolution-cz",
  title: "Lepton mass ratios in $\\mathbb{C}[z]$",
  lean: { ref: "qou:QOU.Examples.czTerminalResolution", validation: "not_checked" },
  uses: ["def:three-calibration-discipline"],
  tags: ["archimedean", "mass", "polynomial"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [Higgs knot coupling](#rem:cal2-higgs-knot-coupling)" },
  ],
});
