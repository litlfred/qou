import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-positivity-separation",
  title: "Proof: the positivity cone, the separating vector, and traces of idempotents",
  uses: ["prop:frobenius-positivity-separation"],
});
