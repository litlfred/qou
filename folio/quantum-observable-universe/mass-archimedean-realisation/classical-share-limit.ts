import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:classical-share-limit",
  title: "The shares of the three channels tend to the classical shares",
  tracking: ["qou-cj8c"],
  uses: ["prop:jet-convergence-classical-limit"],
  tags: ["convergence", "classical-limit", "branching-rule", "symmetric-group", "open-problem"],
});
