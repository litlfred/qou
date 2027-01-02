import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-h3-cocenter-length-filtration",
  title: "Proof of prop:hecke-h3-cocenter-length-filtration",
  proves: "prop:hecke-h3-cocenter-length-filtration",
  uses: ["prop:hecke-h3-cocenter-length-filtration", "prop:hecke-three-strand-wedderburn"],
  tags: ["spectral-sequence", "cocenter", "hecke-h3", "length-filtration"],
});
