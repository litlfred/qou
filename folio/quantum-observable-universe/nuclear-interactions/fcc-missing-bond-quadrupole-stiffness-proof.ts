import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-missing-bond-quadrupole-stiffness",
  of: "prop:fcc-missing-bond-quadrupole-stiffness",
  title: "Shadow areas over great circles, summed over the six nearest-neighbour axes",
  uses: [
    "prop:fcc-missing-bond-quadrupole-stiffness",
    "prop:bohr-wheeler-quadrupole-shape-factors",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.FCCMissingBondStiffness.stiffness_closed_form",
    validation: "leanok",
  },
});
