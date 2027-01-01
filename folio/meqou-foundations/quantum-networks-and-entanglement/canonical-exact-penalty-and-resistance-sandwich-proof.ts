import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-exact-penalty-and-resistance-sandwich",
  renamedFrom: ["meqou-annexes:prf:canonical-exact-penalty-and-resistance-sandwich"],
  title: "Proof: the exact-penalty threshold, the resistance sandwiches and the pair-count identity",
  uses: ["prop:canonical-exact-penalty-and-resistance-sandwich", "prop:lagrangian-dual-function"],
});
