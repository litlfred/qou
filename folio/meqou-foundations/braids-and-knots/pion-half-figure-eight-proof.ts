import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pion-half-figure-eight",
  title: "Proof that $(\\sigma_1\\sigma_2)^2\\sigma_2\\sigma_1$ and $\\sigma_1\\sigma_2^{-1}$ act by the same matrix on $V_{(2,1)}$",
  uses: ["prop:pion-half-figure-eight"],
});
