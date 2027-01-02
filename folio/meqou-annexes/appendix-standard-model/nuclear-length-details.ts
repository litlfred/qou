import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-length-details",
  title: "The nuclear length: bounds and consequences",
  tags: ["appendix", "standard-model", "named-choice"],
  uses: ["meqou-standard-model:def:nuclear-length-unit", "meqou-standard-model:thm:fcc-simplicial-dihedral-closure-and-geometric-ratios"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The text below the first paragraph is the former row N47 of the named choices, moved here word for word." },
  ],
});
