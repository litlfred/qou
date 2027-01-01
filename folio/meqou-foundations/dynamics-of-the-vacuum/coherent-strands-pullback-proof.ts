import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coherent-strands",
  title: "Proof that coherent strands stay coherent in every pullback",
  uses: ["prop:coherent-strands", "def:coherent-strands"],
});
