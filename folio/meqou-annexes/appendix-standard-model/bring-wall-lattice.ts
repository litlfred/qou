import { definition } from "../../schema/builders";

export default definition({
  label: "def:bring-wall-lattice",
  title: "The lattice on the hyperplane of five coordinates",
  defines: ["bring-wall-lattice", "bring-wall-spacing"],
  tags: ["bring", "lattice"],
  uses: ["meqou-foundations:def:brings-surface", "meqou-geometry-and-mass:thm:bring-s5-isotropy-and-lattice-greens-pole"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\"." },
  ],
});
