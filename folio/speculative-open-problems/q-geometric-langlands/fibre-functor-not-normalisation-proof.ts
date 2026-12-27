import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fibre-functor-not-normalisation",
  title: "Proof that the fibre functor does not determine a linear equivalence",
  uses: ["prop:fibre-functor-not-normalisation"],
});
