import { proof } from "../../schema/builders";

export default proof({
  label: "prf:full-twist-twists",
  title: "Proof that the full twist acts by twists",
  uses: ["prop:full-twist-twists"],
});
