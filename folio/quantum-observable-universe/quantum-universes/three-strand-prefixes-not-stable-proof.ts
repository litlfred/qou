import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strand-prefixes-not-stable",
  title: "Proof that covering by finite joins is not stable on three strands",
  uses: ["prop:three-strand-prefixes-not-stable"],
});
