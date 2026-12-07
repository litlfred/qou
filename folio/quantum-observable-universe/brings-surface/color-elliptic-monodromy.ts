import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:color-elliptic-monodromy",
  title: "Monodromy of the fibrewise colour elliptic curves",
  uses: ["prop:color-elliptic", "rem:holonomy-trefoil"],
  tags: ["bring-surface", "elliptic-curve", "monodromy", "conjectural-framing"],
});
