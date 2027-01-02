import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fiber-adjoint-orbit-observability",
  title: "Proof of coadjoint orbits through the Frobenius form, and observability for irreducible gauge groups",
  uses: ["prop:fiber-adjoint-orbit-observability", "thm:fai-projector-coadjoint-orbit-full"],
});
