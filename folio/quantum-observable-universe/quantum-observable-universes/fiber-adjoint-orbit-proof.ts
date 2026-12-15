import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fiber-adjoint-orbit",
  title: "Proof that the projective line is a coadjoint orbit in the adjoint object",
  uses: ["prop:fiber-adjoint-orbit", "prop:fai-projector-coadjoint-orbit-full", "prop:fiber-adjoint-involution"],
});
