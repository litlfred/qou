import { remark } from "../../schema/builders";
export default remark({
  interprets: "meqou-foundations:rem:schrodinger-jet-coaction",
  label: "rem:madelung-fluid",
  title: "Madelung transformation: quantum fluid and vortex filaments",
  uses: [
    "meqou-foundations:rem:schrodinger-jet-coaction",
    "meqou-foundations:ex:q-connection",
    "def:mass-identity",
    "meqou-foundations:rem:algebraic-filter",
  ],
  cites: [
    "madelung1927",
    "takabayasi1952",
    "takabayasi1983",
  ],
  tags: ["madelung", "fluid-dynamics", "acoustic-metric", "divisor", "vortex"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [discrete quantum pressure](#prop:discrete-quantum-pressure) | forward-link [the discrete quantum pressure](#prop:discrete-quantum-pressure)" },
  ],
});
