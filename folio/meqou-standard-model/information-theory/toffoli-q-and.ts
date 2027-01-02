import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:toffoli-transfer-matrix",
  label: "rem:toffoli-q-and",
  title: "The flip amplitude with two proton controls, read against the Toffoli gate",
  tags: [
    "toffoli",
    "planck-time",
    "CCNOT",
    "braiding",
  ],
  uses: [
    "prop:toffoli-transfer-matrix",
    "prop:flip-amplitude-and-part",
    "prop:toffoli-circuits-reversible-functions",
    "meqou-geometry-and-mass:prop:flw-jones-wenzl-density",
  ],
});
