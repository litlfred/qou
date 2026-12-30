import { proof } from "../../schema/builders";

export default proof({
  of: "prop:strand-pair-endomorphisms",
  label: "prf:strand-pair-endomorphisms",
  title: "Proof that two copies of a strand can only cross",
  uses: ["prop:strand-pair-endomorphisms", "prop:strand-dimension-duality", "prop:elementary-strand-force"],
});
