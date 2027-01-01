import { proof } from "../../schema/builders";

export default proof({
  label: "prf:interface-band-between-isospin-weights",
  title: "Proof that the interface band lies strictly between the isospin weights",
  uses: ["prop:interface-band-between-isospin-weights", "prop:isospin-singlet-binds-more"],
});
