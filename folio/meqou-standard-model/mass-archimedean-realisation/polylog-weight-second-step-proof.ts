import { proof } from "../../schema/builders";

export default proof({
  label: "prf:polylog-weight-second-step",
  of: "prop:polylog-weight-second-step",
  title: "A matrix of rank one made from powers of one logarithm",
  uses: ["prop:polylog-weight-second-step", "prop:polylog-weight-filtration"],
  cites: ["roy1992"],
});
