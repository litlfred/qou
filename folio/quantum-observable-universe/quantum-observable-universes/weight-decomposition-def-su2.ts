import { example } from "../../schema/builders";

export default example({
  interprets: "def:weight-decomposition",
  label: "ex:weight-decomposition-def-su2",
  title: "Horizontal and vertical $1$-forms on $\\mathrm{SU}(2)$",
  uses: ["def:weight-decomposition", "ex:maximal-torus-su2", "ex:higher-forms-su2"],
  tags: ["su2", "weight", "decomposition"],
});
