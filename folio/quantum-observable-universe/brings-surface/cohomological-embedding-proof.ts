import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cohomological-embedding",
  title: "Proof of the cohomological embedding",
  uses: [
    "prop:cohomological-embedding",
    "rem:torus-evaluation-block-rank",
  ],
});
