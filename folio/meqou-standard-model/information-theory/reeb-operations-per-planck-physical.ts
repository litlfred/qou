import { remark } from "../../schema/builders";

export default remark({
  label: "rem:reeb-operations-per-planck-physical",
  title: "Physical meaning of the Reeb operation count at $q = q_0$",
  interprets: "meqou-geometry-and-mass:prop:reeb-operations-per-planck",
  tags: ["reeb", "planck-time", "substrate"],
  uses: ["meqou-geometry-and-mass:prop:reeb-operations-per-planck", "prop:local-aether-q"],
});
