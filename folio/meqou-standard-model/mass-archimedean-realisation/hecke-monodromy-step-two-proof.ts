import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-monodromy-step-two",
  title: "Around a branch point two roots make a half turn",
  uses: ["prop:hecke-monodromy-step-two", "prop:kz-flat-every-n", "meqou-geometry-and-mass:prop:drinfeld-kohno-theorem", "meqou-foundations:prop:hecke-braid-three-faithful"],
  cites: ["kohno1987"],
});
