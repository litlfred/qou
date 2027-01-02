import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-reeb-flow-on-color-coords-remark",
  title: "Latitude, composition and the Heisenberg commutator for the q-Reeb flow",
  interprets: "meqou-geometry-and-mass:def:q-reeb-flow-on-color-coords",
  uses: [
    "meqou-geometry-and-mass:def:q-reeb-flow-on-color-coords",
    "meqou-geometry-and-mass:def:color-sector-coords",
    "meqou-foundations:def:reeb-bundle",
    "meqou-foundations:ex:q-reeb-flow",
  ],
});
