import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atomic-lp-stability",
  title: "Proof of LP stability of the atomic braid",
  uses: ["prop:atomic-lp-stability", "prop:markov-stabilisation-needs-a-fresh-generator"],
});
