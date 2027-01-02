import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-ns-nonlinear-uniqueness",
  renamedFrom: ["conj:q-ns-nonlinear-uniqueness"],
  title: "Enstrophy bound for all time, and uniqueness, for flows of finitely many modes",
  proofs: ["prf:q-ns-nonlinear-uniqueness"],
  lean: { ref: "qou:QOU.FluidDynamics.ModalFlow.modal_flow" },
  uses: ["def:q-fourier-model", "prop:q-fourier-model-spectral-sobolev"],
  tags: ["nonlinear-estimate", "enstrophy", "uniqueness", "gronwall"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02 10:12Z, option \"Correct all ten, open the PR\". Replaces the conjecture of this name. Its bounds used the energy where the Sobolev norm is needed and are false (prop:modal-plain-norm-bounds-fail). Old wording: fsh-guts/retired-blocks/fluid-gravity-2027-01-02." },
  ],
});
