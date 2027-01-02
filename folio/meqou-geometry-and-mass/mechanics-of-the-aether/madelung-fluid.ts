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
    { kind: "status", date: "2026-12-31", body: "Owner card tap 2026-12-31 ~17:15Z, relayed by swarm manager #2, verbatim option \"A Merge paragraphs (Recommended)\" on \"The Madelung remark's two chart paragraphs call the split's parameter an 'effective mass'. What should happen?\": the two chart paragraphs are one; m = ħ_q c is the mass parameter of the split, not the mass of a braid class. No number changed." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [discrete quantum pressure](#prop:discrete-quantum-pressure) | forward-link [the discrete quantum pressure](#prop:discrete-quantum-pressure)" },
  ],
});
