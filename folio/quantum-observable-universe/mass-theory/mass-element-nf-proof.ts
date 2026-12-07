import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-element-nf",
  title: "Proof of the normal form of the transient Hecke mass element",
  uses: ["prop:mass-element-nf", "def:hecke-mass-element", "prop:descent-eigenspaces"],
  cites: ["mathas1999"],
});
