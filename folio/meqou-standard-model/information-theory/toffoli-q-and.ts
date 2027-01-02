import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:toffoli-transfer-matrix",
  label: "rem:toffoli-q-and",
  title: "The flip amplitude with two proton controls, read against the Toffoli gate",
  tags: [
    "toffoli",
    "planck-time",
    "CCNOT",
    "braiding",
  ],
  uses: [
    "meqou-geometry-and-mass:prop:toffoli-transfer-matrix",
    "meqou-geometry-and-mass:prop:flip-amplitude-and-part",
    "meqou-geometry-and-mass:prop:toffoli-circuits-reversible-functions",
    "meqou-geometry-and-mass:prop:flw-jones-wenzl-density",
  ],
});
