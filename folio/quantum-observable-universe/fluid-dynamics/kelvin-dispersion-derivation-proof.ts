import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kelvin-dispersion-derivation",
  title: "Proof of the $q$-deformed Kelvin dispersion",
  uses: ["prop:kelvin-dispersion-derivation", "def:q-navier-stokes"],
});
