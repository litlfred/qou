import { proof } from "../../schema/builders";

export default proof({
  label: "prf:depth-n-polylog-limit",
  of: "prop:depth-n-polylog-limit",
  title: "Proof of the archimedean limit in weight $n$",
  uses: ["prop:depth-n-polylog-limit"],
  cites: ["zagier1990", "hain1994"],
});
