import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:kelvin-dispersion-derivation",
  label: "rem:kelvin-dispersion-derivation-steps",
  title: "The $q$-deformed Kelvin frequencies from an assumed damped wave equation",
  uses: ["meqou-foundations:def:q-step", "prop:kelvin-dispersion-derivation", "def:q-navier-stokes"],
  tags: ["kelvin-wave", "dispersion", "q-laplacian", "eigenvalue", "derivation"],
});
