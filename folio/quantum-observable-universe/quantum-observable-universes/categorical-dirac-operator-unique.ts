import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-dirac-operator-unique",
  title: "Uniqueness of the categorical Dirac operator",
  uses: ["prop:categorical-dirac-operator-exists", "def:categorical-dirac-operator"],
  tracking: ["qou-sq0y"],
  tags: ["uniqueness", "dirac-operator"],
});
