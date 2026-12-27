import { proof } from "../../schema/builders";

export default proof({
  label: "prf:peter-weyl-splitting-units",
  of: "prop:peter-weyl-splitting-units",
  title: "Proof that the splitting needs units",
  uses: ["prop:peter-weyl-splitting-units"],
});
