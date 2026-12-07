import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lp-dual-stability",
  title: "Proof of LP dual stability of the confined optimum",
  uses: ["prop:lp-dual-stability", "def:lp-stable"],
});
