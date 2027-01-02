import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:modal-flow-enstrophy-bound",
  title: "Enstrophy bound for all time, and uniqueness, for flows of finitely many modes",
  proofs: ["prf:modal-flow-enstrophy-bound"],
  lean: { ref: "qou:QOU.FluidDynamics.ModalFlow.modal_flow" },
  uses: ["def:q-fourier-model", "prop:q-fourier-model-spectral-sobolev"],
  tags: ["nonlinear-estimate", "enstrophy", "uniqueness", "gronwall"],
});
