import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mobius-surreal-renormalization",
  title: "Möbius energy as a difference of infinite surreals",
  interprets: "meqou-geometry-and-mass:prop:mobius-energy",
  uses: [
    "meqou-geometry-and-mass:prop:mobius-energy",
    "def:surreal-blowup-calculus",
    "rem:conway-normal-form",
  ],
  cites: ["ohara1991", "freedman1994"],
});
