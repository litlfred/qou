import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braiding-hecke-relation",
  title: "Proof that the braiding acts by scalars and satisfies the Hecke relation",
  uses: ["prop:braiding-hecke-relation"],
});
