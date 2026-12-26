import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chen-signature-divided-powers",
  title: "Proof that divided-power Chen signatures are closed under concatenation",
  uses: ["prop:chen-signature-divided-powers"],
});
