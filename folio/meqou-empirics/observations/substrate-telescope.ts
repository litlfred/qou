import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:aether-parameter",
  label: "rem:aether-telescope",
  renamedFrom: ["rem:substrate-telescope"],
  title: "Aether Telescopes",
  uses: ["meqou-foundations:ex:q-reeb-flow"],
  tags: ["detector", "substrate", "observation"],
});
