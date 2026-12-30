import { example } from "../../schema/builders";

export default example({
  label: "ex:terminal-resolution-cz",
  title: "Lepton mass ratios in $\\mathbb{C}[z]$",
  lean: { ref: "qou:QOU.Examples.czTerminalResolution", validation: "not_checked" },
  uses: ["meqou-standard-model:def:three-calibration-discipline"],
  tags: ["archimedean", "mass", "polynomial"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Former wording: \"($4_1$ Higgs period coupling)\"; \"evaluates the figure-eight Higgs period coupling (Higgs knot coupling) as\". Wording only: no number, statement, label or Lean changed." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [Higgs knot coupling](#rem:cal2-higgs-knot-coupling)" },
  ],
});
