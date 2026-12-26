import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-link-simplicial-volume-zero",
  title: "Proof that every torus link has simplicial volume zero",
  uses: ["prop:torus-link-simplicial-volume-zero", "thm:closed-braid-simplicial-volume"],
});
