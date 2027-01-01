import { remark } from "../../schema/builders";

export default remark({
  label: "rem:effective-action-details",
  title: "The long-wavelength action: what is derived",
  tags: ["appendix", "standard-model", "named-choice"],
  uses: ["def:bring-wall-lattice", "meqou-geometry-and-mass:thm:bring-s5-isotropy-and-lattice-greens-pole", "meqou-geometry-and-mass:thm:lattice-weight-cut", "meqou-standard-model:def:standard-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The text below the first paragraph is the former row N64 of the named choices, moved here word for word." },
  ],
});
