import { proof } from "../../schema/builders";

export default proof({
  label: "prf:left-right-one-coupling",
  title: "Proof that one more symmetry leaves one coupling in the left--right stage",
  uses: ["prop:left-right-one-coupling", "prop:one-more-strand-symmetry"],
});
