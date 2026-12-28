import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-more-strand-symmetry",
  title: "Proof that one more symmetry leaves one coupling",
  uses: ["prop:one-more-strand-symmetry"],
});
