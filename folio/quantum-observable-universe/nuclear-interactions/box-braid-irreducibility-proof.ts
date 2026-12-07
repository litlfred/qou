import { proof } from "../../schema/builders";

export default proof({
  label: "prf:box-braid-irreducibility",
  title: "Proof that the $T_{3,5}$ box braid is minimal",
  uses: ["prop:box-braid-irreducibility", "rem:unmapped-torus-knots"],
});
