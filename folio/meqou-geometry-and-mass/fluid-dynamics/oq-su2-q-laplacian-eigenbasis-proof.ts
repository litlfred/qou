import { proof } from "../../schema/builders";

export default proof({
  label: "prf:oq-su2-q-laplacian-eigenbasis",
  of: "prop:oq-su2-q-laplacian-eigenbasis",
  title: "Proof: A biorthogonal eigenbasis of the q-Laplacian on O_q(SU(2))",
  uses: ["prop:oq-su2-q-laplacian-eigenbasis", "meqou-foundations:prop:oq-su2-pbw-basis"],
  lean: { ref: "qou:QOU.FluidDynamics.ComponentLap.peterWeylBasis_repr_apply" },
});
