import { example } from "../../schema/builders";

export default example({
  interprets: "def:categorical-reeb",
  label: "ex:reeb-decomposition",
  title: "Reeb decomposition",
  tags: ["reeb", "archimedean"],
  lean: { ref: "qou:QOU.ReebDecomposition",
    validation: "leanok",
  },
  uses: ["ex:c-quantum-universe", "def:categorical-reeb", "def:weight-decomposition"],
});
