import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:local-aether-q",
  label: "rem:crystal-probe-q",
  title: "Crystal-lattice probe of $q$",
  uses: [
    "meqou-standard-model:prop:local-aether-q",
    "meqou-foundations:ex:q-torsion-leaf",
  ],
  tags: ["crystal", "substrate", "observation"],
});
