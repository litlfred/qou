import { proof } from "../../schema/builders";

export default proof({
  label: "prf:adelic-least-action",
  title: "Proof of least action at every place for the two selection rules",
  uses: ["prop:adelic-least-action", "prop:least-action-principle"],
});
