import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strand-order-coupling-ratio",
  title: "Proof that one factor for swapping like strands fixes the ratio",
  uses: ["prop:strand-order-coupling-ratio"],
});
