import { remark } from "../../schema/builders";

export default remark({
  label: "rem:charge-average-details",
  title: "The charge part of a vertex: what is proved",
  tags: ["appendix", "standard-model", "named-choice"],
  uses: ["meqou-foundations:def:average-over-strands", "meqou-foundations:prop:vertex-operator-tower-graph", "meqou-standard-model:def:mass-tower-colour-fidelity", "meqou-standard-model:def:photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The text below the first paragraph is the former row N69 of the named choices, moved here word for word." },
  ],
});
