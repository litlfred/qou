import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-sequence-h3-explicit",
  title: "Proof of the explicit length-filtration pages on the cocentre of $H_3(q)$",
  uses: ["prop:spectral-sequence-h3-explicit", "meqou-foundations:prop:hecke-three-strand-wedderburn"],
});
