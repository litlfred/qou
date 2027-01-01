import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rho-k-h3a-refinement",
  title: "Proof of the $H_{3A}$ Wedderburn refinement of $\\rho_K$",
  uses: ["prop:rho-k-h3a-refinement", "meqou-foundations:prop:wenzl-markov-trace-weights"],
});
