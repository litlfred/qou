import { proof } from "../../schema/builders";

export default proof({
  label: "prf:h2-lp-dual-binding",
  title: "Proof that the interleaved ordering of $H_2$ is least and binds",
  uses: ["prop:h2-lp-dual-binding", "def:h2-molecular-braid"],
});
