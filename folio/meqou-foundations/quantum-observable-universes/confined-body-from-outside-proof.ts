import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confined-body-from-outside",
  title: "Proof that a probe around a whole body does not see its inside",
  uses: ["prop:confined-body-from-outside"],
});
