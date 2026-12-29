import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bipyramid-pachner-stiffening",
  of: "prop:bipyramid-pachner-stiffening",
  title: "Holonomy cancellation, tracial invariance, and an explicit unit-current potential",
  uses: [
    "prop:bipyramid-pachner-stiffening",
    "prop:kron-apex-fold-stokes"
  ],
  lean: {
    "ref": "qou:QOU.QuantumNetworks.bipyramid_pachner_stiffening_statement"
  },
});
