import { proof } from "../../schema/builders";

export default proof({
  label: "prf:polylog-weight-filtration",
  of: "prop:polylog-weight-filtration",
  title: "The weights add, and Lindemann separates the first step",
  uses: ["prop:polylog-weight-filtration"],
  cites: ["lindemann1882"],
});
