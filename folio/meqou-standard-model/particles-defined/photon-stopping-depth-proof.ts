import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-stopping-depth",
  title: "Proof that the photon stopping depth is $\\lfloor n^2/4 \\rfloor$",
  of: "prop:photon-stopping-depth",
  uses: ["prop:photon-stopping-depth", "prop:photon-filtration-depth-bounds", "prop:photon-stopping-depth-upper-bound"],
  cites: ["iwahori1964"],
});
