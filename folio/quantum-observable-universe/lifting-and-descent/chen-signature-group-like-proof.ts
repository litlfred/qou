import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chen-signature-group-like",
  title: "Proof that Chen signatures are shuffle group-like",
  uses: ["prop:chen-signature-group-like"],
});
