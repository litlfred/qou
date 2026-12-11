import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-reeb-unique",
  title: "Uniqueness of the categorical Reeb derivation",
  uses: ["conj:categorical-reeb-exists"],
  tracking: ["qou-n2un"],
  tags: ["uniqueness", "reeb", "derivation"],
});
