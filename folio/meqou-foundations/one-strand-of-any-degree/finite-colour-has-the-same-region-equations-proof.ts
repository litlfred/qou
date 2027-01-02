import { proof } from "../../schema/builders";

export default proof({
  label: "prf:finite-colour-has-the-same-region-equations",
  title: "Proof that a highest state does not change the region equations",
  uses: ["prop:finite-colour-has-the-same-region-equations"],
});
