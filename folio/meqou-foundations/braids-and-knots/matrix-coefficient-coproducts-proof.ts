import { proof } from "../../schema/builders";

export default proof({
  label: "prf:matrix-coefficient-coproducts",
  title: "Proof that the three coproducts are matrix-coefficient coproducts",
  uses: ["prop:matrix-coefficient-coproducts"],
});
