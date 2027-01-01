import { proof } from "../../schema/builders";

export default proof({
  label: "prf:piece-a-hook-content-identity",
  title: "Proof of the hook–content identity $\\sum_{\\square} h(\\square)^2 = \\sum_{\\square} c(\\square)^2 + n^2$",
  uses: ["lem:piece-a-hook-content-identity"],
});
