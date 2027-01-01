import { remark } from "../../schema/builders";

export default remark({
  label: "rem:phi-b-bar-parity-interpretation",
  title: "Bar-parity decomposition: sinh/cosh interpretation and the $c_k$ ladder",
  interprets: "meqou-foundations:prop:phi-b-bar-parity-decomposition",
  tags: ["bar-involution", "sinh-cosh", "complex-volume", "qbeta", "ck-ladder"],
  uses: [
    "meqou-foundations:prop:phi-b-bar-parity-decomposition",
    "meqou-geometry-and-mass:conj:binding-qbeta-complex-volume",
  ],
});
