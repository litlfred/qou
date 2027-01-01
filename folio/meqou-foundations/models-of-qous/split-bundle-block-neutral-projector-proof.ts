import { proof } from "../../schema/builders";

export default proof({
  label: "prf:split-bundle-block-neutral-projector",
  title: "Proof of the block-neutral projector and stabilizer identities",
  of: "prop:split-bundle-block-neutral-projector",
  uses: ["prop:split-bundle-block-neutral-projector"],
});
