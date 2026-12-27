import { proof } from "../../schema/builders";

export default proof({
  label: "prf:classical-share-limit",
  title: "Proof of the limit of the shares",
  uses: ["prop:classical-share-limit", "prop:jet-convergence-classical-limit"],
});
