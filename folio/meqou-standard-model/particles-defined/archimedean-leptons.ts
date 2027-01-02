import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:fermion-boson-decomposition",
  label: "rem:archimedean-leptons",
  title: "Electrons, muons and the Reeb decomposition",
  tags: ["archimedean-universe", "leptons", "reeb-decomposition"],
  uses: [
    "meqou-foundations:ex:reeb-decomposition",
    "meqou-foundations:def:fermion-boson-decomposition",
  ],
});
