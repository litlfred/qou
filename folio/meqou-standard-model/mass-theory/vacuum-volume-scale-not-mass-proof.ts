import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-volume-scale-not-mass",
  title: "Proof that the mass of a braid class is not a vacuum volume scale",
  uses: ["prop:vacuum-volume-scale-not-mass", "def:vacuum-volume-scale", "meqou-geometry-and-mass:def:mass-identity"],
});
