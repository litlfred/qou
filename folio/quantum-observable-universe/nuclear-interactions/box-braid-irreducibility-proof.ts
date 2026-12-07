import { proof } from "../../schema/builders";

export default proof({
  label: "prf:box-braid-irreducibility",
  title: "Proof of the $\\gamma\\gamma \\to \\nu\\nu^{\\sigma}$ box braid is irreducible",
  uses: ["prop:box-braid-irreducibility", "rem:unmapped-torus-knots"],
});
