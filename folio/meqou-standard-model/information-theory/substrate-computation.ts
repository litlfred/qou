import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:toffoli-transfer-matrix",
  label: "rem:aether-computation",
  renamedFrom: ["rem:substrate-computation"],
  title: "Aether-independence of computation",
  tags: [
    "computation",
    "universality",
    "planck-time",
    "combinatorics",
    "substrate-parameter",
    "classical-limit",
  ],
  uses: [
    "rem:toffoli-q-and",
    "meqou-geometry-and-mass:prop:toffoli-lp-stability",
    "meqou-geometry-and-mass:prop:q-game-of-life",
    "meqou-geometry-and-mass:prop:flip-amplitude-and-part",
    "meqou-geometry-and-mass:prop:toffoli-circuits-reversible-functions",
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
  ],
  cites: ["thooft2016"],
});
