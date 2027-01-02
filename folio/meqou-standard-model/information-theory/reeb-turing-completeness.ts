import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
  label: "rem:reeb-turing-completeness",
  title:
    "Universal computation in 3D contact geometry: Cardona–Miranda–Peralta-Salas–Presas",
  uses: [
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
    "meqou-foundations:def:categorical-reeb-derivation",
    "meqou-geometry-and-mass:def:computational-horizon",
    "meqou-geometry-and-mass:def:observable-mtc",
    "meqou-geometry-and-mass:rem:skein-turing-machine",
  ],
  cites: ["cardona2021", "cardona2023", "tao2019"],
  tags: [
    "reeb-flow",
    "turing-completeness",
    "contact-geometry",
    "universal-computation",
    "information-theory",
    "miranda",
  ],
});
