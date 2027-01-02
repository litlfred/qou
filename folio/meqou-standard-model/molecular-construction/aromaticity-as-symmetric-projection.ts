import { remark } from "../../schema/builders";

export default remark({
  label: "rem:aromaticity-as-symmetric-projection",
  interprets: "meqou-geometry-and-mass:prop:assembly-projector-exists",
  title: "Aromaticity, stability, and why breaking a ring releases a lot",
  uses: [
    "meqou-geometry-and-mass:def:molecular-assembly-projector",
    "rem:ring-closure-barrier",
    "def:threading-link",
  ],
  tags: [
    "aromaticity",
    "stability",
    "binding-energy",
    "resonance",
    "irreducibility",
    "ring-closure",
  ],
});
