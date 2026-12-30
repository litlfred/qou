import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-singlet-flavour-generator",
  of: "prop:colour-singlet-flavour-generator",
  title: "Proof of the colour-singlet flavour generator",
  lean: { ref: "qou:QOU.Braiding.JimboGl3Singlet.colour_singlet_flavour_generator" },
  uses: ["prop:colour-singlet-flavour-generator"],
});
