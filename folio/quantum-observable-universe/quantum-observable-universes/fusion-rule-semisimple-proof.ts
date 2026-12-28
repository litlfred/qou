import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fusion-rule-semisimple",
  title: "Proof of the fusion rule with semisimplicity",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLRectFibre.fusion_every_item" },
  uses: [
    "prop:fusion-rule-semisimple",
    "def:quantum-gauge-group",
    "prop:temperley-lieb-comodule-maps",
    "prop:transcription-fibre-rank-two",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"of the [quantum gauge group](#def:quantum-gauge-group)\" replaced by \"of the transcription\" (forward link; def:quantum-gauge-group defines it as this coend.)" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"Both steps are proved in Lean.\"" },
  ],
});
