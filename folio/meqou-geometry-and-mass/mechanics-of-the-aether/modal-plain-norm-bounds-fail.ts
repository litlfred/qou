import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:modal-plain-norm-bounds-fail",
  title: "The advection is not bounded by the energy and the enstrophy alone",
  proofs: ["prf:modal-plain-norm-bounds-fail"],
  lean: { ref: "qou:QOU.FluidDynamics.ModalAdvection.stated_bounds_fail" },
  uses: ["def:q-fourier-model"],
  tags: ["nonlinear-estimate", "enstrophy", "counterexample"],
});
