import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fusion-from-simple-fundamental-object",
  title: "A simple fundamental object has the full quantum symmetry",
  tracking: ["qou-6amf"],
  uses: [
    "conj:fundamental-object-simple",
    "prop:fusion-rule-semisimple",
    "def:quantum-gauge-group",
    "prop:tannaka-krein-reconstruction",
  ],
  cites: ["podles1995"],
  tags: ["fusion", "quantum-subgroup", "conditional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Split from prop:fusion-rule-semisimple so the proposition claims no more than its Lean (owner card 2026-12-14, 'Split: proved prop + tracked conjecture'; owner 'fix 14406'). Bean qou-6amf: the algebraic lemma (owner card 'Algebraic lemma we need'). Podleś proves the compact case only. Progress: docs/audits/2026-12-14-algebraic-podles.md.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"of the [quantum gauge group](#def:quantum-gauge-group)\" replaced by \"of the transcription functor\" (forward link; def:quantum-gauge-group defines it as this coend.)" },
  ],
});
