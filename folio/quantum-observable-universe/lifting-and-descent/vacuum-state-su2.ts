import { example } from "../../schema/builders";

export default example({
  interprets: "prop:vacuum-state",
  label: "ex:vacuum-state-su2",
  title: "Vacuum state for $\\mathrm{SU}(2)$: evaluation at the identity element",
  tags: ["su2", "vacuum-state", "counit", "haar-integral"],
  uses: ["prop:vacuum-state", "ex:recursive-brane-tower-su2", "ex:direct-limit-algebra-su2"],
});
