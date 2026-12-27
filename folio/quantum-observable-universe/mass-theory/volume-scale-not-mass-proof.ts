import { proof } from "../../schema/builders";

export default proof({
  label: "prf:volume-scale-not-mass",
  title: "Proof that the mass of a braid class is not a volume scale",
  uses: ["prop:volume-scale-not-mass", "def:volume-scale", "def:mass-identity"],
});
