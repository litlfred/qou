import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-reeb-exists",
  title: "Existence of the categorical Reeb derivation",
  uses: ["def:categorical-reeb"],
  tracking: ["qou-n2un"],
  tags: ["existence", "reeb", "derivation"],
});
